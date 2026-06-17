class ReportModel {
  final String id;
  final String childName;
  final String reportTitle;
  final String reportDate;
  final String status;

  ReportModel({
    required this.id,
    required this.childName,
    required this.reportTitle,
    required this.reportDate,
    required this.status,
  });

  factory ReportModel.demo() {
    return ReportModel(
      id: '1',
      childName: 'أسامة أحمد',
      reportTitle: 'تقرير التقدم الشهري',
      reportDate: '2024-06-01',
      status: 'ممتاز',
    );
  }

  static List<ReportModel> demoList() {
    return [
      ReportModel(
        id: '1',
        childName: 'أسامة أحمد',
        reportTitle: 'تقرير التقدم الشهري',
        reportDate: '2024-06-01',
        status: 'ممتاز',
      ),
      ReportModel(
        id: '2',
        childName: 'فاطمة محمود',
        reportTitle: 'تقرير الحضور والالتزام',
        reportDate: '2024-05-28',
        status: 'جيد',
      ),
      ReportModel(
        id: '3',
        childName: 'محمد علي',
        reportTitle: 'تقرير المهارات الحركية',
        reportDate: '2024-05-20',
        status: 'يحتاج متابعة',
      ),
      ReportModel(
        id: '4',
        childName: 'نور السعودي',
        reportTitle: 'تقرير التطور الإدراكي',
        reportDate: '2024-05-15',
        status: 'ممتاز',
      ),
      ReportModel(
        id: '5',
        childName: 'سارة حسن',
        reportTitle: 'تقرير التواصل والتفاعل',
        reportDate: '2024-05-10',
        status: 'جيد',
      ),
      ReportModel(
        id: '6',
        childName: 'عمر خالد',
        reportTitle: 'تقرير الأنشطة اليومية',
        reportDate: '2024-05-05',
        status: 'ممتاز',
      ),
    ];
  }

  String getStatusColor() {
    switch (status) {
      case 'ممتاز':
        return '#10B981';
      case 'جيد':
        return '#F59E0B';
      case 'يحتاج متابعة':
        return '#EF4444';
      default:
        return '#6B8F8A';
    }
  }
}
