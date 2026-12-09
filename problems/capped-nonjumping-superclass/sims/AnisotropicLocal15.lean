import BiasedPeeling15

namespace AnisotropicLocal15
open LocalPeeling15 BiasedPeeling15
attribute [-simp] List.contains_eq_mem
set_option linter.unusedSimpArgs false

def HasBiPart (M : Matrix) (A B : List Nat) (R S : Nat) : Prop :=
  ∃ rs : List Rect, Valid M A B rs ∧
    (∀ x, rowLoad rs x ≤ R) ∧ (∀ y, colLoad rs y ≤ S)

theorem merge_cols_bi {M : Matrix} {A B : List Nat} {f : Nat → Nat} {T R L S : Nat}
    (hg : HasBiPart M A (good B f T) R S)
    (hb : HasBiPart M A (bad B f T) L S) :
    HasBiPart M A B (R+L) S := by
  obtain ⟨rg,vg,lg,sg⟩ := hg
  obtain ⟨rb,vb,lb,sb⟩ := hb
  refine ⟨rg++rb,⟨?_,?_,?_⟩,⟨?_,?_⟩⟩
  · intro x y
    simp only [pairCount,List.countP_append]
    change pairCount rg x y + pairCount rb x y = _
    rw [vg.1,vb.1,contains_good,contains_bad]
    cases hx : A.contains x <;> cases hy : B.contains y <;>
      by_cases hf : f y ≤ T <;> simp [hx,hy,hf,Nat.not_lt_of_ge,Nat.lt_of_not_ge,Nat.not_le]
  · intro x hx
    simp only [rowLoad,List.countP_append]
    change rowLoad rg x + rowLoad rb x = 0
    rw [vg.2.1 x hx,vb.2.1 x hx]
  · intro y hy
    have hg' : (good B f T).contains y = false := by simp [contains_good,hy]
    have hb' : (bad B f T).contains y = false := by simp [contains_bad,hy]
    simp only [colLoad,List.countP_append]
    change colLoad rg y + colLoad rb y = 0
    rw [vg.2.2 y hg',vb.2.2 y hb']
  · intro x
    simp only [rowLoad,List.countP_append]
    change rowLoad rg x + rowLoad rb x ≤ _
    have := lg x
    have := lb x
    omega
  · intro y
    simp only [colLoad,List.countP_append]
    change colLoad rg y + colLoad rb y ≤ _
    by_cases hf : f y ≤ T
    · have h : (bad B f T).contains y = false := by simp [contains_bad,Nat.not_lt_of_ge hf]
      rw [vb.2.2 y h]
      have := sg y
      omega
    · have h : (good B f T).contains y = false := by simp [contains_good,hf]
      rw [vg.2.2 y h]
      have := sb y
      omega

-- The mark shore is charged only once; the wire shore is charged at every
-- residual size scale. No equality of the two budgets is required.
def peelBudget (R : Nat → Nat) : Nat → Nat
  | 0 => R 0
  | h+1 => R (h+1) + peelBudget R h

theorem anisotropic_peel {M : Matrix} {A : List Nat} {R : Nat → Nat} {S : Nat}
    (hs : 0 < S)
    (oracle : ∀ (B : List Nat) (h : Nat), B.length ≤ 64^h →
       RowMaxColAvg M A B (R h) S) :
    ∀ (h : Nat) (B : List Nat), B.length ≤ 64^h →
       HasBiPart M A B (peelBudget R h) (64*S) := by
  intro h
  induction h with
  | zero =>
    intro B hB
    obtain ⟨rs,hv,hr,havg⟩ := oracle B 0 hB
    have hb : B.length ≤ 1 := by simpa using hB
    refine ⟨rs,hv,hr,?_⟩
    intro y
    cases hy : B.contains y
    · rw [hv.2.2 y hy]; omega
    · have ht := sum_ge_of_mem B (colLoad rs) y (List.contains_iff_mem.mp hy)
      have hle := Nat.mul_le_mul_left S hb
      simp at hle
      omega
  | succ h ih =>
    intro B hB
    obtain ⟨rs,hv,hr,havg⟩ := oracle B (h+1) hB
    let T := 64*S
    let Bbad := bad B (colLoad rs) T
    have hmark := Nat.le_trans (markov_list B (colLoad rs) T) havg
    have hshrink : 64*Bbad.length ≤ B.length := by
      apply Nat.le_of_mul_le_mul_right (c:=S) _ hs
      simpa [T,Bbad,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hmark
    have hsize : Bbad.length ≤ 64^h := by
      have hm : 64*Bbad.length ≤ 64*(64^h) := Nat.le_trans hshrink
        (by simpa [Nat.pow_succ,Nat.mul_comm] using hB)
      omega
    have hg : HasBiPart M A (good B (colLoad rs) T) (R (h+1)) T := good_cols hv hr
    have hb : HasBiPart M A Bbad (peelBudget R h) T := ih Bbad hsize
    simpa [peelBudget] using merge_cols_bi hg hb

-- A rectangular grid has a^2 b line labels, 2 a b^2 point labels,
-- and a^2 b^2 boundary incidences. Once each side's membership
-- has the given cap, the boundary-charge inequality forces this slack.
def lineCount (a b : Nat) := a*a*b
def pointCount (a b : Nat) := 2*a*b*b
def incidenceCount (a b : Nat) := a*a*b*b

theorem grid_budget_contradiction (u v : Nat) (hu : 0 < u) (hv : 0 < v) :
    lineCount (8*v) (4*u) * u + pointCount (8*v) (4*u) * v <
      incidenceCount (8*v) (4*u) := by
  have hz : 0 < u*u*v*v := by
    exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hu hu) hv) hv
  unfold lineCount pointCount incidenceCount
  calc
    (8*v)*(8*v)*(4*u)*u + 2*(8*v)*(4*u)*(4*u)*v
        = 512*(u*u*v*v) := by grind
    _ < 1024*(u*u*v*v) := by omega
    _ = (8*v)*(8*v)*(4*u)*(4*u) := by grind

theorem grid_sizes (u v : Nat) :
    lineCount (8*v) (4*u) = 256*u*v*v ∧
    pointCount (8*v) (4*u) = 256*u*u*v := by
  unfold lineCount pointCount
  constructor <;> grind

-- Geometric wire budgets sum in one shore; the other shore is unchanged.
theorem geometric_peel_budget (a : Nat) : ∀ h,
    peelBudget (fun k => a*2^k) h ≤ 2*a*2^h := by
  intro h
  induction h with
  | zero => simp [peelBudget]; omega
  | succ h ih =>
    rw [peelBudget,Nat.pow_succ]
    have he : a*(2^h*2) = 2*a*2^h := by ac_rfl
    rw [he]
    have he' : 2*a*(2^h*2) = (2*a*2^h)+(2*a*2^h) := by grind
    rw [he']
    omega

-- Dyadic cost allocation. After taking 2^d-th powers, the extra
-- base-two exponent in the terminal r_d is precisely d.
def dyadicMass : Nat → Int
  | 0 => 0
  | d+1 => dyadicMass d + (2^d : Nat)

def shiftedMoment : Nat → Int
  | 0 => 0
  | d+1 => shiftedMoment d - dyadicMass d + (2^d : Nat)

theorem dyadic_mass_exact (d : Nat) : dyadicMass d = (2^d : Nat) - (1:Int) := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [dyadicMass,ih,Nat.pow_succ,Int.natCast_mul]
    omega

theorem shifted_moment_exact (d : Nat) : shiftedMoment d = (d : Int) := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [shiftedMoment,ih,dyadic_mass_exact]
    omega

-- The subtree occupancy recurrence remains nonaccumulating, so a jump
-- over h levels has at most 2*b^h descendants, not (2*b)^h.
theorem subtree_cap (b : Nat) (N : Nat → Nat)
    (hroot : N 0 ≤ 2)
    (hstep : ∀ k, 2*N (k+1) ≤ b*N k + 2*b^(k+1)) :
    ∀ k, N k ≤ 2*b^k := by
  intro k
  induction k with
  | zero => simpa using hroot
  | succ k ih =>
    have hb := Nat.mul_le_mul_left b ih
    have hs := hstep k
    rw [Nat.pow_succ, Nat.mul_comm (b^k) b] at hs ⊢
    have he : b*(2*b^k) = 2*(b*b^k) := by ac_rfl
    rw [he] at hb
    omega

-- Exact charge when flattening a nested hierarchy into selected levels.
theorem jump_charge (cross parentscale childscale ratio count : Nat)
    (hcross : cross ≤ parentscale) (hr : childscale = parentscale*ratio)
    (hcharge : count ≤ 2*cross*ratio^2) :
    count * parentscale ≤ 2*childscale^2 := by
  have h := Nat.mul_le_mul_right (2*ratio^2) hcross
  have he : 2*cross*ratio^2 = cross*(2*ratio^2) := by ac_rfl
  rw [he] at hcharge
  have ht := Nat.mul_le_mul_right parentscale (Nat.le_trans hcharge h)
  rw [hr]
  calc
    count*parentscale ≤ parentscale*(2*ratio^2)*parentscale := ht
    _ = 2*(parentscale*ratio)^2 := by grind

#print axioms merge_cols_bi
#print axioms anisotropic_peel
#print axioms grid_budget_contradiction
#print axioms grid_sizes
#print axioms geometric_peel_budget
#print axioms dyadic_mass_exact
#print axioms shifted_moment_exact
#print axioms subtree_cap
#print axioms jump_charge
end AnisotropicLocal15
