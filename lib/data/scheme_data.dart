
import '../models/scheme_model.dart';

/// Static data format for Government Schemes.
/// To add a new scheme, create a new instance of [Scheme] and add it to the [schemes] list.
/// Each scheme must include:
/// - id: Unique identifier
/// - title: Scheme name
/// - department: Issuing authority
/// - description: Short summary for the list view
/// - subsidy: Benefit amount or percentage
/// - location: State name or 'All States'
/// - type: One of 'Subsidy', 'Loans', 'Training'
/// - tags: Categorization keywords (e.g., 'Agriculture', 'Solar')
/// - status: Current state (e.g., 'Active')
/// - appliedCount: Estimated number of applications
/// - iconAsset: Path to icon (placeholder icons are used)
/// - details: Full explanation for the details view
/// - eligibility: List of requirements for applicants
/// - documents: List of required paperwork
/// - deadline: Expiry date or 'Ongoing'
/// - processingTime: Estimated duration for approval
class StaticSchemeData {
  static final List<Scheme> schemes = [
    Scheme(
      id: '1',
      title: 'PM-KUSUM Solar Pump Scheme',
      department: 'Ministry of New & Renewable Energy',
      description: 'Central government scheme providing financial assistance for solar water pumps. Covers installation and maintenance for 5 years.',
      subsidy: 'Up to 60% Subsidy',
      location: 'All States',
      type: 'Subsidy',
      isRecommended: true,
      tags: ['Agriculture', 'Irrigation', 'Solar'],
      status: 'Active',
      appliedCount: '15K Applied',
      iconAsset: 'assets/icons/solar_pump.png', // Placeholder icon
      details: 'The Pradhan Mantri Kisan Urja Suraksha evam Utthaan Mahabhiyan (PM-KUSUM) aims to provide financial and water security to farmers. The scheme supports installation of off-grid solar pumps and grid-connected solar power plants.',
      eligibility: [
        'Must be a farmer with agricultural land',
        'Minimum 0.5 hectare land ownership',
        'Valid Aadhaar and bank account',
        'No previous subsidy for solar pump',
        'Age: 18 years or above'
      ],
      documents: [
        'Aadhaar Card',
        'Land Ownership Documents (Pattadar Passbook)',
        'Bank Account Details',
        'Passport Size Photographs',
        'Income Certificate',
        'Electricity Bill (if applicable)'
      ],
      deadline: 'March 31, 2026',
      processingTime: '45-60 days',
    ),
    Scheme(
      id: '2',
      title: 'Andhra Pradesh Solar Policy 2024',
      department: 'AP New & Renewable Energy Development Corporation',
      description: 'State-specific incentives for farmers adopting solar technology in AP. Additional financial support for small and marginal farmers.',
      subsidy: 'Additional 30% State Subsidy',
      location: 'Andhra Pradesh',
      type: 'Subsidy',
      isRecommended: false,
      tags: ['State-specific', 'Small Farmers'],
      status: 'Active',
      appliedCount: '8K Applied',
      iconAsset: 'assets/icons/ap_solar.png',
      details: 'This policy aims to make Andhra Pradesh a leader in renewable energy by providing additional subsidies on top of central government schemes for solar installations.',
      eligibility: [
        'Resident of Andhra Pradesh',
        'Registered farmer with AP Government',
        'Small or marginal farmer status',
      ],
      documents: [
        'Residence Proof',
        'Aadhaar Card',
        'Farmer Registration Card',
      ],
      deadline: 'December 31, 2024',
      processingTime: '30-45 days',
    ),
    Scheme(
      id: '3',
      title: 'NABARD Solar Financing',
      department: 'NABARD',
      description: 'Special low-interest loans for farmers to set up solar infrastructure. Collateral-free loans available for small amounts.',
      subsidy: 'Low Interest Loans (4% APR)',
      location: 'All States',
      type: 'Loans',
      isRecommended: false,
      tags: ['Finance', 'Low Interest'],
      status: 'Active',
      appliedCount: '12K Applied',
      iconAsset: 'assets/icons/bank.png',
      details: 'NABARD provides financial assistance to farmers for solar pumping systems and other renewable energy projects through rural banks.',
      eligibility: [
        'Individual farmer or SHGs',
        'Good credit history',
        'Technical feasibility report',
      ],
      documents: [
        'Bank Statement',
        'Project Report',
        'Identity Proof',
      ],
      deadline: 'Ongoing',
      processingTime: '15-20 days',
    ),
    Scheme(
      id: '4',
      title: 'Solar Training Program',
      department: 'Skill India / MNRE',
      description: 'Free technical training for rural youth on maintenance and installation of solar systems. Certification provided.',
      subsidy: 'Free Training & Certification',
      location: 'Karnataka',
      type: 'Training',
      isRecommended: false,
      tags: ['Education', 'Skill Development'],
      status: 'Active',
      appliedCount: '2K Applied',
      iconAsset: 'assets/icons/training.png',
      details: 'This program focuses on creating a skilled workforce in rural areas to manage and maintain the increasing solar infrastructure.',
      eligibility: [
        'Age 18-35 years',
        'Minimum 10th standard pass',
        'Resident of training district',
      ],
      documents: [
        'Education Certificates',
        'Aadhaar Card',
        'Age Proof',
      ],
      deadline: 'June 15, 2024',
      processingTime: 'Instant',
    ),
    // Additional schemes can be added here
  ];
}
