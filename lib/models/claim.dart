enum ClaimStatus {
  draft,
  submitted,
  approved,
  rejected,
  partiallySettled,
}

class Claim {
  String patientName;
  double totalBill;
  double advancePaid;
  double settlementAmount;
  ClaimStatus status;

  Claim({
    required this.patientName,
    required this.totalBill,
    required this.advancePaid,
    required this.settlementAmount,
    this.status = ClaimStatus.draft,
  });

  // automatic total calculation
  double get pendingAmount {
    return totalBill - advancePaid - settlementAmount;
  }

  // status logic (PDF based)
  void updateStatus() {
    if (pendingAmount <= 0) {
      status = ClaimStatus.approved;
    } else if (settlementAmount > 0) {
      status = ClaimStatus.partiallySettled;
    } else {
      status = ClaimStatus.draft;
    }
  }
}
