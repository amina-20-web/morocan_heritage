import "package:cloud_firestore/cloud_firestore.dart";

import "../models/artist_model.dart";
import "../models/artwork_model.dart";
import "../models/event_model.dart";
import "../models/region_model.dart";

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<RegionModel>> regions() => _db
      .collection("Regions")
      .snapshots()
      .map((s) => s.docs.map((d) => RegionModel.fromMap(d.data())).toList());

  Stream<List<ArtistModel>> artists() => _db
      .collection("Artists")
      .snapshots()
      .map((s) => s.docs.map((d) => ArtistModel.fromMap(d.data())).toList());

  Stream<List<ArtworkModel>> artworks() => _db
      .collection("Artworks")
      .snapshots()
      .map((s) => s.docs.map((d) => ArtworkModel.fromMap(d.data())).toList());

  Stream<List<EventModel>> events() => _db
      .collection("Events")
      .snapshots()
      .map((s) => s.docs.map((d) => EventModel.fromMap(d.data())).toList());
}
