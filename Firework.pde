
class Firework {

  // Attributes
  String name;
  String date;
  String place;
  String group;
  int contactScale;

  // Constructor
  Firework(TableRow row) {

    name = row.getString("Name");
    date = row.getString("Date");
    place = row.getString("Place");
    group = row.getString("Group");
    contactScale = row.getInt("ContactScale");

  }

}
