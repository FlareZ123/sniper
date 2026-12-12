import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ZeroFree112

def negP (v : Nat) : Nat := (9-v%9)%9 + 9*((3-v/9)%3)

def rotate9 (b x : Nat) : Nat := ((b <<< x) &&& 511) ||| (b >>> (9-x))

def translate (B v : Nat) : Nat :=
  let x := v%9
  let y := v/9
  (rotate9 (B &&& 511) x <<< (9*y)) |||
  (rotate9 ((B >>> 9) &&& 511) x <<< (9*((y+1)%3))) |||
  (rotate9 ((B >>> 18) &&& 511) x <<< (9*((y+2)%3)))

def extend (B v : Nat) : Option Nat :=
  if B.testBit (negP v) then none else some (B ||| translate B v)

-- All nonempty multiplicities up to cap of the same signed term.
def powers (v : Nat) : Nat → Nat → List (Nat × Nat)
  | 0, _ => []
  | n+1, B =>
    match extend B v with
    | none => []
    | some B' => (1,B') :: ((powers v n B').map fun p => (p.1+1,p.2))

def extensions (cap v B : Nat) : List (Nat × Nat) :=
  (0,B) :: (powers v cap B ++ powers (negP v) cap B)

def maxList : List Nat → Nat
  | [] => 0
  | n::ns => max n (maxList ns)

theorem mem_le_maxList (x : Nat) (xs : List Nat) (h : x ∈ xs) : x ≤ maxList xs := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    simp [maxList] at *
    rcases h with rfl | h
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

def maxSearch (cap : Nat) : List Nat → Nat → Nat
  | [], _ => 0
  | v::vs, B => maxList ((extensions cap v B).map fun p => p.1 + maxSearch cap vs p.2)

inductive Reach (cap : Nat) : List Nat → Nat → Nat → Prop where
  | nil (B) : Reach cap [] B 0
  | cons {v vs B n k B'} : (k,B') ∈ extensions cap v B → Reach cap vs B' n →
      Reach cap (v::vs) B (k+n)

theorem bound {cap rs B n} (h : Reach cap rs B n) : n ≤ maxSearch cap rs B := by
  induction h with
  | nil => simp [maxSearch]
  | @cons v vs B n k B' hp ht ih =>
    simp only [maxSearch]
    have hm : k + maxSearch cap vs B' ∈ (extensions cap v B).map (fun p => p.1 + maxSearch cap vs p.2) := by
      exact List.mem_map.mpr ⟨(k,B'),hp,rfl⟩
    have hb := mem_le_maxList _ _ hm
    omega

def reps : List Nat := (List.range 27).filter fun v => v%3 != 0 && v < negP v

example : reps.length = 9 := by decide

-- The algorithm is exhaustive for normalized signed-magnitude profiles by Reach.
-- Kernel reduction (not native_decide) of the finite certificate.
theorem maxCapOne : maxSearch 1 reps 1 = 6 := by decide
theorem maxCapTwo : maxSearch 2 reps 1 = 8 := by decide

theorem capOne {n} (h : Reach 1 reps 1 n) : n ≤ 6 := by
  rw [← maxCapOne]
  exact bound h

theorem capTwo {n} (h : Reach 2 reps 1 n) : n ≤ 8 := by
  rw [← maxCapTwo]
  exact bound h

#print axioms bound
#print axioms maxCapOne
#print axioms maxCapTwo
#print axioms capOne
#print axioms capTwo
end ZeroFree112
