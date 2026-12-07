class Employee {
  final int id;
  final String name;
  final int deptId;

  const Employee({
    required this.id,
    required this.name,
    required this.deptId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'deptId': deptId,
    };
  }
}