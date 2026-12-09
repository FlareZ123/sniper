import Std
namespace UniformPaddingAgent24
variable {ι : Type}

-- A conformal relation is represented by nonnegative magnitudes of a
-- fixed sign pattern. This file checks the combinatorial selection and
-- padding steps; the finite-dimensional cone decomposition is analytic.
def mass (xs : List (ι → Nat)) (i : ι) : Nat :=
  match xs with
  | [] => 0
  | p :: ps => p i + mass ps i

theorem mass_append (xs ys : List (ι → Nat)) (i : ι) :
    mass (xs ++ ys) i = mass xs i + mass ys i := by
  induction xs with
  | nil => simp [mass]
  | cons p ps ih => simp [mass, ih, Nat.add_assoc]

theorem positive_piece (xs : List (ι → Nat)) (i : ι)
    (h : 0 < mass xs i) : ∃ p ∈ xs, 0 < p i := by
  induction xs with
  | nil => simp [mass] at h
  | cons p ps ih =>
    by_cases hp : 0 < p i
    · exact ⟨p, by simp, hp⟩
    · have hps : 0 < mass ps i := by simp [mass] at h; omega
      rcases ih hps with ⟨q,hq,hpos⟩
      exact ⟨q, by simp [hq], hpos⟩

theorem split_member {α : Type} (xs : List α) (p : α) (hp : p ∈ xs) :
    ∃ l r, xs = l ++ p :: r := by
  induction xs with
  | nil => simp at hp
  | cons a xs ih =>
    rcases List.mem_cons.mp hp with heq | hm
    · subst a; exact ⟨[],xs,rfl⟩
    · rcases ih hm with ⟨l,r,heq⟩
      exact ⟨a::l,r,by simp [heq]⟩

-- Keep at most one bounded conformal piece per deficient coordinate,
-- never using a piece more times than its original multiplicity.
theorem select_cover (req : List ι) (xs : List (ι → Nat)) (base : ι → Nat)
    (h : ∀ i ∈ req, 0 < base i + mass xs i) :
    ∃ ys : List (ι → Nat), ys.length ≤ req.length ∧
      (∀ p ∈ ys, p ∈ xs) ∧
      (∀ i, mass ys i ≤ mass xs i) ∧
      (∀ i ∈ req, 0 < base i + mass ys i) := by
  induction req generalizing xs base with
  | nil => exact ⟨[], by simp, by simp, by simp [mass], by simp⟩
  | cons i req ih =>
    have ht : ∀ j ∈ req, 0 < base j + mass xs j := fun j hj => h j (by simp [hj])
    by_cases hi : 0 < base i
    · rcases ih xs base ht with ⟨ys,hlen,hm,hle,hcov⟩
      refine ⟨ys, by simp; omega, hm, hle, ?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with heq | hmj
      · subst j; omega
      · exact hcov j hmj
    · have hp0 : 0 < mass xs i := by have := h i (by simp); omega
      rcases positive_piece xs i hp0 with ⟨p,hp,hpos⟩
      rcases split_member xs p hp with ⟨l,r,heq⟩
      let rem := l ++ r
      have hm0 : ∀ j, mass xs j = p j + mass rem j := by
        intro j; rw [heq]; simp [rem,mass_append,mass]; omega
      let base' : ι → Nat := fun j => base j + p j
      have ht' : ∀ j ∈ req, 0 < base' j + mass rem j := by
        intro j hj; have h0 := ht j hj; rw [hm0] at h0; simpa [base',Nat.add_assoc] using h0
      rcases ih rem base' ht' with ⟨ys,hlen,hm,hle,hcov⟩
      refine ⟨p::ys, by simp; omega, ?_, ?_, ?_⟩
      · intro q hq
        rcases List.mem_cons.mp hq with he | hq
        · subst q; exact hp
        · have hz := hm q hq
          simp [rem,List.mem_append] at hz
          rw [heq]
          rcases hz with hh | hh <;> simp [hh]
      · intro j; simp [mass,hm0]; exact hle j
      · intro j hj
        rcases List.mem_cons.mp hj with he | hh
        · subst j; simp [mass]; omega
        · have hz := hcov j hh; simpa [base',mass,Nat.add_assoc] using hz

theorem mass_bound (xs : List (ι → Nat)) (B : Nat)
    (h : ∀ p ∈ xs, ∀ i, p i ≤ B) : ∀ i, mass xs i ≤ xs.length * B := by
  induction xs with
  | nil => simp [mass]
  | cons p ps ih =>
    intro i
    have hp := h p (by simp) i
    have hs := ih (fun q hq j => h q (by simp [hq]) j) i
    simp [mass,Nat.add_mul]; omega

-- Any family of additive integer linear relations satisfied separately
-- by the original conformal pieces is still satisfied by a selected sum.
-- We formulate with an arbitrary finite coordinate list and weights.
def lin (coords : List ι) (w : ι → Int) (p : ι → Nat) : Int :=
  match coords with
  | [] => 0
  | i::is => w i * Int.ofNat (p i) + lin is w p

theorem lin_add (coords : List ι) (w : ι → Int) (p q : ι → Nat) :
    lin coords w (fun i => p i + q i) = lin coords w p + lin coords w q := by
  induction coords with
  | nil => simp [lin]
  | cons i is ih => simp [lin, ih, Int.mul_add]; omega

theorem lin_zero (coords : List ι) (w : ι → Int) : lin coords w (fun _ => 0) = 0 := by
  induction coords with
  | nil => rfl
  | cons i is ih => simp [lin,ih]

theorem lin_mass_zero (coords : List ι) (w : ι → Int) (xs : List (ι → Nat))
    (h : ∀ p ∈ xs, lin coords w p = 0) : lin coords w (mass xs) = 0 := by
  induction xs with
  | nil => exact lin_zero coords w
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := ih (fun q hq => h q (by simp [hq]))
    change lin coords w (fun i => p i + mass ps i) = 0
    rw [lin_add,hp,hs]; rfl

-- Each coordinate of the initial signed integer table is at least -1.
-- A conformal correction can be shortened, keeping only pieces needed
-- to repair deficient cells. A negative correction is never made more
-- negative; a deficient cell keeps at least one unit of correction.
def signed (sgn : ι → Bool) (p : ι → Nat) (i : ι) : Int :=
  if sgn i then Int.ofNat (p i) else -(Int.ofNat (p i))

theorem bounded_conformal_repair {ι κ : Type}
    (coords req : List ι) (P : ι → Int) (sgn : ι → Bool)
    (pieces : List (ι → Nat)) (B : Nat) (weights : κ → ι → Int)
    (hP : ∀ i, -1 ≤ P i)
    (hreq : ∀ i, P i = -1 → i ∈ req)
    (hpos : ∀ i ∈ req, 0 < mass pieces i)
    (hfix : ∀ i, 0 ≤ P i + signed sgn (mass pieces) i)
    (hb : ∀ p ∈ pieces, ∀ i, p i ≤ B)
    (hker : ∀ p ∈ pieces, ∀ k, lin coords (weights k) p = 0) :
    ∃ q : ι → Nat,
      (∀ i, q i ≤ req.length * B) ∧
      (∀ i, q i ≤ mass pieces i) ∧
      (∀ i, 0 ≤ P i + signed sgn q i) ∧
      (∀ k, lin coords (weights k) q = 0) := by
  rcases select_cover req pieces (fun _ => 0) (by simpa using hpos) with
    ⟨ys,hlen,hm,hle,hcov⟩
  refine ⟨mass ys, ?_, hle, ?_, ?_⟩
  · intro i
    have h := mass_bound ys B (fun p hp j => hb p (hm p hp) j) i
    exact Nat.le_trans h (Nat.mul_le_mul_right B hlen)
  · intro i
    have hf := hfix i
    have hle' := hle i
    have hp := hP i
    by_cases hs : sgn i = true
    · simp [signed,hs] at hf ⊢
      by_cases hbad : P i = -1
      · have hc := hcov i (hreq i hbad); simp at hc; omega
      · omega
    · have hs' : sgn i = false := by cases h : sgn i <;> simp_all
      simp [signed,hs'] at hf ⊢; omega
  · intro k; apply lin_mass_zero
    intro p hp; exact hker p (hm p hp) k

-- Extend a balanced correction from a core rectangle by row and column
-- gauges. The extension's pointwise magnitude is at most 5 times the
-- core bound (two reference differences and one reference constant).
theorem extended_cell_bound (a ar b br c B : Int)
    (ha : -B ≤ a ∧ a ≤ B) (har : -B ≤ ar ∧ ar ≤ B)
    (hb : -B ≤ b ∧ b ≤ B) (hbr : -B ≤ br ∧ br ≤ B)
    (hc : -B ≤ c ∧ c ≤ B) :
    -5*B ≤ (a-ar)+(b-br)+c ∧ (a-ar)+(b-br)+c ≤ 5*B := by omega

theorem padding_repair (P corr bonusX bonusY H B : Int)
    (hP : -1 ≤ P) (hc : -B ≤ corr)
    (hX : 0 ≤ bonusX) (hY : 0 ≤ bonusY)
    (hnoncore : 1 ≤ bonusX ∨ 1 ≤ bonusY) (hBn : 0 ≤ B) (hH : 1+B ≤ H) :
    0 ≤ P+corr+H*bonusX+H*bonusY := by
  have hB : 0 ≤ H := by omega
  have hx := Int.mul_nonneg hB hX
  have hy := Int.mul_nonneg hB hY
  rcases hnoncore with hx' | hy'
  · have h := Int.mul_le_mul_of_nonneg_left hx' hB
    simp at h; omega
  · have h := Int.mul_le_mul_of_nonneg_left hy' hB
    simp at h; omega

#print axioms select_cover
#print axioms bounded_conformal_repair
#print axioms extended_cell_bound
#print axioms padding_repair
end UniformPaddingAgent24
