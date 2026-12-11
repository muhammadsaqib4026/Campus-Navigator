
import '../models/campus_section.dart';
import '../models/campus_location.dart';

class SampleData {
  static final List<CampusSection> sections = [
    CampusSection(
      id: 'academic',
      name: 'Academic Block',
      description: 'Lecture rooms and classrooms',
    ),
    CampusSection(
      id: 'labs',
      name: 'Laboratories',
      description: 'Computer and engineering laboratories',
    ),
    CampusSection(
      id: 'facilities',
      name: 'Campus Facilities',
      description: 'Library, cafeteria and other facilities',
    ),
  ];

  static final List<CampusLocation> locations = [
    CampusLocation(
      id: 'loc1',
      name: 'Lecture Room 101',
      sectionId: 'academic',
      building: 'Academic Block',
      floor: 'Ground Floor',
      roomNumber: '101',
      description: 'First-year lecture room',
      latitude: 33.7850,
      longitude: 72.7130,
    ),
    CampusLocation(
      id: 'loc2',
      name: 'Lecture Room 102',
      sectionId: 'academic',
      building: 'Academic Block',
      floor: 'First Floor',
      roomNumber: '102',
      description: 'General lecture room',
      latitude: 33.7852,
      longitude: 72.7132,
    ),
    CampusLocation(
      id: 'loc3',
      name: 'Computer Lab',
      sectionId: 'labs',
      building: 'CS Block',
      floor: 'First Floor',
      roomNumber: '201',
      description: 'Computer science practical laboratory',
      latitude: 33.7855,
      longitude: 72.7135,
    ),
    CampusLocation(
      id: 'loc4',
      name: 'Software Engineering Lab',
      sectionId: 'labs',
      building: 'CS Block',
      floor: 'Second Floor',
      roomNumber: '301',
      description: 'Software engineering laboratory',
      latitude: 33.7857,
      longitude: 72.7137,
    ),
    CampusLocation(
      id: 'loc5',
      name: 'University Library',
      sectionId: 'facilities',
      building: 'Main Building',
      floor: 'Ground Floor',
      roomNumber: 'G01',
      description: 'Central campus library',
      latitude: 33.7860,
      longitude: 72.7140,
    ),
    CampusLocation(
      id: 'loc6',
      name: 'Cafeteria',
      sectionId: 'facilities',
      building: 'Student Center',
      floor: 'Ground Floor',
      roomNumber: 'C01',
      description: 'Campus food and refreshment area',
      latitude: 33.7862,
      longitude: 72.7142,
      ),
  ];
}
