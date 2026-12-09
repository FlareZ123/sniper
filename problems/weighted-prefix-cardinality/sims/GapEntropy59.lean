import Std

namespace GapEntropy59

-- A gap record stores the a-run immediately preceding each b, and the final run.
def decodeGaps (gs : List Nat) : List Bool :=
  gs.flatMap (fun n => List.replicate n true ++ [false])

structure Record where
  gaps : List Nat
  tail : Nat
  deriving DecidableEq, Repr

def Record.word (x : Record) : List Bool :=
  decodeGaps x.gaps ++ List.replicate x.tail true

def prependTail (s : Nat) (gs : List Nat) : List Nat :=
  match gs with
  | [] => []
  | n :: ns => (s+n) :: ns

theorem decode_append (xs ys : List Nat) :
    decodeGaps (xs ++ ys) = decodeGaps xs ++ decodeGaps ys := by
  simp [decodeGaps]

theorem replicate_sum (s n : Nat) :
    List.replicate (s+n) true = List.replicate s true ++ List.replicate n true := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [Nat.succ_add, List.replicate_succ, ih, List.replicate_succ]
    rfl

theorem decode_prependTail (s n : Nat) (ns : List Nat) :
    decodeGaps (prependTail s (n::ns)) =
      List.replicate s true ++ decodeGaps (n::ns) := by
  simp [prependTail, decodeGaps, replicate_sum, List.append_assoc, -List.replicate_append_replicate]

def join (x y : Record) : Record :=
  ⟨x.gaps ++ prependTail x.tail y.gaps, y.tail⟩

theorem join_word (x y : Record) (hy : y.gaps ≠ []) :
    (join x y).word = x.word ++ y.word := by
  cases y with
  | mk gs t =>
    cases gs with
    | nil => simp at hy
    | cons n ns =>
      simp only [join, Record.word, decode_append, decode_prependTail,
        List.append_assoc]

def foldRecords : List Record → Record
  | [] => ⟨[],0⟩
  | x :: xs => join (foldRecords xs) x -- reverse ordering, see theorem below

theorem foldRecords_word (xs : List Record)
    (h : ∀ x ∈ xs, x.gaps ≠ []) :
    (foldRecords xs).word = (xs.reverse.map Record.word).flatten := by
  induction xs with
  | nil => simp [foldRecords, Record.word, decodeGaps]
  | cons x xs ih =>
    have hx : x.gaps ≠ [] := h x (by simp)
    have ht : ∀ y ∈ xs, y.gaps ≠ [] := by
      intro y hy
      exact h y (by simp [hy])
    simp [foldRecords, join_word _ _ hx, ih ht, List.reverse_cons]

-- If literal concatenation is injective on the source, equality of compressed
-- finite records is enough to identify both source lists.
theorem gap_record_injective (xs ys : List Record)
    (hx : ∀ x ∈ xs, x.gaps ≠ []) (hy : ∀ y ∈ ys, y.gaps ≠ [])
    (ud : (xs.reverse.map Record.word).flatten =
          (ys.reverse.map Record.word).flatten → xs = ys)
    (he : foldRecords xs = foldRecords ys) : xs = ys := by
  apply ud
  rw [← foldRecords_word xs hx, ← foldRecords_word ys hy, he]

-- Integer certificate for a multiplicative half-deficit in an event.
-- u,v share a positive denominator; (u-v)^2 >= u^2/4 when 2v<=u.
theorem half_deficit_square (u v : Nat) (h : 2*v ≤ u) :
    u*u ≤ 4*((u-v)*(u-v)) := by
  have h' : u ≤ 2*(u-v) := by omega
  have := Nat.mul_le_mul h' h'
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using this

-- The elementary denominator comparison used to turn x >= u/8 into
-- x/(1+x) >= u/9 for a probability u <= 1.
theorem ninth_bound_cross (u d x y : Nat)
    (hud : u ≤ d) (hxy : u*y ≤ 8*d*x) :
    u*(x+y) ≤ 9*d*x := by
  calc
    u*(x+y) = u*x+u*y := Nat.mul_add ..
    _ ≤ d*x+8*d*x := Nat.add_le_add (Nat.mul_le_mul_right x hud) hxy
    _ = 9*d*x := by
      rw [← Nat.add_mul]
      congr 1
      omega

-- At the long-marker stage R >= 2^(k-d) is the corresponding mass bound.
-- The marker-only scalar estimate uses just one extra dyadic bit.
theorem pow_floor_ratio (k d r : Nat) (h : d ≤ k)
    (hl : 2^(k-d) ≤ r) (hu : r < 2^(k-d+1)) :
    2^k ≤ 2^d*r ∧ 2^d*r < 2*2^k := by
  have he : d+(k-d)=k := by omega
  constructor
  · calc
      2^k = 2^d*2^(k-d) := by rw [← Nat.pow_add, he]
      _ ≤ 2^d*r := Nat.mul_le_mul_left _ hl
  · have hh : 2^d*r < 2^d*2^(k-d+1) :=
      Nat.mul_lt_mul_of_pos_left hu (Nat.pow_pos (by decide : 0 < 2))
    calc
      2^d*r < 2^d*2^(k-d+1) := hh
      _ = 2*2^k := by rw [← Nat.pow_add, ← Nat.add_assoc, he, Nat.pow_succ, Nat.mul_comm]

#print axioms decode_append
#print axioms decode_prependTail
#print axioms join_word
#print axioms foldRecords_word
#print axioms gap_record_injective
#print axioms half_deficit_square
#print axioms ninth_bound_cross
#print axioms pow_floor_ratio

end GapEntropy59
