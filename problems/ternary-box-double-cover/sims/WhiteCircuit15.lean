import Std

namespace WhiteCircuit15

/-- A ternary word of length n, including the empty word. -/
def Word : Nat → Type
  | 0 => Unit
  | n+1 => Fin 3 × Word n

/-- True precisely when the point belongs to the all-pair box omitting t. -/
def covered : {n : Nat} → Word n → Word n → Bool
  | 0, _, _ => true
  | _n+1, t, x => (t.1 != x.1) && covered t.2 x.2

/-- The F2 incidence sum. -/
def parity {n : Nat} (ts : List (Word n)) (x : Word n) : Bool :=
  ts.foldr (fun t b => covered t x != b) false

/-- The integer incidence multiplicity. -/
def count {n : Nat} (ts : List (Word n)) (x : Word n) : Nat :=
  ts.foldr (fun t c => (if covered t x then 1 else 0) + c) 0

/-- The slice of the word-list at first point-symbol a. -/
def slice {n : Nat} (a : Fin 3) (ts : List (Word (n+1))) : List (Word n) :=
  ts.filterMap (fun t => if t.1 != a then some t.2 else none)

theorem parity_slice {n : Nat} (a : Fin 3) (x : Word n) (ts : List (Word (n+1))) :
    parity ts (a,x) = parity (slice a ts) x := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    by_cases h : t.1 = a
    · simpa [parity, slice, covered, h] using ih
    · simp only [parity, List.foldr_cons, covered, slice, List.filterMap_cons] at *
      simp [h, ih]

/-- The two other symbols are explicitly chosen, in a fixed order. -/
def other1 (a : Fin 3) : Fin 3 := if a = 0 then 1 else 0
def other2 (a : Fin 3) : Fin 3 := if a = 2 then 1 else 2

theorem other1_ne : ∀ a : Fin 3, other1 a ≠ a := by decide
theorem other2_ne : ∀ a : Fin 3, other2 a ≠ a := by decide

theorem pair_parity : ∀ t a : Fin 3, ∀ b : Bool,
    ((t != a) && b) = (((t != other1 a) && b) != ((t != other2 a) && b)) := by decide

theorem xor_shuffle (a b c d : Bool) : ((a != b) != (c != d)) = ((a != c) != (b != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Even line sums hold for every F2 linear combination of all-pair incidences. -/
theorem parity_line {n : Nat} (a : Fin 3) (x : Word n) (ts : List (Word (n+1))) :
    parity ts (a,x) = (parity ts (other1 a,x) != parity ts (other2 a,x)) := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [parity, List.foldr_cons, covered] at *
    rw [pair_parity t.1 a (covered t.2 x), ih]
    exact xor_shuffle _ _ _ _

/-- Restricting to ANY all-pair box is injective on the binary incidence span.
    No dimension bound, finite oracle, external axiom or field package. -/
theorem restriction_injective {n : Nat} (z : Word n) (ts : List (Word n))
    (h : ∀ x : Word n, covered z x = true → parity ts x = false) :
    ∀ x : Word n, parity ts x = false := by
  induction n with
  | zero =>
    intro x
    exact h x rfl
  | succ n ih =>
    have tail (a : Fin 3) (ha : a ≠ z.1) (x : Word n) : parity ts (a,x) = false := by
      rw [parity_slice]
      apply ih z.2 (slice a ts)
      intro y hy
      rw [← parity_slice]
      apply h
      simp [covered, Ne.symm ha, hy]
    intro x
    change parity ts (x.1,x.2) = false
    by_cases ha : x.1 = z.1
    · rw [parity_line x.1 x.2 ts]
      have h1 : other1 x.1 ≠ z.1 := by rw [← ha]; exact other1_ne _
      have h2 : other2 x.1 ≠ z.1 := by rw [← ha]; exact other2_ne _
      rw [tail _ h1, tail _ h2]
      rfl
    · exact tail _ ha _

/-- Any two all-pair boxes meet. -/
def avoid (a b : Fin 3) : Fin 3 :=
  if a != 0 && b != 0 then 0 else if a != 1 && b != 1 then 1 else 2

theorem avoid_both : ∀ a b : Fin 3, (a != avoid a b) = true ∧ (b != avoid a b) = true := by decide

def intersectionPoint : {n : Nat} → Word n → Word n → Word n
  | 0, _, _ => ()
  | _n+1, a,b => (avoid a.1 b.1, intersectionPoint a.2 b.2)

theorem intersection_both {n : Nat} (a b : Word n) :
    covered a (intersectionPoint a b) = true ∧ covered b (intersectionPoint a b) = true := by
  induction n with
  | zero => exact ⟨rfl,rfl⟩
  | succ n ih =>
    have h := ih a.2 b.2
    have g := avoid_both a.1 b.1
    simp only [covered, intersectionPoint, g.1, g.2, h.1, h.2, Bool.and_self, and_self]

theorem count_append {n : Nat} (xs ys : List (Word n)) (p : Word n) :
    count (xs ++ ys) p = count xs p + count ys p := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    simp only [List.cons_append, count, List.foldr_cons] at *
    rw [ih, Nat.add_assoc]

theorem parity_count {n : Nat} (ts : List (Word n)) (p : Word n) :
    parity ts p = (count ts p % 2 == 1) := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [parity, count, List.foldr_cons] at *
    rw [ih]
    cases covered t p <;> simp only [Bool.false_eq_true, ite_false, Nat.zero_add, ite_true]
    · simp
    · have hmod : (ts.foldr (fun t c => (if covered t p then 1 else 0) + c) 0) % 2 = 0 ∨
                  (ts.foldr (fun t c => (if covered t p then 1 else 0) + c) 0) % 2 = 1 := by omega
      rcases hmod with h0 | h1
      · have : (1 + ts.foldr (fun t c => (if covered t p then 1 else 0) + c) 0) % 2 = 1 := by omega
        simp [h0, this]
      · have : (1 + ts.foldr (fun t c => (if covered t p then 1 else 0) + c) 0) % 2 = 0 := by omega
        simp [h1, this]

theorem positive_count {n : Nat} (t : Word n) (ts : List (Word n)) (p : Word n)
    (h : covered t p = true) : 1 ≤ count (t::ts) p := by
  simp [count,h]

/-- A nonempty proper subcollection of an exact-zero-or-two cover has a
    nonzero binary incidence sum, by testing one box on each side. -/
theorem circuit_nonzero {n : Nat} (xs ys : List (Word n)) (hx : xs ≠ []) (hy : ys ≠ [])
    (hskel : ∀ p, count (xs ++ ys) p = 0 ∨ count (xs ++ ys) p = 2) :
    ∃ p, parity xs p = true := by
  cases xs with
  | nil => contradiction
  | cons a xs =>
    cases ys with
    | nil => contradiction
    | cons b ys =>
      let p := intersectionPoint a b
      have hp := intersection_both a b
      have ha := positive_count a xs p hp.1
      have hb := positive_count b ys p hp.2
      have h := hskel p
      rw [count_append] at h
      have ha1 : count (a::xs) p = 1 := by omega
      exact ⟨p, by rw [parity_count, ha1]; decide⟩

/-- The proper subcollection remains nonzero on every all-pair box.
    This is exactly the circuit-restriction obstruction to a disconnected
    restriction graph in the White classification proof. -/
theorem circuit_on_every_box {n : Nat} (xs ys : List (Word n)) (hx : xs ≠ []) (hy : ys ≠ [])
    (hskel : ∀ p, count (xs ++ ys) p = 0 ∨ count (xs ++ ys) p = 2) (z : Word n) :
    ∃ p, covered z p = true ∧ parity xs p = true := by
  have ⟨q,hq⟩ := circuit_nonzero xs ys hx hy hskel
  apply Classical.byContradiction
  intro h
  have hr : ∀ p, covered z p = true → parity xs p = false := by
    intro p hp
    cases he : parity xs p with
    | false => rfl
    | true => exact False.elim (h ⟨p,hp,he⟩)
  have he := restriction_injective z xs hr q
  simp [hq] at he

/-- A positive incidence multiplicity really witnesses a covering word. -/
theorem covered_member_of_count_pos {n : Nat} (ts : List (Word n)) (p : Word n)
    (h : 0 < count ts p) : ∃ t, t ∈ ts ∧ covered t p = true := by
  induction ts with
  | nil => simp [count] at h
  | cons t ts ih =>
    by_cases ht : covered t p = true
    · exact ⟨t, List.mem_cons_self, ht⟩
    · have hp : 0 < count ts p := by simpa [count, ht] using h
      obtain ⟨u,hu,hc⟩ := ih hp
      exact ⟨u, List.mem_cons_of_mem _ hu, hc⟩

/-- Every nontrivial partition has an edge in the restriction graph on ANY
    all-pair box: an actual triple-intersection witness, not a rank premise. -/
theorem restriction_graph_connected {n : Nat} (xs ys : List (Word n)) (hx : xs ≠ []) (hy : ys ≠ [])
    (hskel : ∀ p, count (xs ++ ys) p = 0 ∨ count (xs ++ ys) p = 2) (z : Word n) :
    ∃ p a b, a ∈ xs ∧ b ∈ ys ∧ covered z p = true ∧ covered a p = true ∧ covered b p = true := by
  obtain ⟨p,hz,hxpar⟩ := circuit_on_every_box xs ys hx hy hskel z
  have h := hskel p
  rw [count_append] at h
  rw [parity_count] at hxpar
  have hm : count xs p % 2 = 1 := by simpa using hxpar
  have hxpos : 0 < count xs p := by omega
  have hypos : 0 < count ys p := by omega
  obtain ⟨a,ha,hca⟩ := covered_member_of_count_pos xs p hxpos
  obtain ⟨b,hb,hcb⟩ := covered_member_of_count_pos ys p hypos
  exact ⟨p,a,b,ha,hb,hz,hca,hcb⟩

theorem parity_append {n : Nat} (xs ys : List (Word n)) (p : Word n) :
    parity (xs ++ ys) p = (parity xs p != parity ys p) := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih =>
    simp only [List.cons_append, parity, List.foldr_cons] at *
    rw [ih]
    generalize covered x p = a
    generalize List.foldr (fun t b => covered t p != b) false xs = b
    generalize List.foldr (fun t b => covered t p != b) false ys = c
    cases a <;> cases b <;> cases c <;> decide

/-- Equality of two incidence parities on one all-pair box determines their
    equality everywhere. This is the one-port Kraft step after disjointness. -/
theorem parity_agreement_on_box {n : Nat} (xs ys : List (Word n)) (z : Word n)
    (h : ∀ p, covered z p = true → parity xs p = parity ys p) :
    ∀ p, parity xs p = parity ys p := by
  have hzero : ∀ p, covered z p = true → parity (xs ++ ys) p = false := by
    intro p hp
    rw [parity_append, h p hp]
    simp
  intro p
  have hp := restriction_injective z (xs ++ ys) hzero p
  rw [parity_append] at hp
  simpa using hp

/-- The extension count criterion, with all trace and multiplicity hypotheses
    stated at the actual point. A pairwise-disjoint allowed family covers P
    precisely when its parity agrees with the first class, and has even
    multiplicity on the holes. -/
theorem extension_point (a b c : Nat)
    (hab : a+b=0 ∨ a+b=2)
    (hc : c ≤ 2)
    (havoid : a=2 ∨ b=2 → c=0)
    (hdisj : a=1 ∧ b=1 → c≤1)
    (hpar : a%2=c%2) :
    (a+c=0 ∨ a+c=2) ∧ (b+c=0 ∨ b+c=2) := by omega

#print axioms parity_slice
#print axioms parity_line
#print axioms restriction_injective
#print axioms intersection_both
#print axioms parity_count
#print axioms circuit_nonzero
#print axioms circuit_on_every_box
#print axioms restriction_graph_connected
#print axioms parity_agreement_on_box
#print axioms extension_point

end WhiteCircuit15
