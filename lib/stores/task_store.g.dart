// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TaskStore on _TaskStore, Store {
  Computed<List<Task>>? _$filteredTasksComputed;

  @override
  List<Task> get filteredTasks => (_$filteredTasksComputed ??=
          Computed<List<Task>>(() => super.filteredTasks,
              name: '_TaskStore.filteredTasks'))
      .value;
  Computed<TaskStatistics>? _$taskStatisticsComputed;

  @override
  TaskStatistics get taskStatistics => (_$taskStatisticsComputed ??=
          Computed<TaskStatistics>(() => super.taskStatistics,
              name: '_TaskStore.taskStatistics'))
      .value;
  Computed<List<String>>? _$categoriesComputed;

  @override
  List<String> get categories =>
      (_$categoriesComputed ??= Computed<List<String>>(() => super.categories,
              name: '_TaskStore.categories'))
          .value;

  late final _$tasksAtom = Atom(name: '_TaskStore.tasks', context: context);

  @override
  ObservableList<Task> get tasks {
    _$tasksAtom.reportRead();
    return super.tasks;
  }

  @override
  set tasks(ObservableList<Task> value) {
    _$tasksAtom.reportWrite(value, super.tasks, () {
      super.tasks = value;
    });
  }

  late final _$searchQueryAtom =
      Atom(name: '_TaskStore.searchQuery', context: context);

  @override
  String get searchQuery {
    _$searchQueryAtom.reportRead();
    return super.searchQuery;
  }

  @override
  set searchQuery(String value) {
    _$searchQueryAtom.reportWrite(value, super.searchQuery, () {
      super.searchQuery = value;
    });
  }

  late final _$filterPriorityAtom =
      Atom(name: '_TaskStore.filterPriority', context: context);

  @override
  Priority? get filterPriority {
    _$filterPriorityAtom.reportRead();
    return super.filterPriority;
  }

  @override
  set filterPriority(Priority? value) {
    _$filterPriorityAtom.reportWrite(value, super.filterPriority, () {
      super.filterPriority = value;
    });
  }

  late final _$filterCompletedAtom =
      Atom(name: '_TaskStore.filterCompleted', context: context);

  @override
  bool? get filterCompleted {
    _$filterCompletedAtom.reportRead();
    return super.filterCompleted;
  }

  @override
  set filterCompleted(bool? value) {
    _$filterCompletedAtom.reportWrite(value, super.filterCompleted, () {
      super.filterCompleted = value;
    });
  }

  late final _$filterCategoryAtom =
      Atom(name: '_TaskStore.filterCategory', context: context);

  @override
  String? get filterCategory {
    _$filterCategoryAtom.reportRead();
    return super.filterCategory;
  }

  @override
  set filterCategory(String? value) {
    _$filterCategoryAtom.reportWrite(value, super.filterCategory, () {
      super.filterCategory = value;
    });
  }

  late final _$sortOptionAtom =
      Atom(name: '_TaskStore.sortOption', context: context);

  @override
  SortOption get sortOption {
    _$sortOptionAtom.reportRead();
    return super.sortOption;
  }

  @override
  set sortOption(SortOption value) {
    _$sortOptionAtom.reportWrite(value, super.sortOption, () {
      super.sortOption = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_TaskStore.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom =
      Atom(name: '_TaskStore.errorMessage', context: context);

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$loadTasksAsyncAction =
      AsyncAction('_TaskStore.loadTasks', context: context);

  @override
  Future<void> loadTasks(User user) {
    return _$loadTasksAsyncAction.run(() => super.loadTasks(user));
  }

  late final _$createTaskAsyncAction =
      AsyncAction('_TaskStore.createTask', context: context);

  @override
  Future<void> createTask(Task task, User user) {
    return _$createTaskAsyncAction.run(() => super.createTask(task, user));
  }

  late final _$updateTaskAsyncAction =
      AsyncAction('_TaskStore.updateTask', context: context);

  @override
  Future<void> updateTask(Task task) {
    return _$updateTaskAsyncAction.run(() => super.updateTask(task));
  }

  late final _$deleteTaskAsyncAction =
      AsyncAction('_TaskStore.deleteTask', context: context);

  @override
  Future<void> deleteTask(String taskId) {
    return _$deleteTaskAsyncAction.run(() => super.deleteTask(taskId));
  }

  late final _$toggleTaskCompletionAsyncAction =
      AsyncAction('_TaskStore.toggleTaskCompletion', context: context);

  @override
  Future<void> toggleTaskCompletion(Task task) {
    return _$toggleTaskCompletionAsyncAction
        .run(() => super.toggleTaskCompletion(task));
  }

  late final _$_TaskStoreActionController =
      ActionController(name: '_TaskStore', context: context);

  @override
  void updateSearchQuery(String query) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
        name: '_TaskStore.updateSearchQuery');
    try {
      return super.updateSearchQuery(query);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updatePriorityFilter(Priority? priority) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
        name: '_TaskStore.updatePriorityFilter');
    try {
      return super.updatePriorityFilter(priority);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateCompletionFilter(bool? completed) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
        name: '_TaskStore.updateCompletionFilter');
    try {
      return super.updateCompletionFilter(completed);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateCategoryFilter(String? category) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
        name: '_TaskStore.updateCategoryFilter');
    try {
      return super.updateCategoryFilter(category);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateSortOption(SortOption option) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
        name: '_TaskStore.updateSortOption');
    try {
      return super.updateSortOption(option);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
tasks: ${tasks},
searchQuery: ${searchQuery},
filterPriority: ${filterPriority},
filterCompleted: ${filterCompleted},
filterCategory: ${filterCategory},
sortOption: ${sortOption},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
filteredTasks: ${filteredTasks},
taskStatistics: ${taskStatistics},
categories: ${categories}
    ''';
  }
}
