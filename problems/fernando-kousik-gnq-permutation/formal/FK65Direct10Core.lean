import Std
namespace FK65Direct10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 2048

-- Carry-free product first, polynomial long reduction second.
def clmul : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    (if b.testBit 0 then a else 0) ^^^ clmul n (a <<< 1) (b >>> 1)
def reduce : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => reduce n (if x.testBit (n+10) then x ^^^ (1033 <<< n) else x)
def mul (a b : Nat) : Nat := reduce 10 (clmul 10 a b)
def sq (a : Nat) := mul a a
def qpow (a : Nat) := sq (sq a)
def sqIter : Nat → Nat → Nat
  | 0, a => a
  | n+1, a => sqIter n (sq a)
-- Literal Q6.5 displayed polynomial at q=4,e=5 (not H on a smaller set).
def g (x : Nat) : Nat :=
  let x1 := qpow x
  let x2 := qpow x1
  let x3 := qpow x2
  let x4 := qpow x3
  let t := x ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4
  x4 ^^^ mul (mul (x ^^^ t) (x4 ^^^ t)) (sq (x ^^^ x1))
def polyrem : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | n+1, a, b => if a = 0 || a.log2 < b.log2 then a else
    polyrem n (a ^^^ (b <<< (a.log2-b.log2))) b
def polygcd : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | n+1, a, b => if b = 0 then a else polygcd n b (polyrem 20 a b)
-- Rabin for degree ten: prime divisors 2 and 5.
theorem rabin10 : sqIter 10 2 = 2 ∧
    polygcd 20 1033 (sqIter 5 2 ^^^ 2) = 1 ∧
    polygcd 20 1033 (sqIter 2 2 ^^^ 2) = 1 := by decide

def outputs := (List.range 1024).map g

def mask : List Nat → Nat
  | [] => 0
  | x :: xs => 2^x ||| mask xs

theorem mask_mem (xs : List Nat) (y : Nat) :
    (mask xs).testBit y = true ↔ y ∈ xs := by
  induction xs with
  | nil => simp [mask]
  | cons a xs ih =>
    simp only [mask, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq, ih, List.mem_cons]
    exact or_congr eq_comm Iff.rfl

theorem mask_append (xs ys : List Nat) : mask (xs ++ ys) = mask xs ||| mask ys := by
  induction xs with
  | nil => simp [mask]
  | cons a xs ih => simp [mask, ih, Nat.or_assoc]

def chunk (s n : Nat) := mask ((List.range' s n).map g)

theorem chunk_split (s m n : Nat) : chunk s (m+n) = chunk s m ||| chunk (s+m) n := by
  unfold chunk
  rw [← List.range'_append_1, List.map_append, mask_append]

end FK65Direct10
