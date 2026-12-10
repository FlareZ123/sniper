import Std

namespace Sniper43

/-- Number of unordered pairs of different indexed marks. -/
def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n + n

/-- Low-bit carry is the pair count modulo two. -/
theorem pairParity (n : Nat) : pairs n % 2 = (n / 2) % 2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pairs]
    have hc : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by omega
    rcases hc with h0 | h1 | h2 | h3 <;> omega

/-- Exact residue of the signed contribution of a subset with n flipped indices. -/
def signed (n : Nat) : Int := if n % 2 = 0 then 1 else -1

theorem signedStep (n : Nat) : signed (n+1) = - signed n := by
  unfold signed
  split <;> split <;> omega

/-- Universal degree-two mod-eight truncation, independent of the quotient. -/
theorem signedQuadratic (n : Nat) :
    signed n % 8 = (1 - 2 * (n : Int) + 4 * (pairs n : Int)) % 8 := by
  have h := pairParity n
  have hp : (pairs n : Int) % 2 = ((n : Int) / 2) % 2 := by omega
  unfold signed
  split <;> omega

/-- Every entry is the number of flipped indices in one indexed subset of a fibre. -/
def signedTotal (xs : List Nat) : Int := (xs.map signed).sum

def firstCount (xs : List Nat) : Nat := xs.sum

def secondCount (xs : List Nat) : Nat := (xs.map pairs).sum

/-- Aggregate all first and second incidences, counting repeated labels by index. -/
theorem fibreQuadratic (xs : List Nat) :
    signedTotal xs % 8 = ((xs.length : Int) - 2 * (firstCount xs : Int) +
      4 * (secondCount xs : Int)) % 8 := by
  induction xs with
  | nil => decide
  | cons n xs ih =>
    have h := signedQuadratic n
    simp only [signedTotal, firstCount, secondCount, List.map_cons, List.sum_cons,
      List.length_cons, Int.natCast_add, Int.natCast_succ] at *
    omega

/-- Sum of pairwise products for distinct positions, including repeated values. -/
def pairProducts : List Nat → Nat
  | [] => 0
  | a :: xs => a * xs.sum + pairProducts xs

/-- The sum of low binary bits counts marked indexed entries. -/
def lowBits (xs : List Nat) : List Nat := xs.map (· % 2)
def highBits (xs : List Nat) : List Nat := xs.map (fun x => x / 2 % 2)

theorem lowPairParity (xs : List Nat) (h : ∀ a ∈ xs, a ≤ 1) :
    pairProducts xs = pairs xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [pairProducts, List.sum_cons, ht]
    have hz : a = 0 ∨ a = 1 := by omega
    rcases hz with rfl | rfl
    · simp
    · rw [Nat.add_comm 1 xs.sum]
      simp [pairs, Nat.add_comm]

theorem sumBitDecomp (xs : List Nat) :
    xs.sum % 4 = ((lowBits xs).sum + 2 * (highBits xs).sum) % 4 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [lowBits, highBits, List.map_cons, List.sum_cons] at *
    omega

/-- Exact quadratic high-bit formula for a sum of arbitrary nonnegative counts. -/
theorem highBitQuadratic (xs : List Nat) :
    xs.sum / 2 % 2 = ((highBits xs).sum + pairProducts (lowBits xs)) % 2 := by
  have hl : ∀ a ∈ lowBits xs, a ≤ 1 := by
    intro a ha
    simp only [lowBits, List.mem_map] at ha
    obtain ⟨b, hb, rfl⟩ := ha
    omega
  have h := lowPairParity (lowBits xs) hl
  have hp := pairParity (lowBits xs).sum
  have hs := sumBitDecomp xs
  omega

/-- If the unsigned count is a multiple of eight, the signed fibre vanishes
    mod eight exactly when its incidence is even and its high bit agrees with
    the second incidence. -/
theorem zeroSignedCriterion (xs : List Nat) (hT : xs.length % 8 = 0) :
    signedTotal xs % 8 = 0 ↔
      (firstCount xs % 2 = 0 ∧
       firstCount xs / 2 % 2 = secondCount xs % 2) := by
  have h := fibreQuadratic xs
  omega

/-- Pure-kernel quadratic criterion with the high carry expanded into products. -/
theorem zeroSignedBinary (xs : List Nat) (hT : xs.length % 8 = 0) :
    signedTotal xs % 8 = 0 ↔
      (firstCount xs % 2 = 0 ∧
       ((highBits xs).sum + pairProducts (lowBits xs)) % 2 = secondCount xs % 2) := by
  have h := highBitQuadratic xs
  unfold firstCount at *
  rw [← h]
  exact zeroSignedCriterion xs hT

#print axioms pairParity
#print axioms signedQuadratic
#print axioms fibreQuadratic
#print axioms highBitQuadratic
#print axioms zeroSignedCriterion
#print axioms zeroSignedBinary

section Indexed
variable {ι : Type} [BEq ι]

/-- The selected indices are marks; a fibre is a list of indexed subsets. -/
def indicator (a : ι) (s : List ι) : Nat := if s.contains a then 1 else 0

def hits (marks : List ι) (s : List ι) : Nat := (marks.map (fun a => indicator a s)).sum

def through (fibre : List (List ι)) (a : ι) : Nat :=
  (fibre.map (indicator a)).sum

def throughPair (fibre : List (List ι)) (a b : ι) : Nat :=
  (fibre.map (fun s => indicator a s * indicator b s)).sum

def firstInc (fibre : List (List ι)) (marks : List ι) : Nat :=
  (marks.map (through fibre)).sum

def secondInc (fibre : List (List ι)) : List ι → Nat
  | [] => 0
  | a :: marks => (marks.map (throughPair fibre a)).sum + secondInc fibre marks

theorem sumMapAdd {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sumMapMul {α : Type} (xs : List α) (f : α → Nat) (k : Nat) :
    (xs.map (fun x => k * f x)).sum = k * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sumMapZero {α : Type} (xs : List α) : (xs.map (fun _ => (0 : Nat))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem firstIncDoubleCount (fibre : List (List ι)) (marks : List ι) :
    (fibre.map (hits marks)).sum = firstInc fibre marks := by
  induction marks with
  | nil => change (fibre.map (fun _ => (0 : Nat))).sum = 0; exact sumMapZero fibre
  | cons a marks ih =>
    change (fibre.map (fun s => indicator a s + hits marks s)).sum = through fibre a + firstInc fibre marks
    rw [sumMapAdd, ih]
    rfl

theorem pairWithDoubleCount (fibre : List (List ι)) (a : ι) (marks : List ι) :
    (fibre.map (fun s => indicator a s * hits marks s)).sum =
      (marks.map (throughPair fibre a)).sum := by
  induction marks with
  | nil => simp [hits, sumMapZero]
  | cons b marks ih =>
    simp only [hits, List.map_cons, List.sum_cons, Nat.mul_add] at *
    change (fibre.map (fun s => indicator a s * indicator b s +
      indicator a s * (marks.map (fun c => indicator c s)).sum)).sum = _
    rw [sumMapAdd, ih]
    rfl

theorem pairsHitStep (s : List ι) (a : ι) (marks : List ι) :
    pairs (hits (a :: marks) s) = indicator a s * hits marks s + pairs (hits marks s) := by
  unfold hits
  simp only [List.map_cons, List.sum_cons]
  unfold indicator
  split
  · rw [Nat.add_comm 1]
    simp [pairs, Nat.add_comm]
  · simp

theorem secondIncDoubleCount (fibre : List (List ι)) (marks : List ι) :
    (fibre.map (fun s => pairs (hits marks s))).sum = secondInc fibre marks := by
  induction marks with
  | nil => simp [hits, pairs, secondInc, sumMapZero]
  | cons a marks ih =>
    simp only [pairsHitStep, secondInc]
    rw [sumMapAdd, pairWithDoubleCount, ih]

/-- Signed central quotient coefficient, reduced by literal first/second incidence. -/
theorem indexedFibreQuadratic (fibre : List (List ι)) (marks : List ι) :
    ((fibre.map (fun s => signed (hits marks s))).sum) % 8 =
      ((fibre.length : Int) - 2 * (firstInc fibre marks : Int) +
        4 * (secondInc fibre marks : Int)) % 8 := by
  have h := fibreQuadratic (fibre.map (hits marks))
  simp only [signedTotal, firstCount, secondCount, List.map_map, List.length_map,
    Function.comp_def] at h
  rw [firstIncDoubleCount, secondIncDoubleCount] at h
  exact h

/-- Full necessary and sufficient mod-eight criterion on the indexed fibre. -/
theorem indexedZeroSigned (fibre : List (List ι)) (marks : List ι)
    (hT : fibre.length % 8 = 0) :
    ((fibre.map (fun s => signed (hits marks s))).sum) % 8 = 0 ↔
      (firstInc fibre marks % 2 = 0 ∧
       firstInc fibre marks / 2 % 2 = secondInc fibre marks % 2) := by
  have h := indexedFibreQuadratic fibre marks
  omega

/-- Expand the high bit of total first incidence as a Boolean quadratic form
    in the low bits of the individual through counts. -/
theorem indexedZeroSignedBinary (fibre : List (List ι)) (marks : List ι)
    (hT : fibre.length % 8 = 0) :
    ((fibre.map (fun s => signed (hits marks s))).sum) % 8 = 0 ↔
      (firstInc fibre marks % 2 = 0 ∧
       ((highBits (marks.map (through fibre))).sum +
        pairProducts (lowBits (marks.map (through fibre)))) % 2 = secondInc fibre marks % 2) := by
  have h := highBitQuadratic (marks.map (through fibre))
  change firstInc fibre marks / 2 % 2 = _ at h
  rw [← h]
  exact indexedZeroSigned fibre marks hT

#print axioms firstIncDoubleCount
#print axioms secondIncDoubleCount
#print axioms indexedFibreQuadratic
#print axioms indexedZeroSignedBinary
end Indexed
end Sniper43
