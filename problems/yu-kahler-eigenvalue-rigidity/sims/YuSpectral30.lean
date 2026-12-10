import Std
open Lean.Grind
namespace YuSpectral30
set_option warningAsError true
set_option maxHeartbeats 0

-- The actual raising, lowering and weight actions on a square-zero variable.
def raise {R : Type u} [CommRing R] (p : R × R) : R × R := (0,p.1)
def lower {R : Type u} [CommRing R] (p : R × R) : R × R := (p.2,0)
def weight {R : Type u} [CommRing R] (p : R × R) : R × R := (p.1,-p.2)
def subV {R : Type u} [CommRing R] (p q : R × R) : R × R := (p.1-q.1,p.2-q.2)
def smul {R : Type u} [CommRing R] (a : R) (p : R × R) : R × R := (a*p.1,a*p.2)

theorem local_fe {R : Type u} [CommRing R] (p : R × R) :
  subV (lower (raise p)) (raise (lower p)) = weight p := by
  cases p; simp [subV,lower,raise,weight]; constructor <;> grind

theorem local_he {R : Type u} [CommRing R] (p : R × R) :
  subV (weight (raise p)) (raise (weight p)) = smul (-2) (raise p) := by
  cases p; simp [subV,weight,raise,smul]; constructor <;> grind

theorem local_hf {R : Type u} [CommRing R] (p : R × R) :
  subV (weight (lower p)) (lower (weight p)) = smul 2 (lower p) := by
  cases p; simp [subV,weight,lower,smul]; constructor <;> grind

-- Abstract propagation of annihilation through the Lie brackets.  The
-- product p on the right may be a fixed vector represented by a one-column
-- operator.  No commutativity of the operator ring is assumed.
def bracket {R : Type u} [Ring R] (a b : R) : R := a*b-b*a

theorem neg_mul_right {R : Type u} [Ring R] (a p : R) : (-a)*p=-(a*p) := by
  have h := congrArg (fun z : R => z*p) (Ring.neg_add_cancel a)
  rw [Semiring.right_distrib,Semiring.zero_mul] at h
  grind

theorem bracket_kills {R : Type u} [Ring R] (a b p : R) (ha : a*p=0) (hb : b*p=0) :
  bracket a b*p=0 := by
  unfold bracket
  rw [Ring.sub_eq_add_neg,Semiring.right_distrib,neg_mul_right,Semiring.mul_assoc,Semiring.mul_assoc,ha,hb,Semiring.mul_zero,Semiring.mul_zero]
  grind

theorem weighted_bracket_propagation {R : Type u} [Ring R]
    (E F H : Nat → R) (p : R)
    (h2 : ∀ z : R, 2*z=0 → z=0)
    (hFE : ∀ j, bracket (F 0) (E j)=H j)
    (hHE : ∀ j, bracket (H j) (E 1)=-(2*E (j+1)))
    (hHF : ∀ j, bracket (H j) (F 0)=2*F j)
    (he0 : E 0*p=0) (he1 : E 1*p=0) (hf0 : F 0*p=0) :
    ∀ j, E j*p=0 ∧ F j*p=0 ∧ H j*p=0 := by
  have he : ∀ j, E j*p=0 := by
    intro j
    induction j with
    | zero => exact he0
    | succ j ih =>
      have hz := bracket_kills (F 0) (E j) p hf0 ih
      rw [hFE] at hz
      have hw := bracket_kills (H j) (E 1) p hz he1
      rw [hHE,neg_mul_right,Semiring.mul_assoc] at hw
      apply h2
      grind
  intro j
  have hz := bracket_kills (F 0) (E j) p hf0 (he j)
  rw [hFE] at hz
  have hw := bracket_kills (H j) (F 0) p hz hf0
  rw [hHF,Semiring.mul_assoc] at hw
  exact ⟨he j,h2 _ hw,hz⟩

-- Scalar coordinate of a weighted vector moment; all dimensions may be used.
def moment {R : Type u} [CommRing R] (xs : List (R × R)) (k : Nat) : R :=
  (xs.map fun p => p.1^k * p.2).sum

def eliminate {R : Type u} [CommRing R] (a : R) (xs : List (R × R)) : List (R × R) :=
  xs.map fun p => (p.1,(p.1-a)*p.2)

theorem elimination_identity {R : Type u} [CommRing R] (a : R) (xs : List (R × R)) (k : Nat) :
  moment (eliminate a xs) k = moment xs (k+1) - a*moment xs k := by
  induction xs with
  | nil => simp [moment,eliminate]; grind
  | cons p xs ih =>
    simp [moment,eliminate,List.map_cons,List.sum_cons,Semiring.pow_succ] at *
    grind

theorem distinct_eliminate {R : Type u} [CommRing R] (a : R) (xs : List (R × R))
  (h : xs.Pairwise (fun p q => p.1 ≠ q.1)) :
  (eliminate a xs).Pairwise (fun p q => p.1 ≠ q.1) := by
  induction xs with
  | nil => simp [eliminate]
  | cons p xs ih =>
    rw [List.pairwise_cons] at h
    simp only [eliminate,List.map_cons,List.pairwise_cons,List.mem_map]
    constructor
    · intro z hz
      obtain ⟨q,hq,rfl⟩ := hz
      exact h.1 q hq
    · exact ih h.2

theorem zero_moment {R : Type u} [CommRing R] (xs : List (R × R))
    (h : ∀ p ∈ xs, p.2=0) : moment xs 0=0 := by
  induction xs with
  | nil => simp [moment]
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [moment,Semiring.pow_zero] at ht ⊢
    grind

-- General Vandermonde separation, proved by eliminating one node, rather
-- than assuming a nonsingularity oracle for a finite instance.
theorem vandermonde_separate {R : Type u} [Field R] (xs : List (R × R))
  (h : xs.Pairwise (fun p q => p.1 ≠ q.1))
  (hm : ∀ k, k < xs.length → moment xs k = 0) :
  ∀ p ∈ xs, p.2 = 0 := by
  cases xs with
  | nil => simp
  | cons p xs =>
    have hp := List.pairwise_cons.mp h
    have hz : ∀ k, k < (eliminate p.1 xs).length → moment (eliminate p.1 xs) k = 0 := by
      intro k hk
      have hk' : k < xs.length := by simpa [eliminate] using hk
      have h0 := hm k (by simp; omega)
      have h1 := hm (k+1) (by simp; omega)
      have he := elimination_identity p.1 (p::xs) k
      rw [h0,h1] at he
      simp [moment,eliminate] at he ⊢
      grind
    have hel := vandermonde_separate (eliminate p.1 xs) (distinct_eliminate p.1 xs hp.2) hz
    have htail : ∀ q ∈ xs, q.2=0 := by
      intro q hq
      have hmem : (q.1,(q.1-p.1)*q.2) ∈ eliminate p.1 xs := by
        exact List.mem_map.mpr ⟨q,hq,rfl⟩
      have he := hel _ hmem
      have hne := hp.1 q hq
      simp at he
      grind
    have hsum := zero_moment xs htail
    have hfirst := hm 0 (by simp)
    have hp0 : p.2=0 := by
      simp [moment,Semiring.pow_zero] at hfirst hsum
      grind
    intro q hq
    rcases List.mem_cons.mp hq with hqp | hqtail
    · rw [hqp]; exact hp0
    · exact htail q hqtail
termination_by xs.length
decreasing_by simp_all [eliminate]

#print axioms neg_mul_right
#print axioms bracket_kills
#print axioms weighted_bracket_propagation
#print axioms local_fe
#print axioms local_he
#print axioms local_hf
#print axioms elimination_identity
#print axioms distinct_eliminate
#print axioms vandermonde_separate
end YuSpectral30
