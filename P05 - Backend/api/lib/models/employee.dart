class Employee {
  final int id;
  final String name;
  final String job;
  final int deptId;

  const Employee({
    required this.id,
    required this.name,
    required this.job,
    required this.deptId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'job': job,
      'dept_id': deptId,
    };
  }

   factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: (map['id'] as num).toInt(),
      name: map['name'] as String,
      job: map['job'] as String,
      deptId: (map['dept_id'] as num).toInt(),
    );
  }
}