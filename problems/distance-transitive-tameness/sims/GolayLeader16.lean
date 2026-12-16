import Std

/-! Scalar obligations for the binary coset leader matching argument.
The graph, weight, and leader-set identifications are analytic. -/

theorem leader_overlap_at_most_one (d j w : Nat)
    (hd : 1 <= d) (h : w + 2*j = 2*d+1) (hmin : 2*d-1 <= w) : j <= 1 := by omega

theorem no_high_odd_weight_forces_overlap (d j w : Nat)
    (hd : 1 <= d) (h : w + 2*j = 2*d+1) (hmin : 2*d-1 <= w)
    (hmax : w ≠ 2*d+1) : j = 1 := by omega

theorem no_low_odd_weight_forces_disjoint (d j w : Nat)
    (hd : 1 <= d) (h : w + 2*j = 2*d+1) (hmin : 2*d-1 <= w)
    (hlow : w ≠ 2*d-1) : j = 0 := by omega

theorem mod_four_forces_triple_overlap (j w : Nat)
    (h : w + 2*j = 7) (hmin : 5 <= w)
    (hmod : w % 4 = 0 ∨ w % 4 = 1) : j = 1 := by omega

/- The two-bit prefix is 11 for weights 5 and 6, 00 for weight 7.
   The original punctured Golay weight is at least 7 and 0 or 3 mod 4. -/
theorem equal_prefix_weight_five_six_seven (w b : Nat)
    (hw : 5 <= w ∧ w <= 7) (hb : b = 0 ∨ b = 1)
    (hmin : 7 <= w+2*b)
    (hmod : (w+2*b)%4 = 0 ∨ (w+2*b)%4 = 3) :
    (w = 7 ∧ b = 0) ∨ (w < 7 ∧ b = 1) := by omega

/- For two disjoint leaders B1,B2 the signature of B1+B2 is 1.
   The signatures of B1+C+i and B2+C+i are exactly the overlap bits.
   Their XOR is the signature of B1+B2. -/
theorem signature_selects_one (j1 j2 : Nat) (b1 b2 : Bool)
    (h1 : j1 <= 1) (h2 : j2 <= 1)
    (hb1 : b1 = (j1 == 1)) (hb2 : b2 = (j2 == 1))
    (hx : b1 ≠ b2) : j1+j2 = 1 := by
  have a : j1 = 0 ∨ j1 = 1 := by omega
  have b : j2 = 0 ∨ j2 = 1 := by omega
  rcases a with h|h <;> rcases b with h'|h' <;> subst j1 <;> subst j2 <;> simp_all

theorem regular_leader_degree (d t : Nat) :
    d*t-t*t = t*(d-t) := by
  rw [Nat.mul_sub_left_distrib, Nat.mul_comm t d]

theorem regular_third_degree (t : Nat) (ht : t <= 3) :
    (3*t-t*t = 0) ∨ (3*t-t*t = 2) := by
  have h : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by omega
  rcases h with h|h|h|h <;> subst t <;> decide

theorem two_leader_degree (d j1 j2 : Nat) (h1 : j1 = 1) (h2 : j2 = 1) :
    2*d-(j1+j2) = 2*(d-1) := by omega

#print axioms leader_overlap_at_most_one
#print axioms no_high_odd_weight_forces_overlap
#print axioms no_low_odd_weight_forces_disjoint
#print axioms mod_four_forces_triple_overlap
#print axioms equal_prefix_weight_five_six_seven
#print axioms signature_selects_one
#print axioms regular_leader_degree
#print axioms regular_third_degree
#print axioms two_leader_degree
