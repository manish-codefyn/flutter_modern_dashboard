import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/services/export_service.dart';

class ModernTable extends StatelessWidget {
  const ModernTable({super.key});

  List<List<dynamic>> _prepareData() {
    final headers = ['Transaction ID', 'Customer', 'Items', 'Total', 'Status'];
    final data = List.generate(
      6,
      (index) => [
        '#TRX-00${index + 1}',
        ['Alice Smith', 'Bob Johnson', 'Charlie Brown', 'Diana Ross', 'Edward Norton', 'Fiona Apple'][index],
        '${index + 2} Items',
        '\$${((index + 1) * 34.20).toStringAsFixed(2)}',
        (index % 3 == 0) ? 'Completed' : (index % 3 == 1) ? 'Pending' : 'Shipping',
      ],
    );
    return [headers, ...data];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Flexible(
                  child: Text(
                    'Recent Transactions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Export Buttons
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ExportButton(
                      icon: FontAwesomeIcons.fileExcel, 
                      color: Colors.green, 
                      tooltip: 'Export Excel',
                      onPressed: () => ExportService.exportToExcel(_prepareData(), 'Transactions'),
                    ),
                    const SizedBox(width: 8),
                    _ExportButton(
                      icon: FontAwesomeIcons.filePdf, 
                      color: Colors.red, 
                      tooltip: 'Export PDF',
                      onPressed: () => ExportService.exportToPDF(_prepareData(), 'Transactions'),
                    ),
                    const SizedBox(width: 8),
                    _ExportButton(
                      icon: FontAwesomeIcons.fileCsv, 
                      color: Colors.blue, 
                      tooltip: 'Export CSV',
                      onPressed: () => ExportService.exportToCSV(_prepareData(), 'Transactions'),
                    ),
                    const SizedBox(width: 16),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.filter_list, size: 18),
                      label: const Text('Filter'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width - 100),
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(
                  theme.primaryColor.withOpacity(0.05),
                ),
                columnSpacing: 24,
                columns: const [
                  DataColumn(label: Text('Transaction ID')),
                  DataColumn(label: Text('Customer')),
                  DataColumn(label: Text('Items')),
                  DataColumn(label: Text('Total')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: List.generate(
                  6,
                  (index) => DataRow(
                    cells: [
                      DataCell(Text('#TRX-00${index + 1}')),
                      DataCell(
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.primaryColor.withOpacity(0.1),
                              child: Text(
                                ['A', 'B', 'C', 'D', 'E', 'F'][index],
                                style: TextStyle(fontSize: 10, color: theme.primaryColor, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(const ['Alice Smith', 'Bob Johnson', 'Charlie Brown', 'Diana Ross', 'Edward Norton', 'Fiona Apple'][index]),
                          ],
                        ),
                      ),
                      DataCell(Text('${index + 2} Items')),
                      DataCell(Text('\$${((index + 1) * 34.20).toStringAsFixed(2)}')),
                      DataCell(
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: (index % 3 == 0) ? Colors.green.withOpacity(0.1) : (index % 3 == 1) ? Colors.orange.withOpacity(0.1) : Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            (index % 3 == 0) ? 'Completed' : (index % 3 == 1) ? 'Pending' : 'Shipping',
                            style: TextStyle(
                              fontSize: 12,
                              color: (index % 3 == 0) ? Colors.green : (index % 3 == 1) ? Colors.orange : Colors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, size: 18, color: Colors.blue),
                              onPressed: () {},
                              tooltip: 'Edit',
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                              onPressed: () {},
                              tooltip: 'Delete',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ExportButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onPressed;

  const _ExportButton({
    required this.icon, 
    required this.color, 
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 14, color: color),
        ),
      ),
    );
  }
}
