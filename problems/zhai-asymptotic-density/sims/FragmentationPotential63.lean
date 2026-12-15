import Lean

def posPart (x : Rat) : Rat := if 0 < x then x else 0
def V (L x : Rat) : Rat := posPart (x-L) * x * x / 4

theorem fragmentation_left_large
    (L b c : Rat) (_hL : 0 < L) (hb : 0 < b) (hc : 0 < c)
    (hsum : 0 < b+c-L) (hbL : 0 < b-L) (hcL : c-L ≤ 0)
    (hsize : b+c ≤ 3*L/2) :
    V L (b+c) - V L b - V L c ≥ (b+c-L)*b*c := by
  have hsumPos : 0 < b+c + -L := by grind
  have hbPos : 0 < b + -L := by grind
  have hcNot : ¬ 0 < c + -L := by grind
  have hgap : 2*(b+c-L) ≤ L := by grind
  have htwo : 2*(b+c-L) ≤ b := by grind
  have hfactor : 0 ≤ b*(b-2*(b+c-L)) := by
    apply Rat.mul_nonneg
    · exact Rat.le_of_lt hb
    · grind
  have huc : 0 ≤ (b+c-L)*c := Rat.mul_nonneg (Rat.le_of_lt hsum) (Rat.le_of_lt hc)
  have hbracket : 0 ≤ b*b+(b+c-L)*(c-2*b) := by
    have hid : b*b+(b+c-L)*(c-2*b) = b*(b-2*(b+c-L))+(b+c-L)*c := by grind
    rw [hid]
    exact Rat.add_nonneg hfactor huc
  have hprod : 0 ≤ c*(b*b+(b+c-L)*(c-2*b)) := Rat.mul_nonneg (Rat.le_of_lt hc) hbracket
  have hid : 4*(V L (b+c)-V L b-V L c-(b+c-L)*b*c) = c*(b*b+(b+c-L)*(c-2*b)) := by
    have hcNot : ¬ 0 < c-L := by grind
    simp [V, posPart, hsum, hbL, hcNot]
    grind
  have hdiv : V L (b+c)-V L b-V L c-(b+c-L)*b*c = (1/4)*(c*(b*b+(b+c-L)*(c-2*b))) := by grind
  have hquarter : 0 ≤ (1/4)*(c*(b*b+(b+c-L)*(c-2*b))) := by
    apply Rat.mul_nonneg
    · grind
    · exact hprod
  grind

theorem fragmentation_potential_split
    (L b c : Rat) (hL : 0 < L) (hb : 0 < b) (hc : 0 < c)
    (hsize : b+c ≤ 3*L/2) :
    V L (b+c) - V L b - V L c ≥ posPart (b+c-L)*b*c := by
  by_cases hsum : 0 < b+c-L
  · by_cases hbL : 0 < b-L
    · have hcL : c-L ≤ 0 := by grind
      have hs := fragmentation_left_large L b c hL hb hc hsum hbL hcL hsize
      simp [posPart, hsum] at hs ⊢
      exact hs
    · have hbL' : b-L ≤ 0 := by grind
      by_cases hcL : 0 < c-L
      · have hs := fragmentation_left_large L c b hL hc hb (by grind) hcL hbL' (by grind)
        have hsum' : 0 < c+b-L := by grind
        have hbNot : ¬ 0 < b-L := by grind
        have hsumPos : 0 < c+b + -L := by grind
        have hcPos : 0 < c + -L := by grind
        have hbNot : ¬ 0 < b + -L := by grind
        simp [V, posPart, hsumPos, hcPos, hbNot, Rat.sub_eq_add_neg] at hs
        have hsumGoal : 0 < b+c + -L := by grind
        have hcGoal : 0 < c + -L := by grind
        simp [V, posPart, hsumGoal, hcGoal, hbNot, Rat.sub_eq_add_neg]
        grind
      · have hcL' : c-L ≤ 0 := by grind
        have hsq : 0 ≤ (b-c)*(b-c) := by
          by_cases hbc : b ≤ c
          · have h : 0 ≤ c-b := by grind
            have hsq' : 0 ≤ (c-b)*(c-b) := Rat.mul_nonneg h h
            have hid : (b+c)*(b+c)-4*b*c = (c-b)*(c-b) := by grind
            grind
          · have h : 0 ≤ b-c := by grind
            have hsq' : 0 ≤ (b-c)*(b-c) := Rat.mul_nonneg h h
            have hid : (b+c)*(b+c)-4*b*c = (b-c)*(b-c) := by grind
            grind
        have hbc : 4*b*c ≤ (b+c)*(b+c) := by grind
        have hmul := Rat.mul_le_mul_of_nonneg_left hbc (Rat.le_of_lt hsum)
        have hquarter : 0 ≤ (1/4 : Rat) := by grind
        have hscaled := Rat.mul_le_mul_of_nonneg_left hmul hquarter
        have hsumPos : 0 < b+c + -L := by grind
        have hbNot : ¬ 0 < b + -L := by grind
        have hcNot : ¬ 0 < c + -L := by grind
        simp [V, posPart, hsumPos, hbNot, hcNot, Rat.div_def, Rat.sub_eq_add_neg]
        grind
  · have hsum' : b+c-L ≤ 0 := by grind
    have hbL' : b-L ≤ 0 := by grind
    have hcL' : c-L ≤ 0 := by grind
    have hsumNot : ¬ 0 < b+c + -L := by grind
    have hbNot : ¬ 0 < b + -L := by grind
    have hcNot : ¬ 0 < c + -L := by grind
    simp [V, posPart, hsumNot, hbNot, hcNot, Rat.div_def, Rat.sub_eq_add_neg]
    grind

inductive SplitTree where
  | leaf : SplitTree
  | node : SplitTree → SplitTree → SplitTree
  deriving Repr

def leafCount : SplitTree → Nat
  | .leaf => 1
  | .node l r => leafCount l + leafCount r

def splitCharge (L : Rat) : SplitTree → Rat
  | .leaf => 0
  | .node l r =>
      splitCharge L l + splitCharge L r +
        posPart ((leafCount l : Rat) + (leafCount r : Rat) - L) *
          (leafCount l : Rat) * (leafCount r : Rat)

def SplitAdmissible (L : Rat) : SplitTree → Prop
  | .leaf => True
  | .node l r =>
      SplitAdmissible L l ∧ SplitAdmissible L r ∧
        ((leafCount l : Rat) + (leafCount r : Rat) ≤ 3 * L / 2)

theorem leafCount_pos (t : SplitTree) : 0 < leafCount t := by
  induction t with
  | leaf => simp [leafCount]
  | node l r ihl ihr => simp [leafCount]; omega

theorem split_charge_bounded_by_root_potential
    (L : Rat) (hL : 0 < L) (t : SplitTree)
    (ha : SplitAdmissible L t) :
    splitCharge L t ≤ V L (leafCount t : Rat) := by
  induction t with
  | leaf =>
      by_cases h : 0 < (1:Rat) - L
      · simp [splitCharge, V, posPart, leafCount, h, Rat.div_def]
        grind
      · simp [splitCharge, V, posPart, leafCount, h, Rat.div_def]
  | node l r ihl ihr =>
      rcases ha with ⟨hal, har, hroot⟩
      have hlpos : 0 < (leafCount l : Rat) := by exact_mod_cast leafCount_pos l
      have hrpos : 0 < (leafCount r : Rat) := by exact_mod_cast leafCount_pos r
      have hsplit := fragmentation_potential_split L (leafCount l : Rat) (leafCount r : Rat) hL hlpos hrpos hroot
      have hsum : (leafCount l : Rat) + (leafCount r : Rat) = (leafCount (.node l r) : Rat) := by
        simp [leafCount, Rat.natCast_add]
      simp only [splitCharge, hsum]
      grind

theorem split_admissible_of_root_bound
    (L : Rat) (t : SplitTree)
    (hroot : (leafCount t : Rat) ≤ 3 * L / 2) :
    SplitAdmissible L t := by
  induction t with
  | leaf => trivial
  | node l r ihl ihr =>
      have hsum : (leafCount l : Rat) + (leafCount r : Rat) = (leafCount (.node l r) : Rat) := by
        simp [leafCount, Rat.natCast_add]
      have hlle : (leafCount l : Rat) ≤ (leafCount (.node l r) : Rat) := by
        rw [← hsum]
        have hrnonneg : 0 ≤ (leafCount r : Rat) := by grind
        grind
      have hrle : (leafCount r : Rat) ≤ (leafCount (.node l r) : Rat) := by
        rw [← hsum]
        have hlnonneg : 0 ≤ (leafCount l : Rat) := by grind
        grind
      have hleft : (leafCount l : Rat) ≤ 3 * L / 2 := Rat.le_trans hlle hroot
      have hright : (leafCount r : Rat) ≤ 3 * L / 2 := Rat.le_trans hrle hroot
      exact ⟨ihl hleft, ihr hright, by simpa [hsum] using hroot⟩

theorem split_charge_bounded_by_root_potential_of_root_bound
    (L : Rat) (hL : 0 < L) (t : SplitTree)
    (hroot : (leafCount t : Rat) ≤ 3 * L / 2) :
    splitCharge L t ≤ V L (leafCount t : Rat) :=
  split_charge_bounded_by_root_potential L hL t (split_admissible_of_root_bound L t hroot)

#print axioms fragmentation_potential_split
#print axioms split_charge_bounded_by_root_potential_of_root_bound
