class AppColors {
  static const primary = 0xFF6200EE;
  static const primaryVariant = 0xFF3700B3;
  static const secondary = 0xFF03DAC6;
  static const background = 0xFFFFFFFF;
  static const surface = 0xFFFFFFFF;
  static const error = 0xFFB00020;
  
  // Priority colors
  static const lowPriority = 0xFF4CAF50;      // Green
  static const mediumPriority = 0xFFFF9800;   // Orange
  static const highPriority = 0xFFF44336;     // Red
  
  // Status colors
  static const completed = 0xFF4CAF50;        // Green
  static const pending = 0xFFFFC107;          // Yellow
}

class AppStrings {
  // App title
  static const appTitle = 'Task Manager';
  
  // Authentication screens
  static const loginTitle = 'Welcome';
  static const loginSubtitle = 'Enter your phone number to get started';
  static const phoneHint = 'Phone Number';
  static const sendOtp = 'Send OTP';
  static const verifyTitle = 'Verify Phone';
  static const verifySubtitle = 'Enter the OTP sent to your phone';
  static const otpHint = 'OTP Code';
  static const verifyOtp = 'Verify OTP';
  
  // Task screens
  static const tasksTitle = 'My Tasks';
  static const addTaskTitle = 'Add New Task';
  static const editTaskTitle = 'Edit Task';
  
  // Task form
  static const taskTitleHint = 'Task Title';
  static const taskDescriptionHint = 'Task Description';
  static const taskPriority = 'Priority';
  static const taskDeadline = 'Deadline';
  static const taskCategory = 'Category';
  static const saveTask = 'Save Task';
  static const deleteTask = 'Delete Task';
  
  // Priority options
  static const low = 'Low';
  static const medium = 'Medium';
  static const high = 'High';
  
  // Filter options
  static const all = 'All';
  static const completedFilter = 'Completed';
  static const pendingFilter = 'Pending';
  
  // Sort options
  static const sortBy = 'Sort by:';
  static const sortCreationDate = 'Creation Date';
  static const sortDeadline = 'Deadline';
  static const sortPriority = 'Priority';
  
  // Search
  static const searchHint = 'Search tasks...';
  
  // Messages
  static const noTasks = 'No tasks found';
  static const noTasksSubtitle = 'Add a new task to get started';
  static const taskDeleted = 'Task deleted successfully';
  static const taskSaved = 'Task saved successfully';
  static const confirmDelete = 'Are you sure you want to delete this task?';
  
  // Buttons
  static const cancel = 'Cancel';
  static const ok = 'OK';
  static const yes = 'Yes';
  static const no = 'No';
  
  // Statistics
  static const totalTasks = 'Total Tasks';
  static const completedTasks = 'Completed';
  static const pendingTasks = 'Pending';
}

class AppRoutes {
  static const login = '/login';
  static const verifyOtp = '/verify-otp';
  static const taskList = '/tasks';
  static const addTask = '/add-task';
  static const editTask = '/edit-task';
}