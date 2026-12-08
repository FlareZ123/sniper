import Std

namespace EqualSideSeparator47

/-- Coefficientwise marked-deck additivity, before summation over roots. -/
theorem disjoint_card_additivity (a b : Bool) (h : !(a && b))
    (base x y : Int) :
    (if a then x else if b then y else base) =
      (if a then x else base) + (if b then y else base) - base := by
  cases a <;> cases b <;> simp_all <;> omega

/-- In a split pair the second nonempty activity set rules out a serial mate. -/
theorem serial_excluded (a b : Nat) (hb : 0 < b) : a + b > a := by omega

/-- Minimal subtree sizes along successive attainable LCA depths. -/
inductive Doubles (s : Nat) : Nat -> Nat -> Prop
  | bottom (m : Nat) : 2*s+1 <= m -> Doubles s 0 m
  | step {k m n : Nat} : Doubles s k m -> 2*m+1 <= n -> Doubles s (k+1) n

theorem doubling_lower {s k m : Nat} (h : Doubles s k m) :
    (s+1) * 2^(k+1) <= m+1 := by
  induction h with
  | bottom m hm => simp; omega
  | @step k m n h hm ih =>
    rw [Nat.pow_succ, <- Nat.mul_assoc]
    omega

/-- The extra single vertex cannot occur at a duplicated binary root. -/
theorem binary_root_parity (s k m t : Nat) (hk : 0 < k)
    (hm : m = 1+2*t) : Not (m = (s+1)*2^k) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j+1 := ⟨k-1, by omega⟩
  rw [Nat.pow_succ, <- Nat.mul_assoc]
  omega

/-- A nonroot lowest branching site leaves its binary root and spare child out. -/
theorem nonroot_slack (m n : Nat) (h : m+2 <= n) : Not (n = m+1) := by omega

/-- On a three-edge separator, all cycle vertices require degree three;
    each non-entry internal arm vertex contributes an attachment and the two
    endpoints each contribute a rooted attachment of at least three vertices. -/
theorem length_three_site (h c a b : Nat) (hh : 1 <= h)
    (hc : 2*h+1 <= c) (ha : 2*h-2 <= a) (hb : 6 <= b) :
    4*h+5 <= c+a+b := by omega

theorem length_three_site_min (h c a b : Nat) (hh : 1 <= h)
    (hc : 2*h+1 <= c) (ha : 2*h-2 <= a) (hb : 6 <= b) :
    9 <= c+a+b := by
  have := length_three_site h c a b hh hc ha hb
  omega

/-- Convert the side-size lower bound into the whole graph's order. -/
theorem graph_order_bound (s f m d n : Nat) (h : (s+1)*2^f <= m+1)
    (_hd : 1 <= d) (hn : n+1 = 2*m+d) :
    2*((s+1)*2^f)+d <= n+3 := by omega

theorem length_three_order (f m n : Nat) (hm : 10*2^f <= m+1)
    (hn : n+1 = 2*m+3) : 20*2^f <= n := by omega

theorem length_long_order (f m d n : Nat) (hm : 4*2^f <= m+1)
    (_hd : 4 <= d) (hn : n+1 = 2*m+d) : 8*2^f+d <= n+3 := by omega

#print axioms disjoint_card_additivity
#print axioms serial_excluded
#print axioms doubling_lower
#print axioms binary_root_parity
#print axioms nonroot_slack
#print axioms length_three_site
#print axioms length_three_site_min
#print axioms graph_order_bound
#print axioms length_three_order
#print axioms length_long_order

end EqualSideSeparator47
