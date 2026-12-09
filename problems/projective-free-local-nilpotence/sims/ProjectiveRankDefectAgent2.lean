import Std

/- Arithmetic and finite-choice core of the guarded-retract rank-defect theorem.
   Algebraic construction of the projectors, nilpotent residual and universal
   property are proved in the accompanying manuscript, not assumed formalized. -/
namespace ProjectiveRankDefectAgent2

-- A list of ranks has one contribution for each parameter assignment.
def fibreCount (q k : Nat) (rs : List Nat) : Nat :=
  (rs.map (fun h => q ^ (k*h))).sum

def zeroCount : List Nat → Nat
  | [] => 0
  | h :: hs => (if h = 0 then 1 else 0) + zeroCount hs

def positiveCount (q k : Nat) : List Nat → Nat
  | [] => 0
  | h :: hs => (if h = 0 then 0 else q ^ (k*(h-1))) + positiveCount q k hs

theorem fibre_split (q k : Nat) (rs : List Nat) :
    fibreCount q k rs = zeroCount rs + q^k * positiveCount q k rs := by
  induction rs with
  | nil => simp [fibreCount, zeroCount, positiveCount]
  | cons h hs ih =>
    simp only [fibreCount, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    by_cases hz : h = 0
    · subst h
      simp [zeroCount, positiveCount, Nat.add_assoc]
    · have hpos : 0 < h := Nat.pos_of_ne_zero hz
      have he : k*h = k + k*(h-1) := by
        have h1 : h = 1 + (h-1) := by omega
        calc
          k*h = k*(1+(h-1)) := congrArg (fun t => k*t) h1
          _ = k+k*(h-1) := by rw [Nat.mul_add, Nat.mul_one]
      rw [he, Nat.pow_add]
      simp only [zeroCount, positiveCount, if_neg hz, Nat.zero_add, Nat.mul_add]
      omega

theorem zeroCount_le (rs : List Nat) : zeroCount rs ≤ rs.length := by
  induction rs with
  | nil => simp [zeroCount]
  | cons h hs ih =>
    by_cases hz : h = 0 <;> simp [zeroCount, hz] <;> omega

theorem zeroCount_pos {rs : List Nat} (h0 : 0 ∈ rs) : 0 < zeroCount rs := by
  induction rs with
  | nil => simp at h0
  | cons h hs ih =>
    simp only [List.mem_cons] at h0
    by_cases hz : h = 0
    · simp [zeroCount, hz]; omega
    · have hh : 0 ∈ hs := h0.resolve_left (by omega)
      simp [zeroCount, hz, ih hh]

theorem zeroCount_lt_of_positive {rs : List Nat} {h : Nat}
    (hh : h ∈ rs) (hp : 0 < h) : zeroCount rs < rs.length := by
  induction rs with
  | nil => simp at hh
  | cons r rs ih =>
    simp only [List.mem_cons] at hh
    by_cases hr : r = 0
    · have hh' : h ∈ rs := hh.resolve_left (by omega)
      have := ih hh'
      simp [zeroCount, hr]; omega
    · have := zeroCount_le rs
      simp [zeroCount, hr]; omega

theorem positiveCount_pos {q k : Nat} (hq : 0 < q) {rs : List Nat}
    {h : Nat} (hh : h ∈ rs) (hp : 0 < h) : 0 < positiveCount q k rs := by
  induction rs with
  | nil => simp at hh
  | cons r rs ih =>
    simp only [List.mem_cons] at hh
    by_cases hr : r = 0
    · have hh' : h ∈ rs := hh.resolve_left (by omega)
      simp [positiveCount, hr, ih hh']
    · have hpow : 0 < q ^ (k*(r-1)) := Nat.pow_pos hq
      simp [positiveCount, hr]; omega

-- The exact residue obstruction: a positive residue below q^k and at least one
-- higher block forbid *every* q-power, even powers not divisible by dim A.
theorem not_power_of_block {q k z w : Nat} (hq : 1 < q)
    (hz : 0 < z) (hz' : z < q^k) (hw : 0 < w) :
    ∀ t : Nat, z + q^k*w ≠ q^t := by
  intro t he
  have hw1 : 1 ≤ w := hw
  have hl : q^k ≤ q^k*w := by
    simpa using Nat.mul_le_mul_left (q^k) hw1
  by_cases ht : t < k
  · have hlt : q^t < q^k := Nat.pow_lt_pow_right hq ht
    omega
  · obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show k ≤ t by omega)
    rw [hj, Nat.pow_add] at he
    have hm := congrArg (fun a : Nat => a % q^k) he
    simp only [Nat.add_mul_mod_self_left, Nat.mul_mod_right] at hm
    rw [Nat.mod_eq_of_lt hz'] at hm
    omega

-- If the finite parameter list contains both a zero-rank and a positive-rank
-- fibre, k >= d*r makes its cardinality incompatible with any free rank.
theorem fibre_not_power {q d r k : Nat} (hq : 1 < q) (hk : d*r ≤ k)
    {rs : List Nat} (hlen : rs.length = q^(d*r))
    (hzero : 0 ∈ rs) {h : Nat} (hmem : h ∈ rs) (hpos : 0 < h) :
    ∀ t : Nat, fibreCount q k rs ≠ q^t := by
  have h0 := zeroCount_pos hzero
  have h1 := zeroCount_lt_of_positive hmem hpos
  rw [hlen] at h1
  have h2 : zeroCount rs < q^k :=
    Nat.lt_of_lt_of_le h1 (Nat.pow_le_pow_right (by omega) hk)
  have hp := positiveCount_pos (show 0 < q by omega) hmem hpos (k:=k)
  rw [fibre_split]
  exact not_power_of_block hq h0 h2 hp

theorem one_fibre_lower {q k : Nat} {rs : List Nat} {h : Nat}
    (hh : h ∈ rs) : q^(k*h) ≤ fibreCount q k rs := by
  induction rs with
  | nil => simp at hh
  | cons r rs ih =>
    simp only [List.mem_cons] at hh
    simp only [fibreCount, List.map_cons, List.sum_cons]
    rcases hh with he | hm
    · subst r; omega
    · have hi := ih hm
      simp only [fibreCount] at hi
      omega

-- A g-generator algebra has at most q^(d*g) homomorphisms into a d-dimensional
-- algebra over F_q. The inequality implies the exact integer exponent bound.
theorem generator_exponent_bound {q k h d g : Nat} (hq : 1 < q)
    {rs : List Nat} (hh : h ∈ rs) (upper : fibreCount q k rs ≤ q^(d*g)) :
    k*h ≤ d*g := by
  exact (Nat.pow_le_pow_iff_right hq).mp (Nat.le_trans (one_fibre_lower hh) upper)

-- Enumeration of independent choices in each of k coordinates.
def tuples {A : Type} (xs : List A) : Nat → List (List A)
  | 0 => [[]]
  | k+1 => xs.flatMap (fun x => (tuples xs k).map (fun ys => x::ys))

theorem sum_constant {A : Type} (xs : List A) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem length_tuples {A : Type} (xs : List A) (k : Nat) :
    (tuples xs k).length = xs.length^k := by
  induction k with
  | zero => simp [tuples]
  | succ k ih =>
    simp only [tuples, List.length_flatMap, List.length_map, ih]
    rw [sum_constant, Nat.pow_succ, Nat.mul_comm]

-- A disjoint union of parameter-labelled independent choices has the sum of
-- the fibre lengths; labels are retained, so distinct parameters are distinct.
def labelledChoices {A B : Type} (params : List A) (fixed : A → List B) (k : Nat) : List (A × List B) :=
  params.flatMap (fun a => (tuples (fixed a) k).map (fun zs => (a,zs)))

theorem length_labelledChoices {A B : Type} (params : List A) (fixed : A → List B) (k : Nat) :
    (labelledChoices params fixed k).length = (params.map (fun a => (fixed a).length^k)).sum := by
  simp [labelledChoices, List.length_flatMap, length_tuples]

#print axioms fibre_split
#print axioms fibre_not_power
#print axioms generator_exponent_bound
#print axioms length_labelledChoices
end ProjectiveRankDefectAgent2
