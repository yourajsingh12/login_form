import 'package:flutter/material.dart';

class AdmissionForm extends StatefulWidget {
  const AdmissionForm({Key? key}) : super(key: key);

  @override
  State<AdmissionForm> createState() => _AdmissionFormState();
}

class _AdmissionFormState extends State<AdmissionForm> {
  final TextEditingController dateController = TextEditingController();
  String? selectedClass;
  String? selectedSection;
  String? selectedRoute;
  String? selectedTransport;
  String? selectedCategory;
  String? selectedDocType;
  String? selectedGender;
  int _currentPage = 0;

  // Form controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController fatherNameController = TextEditingController();
  final TextEditingController motherNameController = TextEditingController();
  final TextEditingController fatherMobileController = TextEditingController();
  final TextEditingController motherMobileController = TextEditingController();
  final TextEditingController fatherOccupationController = TextEditingController();
  final TextEditingController motherOccupationController = TextEditingController();
  final TextEditingController previousSchoolController = TextEditingController();
  final TextEditingController boardController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController marksController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();
  final TextEditingController admissionFormNoController = TextEditingController();
  final TextEditingController docNumberController = TextEditingController();
  final TextEditingController admissionNumberController = TextEditingController();
  final TextEditingController rollNumberController = TextEditingController();
  final TextEditingController feeAmountController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController netFeeController = TextEditingController();

  final List<String> classes = [
    "Nursery", "LKG", "UKG", "Class 1", "Class 2", "Class 3",
    "Class 4", "Class 5", "Class 6", "Class 7", "Class 8",
    "Class 9", "Class 10"
    ];
  final List<String> sections = ["A", "B", "C", "D"];
  final List<String> routes = ["Route 1", "Route 2", "Route 3"];
  final List<String> transports = ["Bus", "Van", "Car"];
  final List<String> categories = ["General", "OBC", "SC/ST"];
  final List<String> genders = ["Male", "Female", "Other"];
  final List<String> documentTypes = ["TC", "Aadhar", "Birth Certificate", "Marksheet", "Photo", "Other"];

  List<Map<String, String>> documents = [];

  @override
  void dispose() {
    dateController.dispose();
    nameController.dispose();
    dobController.dispose();
    mobileController.dispose();
    addressController.dispose();
    pinCodeController.dispose();
    heightController.dispose();
    weightController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    fatherMobileController.dispose();
    motherMobileController.dispose();
    fatherOccupationController.dispose();
    motherOccupationController.dispose();
    previousSchoolController.dispose();
    boardController.dispose();
    yearController.dispose();
    marksController.dispose();
    remarkController.dispose();
    admissionFormNoController.dispose();
    docNumberController.dispose();
    admissionNumberController.dispose();
    rollNumberController.dispose();
    feeAmountController.dispose();
    discountController.dispose();
    netFeeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admission Form"),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               if (_currentPage == 0) _buildBasicDetails(),
              if (_currentPage == 1) _buildStudentDetails(),
              if (_currentPage == 2) _buildOfficialDetails(),
              if (_currentPage == 3) _buildDocuments(),
              if (_currentPage == 4) _buildFeeDetails(),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _currentPage--;
                        });
                      },
                      child: const Text('Previous'),
                    ),
                  if (_currentPage < 4)
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _currentPage++;
                        });
                      },
                      child: const Text('Next'),
                    ),
                  if (_currentPage == 4)
                    ElevatedButton(
                      onPressed: () {
                        // Submit form logic
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Admission Form Submitted')),
                        );
                      },
                      child: const Text('Submit'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Admission Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        TextField(
          controller: dateController,
          readOnly: true,
          decoration: InputDecoration(
            labelText: "Admission Date *",
            suffixIcon: IconButton(
              icon: const Icon(Icons.calendar_today),
              onPressed: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (pickedDate != null) {
                  setState(() {
                    dateController.text = "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                  });
                }
              },
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        const SizedBox(height: 15),
        buildDropdown("Class *", classes, selectedClass, (value) {
          setState(() => selectedClass = value);
        }),
        const SizedBox(height: 15),
        buildDropdown("Section *", sections, selectedSection, (value) {
          setState(() => selectedSection = value);
        }),
        const SizedBox(height: 15),
        buildDropdown("Transport Routes", routes, selectedRoute, (value) {
          setState(() => selectedRoute = value);
        }),
        const SizedBox(height: 15),
        buildDropdown("Transport", transports, selectedTransport, (value) {
          setState(() => selectedTransport = value);
        }),
        const SizedBox(height: 15),
        buildDropdown("Category *", categories, selectedCategory, (value) {
          setState(() => selectedCategory = value);
        }),
      ],
    );
  }

  Widget _buildStudentDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Student Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        buildTextField("Student Name *", "Enter student name", controller: nameController),
        buildDateField("Date of Birth *", dobController),
        buildDropdown("Gender *", genders, selectedGender, (value) {
          setState(() => selectedGender = value);
        }),
        buildTextField("Mobile *", "Enter student mobile", controller: mobileController),
        buildTextField("Address *", "Enter address", controller: addressController),
        buildTextField("Pin Code *", "Enter pin code", controller: pinCodeController),
        buildTextField("Height (cm) *", "Enter height", controller: heightController),
        buildTextField("Weight (kg) *", "Enter weight", controller: weightController),
        buildTextField("Father's Name *", "Enter father's name", controller: fatherNameController),
        buildTextField("Mother's Name *", "Enter mother's name", controller: motherNameController),
        buildTextField("Father's Mobile *", "Enter father's mobile", controller: fatherMobileController),
        buildTextField("Mother's Mobile", "Enter mother's mobile", controller: motherMobileController),
        buildTextField("Father's Occupation", "Enter father's occupation", controller: fatherOccupationController),
        buildTextField("Mother's Occupation", "Enter mother's occupation", controller: motherOccupationController),
      ],
    );
  }

  Widget _buildOfficialDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Official Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        buildTextField("Previous School", "Enter previous school", controller: previousSchoolController),
        buildTextField("Board", "Enter board name", controller: boardController),
        buildTextField("Year", "Enter year", controller: yearController),
        buildTextField("Marks", "Enter marks", controller: marksController),
        buildTextField("Remark", "Enter remark", controller: remarkController),
        buildTextField("Admission Form No", "Enter Admission Form No", controller: admissionFormNoController),
        buildTextField("Admission Number", "Enter Admission Number", controller: admissionNumberController),
        buildTextField("Roll Number", "Enter Roll Number", controller: rollNumberController),
      ],
    );
  }

  Widget _buildDocuments() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
            "Document Management",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
        ),
        const SizedBox(height: 20),

        // Document input fields - using Expanded instead of fixed widths
        Row(
          children: [
            Expanded(
              flex: 4,
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Type",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                items: documentTypes
                    .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedDocType = value;
                  });
                },
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              flex: 3,
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Number",
                  hintText: "Enter document number",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                controller: docNumberController,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),

        // Action buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add Document"),
              onPressed: () {
                if (selectedDocType != null && docNumberController.text.isNotEmpty) {
                  setState(() {
                    documents.add({
                      'type': selectedDocType!,
                      'number': docNumberController.text
                    });
                    docNumberController.clear();
                  });
                }
              },
            ),
            const SizedBox(width: 10),
            OutlinedButton.icon(
              icon: const Icon(Icons.delete),
              label: const Text("Clear All"),
              onPressed: () {
                setState(() {
                  documents.clear();
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Documents list
        if (documents.isNotEmpty) ...[
          const Text("Added Documents:", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: documents.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(documents[index]['type']!),
                  subtitle: Text(documents[index]['number']!),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        documents.removeAt(index);
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildFeeDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Fee Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        buildTextField("Fee Amount", "Enter fee amount", controller: feeAmountController),
        buildTextField("Discount", "Enter discount amount", controller: discountController),
        buildTextField("Net Fee", "Calculated net fee", controller: netFeeController),
        const SizedBox(height: 20),
        const Text("Payment Method:", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildPaymentMethodButton("Cash", Icons.money),
            _buildPaymentMethodButton("Card", Icons.credit_card),
            _buildPaymentMethodButton("UPI", Icons.phone_android),
            _buildPaymentMethodButton("Cheque", Icons.receipt),
            _buildPaymentMethodButton("Bank Transfer", Icons.account_balance),
          ],
        ),
      ],
    );
  }

  Widget buildDropdown(String label, List<String> items, String? selectedValue, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: selectedValue,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: onChanged,
    );
  }

  Widget buildTextField(String label, String hint, {TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  Widget buildDateField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (pickedDate != null) {
                setState(() {
                  controller.text = "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                });
              }
            },
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  Widget _buildPaymentMethodButton(String label, IconData icon) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      onPressed: () {
        // Implement payment method selection
      },
    );
  }
}