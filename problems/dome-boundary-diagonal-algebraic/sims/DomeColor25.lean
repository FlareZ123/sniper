import Lean

/-! Algebraic core of the valued symmetric-matrix coloring (Agent 25).
The theorems are polymorphic over commutative rings and, for the residue
coloring, an integral domain. No cardinality or characteristic restriction.
Valuation existence, reduction and the real-coordinate basis are proved in prose.
-/
namespace DomeColor25
open Lean.Grind

structure M2 (K : Type) where
  x : K
  z : K
  y : K

structure P5 (K : Type) where
  a : K
  b : K
  c : K
  d : K
  e : K

variable {K : Type} [CommRing K]

def det (X : M2 K) : K := X.x * X.y - X.z * X.z

def diff (X Y : M2 K) : M2 K := ⟨X.x-Y.x, X.z-Y.z, X.y-Y.y⟩

def lift (X : M2 K) : P5 K := ⟨1, X.x, X.z, X.y, det X⟩

def smul (s : K) (P : P5 K) : P5 K := ⟨s*P.a,s*P.b,s*P.c,s*P.d,s*P.e⟩

def Q (P : P5 K) : K := P.a*P.e - P.b*P.d + P.c*P.c

def B (P R : P5 K) : K := P.a*R.e + R.a*P.e - P.b*R.d - R.b*P.d + 2*P.c*R.c

def Nonzero (P : P5 K) : Prop := P.a ≠ 0 ∨ P.b ≠ 0 ∨ P.c ≠ 0 ∨ P.d ≠ 0 ∨ P.e ≠ 0

theorem lift_Q (X : M2 K) : Q (lift X) = 0 := by
  unfold Q lift det
  grind

theorem B_lift (X Y : M2 K) : B (lift X) (lift Y) = det (diff X Y) := by
  unfold B lift det diff
  grind

theorem scale_Q (s : K) (P : P5 K) : Q (smul s P) = s*s*Q P := by
  unfold Q smul
  grind

theorem scale_B (s t : K) (P R : P5 K) : B (smul s P) (smul t R) = s*t*B P R := by
  unfold B smul
  grind

theorem B_symm (P R : P5 K) : B P R = B R P := by
  unfold B
  grind

theorem normalized_Q (s : K) (X : M2 K) : Q (smul s (lift X)) = 0 := by
  rw [scale_Q, lift_Q]
  grind

theorem normalized_B (s t : K) (X Y : M2 K) :
    B (smul s (lift X)) (smul t (lift Y)) = s*t*det (diff X Y) := by
  rw [scale_B, B_lift]

def coords (t r s j a b c : K) : M2 K := ⟨a+r*b,j*c,t*a+s*b⟩

theorem coordinate_isometry (t r s j eta a b c : K)
    (hr : r*s=t) (hm : t*r+s=eta) (hj : -(j*j)=t) :
    det (coords t r s j a b c) = t*(a*a+b*b+c*c)+eta*a*b := by
  unfold det coords
  grind

-- Polynomial equation for the chosen small root gives the product identity.
theorem root_product (t r eta : K) (h : t*r*r-eta*r+t=0) :
    r*(eta-t*r)=t := by
  grind

variable [DecidableEq K]

def color (P : P5 K) : Nat :=
  if P.b = 0 ∧ P.c = 0 ∧ P.d = 0 ∧ P.e = 0 then 3
  else if P.e = 0 ∧ P.d ≠ 0 then 2 else 1

theorem color_three (P : P5 K) (h : color P = 3) :
    P.b=0 ∧ P.c=0 ∧ P.d=0 ∧ P.e=0 := by
  unfold color at h
  split at h <;> try assumption
  split at h <;> omega

theorem color_two (P : P5 K) (h : color P = 2) : P.e=0 ∧ P.d≠0 := by
  unfold color at h
  split at h
  · contradiction
  · split at h
    · assumption
    · contradiction

theorem color_one_d (P : P5 K) (hc : color P = 1) (he : P.e=0) : P.d=0 := by
  by_cases hd : P.d = 0
  · exact hd
  · exfalso
    have hn : ¬ (P.b=0 ∧ P.c=0 ∧ P.d=0 ∧ P.e=0) := by
      intro h
      exact hd h.2.2.1
    simp [color,hn,he,hd] at hc

theorem color_one_b (P : P5 K) (hc : color P = 1)
    (he : P.e=0) (hd : P.d=0) (hcc : P.c=0) : P.b≠0 := by
  intro hb
  simp [color,hb,hcc,hd,he] at hc

theorem color_range (P : P5 K) : 1 ≤ color P ∧ color P ≤ 3 := by
  unfold color
  split <;> try omega
  split <;> omega

-- No-zero-divisors holds in every residue field, including characteristic 2.
variable (nozd : ∀ x y : K, x*y=0 → x=0 ∨ y=0)
include nozd

theorem three_neighbor_e (P R : P5 K) (hP : Nonzero P)
    (hc : color P=3) (hB : B P R=0) : R.e=0 := by
  obtain ⟨hb,hc',hd,he⟩ := color_three P hc
  have ha : P.a ≠ 0 := by
    simpa [Nonzero,hb,hc',hd,he] using hP
  have hprod : P.a*R.e=0 := by
    unfold B at hB
    grind
  exact (nozd _ _ hprod).resolve_left ha

theorem one_neighbor_b (P : P5 K) (hQ : Q P=0) (hc : color P=1)
    (he : P.e=0) : P.b≠0 ∧ P.c=0 ∧ P.d=0 := by
  have hd := color_one_d P hc he
  have hs : P.c*P.c=0 := by
    unfold Q at hQ
    grind
  have hc' : P.c=0 := by
    rcases nozd _ _ hs with h|h <;> exact h
  exact ⟨color_one_b P hc he hd hc',hc',hd⟩

theorem no_ordered_rainbow (P R S : P5 K) (hP : Nonzero P) (hR : Q R=0)
    (hp : color P=3) (hr : color R=1) (hs : color S=2)
    (hPR : B P R=0) (hPS : B P S=0) (hRS : B R S=0) : False := by
  have hre := three_neighbor_e nozd P R hP hp hPR
  have ⟨hrb,hrc,hrd⟩ := one_neighbor_b nozd R hR hr hre
  have ⟨hse,hsd⟩ := color_two S hs
  have hprod : R.b*S.d=0 := by
    unfold B at hRS
    grind
  exact (nozd _ _ hprod).elim hrb hsd

theorem no_rainbow (P R S : P5 K)
    (hp : Nonzero P ∧ Q P=0) (hr : Nonzero R ∧ Q R=0) (hs : Nonzero S ∧ Q S=0)
    (hPR : B P R=0) (hPS : B P S=0) (hRS : B R S=0) :
    color P = color R ∨ color P = color S ∨ color R = color S := by
  apply Classical.byContradiction
  intro h
  have hRP : B R P=0 := by rw [B_symm]; exact hPR
  have hSP : B S P=0 := by rw [B_symm]; exact hPS
  have hSR : B S R=0 := by rw [B_symm]; exact hRS
  have hP := color_range P
  have hR := color_range R
  have hS := color_range S
  have cases : (color P=3 ∧ color R=1 ∧ color S=2) ∨
    (color P=3 ∧ color S=1 ∧ color R=2) ∨
    (color R=3 ∧ color P=1 ∧ color S=2) ∨
    (color R=3 ∧ color S=1 ∧ color P=2) ∨
    (color S=3 ∧ color P=1 ∧ color R=2) ∨
    (color S=3 ∧ color R=1 ∧ color P=2) := by omega
  rcases cases with a|a|a|a|a|a
  · exact no_ordered_rainbow nozd P R S hp.1 hr.2 a.1 a.2.1 a.2.2 hPR hPS hRS
  · exact no_ordered_rainbow nozd P S R hp.1 hs.2 a.1 a.2.1 a.2.2 hPS hPR hSR
  · exact no_ordered_rainbow nozd R P S hr.1 hp.2 a.1 a.2.1 a.2.2 hRP hRS hPS
  · exact no_ordered_rainbow nozd R S P hr.1 hs.2 a.1 a.2.1 a.2.2 hRS hRP hSP
  · exact no_ordered_rainbow nozd S P R hs.1 hp.2 a.1 a.2.1 a.2.2 hSP hSR hPR
  · exact no_ordered_rainbow nozd S R P hs.1 hr.2 a.1 a.2.1 a.2.2 hSR hSP hRP

omit nozd in
theorem prescribed_colors (s eta : K) (one_ne_zero : (1:K)≠0) (hs : s≠0) (he : eta≠0) :
    color (⟨1,1,0,0,0⟩ : P5 K)=1 ∧
    color (⟨1,1,0,s,eta⟩ : P5 K)=1 ∧
    color (⟨1,0,0,s,0⟩ : P5 K)=2 ∧
    color (⟨1,0,0,0,0⟩ : P5 K)=3 := by
  simp [color,one_ne_zero,hs,he]

#print axioms lift_Q
#print axioms B_lift
#print axioms scale_Q
#print axioms scale_B
#print axioms B_symm
#print axioms normalized_Q
#print axioms normalized_B
#print axioms coordinate_isometry
#print axioms root_product
#print axioms no_rainbow
#print axioms prescribed_colors
end DomeColor25
