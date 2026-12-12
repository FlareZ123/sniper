import Std

/-! Agent 34: degree bound for the inverse translation commutator,
exact mixed coefficient obstruction, and finite window coverage.
The arrays below are finite matrix coefficient arrays, with natural degree.
Density, resultant and splitting arguments are in the associated proof. -/
namespace FiniteRigidity34
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

abbrev Arr (K : Type u) := Nat → Nat → Nat → K

def sumN (f : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_zero (f : Nat → K) (n : Nat) (h : ∀ i, i<n → f i=0) : sumN f n=0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN,ih (fun i hi => h i (by omega)),h n (by omega)]; grind

-- A deficit of r means every coefficient of parameter degree m in
-- matrix position (i,j) vanishes when i+m+r>j.
def Bounded (r : Nat) (A : Arr K) : Prop :=
  ∀ i j m, j<i+m+r → A i j m=0

def prod (N : Nat) (A B : Arr K) : Arr K := fun i j n =>
  sumN (fun l => sumN (fun m => A i l m * B l j (n-m)) (n+1)) (N+1)

def plus (A B : Arr K) : Arr K := fun i j n => A i j n+B i j n

theorem bound_weaken (A : Arr K) (r s : Nat) (h : r≤s) (ha : Bounded s A) : Bounded r A := by
  intro i j m hj
  apply ha
  omega

theorem bound_plus (A B : Arr K) (r : Nat) (ha : Bounded r A) (hb : Bounded r B) :
    Bounded r (plus A B) := by
  intro i j m hj
  unfold plus
  rw [ha i j m hj,hb i j m hj]
  grind

theorem bound_prod (N r s : Nat) (A B : Arr K) (ha : Bounded r A) (hb : Bounded s B) :
    Bounded (r+s) (prod N A B) := by
  intro i j n hj
  unfold prod
  apply sumN_zero
  intro l _
  apply sumN_zero
  intro m hm
  by_cases hl : l<i+m+r
  · rw [ha i l m hl]; grind
  · have hh : j<l+(n-m)+s := by omega
    rw [hb l j (n-m) hh]; grind

-- Translation coefficients (C i j is the usual binomial coefficient).
noncomputable def translation (C : Nat → Nat → K) : Arr K := fun i j n =>
  if i≤j ∧ n=j-i then C i j else 0

noncomputable def strictConst (C : Nat → Nat → K) : Arr K := fun i j n =>
  if i<j ∧ n=0 then C i j else 0

theorem translation_bound (C : Nat→Nat→K) : Bounded 0 (translation C) := by
  intro i j n h
  unfold translation
  have hn : ¬ (i≤j ∧ n=j-i) := by omega
  simp [hn]

theorem strictConst_bound (C : Nat→Nat→K) : Bounded 1 (strictConst C) := by
  intro i j n h
  unfold strictConst
  have hn : ¬ (i<j ∧ n=0) := by omega
  simp [hn]

-- (I+M) T(t) (I+Q) T(-t) - I =
-- M + T(t) Q T(-t) + M T(t) Q T(-t).
-- Here M,Q are constant strictly upper triangular, T,Tneg translation arrays.
-- The displayed expansion uses the usual T(t)T(-t)=I identity.
def inverseCommDiff (N : Nat) (T Tneg M Q : Arr K) : Arr K :=
  plus M (plus (prod N (prod N T Q) Tneg) (prod N (prod N (prod N M T) Q) Tneg))

theorem inverseComm_bound (N : Nat) (T Tneg M Q : Arr K)
    (ht : Bounded 0 T) (hn : Bounded 0 Tneg) (hm : Bounded 1 M) (hq : Bounded 1 Q) :
    Bounded 1 (inverseCommDiff N T Tneg M Q) := by
  unfold inverseCommDiff
  apply bound_plus _ _ 1 hm
  apply bound_plus
  · exact bound_prod N 1 0 _ _ (bound_prod N 0 1 _ _ ht hq) hn
  · apply bound_weaken _ 1 2 (by omega)
    exact bound_prod N 2 0 _ _ (bound_prod N 1 1 _ _ (bound_prod N 1 0 _ _ hm ht) hq) hn

-- An entry of the inverse commutator minus identity at (i,j) has degree
-- at most j-i-1, in particular <N on the degree-N truncation.
theorem inverseComm_degree (N : Nat) (C Cneg M Q : Nat→Nat→K) (i j m : Nat)
    (hj : j≤N) (hm : N≤m) :
    inverseCommDiff N (translation C) (translation Cneg) (strictConst M) (strictConst Q) i j m=0 := by
  apply inverseComm_bound N _ _ _ _ (translation_bound C) (translation_bound Cneg) (strictConst_bound M) (strictConst_bound Q)
  omega

-- The t^1 s^b coefficient in T(t) D T(s) D^-1 - D T(s) D^-1 T(t)
-- is the common binomial prefactor c times this cross-ratio difference.
theorem mixed_coefficient (a b c d w : K) (_ha : a≠0) (hd : d≠0) (hw : w≠0)
    (h : w*(b/d-a/c)=0) (hc : c≠0) : b*c=a*d := by
  have h0 := (Field.of_mul_eq_zero h).resolve_left hw
  have e1 := Field.mul_inv_cancel hd
  have e2 := Field.mul_inv_cancel hc
  grind

-- The characteristic-two special residue rescaling is D^-1 g = g+u X g'.
-- At a prescribed translated evaluation point z, choose x to force the root.
theorem root_linear (v w u : K) (hu : u≠0) (hw : w≠0) :
    v+u*((-v)/(u*w))*w=0 := by
  have hn : u*w≠0 := by
    intro h
    exact (Field.of_mul_eq_zero h).elim hu hw
  have hi := Field.mul_inv_cancel hn
  grind

-- If h=g+u X g' and h'=(1+u)g', a common root of h and h'
-- would be a common root of g and g'. The scalar 1+u is nonzero.
theorem squarefree_bridge (g gp x u : K) (hu : 1+u≠0)
    (h1 : g+u*x*gp=0) (h2 : (1+u)*gp=0) : g=0 ∧ gp=0 := by
  have hp := (Field.of_mul_eq_zero h2).resolve_left hu
  grind

-- For p>=3, among every three consecutive natural indices, one has
-- i mod p <= p-3, so (i+1)(i+2) is nonzero modulo p.
theorem odd_three_good (p j : Nat) (hp : 3≤p) (hj : 2≤j) :
    ∃ i, j-2≤i ∧ i≤j ∧ i%p+3≤p := by
  have hr := Nat.mod_lt j (show 0<p by omega)
  by_cases h : j%p+3≤p
  · exact ⟨j,by omega,by omega,h⟩
  · have hpos : 0<j%p := by omega
    by_cases h1 : j%p+2≤p
    · refine ⟨j-1,by omega,by omega,?_⟩
      have he : (j-1)%p=j%p-1 := by
        have hs : j-1=(j%p-1)+p*(j/p) := by
          have hmod := Nat.mod_add_div j p
          omega
        rw [hs,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega)]
      omega
    · refine ⟨j-2,by omega,by omega,?_⟩
      have he : (j-2)%p=j%p-2 := by
        have hs : j-2=(j%p-2)+p*(j/p) := by
          have hmod := Nat.mod_add_div j p
          omega
        rw [hs,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega)]
      omega

-- A length k+2 prefix covers every adjacent triple by shifting a degree-k
-- window (start 0,1,2), or by doing so after reversal.
theorem odd_window_cover (p k j : Nat) (hp : 3≤p) (hk : 2≤k) (hj : j≤k) :
    (∃ i t, t≤2 ∧ i+2≤k ∧ i+t=j ∧ i%p+3≤p) ∨
    (∃ i t, t≤2 ∧ i+2≤k ∧ i+t=k-j ∧ i%p+3≤p) := by
  by_cases h : j≤2
  · exact Or.inl ⟨0,j,h,by omega,by omega,by simpa using hp⟩
  · by_cases h2 : k-2<j
    · exact Or.inr ⟨0,k-j,by omega,by omega,by omega,by simpa using hp⟩
    · obtain ⟨i,hi1,hi2,hi3⟩ := odd_three_good p j hp (by omega)
      exact Or.inl ⟨i,j-i,by omega,by omega,by omega,hi3⟩

-- Characteristic two: a length k+3 prefix covers every four-index window
-- using a local start divisible by four, or reversal.
theorem binary_window_cover (k j : Nat) (hk : 3≤k) (hj : j≤k) :
    (∃ i t, t≤3 ∧ i+3≤k ∧ i+t=j ∧ i%4=0) ∨
    (∃ i t, t≤3 ∧ i+3≤k ∧ i+t=k-j ∧ i%4=0) := by
  by_cases h : j≤3
  · exact Or.inl ⟨0,j,h,by omega,by omega,by simp⟩
  · by_cases h2 : k-3<j
    · exact Or.inr ⟨0,k-j,by omega,by omega,by omega,by simp⟩
    · exact Or.inl ⟨j-j%4,j%4,by omega,by omega,by omega,by omega⟩

#print axioms bound_prod
#print axioms inverseComm_bound
#print axioms inverseComm_degree
#print axioms mixed_coefficient
#print axioms root_linear
#print axioms squarefree_bridge
#print axioms odd_three_good
#print axioms odd_window_cover
#print axioms binary_window_cover
end FiniteRigidity34
