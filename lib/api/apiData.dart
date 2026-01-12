class Apidata {
  String? test;

  Apidata(
  {this.test,
 });

  Apidata.fromJson(Map<String, dynamic> json) {
  test = json['test'];
  }

  Map<String, dynamic> toJson() {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  if (this.test != null) {
  data['test'] = this.test;
  }

  return data;
  }
  }