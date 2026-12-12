import Std

/- Independent discrete proof obligations from the density-zero sumset reduction.
   No axioms or admitted statements.  The analytic/topological/limit arguments
   are separate. -/
namespace DensityReview88

-- A factor is rootable exactly when some actual factor element translates
-- the entire residue projection into the allowed mask.
def Rootable (q : Int) (P R : Int → Prop) : Prop :=
  ∃ b, P b ∧ ∀ x, P x → R ((x-b) % q)

def Bad (q : Int) (P R : Int → Prop) (c : Int) : Prop :=
  ∃ x, P x ∧ ¬ R ((x+c) % q)

theorem noRoot_forces_bad {q b c : Int} {P R : Int → Prop}
    (hb : P b) (hzero : (b+c) % q = 0)
    (hnr : ¬ Rootable q P R) : Bad q P R c := by
  classical
  apply Classical.byContradiction
  intro hbad
  apply hnr
  refine ⟨b, hb, ?_⟩
  intro x hx
  have he : (x+c) % q = (x-b) % q := by
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    have h : x+c-(x-b) = b+c := by omega
    rwa [h]
  rw [← he]
  apply Classical.byContradiction
  intro hn
  exact hbad ⟨x, hx, hn⟩

theorem both_bad_on_zero {q b c : Int} {P Q R : Int → Prop}
    (hb : P b) (hc : Q c) (hzero : (b+c) % q = 0)
    (hp : ¬ Rootable q P R) (hq : ¬ Rootable q Q R) :
    Bad q P R c ∧ Bad q Q R b := by
  refine ⟨noRoot_forces_bad hb hzero hp, ?_⟩
  apply noRoot_forces_bad hc _ hq
  rwa [Int.add_comm]

-- If the entire difference is smaller in magnitude than q, modular equality
-- is genuine integer equality. This is the exact bridge needed for small masks.
theorem no_wrap {a b q : Int} (hq : 0 < q)
    (hlo : -q < a-b) (hhi : a-b < q) (he : a % q = b % q) : a = b := by
  have hd : q ∣ a-b := Int.dvd_of_emod_eq_zero
    (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he)
  have hab : (a-b).natAbs < q.natAbs := by omega
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd hab
  omega

-- Kinds 0 represent arbitrary old elements; positive kinds represent distinct
-- high slots. The separation hypothesis is satisfied by the five actual powers
-- in the manuscript, but this lemma allows any number of high slots.
variable {α : Type}

private theorem equal_sorted_tags (kind : α → Nat) (val : α → Int) (D : Int)
    (hD : 0 ≤ D)
    (hn : ∀ x, 0 ≤ val x)
    (hgap : ∀ x y, kind y < kind x → 2 * val y + D < val x)
    (hsame : ∀ x y, kind x = kind y → 0 < kind x → val x = val y)
    (a b c d : α) (hab : kind b ≤ kind a) (hcd : kind d ≤ kind c)
    (hlo : -D ≤ val a + val b - val c - val d)
    (hhi : val a + val b - val c - val d ≤ D) :
    kind a = kind c ∧ kind b = kind d := by
  have hac : kind a = kind c := by
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := hgap c a hlt
      have h2 := hgap c b (by omega)
      have hn' := hn d
      omega
    · have h1 := hgap a c hgt
      have h2 := hgap a d (by omega)
      have hn' := hn b
      omega
  refine ⟨hac, ?_⟩
  by_cases hz : kind a = 0
  · omega
  · have he := hsame a c hac (by omega)
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have h := hgap d b hlt
      have hnb := hn b
      omega
    · have h := hgap b d hgt
      have hnd := hn d
      omega

theorem two_sum_tags (kind : α → Nat) (val : α → Int) (D : Int)
    (hD : 0 ≤ D)
    (hn : ∀ x, 0 ≤ val x)
    (hgap : ∀ x y, kind y < kind x → 2 * val y + D < val x)
    (hsame : ∀ x y, kind x = kind y → 0 < kind x → val x = val y)
    (a b c d : α)
    (hlo : -D ≤ val a + val b - val c - val d)
    (hhi : val a + val b - val c - val d ≤ D) :
    (kind a = kind c ∧ kind b = kind d) ∨
    (kind a = kind d ∧ kind b = kind c) := by
  by_cases hab : kind b ≤ kind a
  · by_cases hcd : kind d ≤ kind c
    · exact Or.inl (equal_sorted_tags kind val D hD hn hgap hsame a b c d hab hcd hlo hhi)
    · exact Or.inr (equal_sorted_tags kind val D hD hn hgap hsame a b d c hab (by omega) (by omega) (by omega))
  · by_cases hcd : kind d ≤ kind c
    · have h := equal_sorted_tags kind val D hD hn hgap hsame b a c d (by omega) hcd (by omega) (by omega)
      exact Or.inr ⟨h.2, h.1⟩
    · have h := equal_sorted_tags kind val D hD hn hgap hsame b a d c (by omega) (by omega) (by omega) (by omega)
      exact Or.inl ⟨h.2, h.1⟩

-- Manuscript property (a): a translated copy has no small nonzero integer.
theorem small_mask_zero (kind : α → Nat) (val : α → Int) (D : Int)
    (hn : ∀ x, 0 ≤ val x)
    (hgap : ∀ x y, kind y < kind x → 2 * val y + D < val x)
    (hsame : ∀ x y, kind x = kind y → 0 < kind x → val x = val y)
    (u m : α) (hm : 0 < kind m)
    (hlo : -D ≤ val u - val m) (hhi : val u - val m ≤ D) : val u - val m = 0 := by
  rcases Nat.lt_trichotomy (kind u) (kind m) with hlt | he | hgt
  · have h := hgap m u hlt
    have hu := hn u
    omega
  · have h := hsame u m he (by omega)
    omega
  · have h := hgap u m hgt
    have hm' := hn m
    omega

-- Manuscript property (b): the only small nonzero difference arises from
-- two old elements within one and the same marker copy.
theorem small_difference_same_old_copy (kind : α → Nat) (val : α → Int) (D : Int)
    (hD : 0 ≤ D)
    (hn : ∀ x, 0 ≤ val x)
    (hgap : ∀ x y, kind y < kind x → 2 * val y + D < val x)
    (hsame : ∀ x y, kind x = kind y → 0 < kind x → val x = val y)
    (u v m m' : α) (hm : 0 < kind m) (hm' : 0 < kind m')
    (hlo : -D ≤ (val u-val m)-(val v-val m'))
    (hhi : (val u-val m)-(val v-val m') ≤ D)
    (hne : (val u-val m)-(val v-val m') ≠ 0) :
    kind m = kind m' ∧ kind u = 0 ∧ kind v = 0 ∧
      (val u-val m)-(val v-val m') = val u-val v := by
  have h := two_sum_tags kind val D hD hn hgap hsame u m' v m (by omega) (by omega)
  rcases h with ⟨huv,hmm⟩ | ⟨hum,hmv⟩
  · have he := hsame m' m hmm hm'
    have hz : kind u = 0 := by
      apply Classical.byContradiction
      intro hnu
      have hval := hsame u v huv (by omega)
      omega
    exact ⟨hmm.symm,hz,by omega,by omega⟩
  · have h1 := hsame u m hum (by omega)
    have h2 := hsame m' v hmv hm'
    omega

-- Manuscript property (d): an old point minus the distinct sentinel is not
-- an element of any translated high-marker copy.
theorem old_minus_sentinel (kind : α → Nat) (val : α → Int) (D : Int)
    (hD : 0 ≤ D)
    (hn : ∀ x, 0 ≤ val x)
    (hgap : ∀ x y, kind y < kind x → 2 * val y + D < val x)
    (hsame : ∀ x y, kind x = kind y → 0 < kind x → val x = val y)
    (v s u m : α) (hv : kind v = 0) (hs : 0 < kind s)
    (hm : 0 < kind m) (hms : kind m ≠ kind s) :
    val v - val s ≠ val u - val m := by
  intro he
  have h := two_sum_tags kind val D hD hn hgap hsame v m u s (by omega) (by omega)
  rcases h with ⟨_,h1⟩ | ⟨h1,_⟩
  · exact hms h1
  · omega

-- Each top block has coefficient of its step bounded by 6L; all older
-- terms contribute at most 6M in absolute value. No cancellation is possible.
theorem top_block_cancel (a h L M c f r : Int)
    (hL : 0 ≤ L) (hM : 0 ≤ M)
    (hh : 12*(M+1) < h) (ha : 12*(L*h+M+1) < a)
    (hf1 : -(6*L) ≤ f) (hf2 : f ≤ 6*L)
    (hr1 : -(6*M) ≤ r) (hr2 : r ≤ 6*M)
    (he : c*a+f*h+r=0) : c=0 ∧ f=0 := by
  have hn : 0 ≤ h := by omega
  have hLh := Int.mul_nonneg hL hn
  have han : 0 ≤ a := by omega
  have hflo := Int.mul_le_mul_of_nonneg_right hf1 hn
  have hfhi := Int.mul_le_mul_of_nonneg_right hf2 hn
  rw [Int.neg_mul, Int.mul_assoc] at hflo
  rw [Int.mul_assoc] at hfhi
  have hc : c = 0 := by
    apply Classical.byContradiction
    intro hne
    rcases Int.lt_or_gt_of_ne hne with hlt | hgt
    · have hc' : c ≤ -1 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hc' han
      simp at hmul
      omega
    · have hc' : 1 ≤ c := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hc' han
      simp at hmul
      omega
  refine ⟨hc,?_⟩
  rw [hc,Int.zero_mul,Int.zero_add] at he
  apply Classical.byContradiction
  intro hne
  rcases Int.lt_or_gt_of_ne hne with hlt | hgt
  · have hf' : f ≤ -1 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hf' hn
    simp at hmul
    omega
  · have hf' : 1 ≤ f := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hf' hn
    simp at hmul
    omega

-- A block of L consecutive radix digits of step h, repeated with a stride
-- L*h, covers every point in its arithmetic progression, without gaps.
theorem radix_cover (L h t : Nat) (hL : 0 < L) :
    ∃ k i : Nat, i < L ∧ t = k*L+i ∧ t*h = k*L*h+i*h := by
  refine ⟨t/L,t%L,Nat.mod_lt _ hL,?_,?_⟩
  · have he := Nat.mod_add_div t L
    rw [Nat.mul_comm L (t/L),Nat.add_comm] at he
    exact he.symm
  · have he := Nat.mod_add_div t L
    rw [Nat.mul_comm L (t/L),Nat.add_comm] at he
    rw [←Nat.add_mul,he]

-- Literal five-slot implementation: low points are in [0,M], slot 0 is
-- lambda, and slots 1..4 are lambda^2,...,lambda^5.
inductive Atom (M : Nat) where
  | old : Fin (M+1) → Atom M
  | slot : Fin 5 → Atom M
  deriving DecidableEq

def Atom.kind {M : Nat} : Atom M → Nat
  | .old _ => 0
  | .slot i => i.val+1

def Atom.value {M : Nat} (lambda : Nat) : Atom M → Int
  | .old x => Int.ofNat x.val
  | .slot i => Int.ofNat (lambda^(i.val+1))

def Atom.isMarker {M : Nat} (x : Atom M) : Prop := 2 ≤ x.kind

private theorem lambda_le_pow (lambda i : Nat) (hl : 0 < lambda) :
    lambda ≤ lambda^(i+1) := by
  have h := Nat.pow_le_pow_right hl (show 1 ≤ i+1 by omega)
  simpa using h

private theorem powers_gap (lambda D i j : Nat)
    (hl : 3 ≤ lambda) (hD : D < lambda) (hij : j < i) :
    2*lambda^(j+1)+D < lambda^(i+1) := by
  have hbase := lambda_le_pow lambda j (by omega)
  have hmul := Nat.mul_le_mul_left (lambda^(j+1)) hl
  have hmul' : 3*lambda^(j+1) ≤ lambda^(j+1)*lambda := by
    simpa [Nat.mul_comm 3 (lambda^(j+1))] using hmul
  have hstep := Nat.pow_le_pow_right (show 0 < lambda by omega)
    (show (j+1)+1 ≤ i+1 by omega)
  rw [Nat.pow_succ] at hstep
  omega

theorem atom_gap {M lambda D : Nat} (hl : 3 ≤ lambda)
    (hlarge : D+2*M < lambda) (x y : Atom M) (h : y.kind < x.kind) :
    2*y.value lambda + (D : Int) < x.value lambda := by
  cases x with
  | old x => simp [Atom.kind] at h
  | slot i =>
    cases y with
    | old z =>
      have hz := z.isLt
      have hp := lambda_le_pow lambda i.val (by omega)
      change 2 * Int.ofNat z.val + Int.ofNat D < Int.ofNat (lambda^(i.val+1))
      simp only [Int.ofNat_eq_coe]
      omega
    | slot j =>
      simp [Atom.kind] at h
      have hp := powers_gap lambda D i.val j.val hl (by omega) h
      change 2 * Int.ofNat (lambda^(j.val+1)) + Int.ofNat D < Int.ofNat (lambda^(i.val+1))
      simp only [Int.ofNat_eq_coe]
      omega

theorem atom_nonneg {M lambda : Nat} (x : Atom M) : 0 ≤ x.value lambda := by
  cases x with
  | old x => exact Int.natCast_nonneg _
  | slot i => exact Int.natCast_nonneg _

theorem atom_same_high {M lambda : Nat} (x y : Atom M)
    (he : x.kind = y.kind) (hh : 0 < x.kind) : x.value lambda = y.value lambda := by
  cases x with
  | old x => simp [Atom.kind] at hh
  | slot i =>
    cases y with
    | old y => simp [Atom.kind] at he
    | slot j =>
      have hij : i.val = j.val := by simpa [Atom.kind] using he
      have hf : i=j := Fin.ext hij
      rw [hf]

theorem atom_high_injective {M : Nat} (x y : Atom M)
    (he : x.kind = y.kind) (hh : 0 < x.kind) : x=y := by
  cases x with
  | old x => simp [Atom.kind] at hh
  | slot i =>
    cases y with
    | old y => simp [Atom.kind] at he
    | slot j =>
      have hij : i.val = j.val := by simpa [Atom.kind] using he
      have hf : i=j := Fin.ext hij
      rw [hf]

theorem atom_bound {M lambda : Nat} (hl : 0 < lambda) (hM : M < lambda)
    (x : Atom M) : x.value lambda ≤ (lambda^5 : Nat) := by
  cases x with
  | old x =>
    have hx := x.isLt
    have hp := lambda_le_pow lambda 4 hl
    change Int.ofNat x.val ≤ Int.ofNat (lambda^5)
    simp only [Int.ofNat_eq_coe]
    have hp' : lambda ≤ lambda^5 := hp
    omega
  | slot i =>
    have hi := i.isLt
    have hp := Nat.pow_le_pow_right hl (show i.val+1 ≤ 5 by omega)
    change Int.ofNat (lambda^(i.val+1)) ≤ Int.ofNat (lambda^5)
    simp only [Int.ofNat_eq_coe]
    omega

def Mask {M : Nat} (q : Int) (lambda : Nat)
    (allowed : Atom M → Atom M → Prop) (r : Int) : Prop :=
  ∃ m u, m.isMarker ∧ allowed m u ∧ r = (u.value lambda - m.value lambda) % q

def MaskDiff {M : Nat} (q : Int) (lambda : Nat)
    (allowed : Atom M → Atom M → Prop) (r : Int) : Prop :=
  ∃ x y, Mask q lambda allowed x ∧ Mask q lambda allowed y ∧ r = (x-y) % q

-- Exact modular version of property (a), for arbitrary per-copy omissions.
theorem literal_mask_small_zero {M lambda D : Nat} {q d : Int}
    {allowed : Atom M → Atom M → Prop}
    (hl : 3 ≤ lambda) (hlarge : D+2*M < lambda)
    (hq : 4*(lambda^5 : Nat) + (D : Int) < q)
    (hlo : -(D : Int) ≤ d) (hhi : d ≤ (D : Int))
    (hd : Mask q lambda allowed (d%q)) : d=0 := by
  rcases hd with ⟨m,u,hm,_,he⟩
  have hmu := atom_bound (lambda:=lambda) (by omega) (by omega) m
  have huu := atom_bound (lambda:=lambda) (by omega) (by omega) u
  have hmn := atom_nonneg (lambda:=lambda) m
  have hun := atom_nonneg (lambda:=lambda) u
  have heq := no_wrap (a:=d) (b:=u.value lambda-m.value lambda) (q:=q)
    (by omega) (by omega) (by omega) he
  have h := small_mask_zero Atom.kind (Atom.value lambda) (D : Int)
    atom_nonneg (atom_gap hl hlarge) atom_same_high u m (by unfold Atom.isMarker at hm; omega)
    (by omega) (by omega)
  omega

-- Exact modular property (b), with membership in the SAME selected copy.
theorem literal_mask_diff_lifts {M lambda D : Nat} {q d : Int}
    {allowed : Atom M → Atom M → Prop}
    (hl : 3 ≤ lambda) (hlarge : D+2*M < lambda)
    (hq : 4*(lambda^5 : Nat) + (D : Int) < q)
    (hlo : -(D : Int) ≤ d) (hhi : d ≤ (D : Int)) (hne : d≠0)
    (hd : MaskDiff q lambda allowed (d%q)) :
    ∃ m u v, m.isMarker ∧ allowed m u ∧ allowed m v ∧
      u.kind=0 ∧ v.kind=0 ∧ d=u.value lambda-v.value lambda := by
  rcases hd with ⟨x,y,⟨m,u,hm,hu,hx⟩,⟨m',v,hm',hv,hy⟩,he⟩
  have hemod : d%q = ((u.value lambda-m.value lambda)-(v.value lambda-m'.value lambda))%q := by
    rw [Int.sub_emod,←hx,←hy]
    exact he
  have hb (z : Atom M) : z.value lambda ≤ (lambda^5 : Nat) :=
    atom_bound (lambda:=lambda) (by omega) (by omega) z
  have hmu := hb m
  have hm'u := hb m'
  have huu := hb u
  have hvu := hb v
  have hmn := atom_nonneg (lambda:=lambda) m
  have hm'n := atom_nonneg (lambda:=lambda) m'
  have hun := atom_nonneg (lambda:=lambda) u
  have hvn := atom_nonneg (lambda:=lambda) v
  have heq := no_wrap (a:=d) (b:=(u.value lambda-m.value lambda)-(v.value lambda-m'.value lambda))
    (q:=q) (by omega) (by omega) (by omega) hemod
  have hh := small_difference_same_old_copy Atom.kind (Atom.value lambda) (D : Int)
    (by omega) atom_nonneg (atom_gap hl hlarge) atom_same_high u v m m'
    (by unfold Atom.isMarker at hm; omega) (by unfold Atom.isMarker at hm'; omega)
    (by omega) (by omega) (by omega)
  rcases hh with ⟨hm_eq,hu0,hv0,heuv⟩
  have hm_eq' := atom_high_injective m m' hm_eq (by unfold Atom.isMarker at hm; omega)
  rw [←hm_eq'] at hv
  exact ⟨m,u,v,hm,hu,hv,hu0,hv0,by omega⟩

-- Exact modular property (c): unique old endpoints plus per-copy omission.
theorem literal_mask_forbidden_pair {M lambda D : Nat} {q : Int}
    {allowed : Atom M → Atom M → Prop} (x y : Atom M)
    (hl : 3 ≤ lambda) (hlarge : D+2*M < lambda)
    (hq : 4*(lambda^5 : Nat) + (D : Int) < q)
    (hlo : -(D : Int) ≤ x.value lambda-y.value lambda)
    (hhi : x.value lambda-y.value lambda ≤ (D : Int))
    (hne : x.value lambda-y.value lambda≠0)
    (hunique : ∀ m u v, allowed m u → allowed m v → u.kind=0 → v.kind=0 →
       u.value lambda-v.value lambda=x.value lambda-y.value lambda → u=x ∧ v=y)
    (homit : ∀ m, m.isMarker → ¬(allowed m x ∧ allowed m y)) :
    ¬ MaskDiff q lambda allowed ((x.value lambda-y.value lambda)%q) := by
  intro h
  obtain ⟨m,u,v,hm,hu,hv,hu0,hv0,he⟩ :=
    literal_mask_diff_lifts hl hlarge hq hlo hhi hne h
  obtain ⟨he1,he2⟩ := hunique m u v hu hv hu0 hv0 he.symm
  exact homit m hm ⟨he1 ▸ hu,he2 ▸ hv⟩

-- Exact modular property (d), with the actual lambda sentinel (slot 0).
theorem literal_mask_old_sentinel {M lambda D : Nat} {q : Int}
    {allowed : Atom M → Atom M → Prop} (v : Atom M) (hv : v.kind=0)
    (hl : 3 ≤ lambda) (hlarge : D+2*M < lambda)
    (hq : 4*(lambda^5 : Nat) + (D : Int) < q) :
    ¬ Mask q lambda allowed ((v.value lambda-(Atom.slot (0 : Fin 5) : Atom M).value lambda)%q) := by
  intro h
  rcases h with ⟨m,u,hm,_,he⟩
  let s : Atom M := .slot (0 : Fin 5)
  change (v.value lambda-s.value lambda)%q = _ at he
  have hb (z : Atom M) : z.value lambda ≤ (lambda^5 : Nat) :=
    atom_bound (lambda:=lambda) (by omega) (by omega) z
  have hmu := hb m
  have hsu := hb s
  have huu := hb u
  have hvu := hb v
  have hmn := atom_nonneg (lambda:=lambda) m
  have hsn := atom_nonneg (lambda:=lambda) s
  have hun := atom_nonneg (lambda:=lambda) u
  have hvn := atom_nonneg (lambda:=lambda) v
  have heq := no_wrap (a:=v.value lambda-s.value lambda) (b:=u.value lambda-m.value lambda)
    (q:=q) (by omega) (by omega) (by omega) he
  have hs : s.kind=1 := rfl
  exact old_minus_sentinel Atom.kind (Atom.value lambda) (D : Int)
    (by omega) atom_nonneg (atom_gap hl hlarge) atom_same_high v s u m hv
    (by omega) (by unfold Atom.isMarker at hm; omega) (by unfold Atom.isMarker at hm; omega) heq

#print axioms atom_gap
#print axioms atom_high_injective
#print axioms literal_mask_small_zero
#print axioms literal_mask_diff_lifts
#print axioms literal_mask_forbidden_pair
#print axioms literal_mask_old_sentinel
#print axioms noRoot_forces_bad
#print axioms both_bad_on_zero
#print axioms no_wrap
#print axioms two_sum_tags
#print axioms small_mask_zero
#print axioms small_difference_same_old_copy
#print axioms old_minus_sentinel
#print axioms top_block_cancel
#print axioms radix_cover
end DensityReview88
