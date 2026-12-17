/-- Cost of assigning a vertex with upper core-degree bound h to degree slot d.
    Natural subtraction is truncated at zero, exactly max (0, d-h). -/
def slotCost (d h : Nat) : Nat := d - h

/-- The slot-cost matrix is Monge: assigning the smaller upper bound to the
    earlier degree slot is never more expensive than crossing the assignment. -/
theorem slotCost_monge (d d' h h' : Nat) (hd : d ≤ d') (hh : h ≤ h') :
    slotCost d h + slotCost d' h' ≤ slotCost d h' + slotCost d' h := by
  simp [slotCost]
  omega

/-- Moving a job to an earlier available slot cannot increase its leaf cost. -/
theorem slotCost_antitone_degree (d d' h : Nat) (hd : d ≤ d') :
    slotCost d h ≤ slotCost d' h := by
  simp [slotCost]
  omega

/-- Increasing the available core-degree upper bound cannot increase the
    number of leaves needed at a fixed target degree. -/
theorem slotCost_antitone_bound (d h h' : Nat) (hh : h ≤ h') :
    slotCost d h' ≤ slotCost d h := by
  simp [slotCost]
  omega
