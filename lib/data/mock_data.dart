import '../models/issue_model.dart';

class MockData {
  static List<Issue> getMockIssues() {
    return [
      Issue(
        id: '1',
        title: 'Large Pothole on Main Street',
        description:
            'There is a dangerous pothole near the traffic signal that needs immediate attention. Multiple vehicles have damaged their tires.',
        type: IssueType.roadPothole,
        status: IssueStatus.resolved,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
        latitude: 12.9716,
        longitude: 77.5946,
        address: 'Main Street, Bangalore, Karnataka',
        images: [
          'https://via.placeholder.com/400x300/FF6B6B/FFFFFF?text=Pothole+Before',
          'https://via.placeholder.com/400x300/4ECDC4/FFFFFF?text=Traffic+Issue',
        ],
        reporterId: 'user123',
        reporterName: 'Arjun Kumar',
        upvotes: 45,
        downvotes: 2,
        assignedWorkerId: 'worker001',
        assignedWorkerName: 'Municipal Worker Team A',
        priority: 3,
        tags: ['urgent', 'traffic-safety', 'main-road'],
        comments: [
          IssueComment(
            id: 'c1',
            userId: 'user456',
            userName: 'Priya Singh',
            userAvatar:
                'https://via.placeholder.com/40x40/9C88FF/FFFFFF?text=PS',
            content:
                'I agree! My car was damaged by this pothole yesterday. This needs immediate fixing.',
            timestamp: DateTime.now().subtract(const Duration(days: 4)),
            upvotes: 12,
            attachments: [
              'https://via.placeholder.com/300x200/FF6B6B/FFFFFF?text=Car+Damage',
            ],
          ),
          IssueComment(
            id: 'c2',
            userId: 'worker001',
            userName: 'Municipal Worker Team A',
            userAvatar:
                'https://via.placeholder.com/40x40/4ECDC4/FFFFFF?text=MW',
            content:
                'Issue has been assigned to our team. We will start work tomorrow morning at 8 AM.',
            timestamp: DateTime.now().subtract(const Duration(days: 3)),
            isOfficial: true,
            upvotes: 8,
          ),
          IssueComment(
            id: 'c3',
            userId: 'user789',
            userName: 'Raj Patel',
            userAvatar:
                'https://via.placeholder.com/40x40/FFE66D/FFFFFF?text=RP',
            content:
                'Great to see quick action! When will the work be completed?',
            timestamp: DateTime.now().subtract(const Duration(days: 2)),
            upvotes: 5,
          ),
          IssueComment(
            id: 'c4',
            userId: 'worker001',
            userName: 'Municipal Worker Team A',
            userAvatar:
                'https://via.placeholder.com/40x40/4ECDC4/FFFFFF?text=MW',
            content:
                'Work completed successfully. Please verify the resolution.',
            timestamp: DateTime.now().subtract(const Duration(hours: 3)),
            isOfficial: true,
            upvotes: 15,
          ),
        ],
        proofOfWork: ProofOfWork(
          id: 'pow1',
          workerId: 'worker001',
          workerName: 'Municipal Worker Team A',
          beforeImages: [
            'https://via.placeholder.com/400x300/FF6B6B/FFFFFF?text=Before+Work',
            'https://via.placeholder.com/400x300/FF9F43/FFFFFF?text=Damage+Detail',
          ],
          afterImages: [
            'https://via.placeholder.com/400x300/4ECDC4/FFFFFF?text=After+Repair',
            'https://via.placeholder.com/400x300/58E288/FFFFFF?text=Final+Result',
          ],
          description:
              'Pothole filled with asphalt mix and road marking restored. Traffic flow normalized.',
          startTime: DateTime.now().subtract(const Duration(days: 1)),
          completionTime: DateTime.now().subtract(const Duration(hours: 4)),
          progressImages: [
            'https://via.placeholder.com/400x300/A55EEA/FFFFFF?text=Work+in+Progress',
            'https://via.placeholder.com/400x300/26D0CE/FFFFFF?text=Material+Filling',
          ],
          isVerified: true,
          citizenVerifications: 12,
        ),
      ),
      Issue(
        id: '2',
        title: 'Broken Water Pipe Flooding Street',
        description:
            'Water pipe burst causing flooding on the residential street. Water supply affected in nearby houses.',
        type: IssueType.waterPipeBroken,
        status: IssueStatus.inProgress,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
        latitude: 12.9352,
        longitude: 77.6245,
        address: 'Residential Area, HSR Layout, Bangalore',
        images: [
          'https://via.placeholder.com/400x300/3742FA/FFFFFF?text=Water+Flooding',
          'https://via.placeholder.com/400x300/2F80ED/FFFFFF?text=Broken+Pipe',
        ],
        reporterId: 'user234',
        reporterName: 'Sneha Reddy',
        upvotes: 28,
        downvotes: 1,
        assignedWorkerId: 'worker002',
        assignedWorkerName: 'Water Department Team B',
        priority: 5,
        tags: ['emergency', 'water-supply', 'flooding'],
        comments: [
          IssueComment(
            id: 'c5',
            userId: 'user567',
            userName: 'Vikram Joshi',
            userAvatar:
                'https://via.placeholder.com/40x40/FF6B6B/FFFFFF?text=VJ',
            content:
                'This is affecting our entire building. Please fix this urgently!',
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
            upvotes: 8,
          ),
          IssueComment(
            id: 'c6',
            userId: 'worker002',
            userName: 'Water Department Team B',
            userAvatar:
                'https://via.placeholder.com/40x40/4ECDC4/FFFFFF?text=WD',
            content:
                'Emergency team dispatched. Work in progress. Expected completion in 4 hours.',
            timestamp: DateTime.now().subtract(const Duration(hours: 2)),
            isOfficial: true,
            upvotes: 12,
          ),
        ],
        proofOfWork: ProofOfWork(
          id: 'pow2',
          workerId: 'worker002',
          workerName: 'Water Department Team B',
          beforeImages: [
            'https://via.placeholder.com/400x300/3742FA/FFFFFF?text=Flooding+Scene',
          ],
          description:
              'Emergency pipe repair in progress. Water supply temporarily cut off for safety.',
          startTime: DateTime.now().subtract(const Duration(hours: 3)),
          progressImages: [
            'https://via.placeholder.com/400x300/A55EEA/FFFFFF?text=Excavation',
            'https://via.placeholder.com/400x300/26D0CE/FFFFFF?text=Pipe+Repair',
          ],
          citizenVerifications: 3,
        ),
      ),
      Issue(
        id: '3',
        title: 'Overflowing Garbage Bin',
        description:
            'Community garbage bin overflowing for the past week. Stray animals spreading waste around.',
        type: IssueType.garbageOverflow,
        status: IssueStatus.assigned,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
        latitude: 12.9279,
        longitude: 77.6271,
        address: 'Community Park, Koramangala, Bangalore',
        images: [
          'https://via.placeholder.com/400x300/FF6B6B/FFFFFF?text=Overflowing+Bin',
          'https://via.placeholder.com/400x300/FFB74D/FFFFFF?text=Scattered+Waste',
        ],
        reporterId: 'user345',
        reporterName: 'Anonymous',
        isAnonymous: true,
        upvotes: 18,
        downvotes: 0,
        assignedWorkerId: 'worker003',
        assignedWorkerName: 'Sanitation Team C',
        priority: 2,
        tags: ['sanitation', 'community', 'health-hazard'],
        comments: [
          IssueComment(
            id: 'c7',
            userId: 'user678',
            userName: 'Deepika Sharma',
            userAvatar:
                'https://via.placeholder.com/40x40/9C88FF/FFFFFF?text=DS',
            content:
                'This is creating a health hazard. Kids play in this park daily.',
            timestamp: DateTime.now().subtract(const Duration(days: 6)),
            upvotes: 15,
          ),
          IssueComment(
            id: 'c8',
            userId: 'worker003',
            userName: 'Sanitation Team C',
            userAvatar:
                'https://via.placeholder.com/40x40/4ECDC4/FFFFFF?text=ST',
            content:
                'Cleaning scheduled for tomorrow. We will also increase frequency of collection.',
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
            isOfficial: true,
            upvotes: 8,
          ),
        ],
      ),
      Issue(
        id: '4',
        title: 'Street Light Not Working',
        description:
            'Street light has been non-functional for 2 weeks. Dark area causing safety concerns.',
        type: IssueType.streetLightBroken,
        status: IssueStatus.verified,
        createdAt: DateTime.now().subtract(const Duration(days: 14)),
        updatedAt: DateTime.now().subtract(const Duration(days: 3)),
        latitude: 12.9698,
        longitude: 77.7500,
        address: 'Park Street, Whitefield, Bangalore',
        images: [
          'https://via.placeholder.com/400x300/2C3E50/FFFFFF?text=Dark+Street',
        ],
        reporterId: 'user456',
        reporterName: 'Kiran Kumar',
        upvotes: 22,
        downvotes: 1,
        priority: 3,
        tags: ['safety', 'lighting', 'night-visibility'],
        comments: [
          IssueComment(
            id: 'c9',
            userId: 'user789',
            userName: 'Meera Nair',
            userAvatar:
                'https://via.placeholder.com/40x40/FFE66D/FFFFFF?text=MN',
            content:
                'Women feel unsafe walking here after dark. Please fix this soon.',
            timestamp: DateTime.now().subtract(const Duration(days: 12)),
            upvotes: 20,
          ),
        ],
      ),
      Issue(
        id: '5',
        title: 'Drainage Blocked After Rain',
        description:
            'Storm drain blocked causing water logging during monsoon. Area becomes impassable.',
        type: IssueType.drainageBlocked,
        status: IssueStatus.submitted,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        latitude: 12.9141,
        longitude: 77.6503,
        address: 'Commercial Street, MG Road, Bangalore',
        images: [
          'https://via.placeholder.com/400x300/3742FA/FFFFFF?text=Water+Logging',
          'https://via.placeholder.com/400x300/2980B9/FFFFFF?text=Blocked+Drain',
        ],
        reporterId: 'user567',
        reporterName: 'Amit Gupta',
        upvotes: 8,
        downvotes: 0,
        priority: 4,
        tags: ['monsoon', 'drainage', 'traffic-disruption'],
        comments: [
          IssueComment(
            id: 'c10',
            userId: 'user890',
            userName: 'Ravi Srinivas',
            userAvatar:
                'https://via.placeholder.com/40x40/FF6B6B/FFFFFF?text=RS',
            content:
                'This happens every monsoon. We need a permanent solution.',
            timestamp: DateTime.now().subtract(const Duration(hours: 4)),
            upvotes: 6,
          ),
        ],
      ),
    ];
  }

  static List<IssueComment> getThreadComments(String issueId) {
    final issue = getMockIssues().firstWhere((i) => i.id == issueId);
    return issue.comments;
  }

  static List<String> getMockUserAvatars() {
    return [
      'https://via.placeholder.com/40x40/FF6B6B/FFFFFF?text=A',
      'https://via.placeholder.com/40x40/4ECDC4/FFFFFF?text=B',
      'https://via.placeholder.com/40x40/9C88FF/FFFFFF?text=C',
      'https://via.placeholder.com/40x40/FFE66D/FFFFFF?text=D',
      'https://via.placeholder.com/40x40/FF9F43/FFFFFF?text=E',
    ];
  }
}
