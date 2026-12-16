import Std

namespace Sumset115
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

-- Exact separation of a highest nonzero progression block in a relation
-- of at most six signed elements. c is the start coefficient, d the step
-- coefficient, R the entire lower-block contribution. L is the block length.
theorem block_separation (a h L M c d R : Int)
    (hL : 0 ≤ L) (hM : 0 ≤ M) (hh : h > 12*(M+1))
    (ha : a > 12*(L*h+M+1))
    (hc1 : -6 ≤ c) (hc2 : c ≤ 6)
    (hd1 : -6*L ≤ d) (hd2 : d ≤ 6*L)
    (hR1 : -6*M ≤ R) (hR2 : R ≤ 6*M)
    (hz : c*a+d*h+R=0) : c=0 ∧ d=0 := by
  have hhp : 0 < h := by omega
  have hLh := Int.mul_nonneg hL (show 0 ≤ h by omega)
  have hap : 0 < a := by omega
  have hdl := Int.mul_nonneg (show 0 ≤ d+6*L by omega) (show 0 ≤ h by omega)
  have hdu := Int.mul_nonneg (show 0 ≤ 6*L-d by omega) (show 0 ≤ h by omega)
  have hcz : c=0 := by
    by_cases h0 : c=0
    · exact h0
    · exfalso
      by_cases hp : 1 ≤ c
      · have hb := Int.mul_nonneg (show 0 ≤ c-1 by omega) (show 0 ≤ a by omega)
        grind
      · have hb := Int.mul_nonneg (show 0 ≤ -c-1 by omega) (show 0 ≤ a by omega)
        grind
  have hdz : d=0 := by
    by_cases h0 : d=0
    · exact h0
    · exfalso
      by_cases hp : 1 ≤ d
      · have hb := Int.mul_nonneg (show 0 ≤ d-1 by omega) (show 0 ≤ h by omega)
        grind
      · have hb := Int.mul_nonneg (show 0 ≤ -d-1 by omega) (show 0 ≤ h by omega)
        grind
  exact ⟨hcz,hdz⟩

-- A small integer remainder cannot cancel a nonzero multiple of a positive
-- base. This also supplies the no-wrap fact for a large prime modulus.
theorem small_multiple (q k r : Int) (hq : 0 < q)
    (hr1 : -q < r) (hr2 : r < q) (h : q*k+r=0) : k=0 ∧ r=0 := by
  have hk : k=0 := by
    by_cases h0 : k=0
    · exact h0
    · exfalso
      by_cases hp : 1 ≤ k
      · have hb := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ k-1 by omega)
        grind
      · have hb := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ -k-1 by omega)
        grind
  exact ⟨hk,by grind⟩

-- Balanced digit elimination, with exactly the five high slots from the
-- manuscript: lambda, lambda^2, lambda^3, lambda^4, lambda^5.
theorem high_slot_cancel (q r c1 c2 c3 c4 c5 : Int)
    (hq : 4 < q) (hr1 : -q < r) (hr2 : r < q)
    (h11 : -4 ≤ c1) (h12 : c1 ≤ 4) (h21 : -4 ≤ c2) (h22 : c2 ≤ 4)
    (h31 : -4 ≤ c3) (h32 : c3 ≤ 4) (h41 : -4 ≤ c4) (h42 : c4 ≤ 4)
    (h : q*c1+q^2*c2+q^3*c3+q^4*c4+q^5*c5+r=0) :
    r=0 ∧ c1=0 ∧ c2=0 ∧ c3=0 ∧ c4=0 ∧ c5=0 := by
  have h0 := small_multiple q (c1+q*c2+q^2*c3+q^3*c4+q^4*c5) r (by omega) hr1 hr2 (by grind)
  have h1 := small_multiple q (c2+q*c3+q^2*c4+q^3*c5) c1 (by omega) (by omega) (by omega) (by grind)
  have h2 := small_multiple q (c3+q*c4+q^2*c5) c2 (by omega) (by omega) (by omega) (by grind)
  have h3 := small_multiple q (c4+q*c5) c3 (by omega) (by omega) (by omega) (by grind)
  have h4 := small_multiple q c5 c4 (by omega) (by omega) (by omega) (by grind)
  exact ⟨h0.2,h1.2,h2.2,h3.2,h4.2,h4.1⟩

-- The root-star combinatorics in the free e-coordinate group. Two distinct
-- roots whose difference is a root must share a positive or negative index.
def root (i j k : Nat) : Int := (if k=i then 1 else 0)-(if k=j then 1 else 0)

theorem root_star_pair (i j u v s t : Nat)
    (hij : i≠j) (huv : u≠v) (hst : s≠t)
    (h : ∀ k, root i j k-root u v k=root s t k) : i=u ∨ j=v := by
  by_cases hi : i=u
  · exact Or.inl hi
  by_cases hj : j=v
  · exact Or.inr hj
  exfalso
  have hI := h i
  have hV := h v
  have hJ := h j
  have hU := h u
  simp only [root] at hI hV hJ hU
  grind

-- A root family with pairwise shared endpoint in the correct orientation
-- cannot switch between the two kinds of stars after two distinct roots.
theorem common_positive (i j k u v : Nat) (hjk : j≠k)
    (h1 : i=u ∨ j=v) (h2 : i=u ∨ k=v) : i=u := by grind

theorem common_negative (i j k u v : Nat) (hik : i≠k)
    (h1 : i=u ∨ j=v) (h2 : k=u ∨ j=v) : j=v := by grind

-- Exact rootability implication used in the mask obstruction. Work in a
-- group represented as integers modulo q, with P as a residue projection.
def rootable (P R : Int → Prop) (q : Int) : Prop :=
  ∃ p, P p ∧ ∀ x, P x → R ((x-p)%q)
def goodShift (P R : Int → Prop) (q c : Int) : Prop :=
  ∀ x, P x → R ((x+c)%q)

theorem good_shift_root (P R : Int → Prop) (q b c : Int)
    (_hq : 0 < q) (hb : P b) (hzero : (b+c)%q=0)
    (hgood : goodShift P R q c) : rootable P R q := by
  refine ⟨b,hb,?_⟩
  intro x hx
  have h := hgood x hx
  have he : (x+c)%q=(x-b)%q := by
    calc
      (x+c)%q = ((x-b)+(b+c))%q := by congr 1 <;> omega
      _ = ((x-b)%q+(b+c)%q)%q := Int.add_emod _ _ _
      _ = (x-b)%q := by simp [hzero]
  rwa [he] at h

theorem residue_zero_bad (P Q R : Int → Prop) (q b c : Int)
    (hq : 0 < q) (hb : P b) (hc : Q c) (hzero : (b+c)%q=0)
    (hP : ¬ rootable P R q) (hQ : ¬ rootable Q R q) :
    ¬ goodShift P R q c ∧ ¬ goodShift Q R q b := by
  constructor
  · intro h; exact hP (good_shift_root P R q b c hq hb hzero h)
  · intro h; exact hQ (good_shift_root Q R q c b hq hc (by simpa [Int.add_comm] using hzero) h)

-- The first one at or after a cutoff is unique.
def firstOneAfter (y : Nat → Bool) (t j : Nat) : Prop :=
  t ≤ j ∧ y j = true ∧ ∀ k, t ≤ k → k < j → y k = false

theorem first_one_unique (y : Nat → Bool) (t i j : Nat)
    (hi : firstOneAfter y t i) (hj : firstOneAfter y t j) : i=j := by
  rcases hi with ⟨hit,hiy,hip⟩
  rcases hj with ⟨hjt,hjy,hjp⟩
  by_cases h : i=j
  · exact h
  · exfalso
    by_cases hl : i<j
    · have h := hjp i hit hl; simp [hiy] at h
    · have h := hip j hjt (by omega); simp [hjy] at h

-- Each point in a deterministic residue chain is covered by one sparse
-- radix digit and one element of the length-L arithmetic progression.
theorem radix_cover (m L : Nat) (hL : 0<L) : ∃ k p, m=k*L+p ∧ p<L := by
  refine ⟨m/L,m%L,?_,Nat.mod_lt _ hL⟩
  have h := Nat.mod_add_div m L
  simpa [Nat.mul_comm, Nat.add_comm] using h.symm

theorem entropy_radius_exact : (15:Nat)^15 > 2^56 := by decide

-- Literal source-level characteristic-function definitions. The half-open
-- prefix differs from the paper's inclusive convention by at most one point.
def sumset (B C : Nat → Bool) (n : Nat) : Bool :=
  (List.range (n+1)).any fun b => B b && C (n-b)

theorem sumset_spec (B C : Nat → Bool) (n : Nat) :
    sumset B C n=true ↔ ∃ b c, B b=true ∧ C c=true ∧ b+c=n := by
  simp only [sumset, List.any_eq_true, List.mem_range, Bool.and_eq_true]
  constructor
  · rintro ⟨b,hb,hB,hC⟩
    exact ⟨b,n-b,hB,hC,by omega⟩
  · rintro ⟨b,c,hB,hC,hs⟩
    refine ⟨b,by omega,hB,?_⟩
    have he : n-b=c := by omega
    rw [he]
    exact hC

def symDiff (A B : Nat → Bool) (n : Nat) : Bool := xor (A n) (B n)

def prefixCount (A : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => prefixCount A n + if A n then 1 else 0

def densityZero (A : Nat → Bool) : Prop :=
  ∀ k : Nat, 0<k → ∃ N, ∀ n, N≤n → k*prefixCount A n≤n

def nontrivial (A : Nat → Bool) : Prop :=
  ∃ i j, i≠j ∧ A i=true ∧ A j=true

def reducible (A : Nat → Bool) : Prop :=
  ∃ B C : Nat → Bool, nontrivial B ∧ nontrivial C ∧ densityZero (symDiff A (sumset B C))

def irreducible (A : Nat → Bool) : Prop := ¬ reducible A

theorem source_statement (A : Nat → Bool) : irreducible A ↔
    ∀ B C : Nat → Bool, nontrivial B → nontrivial C → ¬ densityZero (symDiff A (sumset B C)) := by
  constructor
  · intro h B C hB hC hD; exact h ⟨B,C,hB,hC,hD⟩
  · intro h hR; rcases hR with ⟨B,C,hB,hC,hD⟩; exact h B C hB hC hD

theorem inclusive_prefix (A : Nat → Bool) (n : Nat) :
    prefixCount A n≤prefixCount A (n+1) ∧ prefixCount A (n+1)≤prefixCount A n+1 := by
  simp only [prefixCount]
  cases A n <;> simp <;> omega

section Weighted
variable {F : Type} [CommRing F]

def sumN (f : Nat → F) : Nat → F
  | 0 => 0
  | n+1 => sumN f n+f n

theorem sumN_ext (f g : Nat → F) (N : Nat) (h : ∀ k, k<N → f k=g k) :
    sumN f N=sumN g N := by
  induction N with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun k hk => h k (by omega)),h n (by omega)]

theorem summation_parts (w e : Nat → F) (N : Nat) :
    sumN (fun k => w k*e k) N =
      w N*sumN e N + sumN (fun k => (w k-w (k+1))*sumN e (k+1)) N := by
  induction N with
  | zero => simp [sumN]; grind
  | succ n ih =>
    simp only [sumN,ih]
    grind

-- The exact identity when the prefix-count envelope is affine in the
-- number of indices. Using sumN of a constant avoids assumptions about casts.
theorem affine_parts (w : Nat → F) (eps B : F) (N : Nat) :
    w N*(sumN (fun _ => eps) N+B) +
      sumN (fun k => (w k-w (k+1))*(sumN (fun _ => eps) (k+1)+B)) N =
      eps*sumN w N+B*w 0 := by
  induction N with
  | zero => simp [sumN]; grind
  | succ n ih =>
    change w (n+1)*(sumN (fun _ => eps) n+eps+B) +
      (sumN (fun k => (w k-w (k+1))*(sumN (fun _ => eps) (k+1)+B)) n +
        (w n-w (n+1))*(sumN (fun _ => eps) n+eps+B)) =
      eps*(sumN w n+w n)+B*w 0
    grind

theorem sumN_const (eps : F) (N : Nat) : sumN (fun _ => eps) N=(N:F)*eps := by
  induction N with
  | zero => simp [sumN]; grind
  | succ n ih =>
    simp only [sumN,ih]
    grind
end Weighted

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

theorem sumN_le (f g : Nat → F) (N : Nat) (h : ∀ k, k<N → f k≤g k) :
    sumN f N≤sumN g N := by
  induction N with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN]
    have hp := ih (fun k hk => h k (by omega))
    have hq := h n (by omega)
    grind

theorem weighted_affine_lower (w e : Nat → F) (eps B : F) (N : Nat)
    (hw : 0 ≤ w N) (hm : ∀ k, k<N → w (k+1)≤w k)
    (hcount : ∀ k, k≤N → sumN (fun _ => eps) k+B≤sumN e k) :
    eps*sumN w N+B*w 0≤sumN (fun k => w k*e k) N := by
  rw [summation_parts,← affine_parts w eps B N]
  have h0 := OrderedRing.mul_nonneg hw (show 0 ≤ sumN e N-(sumN (fun _ => eps) N+B) by have h := hcount N (by omega); grind)
  have h1 := sumN_le (fun k => (w k-w (k+1))*(sumN (fun _ => eps) (k+1)+B)) (fun k => (w k-w (k+1))*sumN e (k+1)) N (by
    intro k hk
    have h := hcount (k+1) (by omega)
    have h' := hm k hk
    have hm' := OrderedRing.mul_nonneg (show 0 ≤ w k-w (k+1) by grind) (show 0 ≤ sumN e (k+1)-(sumN (fun _ => eps) (k+1)+B) by grind)
    grind)
  grind

theorem weighted_affine_upper (w e : Nat → F) (eps B : F) (N : Nat)
    (hw : 0 ≤ w N) (hm : ∀ k, k<N → w (k+1)≤w k)
    (hcount : ∀ k, k≤N → sumN e k≤sumN (fun _ => eps) k+B) :
    sumN (fun k => w k*e k) N≤eps*sumN w N+B*w 0 := by
  rw [summation_parts,← affine_parts w eps B N]
  have h0 := OrderedRing.mul_nonneg hw (show 0 ≤ sumN (fun _ => eps) N+B-sumN e N by have h := hcount N (by omega); grind)
  have h1 := sumN_le (fun k => (w k-w (k+1))*sumN e (k+1)) (fun k => (w k-w (k+1))*(sumN (fun _ => eps) (k+1)+B)) N (by
    intro k hk
    have h := hcount (k+1) (by omega)
    have h' := hm k hk
    have hm' := OrderedRing.mul_nonneg (show 0 ≤ w k-w (k+1) by grind) (show 0 ≤ sumN (fun _ => eps) (k+1)+B-sumN e (k+1) by grind)
    grind)
  grind

-- The cutoff envelope epsilon*(n-A) is below any nonnegative prefix count
-- when n<A, and below epsilon*n for n>=A. All arithmetic is generic.
theorem cutoff_lower (n A eps C : F) (_hn : 0 ≤ n) (hA : 0 ≤ A)
    (he : 0 ≤ eps) (hC : 0 ≤ C) (h : A≤n → eps*n≤C) :
    eps*n-eps*A≤C := by
  by_cases hle : A≤n
  · have hh := h hle
    have hp := OrderedRing.mul_nonneg he hA
    grind
  · have hp := OrderedRing.mul_nonneg he (show 0 ≤ A-n by grind)
    grind

theorem cutoff_upper (n A eps C : F) (hn : 0 ≤ n) (hA : 0 ≤ A)
    (he : 0 ≤ eps) (hC : C≤n) (h : A≤n → C≤eps*n) : C≤eps*n+A := by
  by_cases hle : A≤n
  · have hh := h hle
    grind
  · have hp := OrderedRing.mul_nonneg he hn
    grind

-- If W(N)>=2*A*w(0), a uniform lower prefix density eps forces weighted
-- density at least eps/2, in denominator-cleared form.
theorem cutoff_selection (W E A w0 eps : F) (he : 0 ≤ eps)
    (hW : 2*A*w0≤W) (hE : eps*W-eps*A*w0≤E) : eps*W≤2*E := by
  have hp := OrderedRing.mul_nonneg he (show 0 ≤ W-2*A*w0 by grind)
  grind

end Ordered
end Sumset115

#print axioms Sumset115.block_separation
#print axioms Sumset115.small_multiple
#print axioms Sumset115.high_slot_cancel
#print axioms Sumset115.root_star_pair
#print axioms Sumset115.common_positive
#print axioms Sumset115.common_negative
#print axioms Sumset115.good_shift_root
#print axioms Sumset115.residue_zero_bad
#print axioms Sumset115.first_one_unique
#print axioms Sumset115.radix_cover
#print axioms Sumset115.entropy_radius_exact
#print axioms Sumset115.summation_parts
#print axioms Sumset115.affine_parts
#print axioms Sumset115.sumN_const
#print axioms Sumset115.weighted_affine_lower
#print axioms Sumset115.weighted_affine_upper
#print axioms Sumset115.cutoff_lower
#print axioms Sumset115.cutoff_upper
#print axioms Sumset115.cutoff_selection

#print axioms Sumset115.sumset_spec
#print axioms Sumset115.source_statement
#print axioms Sumset115.inclusive_prefix
