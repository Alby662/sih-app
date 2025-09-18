import 'package:flutter/material.dart';

enum IssueStatus {
  submitted,
  verified,
  assigned,
  inProgress,
  resolved,
  rejected,
}

enum IssueType {
  roadPothole,
  waterPipeBroken,
  garbageOverflow,
  streetLightBroken,
  drainageBlocked,
  parkMaintenance,
  other,
}

class IssueComment {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String content;
  final DateTime timestamp;
  final List<String> attachments;
  final int upvotes;
  final int downvotes;
  final bool isOfficial;

  IssueComment({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.content,
    required this.timestamp,
    this.attachments = const [],
    this.upvotes = 0,
    this.downvotes = 0,
    this.isOfficial = false,
  });
}

class ProofOfWork {
  final String id;
  final String workerId;
  final String workerName;
  final List<String> beforeImages;
  final List<String> afterImages;
  final String description;
  final DateTime startTime;
  final DateTime? completionTime;
  final List<String> progressImages;
  final bool isVerified;
  final int citizenVerifications;

  ProofOfWork({
    required this.id,
    required this.workerId,
    required this.workerName,
    required this.beforeImages,
    this.afterImages = const [],
    required this.description,
    required this.startTime,
    this.completionTime,
    this.progressImages = const [],
    this.isVerified = false,
    this.citizenVerifications = 0,
  });
}

class Issue {
  final String id;
  final String title;
  final String description;
  final IssueType type;
  final IssueStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final double latitude;
  final double longitude;
  final String address;
  final List<String> images;
  final List<String> videos;
  final List<String> audioFiles;
  final String reporterId;
  final String reporterName;
  final bool isAnonymous;
  final int upvotes;
  final int downvotes;
  final List<IssueComment> comments;
  final String? assignedWorkerId;
  final String? assignedWorkerName;
  final ProofOfWork? proofOfWork;
  final int priority;
  final List<String> tags;

  Issue({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    required this.latitude,
    required this.longitude,
    required this.address,
    this.images = const [],
    this.videos = const [],
    this.audioFiles = const [],
    required this.reporterId,
    required this.reporterName,
    this.isAnonymous = false,
    this.upvotes = 0,
    this.downvotes = 0,
    this.comments = const [],
    this.assignedWorkerId,
    this.assignedWorkerName,
    this.proofOfWork,
    this.priority = 1,
    this.tags = const [],
  });

  Color get statusColor {
    switch (status) {
      case IssueStatus.submitted:
        return Colors.orange;
      case IssueStatus.verified:
        return Colors.blue;
      case IssueStatus.assigned:
        return Colors.purple;
      case IssueStatus.inProgress:
        return Colors.amber;
      case IssueStatus.resolved:
        return Colors.green;
      case IssueStatus.rejected:
        return Colors.red;
    }
  }

  IconData get typeIcon {
    switch (type) {
      case IssueType.roadPothole:
        return Icons.construction;
      case IssueType.waterPipeBroken:
        return Icons.water_drop;
      case IssueType.garbageOverflow:
        return Icons.delete;
      case IssueType.streetLightBroken:
        return Icons.lightbulb;
      case IssueType.drainageBlocked:
        return Icons.water;
      case IssueType.parkMaintenance:
        return Icons.park;
      case IssueType.other:
        return Icons.report_problem;
    }
  }

  String get statusText {
    switch (status) {
      case IssueStatus.submitted:
        return 'Submitted';
      case IssueStatus.verified:
        return 'Verified';
      case IssueStatus.assigned:
        return 'Assigned';
      case IssueStatus.inProgress:
        return 'In Progress';
      case IssueStatus.resolved:
        return 'Resolved';
      case IssueStatus.rejected:
        return 'Rejected';
    }
  }
}
