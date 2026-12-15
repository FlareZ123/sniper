import Std

/-! Exact finite classification for the six-element triple-sum equality
case. The general collision-lattice reduction and affine normalization
are mathematical proofs in the associated manuscript. No native_decide. -/
namespace BajnokReview7

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def witness (x : Fin 11) : Prop :=
  x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 4 ∨ x = 5 ∨ x = 7
instance (x : Fin 11) : Decidable (witness x) := by unfold witness; infer_instance

def occurs (s : Fin 11) : Prop :=
  ∃ x y z : Fin 11, witness x ∧ witness y ∧ witness z ∧
    x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x+y+z = s
instance (s : Fin 11) : Decidable (occurs s) := by unfold occurs; infer_instance

def count (P : Fin 11 → Prop) [DecidablePred P] : Nat :=
  ((List.finRange 11).filter fun x => decide (P x)).length

theorem literal_image : ∀ s : Fin 11, occurs s ↔ s ≠ 4 := by decide
theorem literal_equality :
    count witness = 6 ∧ count occurs = 10 ∧
    count occurs = 3*(count witness - 3)+1 ∧ count occurs < 11 := by decide

def IsAP (a d : Fin 11) : Prop :=
  d ≠ 0 ∧ ∀ x : Fin 11, witness x ↔
    ∃ i : Fin 6, a + (⟨i.val, by omega⟩ : Fin 11)*d = x
instance (a d : Fin 11) : Decidable (IsAP a d) := by unfold IsAP; infer_instance
theorem literal_not_AP : ¬ ∃ a d : Fin 11, IsAP a d := by decide

/-- All 20 unordered triples of indices; the ordering is only a way
to list every distinct triple exactly once. -/
def triples : List (Fin 6 × Fin 6 × Fin 6) :=
  [(0,1,2),(0,1,3),(0,1,4),(0,1,5),(0,2,3),(0,2,4),(0,2,5),
   (0,3,4),(0,3,5),(0,4,5),(1,2,3),(1,2,4),(1,2,5),(1,3,4),
   (1,3,5),(1,4,5),(2,3,4),(2,3,5),(2,4,5),(3,4,5)]

theorem triples_complete : ∀ i j k : Fin 6,
    (i,j,k) ∈ triples ↔ i < j ∧ j < k := by decide

def image (p : Nat) (f : Fin 6 → Nat) : List Nat :=
  triples.map fun q => (f q.1 + f q.2.1 + f q.2.2) % p

theorem image_exact (p : Nat) (f : Fin 6 → Nat) (s : Nat) :
    s ∈ image p f ↔ ∃ i j k : Fin 6, i < j ∧ j < k ∧
      (f i+f j+f k)%p = s := by
  constructor
  · intro hs
    unfold image at hs
    obtain ⟨⟨i,j,k⟩,hm,he⟩ := List.mem_map.mp hs
    have hh := (triples_complete i j k).mp hm
    exact ⟨i,j,k,hh.1,hh.2,he⟩
  · rintro ⟨i,j,k,hij,hjk,he⟩
    unfold image
    exact List.mem_map.mpr ⟨(i,j,k),(triples_complete i j k).mpr ⟨hij,hjk⟩,he⟩

def norm (a b c d : Nat) (i : Fin 6) : Nat :=
  match i.val with
  | 0 => 0
  | 1 => 1
  | 2 => a
  | 3 => b
  | 4 => c
  | _ => d

def card3 (p a b c d : Nat) : Nat :=
  (image p (norm a b c d)).eraseDups.length

def normList (a b c d : Nat) : List Nat := [0,1,a,b,c,d]
def standard : List Nat := [0,1,2,3,4,5]
def exception : List Nat := [0,1,2,4,5,7]

/-- Literal set equality with an affine image of the specified base. -/
def Orbit (p : Nat) (base : List Nat) (a b c d : Nat) : Prop :=
  ∃ x u : Fin p, u.val ≠ 0 ∧ ∀ z : Fin p,
    z.val ∈ normList a b c d ↔
    z.val ∈ base.map (fun v => (x.val + u.val*v)%p)
instance (p : Nat) (base : List Nat) (a b c d : Nat) :
    Decidable (Orbit p base a b c d) := by unfold Orbit; infer_instance

/-- Exhausts all ordered choices of four additional residues after
normalizing two distinct elements to 0 and 1. -/
theorem classify11 : ∀ a b c d : Fin 11,
    2 ≤ a.val → a < b → b < c → c < d →
    card3 11 a.val b.val c.val d.val = 10 →
    Orbit 11 standard a.val b.val c.val d.val ∨
    Orbit 11 exception a.val b.val c.val d.val := by decide

theorem classify13 : ∀ a b c d : Fin 13,
    2 ≤ a.val → a < b → b < c → c < d →
    card3 13 a.val b.val c.val d.val = 10 →
    Orbit 13 standard a.val b.val c.val d.val := by decide

/-- Bound 32/sqrt(6) < 14, in integral form. -/
theorem rank_five_det_bound (D : Nat) (h : 6*D*D ≤ 1024) : D ≤ 13 := by
  by_cases hd : D ≤ 13
  · exact hd
  · have hd' : 14 ≤ D := by omega
    have hm : 14*14 ≤ D*D := Nat.mul_le_mul hd' hd'
    have h6 : 6*(14*14) ≤ 6*(D*D) := Nat.mul_le_mul_left 6 hm
    have h6' : 6*(D*D) ≤ 1024 := by simpa [Nat.mul_assoc] using h
    have impossible := Nat.le_trans h6 h6'
    omega

/-- With >= r+1 nonzero minors each divisible by a prime q>=11,
the Hadamard/Cauchy--Binet volume bound is impossible for r<=4. -/
theorem lower_rank_no_large_prime (r q : Nat)
    (hr : 1 ≤ r ∧ r ≤ 4) (hq : 11 ≤ q) :
    4^r < (r+1)*q*q := by
  have h := Nat.mul_le_mul hq hq
  have h' : (r+1)*(11*11) ≤ (r+1)*(q*q) := Nat.mul_le_mul_left _ h
  have hr' : r=1 ∨ r=2 ∨ r=3 ∨ r=4 := by omega
  have hk : 4^r < (r+1)*(11*11) := by
    rcases hr' with h1|h2|h3|h4 <;> subst r <;> decide
  have h'' : 4^r < (r+1)*(q*q) := Nat.lt_of_lt_of_le hk h'
  simpa [Nat.mul_assoc] using h''

/-- Equality of sums for same rank in the six-element subset order
forces all adjacent gaps equal. The rank-chain reduction is in prose. -/
theorem gap_identity (a b c d e f : Int)
    (h1 : a+b+e = a+c+d) (h2 : a+b+f = a+c+e)
    (h3 : a+c+e = b+c+d) (h4 : a+c+f = a+d+e) :
    b-a = c-b ∧ c-b = d-c ∧ d-c = e-d ∧ e-d = f-e := by omega

def witness17 (x : Fin 17) : Prop :=
  x=0 ∨ x=1 ∨ x=2 ∨ x=4 ∨ x=10 ∨ x=12 ∨ x=13 ∨ x=14
instance (x : Fin 17) : Decidable (witness17 x) := by unfold witness17; infer_instance

def occurs17 (s : Fin 17) : Prop :=
  ∃ x y z : Fin 17, witness17 x ∧ witness17 y ∧ witness17 z ∧
    x≠y ∧ x≠z ∧ y≠z ∧ x+y+z=s
instance (s : Fin 17) : Decidable (occurs17 s) := by unfold occurs17; infer_instance

def count17 (P : Fin 17 → Prop) [DecidablePred P] : Nat :=
  ((List.finRange 17).filter fun x => decide (P x)).length

theorem literal17_image : ∀ s : Fin 17, occurs17 s ↔ s≠4 := by decide
theorem literal17_equality :
    count17 witness17 = 8 ∧ count17 occurs17 = 16 ∧
    count17 occurs17 = 3*(count17 witness17 - 3)+1 ∧ count17 occurs17 < 17 := by decide

def IsAP17 (a d : Fin 17) : Prop :=
  d≠0 ∧ ∀ x : Fin 17, witness17 x ↔
    ∃ i : Fin 8, a+(⟨i.val, by omega⟩ : Fin 17)*d=x
instance (a d : Fin 17) : Decidable (IsAP17 a d) := by unfold IsAP17; infer_instance
theorem literal17_not_AP : ¬∃ a d : Fin 17, IsAP17 a d := by decide

/-- All squared cutoff calculations used in the small-case reduction. -/
theorem small_cutoffs :
    4^5 < 6*14^2 ∧ 6^6 < 7*82^2 ∧
    6^7 < 8*188^2 ∧ 6^6 = 216^2 ∧
    13 < 11^2 ∧ 81 < 17^2 ∧ 187 < 17^2 ∧ 216 < 19^2 := by decide

#print axioms literal17_image
#print axioms literal17_equality
#print axioms literal17_not_AP
#print axioms small_cutoffs

#print axioms literal_image
#print axioms literal_equality
#print axioms literal_not_AP
#print axioms triples_complete
#print axioms image_exact
#print axioms classify11
#print axioms classify13
#print axioms rank_five_det_bound
#print axioms lower_rank_no_large_prime
#print axioms gap_identity
end BajnokReview7
