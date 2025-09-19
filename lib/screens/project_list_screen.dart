import 'package:flutter/material.dart';

import '../models/project.dart';
import '../services/project_graphql_service.dart';
import '../services/project_rest_service.dart';
import '../services/project_service.dart';
import 'project_form_screen.dart';

class ProjectListScreen extends StatefulWidget {
  final String? source; // 'REST' | 'GraphQL' | null
  const ProjectListScreen({this.source, super.key});

  @override
  State<ProjectListScreen> createState() => _ProjectListScreenState();
}

class _ProjectListScreenState extends State<ProjectListScreen> {
  final service = ProjectService();
  final restService = ProjectRestService();
  final gqlService = ProjectGraphqlService();
  late Future<List<Project>> future;
  // Cuando source == 'GraphQL' mostramos un detalle y un botón flotante distinto
  Project? _selectedGraphqlProject;

  @override
  void initState() {
    super.initState();
    if (widget.source == 'REST') {
      future = restService.fetchAll();
    } else if (widget.source == 'GraphQL') {
      // para GraphQL cargamos un proyecto aleatorio inicialmente
      gqlService.fetchRandomProject().then((p) {
        setState(() => _selectedGraphqlProject = p);
      });
      future = service.list(); // mantener lista local como respaldo
    } else {
      future = service.list();
    }
  }

  void _createSample() async {
    final p = await service.create(
      'Nuevo Proyecto',
      description: 'Proyecto de ejemplo',
    );
    setState(() {
      future = service.list();
    });
    // open details
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProjectDetailScreen(projectId: p.id, service: service),
      ),
    );
  }

  void _openCreateForm() async {
    final created = await Navigator.of(context).push<Project?>(
      MaterialPageRoute(builder: (_) => ProjectFormScreen(service: service)),
    );
    if (created != null) setState(() => future = service.list());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Proyectos')),
      body: _buildBody(),
      floatingActionButton: widget.source == 'GraphQL'
          ? _buildGqlFab()
          : FloatingActionButton(
              onPressed: _openCreateForm,
              child: const Icon(Icons.add),
            ),
    );
  }

  Widget _buildBody() {
    if (widget.source == 'GraphQL') {
      if (_selectedGraphqlProject == null)
        return const Center(child: CircularProgressIndicator());
      final p = _selectedGraphqlProject!;
      return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(p.description),
            const SizedBox(height: 12),
            const Text('Tareas', style: TextStyle(fontWeight: FontWeight.bold)),
            ...p.tasks.map(
              (t) => ListTile(
                title: Text(t.title),
                trailing: Checkbox(value: t.done, onChanged: (_) {}),
              ),
            ),
          ],
        ),
      );
    }

    return FutureBuilder<List<Project>>(
      future: widget.source == 'REST' ? restService.fetchAll() : future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting)
          return const Center(child: CircularProgressIndicator());
        final list = snapshot.data ?? [];
        if (list.isEmpty)
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('No hay proyectos'),
                ElevatedButton(
                  onPressed: _createSample,
                  child: const Text('Crear uno'),
                ),
              ],
            ),
          );
        return RefreshIndicator(
          onRefresh: () async => setState(() {}),
          child: ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final p = list[i];
              return ListTile(
                title: Text(p.name),
                subtitle: Text(p.description),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        ProjectDetailScreen(projectId: p.id, service: service),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildGqlFab() {
    return FloatingActionButton.extended(
      onPressed: () async {
        final p = await gqlService.fetchRandomProject();
        setState(() => _selectedGraphqlProject = p);
      },
      icon: const Icon(Icons.shuffle),
      label: const Text('Random Project'),
    );
  }
}

class ProjectDetailScreen extends StatefulWidget {
  final int projectId;
  final ProjectService service;

  const ProjectDetailScreen({
    required this.projectId,
    required this.service,
    super.key,
  });

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  late Future<Project?> future;

  @override
  void initState() {
    super.initState();
    future = widget.service.getById(widget.projectId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del proyecto')),
      body: FutureBuilder<Project?>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return const Center(child: CircularProgressIndicator());
          final p = snapshot.data;
          if (p == null)
            return const Center(child: Text('Proyecto no encontrado'));
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(p.description),
                const SizedBox(height: 12),
                const Text(
                  'Tareas',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                ...p.tasks.map(
                  (t) => ListTile(
                    title: Text(t.title),
                    trailing: Checkbox(
                      value: t.done,
                      onChanged: (_) async {
                        await widget.service.toggleTaskDone(p.id, t.id);
                        setState(() {});
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
