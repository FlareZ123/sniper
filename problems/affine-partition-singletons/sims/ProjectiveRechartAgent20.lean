import Std.Tactic
namespace ProjectiveRechartAgent20
variable {Point : Type}
def mass (S : List Point) (w : Point -> Nat) : Nat := (S.map w).sum
def collision (S : List Point) (w : Point -> Nat) : Nat :=
  (S.map (fun p => w p * (w p - 1))).sum
theorem complement_mass (m r : Nat) (hr : r <= m) :
    18*m - (m + 17*r) = 17*(m-r) := by omega
theorem directional_mass (T e : Nat) (h : 204 + T = 18*(12+e)) :
    T = 12 + 18*e := by omega
theorem collision_cons (p : Point) (S : List Point) (w : Point -> Nat) :
    collision (p :: S) w = w p * (w p - 1) + collision S w := by simp [collision]
theorem collision_append (S I : List Point) (w : Point -> Nat) :
    collision (S ++ I) w = collision S w + collision I w := by
  simp [collision, List.map_append, List.sum_append]
theorem distinguished_collision_identity (D S r : Nat)
    (h : D = S + r*(r-1)) : S = D-r*(r-1) := by omega
theorem rechart_collision_identity (D J V : Nat) (h : D=J+V) :
    J = D-V := by omega
theorem rechart_collision_le (D J V : Nat) (h : D=J+V) : J<=D := by omega
theorem collision_point_bound (L R : List Point) (p : Point)
    (w : Point -> Nat) (V : Nat)
    (hV : collision (L ++ p :: R) w <= V) :
    w p * (w p - 1) <= V := by
  simp [collision, List.map_append] at hV
  omega
theorem weight_le_five_of_collision_le24 (L R : List Point) (p : Point)
    (w : Point -> Nat)
    (hV : collision (L ++ p :: R) w <= 24) : w p <= 5 := by
  have hterm := collision_point_bound L R p w 24 hV
  by_cases hw : w p <= 5
  · exact hw
  · have hge : 6 <= w p := by omega
    have hprev : 5 <= w p - 1 := by omega
    have hprod : 30 <= w p * (w p - 1) := Nat.mul_le_mul hge hprev
    omega
theorem weight_le_four_of_collision_le14 (L R : List Point) (p : Point)
    (w : Point -> Nat)
    (hV : collision (L ++ p :: R) w <= 14) : w p <= 4 := by
  have hterm := collision_point_bound L R p w 14 hV
  by_cases hw : w p <= 4
  · exact hw
  · have hge : 5 <= w p := by omega
    have hprev : 4 <= w p - 1 := by omega
    have hprod : 20 <= w p * (w p - 1) := Nat.mul_le_mul hge hprev
    omega
theorem weight_le_three_of_collision_le6 (L R : List Point) (p : Point)
    (w : Point -> Nat)
    (hV : collision (L ++ p :: R) w <= 6) : w p <= 3 := by
  have hterm := collision_point_bound L R p w 6 hV
  by_cases hw : w p <= 3
  · exact hw
  · have hge : 4 <= w p := by omega
    have hprev : 3 <= w p - 1 := by omega
    have hprod : 12 <= w p * (w p - 1) := Nat.mul_le_mul hge hprev
    omega
theorem at_most_one_weight_five (p q : Point) (S : List Point)
    (w : Point -> Nat) (hwp : w p=5) (hwq : w q=5)
    (hcollision : collision (p :: q :: S) w <= 24) : False := by
  simp [collision, hwp, hwq] at hcollision
  omega
theorem max_after_eliminating_weight_k (S : List Point)
    (w : Point -> Nat) (k : Nat)
    (hmax : ∀ x ∈ S, w x <= k)
    (hnoTop : ∀ x ∈ S, w x != k) :
    ∀ x ∈ S, w x <= k-1 := by
  intro x hx
  have hlt : w x < k := by
    by_cases heq : w x = k
    · exact False.elim (hnoTop x hx heq)
    · have hle := hmax x hx
      omega
  omega

theorem max_after_unique_removal (p : Point) (S : List Point)
    (w : Point -> Nat) (k : Nat) (hpnot : p ∉ S)
    (hmax : ∀ x ∈ p :: S, w x <= k)
    (hunique : ∀ x ∈ p :: S, w x=k -> x=p) :
    ∀ x ∈ S, w x <= k-1 := by
  intro x hx
  have hxmem : x ∈ p :: S := by simp [hx]
  have hlt : w x < k := by
    by_cases heq : w x = k
    · have huniq := hunique x hxmem heq
      have hxP : p ∈ S := by simpa [huniq] using hx
      exact False.elim (hpnot hxP)
    · have hle := hmax x hxmem
      omega
  omega
theorem mass_append_singleton (S : List Point) (p : Point)
    (w : Point -> Nat) :
    mass (S ++ [p]) w = mass S w + w p := by
  simp [mass, List.map_append, List.sum_append]
/-- The two cases encode an infinity line, or an affine line plus its unique infinity point. -/
theorem maximum_weight_rechart_line_cap
    (B L0 r2 rechartLineMass : Nat)
    (hcase : rechartLineMass <= B \/
      ∃ (S : List Point) (p : Point) (w : Point -> Nat),
        rechartLineMass = mass (S ++ [p]) w ∧ p ∉ S ∧
        mass S w <= L0 ∧ w p <= r2) :
    rechartLineMass <= max B (L0+r2) := by
  rcases hcase with hInf | hAff
  · exact Nat.le_trans hInf (Nat.le_max_left _ _)
  · rcases hAff with ⟨S,p,w,hEq,hp,hL,hpW⟩
    rw [hEq, mass_append_singleton]
    exact Nat.le_trans (Nat.add_le_add hL hpW) (Nat.le_max_right _ _)
theorem cap_16_after_maximum_removal (B : Nat) (hB : B<=8)
    (r2 : Nat) (hr2 : r2<=4) : max B (12+r2)<=16 := by omega
theorem cap_15_after_maximum_removal (B : Nat) (hB : B<=8)
    (r2 : Nat) (hr2 : r2<=3) : max B (12+r2)<=15 := by omega
theorem cap_14_after_maximum_removal (B : Nat) (hB : B<=8)
    (r2 : Nat) (hr2 : r2<=2) : max B (12+r2)<=14 := by omega
/-- The remaining PG(3,17) obligation is to instantiate the line-pair formulas from 307 lines per point and one line per distinct pair. -/
theorem dual_collision_from_line_pair_counts
    (Da Ds M CA CS : Nat)
    (hA : CA = 306*Da + M*(M-1))
    (hS : CS = 306*Ds + M*(M-1))
    (hOppositeLines : CA=CS) : Da=Ds := by omega
#print axioms complement_mass
#print axioms directional_mass
#print axioms collision_cons
#print axioms collision_append
#print axioms distinguished_collision_identity
#print axioms rechart_collision_identity
#print axioms rechart_collision_le
#print axioms collision_point_bound
#print axioms weight_le_five_of_collision_le24
#print axioms weight_le_four_of_collision_le14
#print axioms weight_le_three_of_collision_le6
#print axioms at_most_one_weight_five
#print axioms max_after_eliminating_weight_k
#print axioms max_after_unique_removal
#print axioms mass_append_singleton
#print axioms maximum_weight_rechart_line_cap
#print axioms cap_16_after_maximum_removal
#print axioms cap_15_after_maximum_removal
#print axioms cap_14_after_maximum_removal
#print axioms dual_collision_from_line_pair_counts
end ProjectiveRechartAgent20
