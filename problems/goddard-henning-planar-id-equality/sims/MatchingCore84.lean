import Std

namespace MatchingCore84

/-! Finite discrete lemmas for the arbitrary-weight matched-core theorem.
    No planarity, Euler inequality, or graph embedding theorem is asserted here. -/

abbrev Color := Fin 4
abbrev Mask := Fin 16

def mem (m : Mask) (c : Color) : Bool := m.val.testBit c.val

def maskSize (m : Mask) : Nat :=
  (mem m 0).toNat + (mem m 1).toNat + (mem m 2).toNat + (mem m 3).toNat

def disjoint (m n : Mask) : Prop :=
  ∀ c : Color, mem m c = true → mem n c = false

instance (m n : Mask) : Decidable (disjoint m n) := inferInstanceAs (Decidable (∀ c : Color, mem m c = true → mem n c = false))

theorem exact_two_avoid (a b : Color) (m : Mask)
    (hab : a ≠ b) (hs : maskSize m = 2)
    (ha : mem m a = false) (hb : mem m b = false) :
    ∀ c : Color, c ≠ a → c ≠ b → mem m c = true := by
  have h : ∀ a b : Color, ∀ m : Mask, a ≠ b → maskSize m = 2 →
      mem m a = false → mem m b = false →
      ∀ c : Color, c ≠ a → c ≠ b → mem m c = true := by decide
  exact h a b m hab hs ha hb

theorem exact_two_complement (a b : Color) (m n : Mask)
    (hab : a ≠ b) (hm : maskSize m = 2) (hn : maskSize n = 2)
    (ha : mem m a = false) (hb : mem m b = false)
    (hd : disjoint m n) :
    ∀ c : Color, mem n c = (c == a || c == b) := by
  have h : ∀ a b : Color, ∀ m n : Mask,
      a ≠ b → maskSize m = 2 → maskSize n = 2 →
      mem m a = false → mem m b = false → disjoint m n →
      ∀ c : Color, mem n c = (c == a || c == b) := by decide
  exact h a b m n hab hm hn ha hb hd

/-- The selected endpoint receives 0 on side A and 2 on side B;
    switch exchanges colors 0 and 2. Each pair's other endpoint keeps 1 or 3. -/
def pairMask (side switched : Bool) : Mask :=
  match side, switched with
  | false, false => 3
  | false, true => 6
  | true, false => 12
  | true, true => 9

theorem switch_on_cross_edge (s t x y : Bool)
    (hst : s ≠ t) (hd : disjoint (pairMask s x) (pairMask t y)) : x = y := by
  have h : ∀ s t x y : Bool, s ≠ t →
      disjoint (pairMask s x) (pairMask t y) → x = y := by decide
  exact h s t x y hst hd

inductive Walk {V : Type} (E : V → V → Prop) : V → V → Prop
  | refl (v : V) : Walk E v v
  | step {u v w : V} : E u v → Walk E v w → Walk E u w

theorem switch_constant_on_walk {V : Type} (E : V → V → Prop)
    (side sw : V → Bool)
    (hside : ∀ u v, E u v → side u ≠ side v)
    (hdisj : ∀ u v, E u v → disjoint (pairMask (side u) (sw u)) (pairMask (side v) (sw v)))
    {u v : V} (h : Walk E u v) : sw u = sw v := by
  induction h with
  | refl => rfl
  | @step u v w hev _ ih =>
    exact (switch_on_cross_edge _ _ _ _ (hside u v hev) (hdisj u v hev)).trans ih

theorem full_memberships_of_total (l : List Nat)
    (hcap : ∀ x ∈ l, x ≤ 2) (htotal : 2*l.length ≤ l.sum) :
    ∀ x ∈ l, x = 2 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := hcap a (by simp)
    have hrest : ∀ x ∈ l, x ≤ 2 := fun x hx => hcap x (by simp [hx])
    have hsum : l.sum ≤ 2*l.length := by
      clear hcap htotal ha ih
      induction l with
      | nil => simp
      | cons b l ih' =>
        have hb := hrest b (by simp)
        have htail : ∀ x ∈ l, x ≤ 2 := fun x hx => hrest x (by simp [hx])
        have hh := ih' htail
        simp only [List.sum_cons, List.length_cons]
        omega
    simp only [List.sum_cons, List.length_cons] at htotal
    have hae : a = 2 := by omega
    have hte : 2*l.length ≤ l.sum := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hae
    · exact ih hrest hte x hx

/-- With all transversal edge counts equal, the mixed Boolean difference
    of the four counts isolates a single block. -/
theorem isolate_block (base r0 r1 c0 c1 e00 e01 e10 e11 : Int)
    (h01 : base+r0+c0+e00 = base+r0+c1+e01)
    (h10 : base+r0+c0+e00 = base+r1+c0+e10)
    (h11 : base+r0+c0+e00 = base+r1+c1+e11) :
    e00 + e11 = e01 + e10 := by omega

/-- A binary 2x2 block with zero mixed difference is constant on rows or columns.
    The two nonconstant possibilities are precisely two-entry stars. -/
theorem block_is_rows_or_columns (a b c d : Bool)
    (h : a.toNat + d.toNat = b.toNat + c.toNat) :
    (a = b ∧ c = d) ∨ (a = c ∧ b = d) := by
  have hh : ∀ a b c d : Bool, a.toNat+d.toNat=b.toNat+c.toNat →
      (a=b ∧ c=d) ∨ (a=c ∧ b=d) := by decide
  exact hh a b c d h

/-- For a matched pair, both selected costs 2, one costs 1, neither costs 2+u. -/
def pairCost (u : Nat) (a b : Bool) : Nat :=
  if a && b then 2 else if a || b then 1 else 2+u

def hitMass (u : Nat) (a b : Bool) : Nat := if a || b then u else 0

def split (a b : Bool) : Nat := if a == b then 0 else 1

theorem pair_cost_identity (u : Nat) (a b : Bool) :
    pairCost u a b + hitMass u a b + split a b = 2+u := by
  cases a <;> cases b <;> simp [pairCost, hitMass, split] <;> omega

structure PairState where
  excess : Nat
  first : Bool
  second : Bool

def costs (l : List PairState) : Nat := (l.map fun p => pairCost p.excess p.first p.second).sum

def hits (l : List PairState) : Nat := (l.map fun p => hitMass p.excess p.first p.second).sum

def splits (l : List PairState) : Nat := (l.map fun p => split p.first p.second).sum

def excesses (l : List PairState) : Nat := (l.map PairState.excess).sum

theorem all_pair_cost_identity (l : List PairState) :
    costs l + hits l + splits l = 2*l.length + excesses l := by
  induction l with
  | nil => simp [costs, hits, splits, excesses]
  | cons p l ih =>
    have hp := pair_cost_identity p.excess p.first p.second
    simp only [costs, hits, splits, excesses, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem pair_cost_half_iff (l : List PairState) (U : Nat)
    (h : excesses l = 2*U) :
    2*l.length+U ≤ costs l ↔ hits l + splits l ≤ U := by
  have hh := all_pair_cost_identity l
  omega

/-- Each tree edge is oriented A to B, with nonnegative integral mass. -/
structure Edge where
  a : Nat
  b : Nat
  mass : Nat

def edgeMass (es : List Edge) : Nat := (es.map Edge.mass).sum

def hitCountMass (S : Nat → Bool) (e : Edge) : Nat :=
  (if S e.a then e.mass else 0) + (if S e.b then e.mass else 0)

def selectedMass (es : List Edge) (S : Nat → Bool) : Nat :=
  (es.map (hitCountMass S)).sum

theorem independent_edge_mass_le (es : List Edge) (S : Nat → Bool)
    (hind : ∀ e ∈ es, ¬ (S e.a = true ∧ S e.b = true)) :
    selectedMass es S ≤ edgeMass es := by
  induction es with
  | nil => simp [selectedMass, edgeMass]
  | cons e es ih =>
    have he := hind e (by simp)
    have ht := ih (fun f hf => hind f (by simp [hf]))
    have hh : hitCountMass S e ≤ e.mass := by
      cases ha : S e.a <;> cases hb : S e.b <;> simp_all [hitCountMass]
    simp only [selectedMass, edgeMass, List.map_cons, List.sum_cons] at *
    omega

def signedHit (S : Nat → Bool) (e : Edge) : Int :=
  (if S e.a then (e.mass : Int) else 0) - (if S e.b then (e.mass : Int) else 0)

def signedMass (es : List Edge) (S : Nat → Bool) : Int := (es.map (signedHit S)).sum

theorem signed_internal_zero (es : List Edge) (S : Nat → Bool)
    (h : ∀ e ∈ es, S e.a = S e.b) : signedMass es S = 0 := by
  induction es with
  | nil => simp [signedMass]
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun f hf => h f (by simp [hf]))
    have hh : signedHit S e = 0 := by simp [signedHit, he]
    simp [signedMass] at ht ⊢
    simp [hh, ht]

theorem unique_crossing_mass (e : Edge) (rest : List Edge) (S : Nat → Bool)
    (ha : S e.a = true) (hb : S e.b = false)
    (hrest : ∀ f ∈ rest, S f.a = S f.b) :
    signedMass (e::rest) S = (e.mass : Int) := by
  have h := signed_internal_zero rest S hrest
  simp [signedMass, signedHit, ha, hb] at h ⊢
  omega

/-- Cut deficit from the independent set consisting of B in the a-side
    and A in the b-side; the crossing edge has neither endpoint selected. -/
theorem cut_deficit_nonneg (aT bT aC bC : Nat)
    (balance : aT+aC = bT+bC) (independent_bound : bT+aC ≤ aT+aC) :
    0 ≤ (aT : Int) - (bT : Int) ∧ (aT : Int)-(bT : Int) = (bC : Int)-(aC : Int) := by
  omega

/-- Summing the imbalance on branches at an A vertex recovers its excess. -/
theorem branch_recovery (U u restA restB : Int)
    (hA : u + restA = U) (hB : restB = U) : restB - restA = u := by omega

#print axioms exact_two_avoid
#print axioms exact_two_complement
#print axioms switch_on_cross_edge
#print axioms switch_constant_on_walk
#print axioms full_memberships_of_total
#print axioms isolate_block
#print axioms block_is_rows_or_columns
#print axioms pair_cost_identity
#print axioms all_pair_cost_identity
#print axioms pair_cost_half_iff
#print axioms independent_edge_mass_le
#print axioms signed_internal_zero
#print axioms unique_crossing_mass
#print axioms cut_deficit_nonneg
#print axioms branch_recovery

end MatchingCore84
