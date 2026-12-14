import Std

namespace AscendingPrefixPacking70

abbrev Word := List Bool

def s : Bool := false
def h : Bool := true
def a : Bool := false
def b : Bool := true

def isPrefix (u v : Word) : Bool := v.take u.length == u

def prefixFreeB (P : List Word) : Bool :=
  P.Nodup && P.all (fun u => P.all (fun v => (u == v) || !(isPrefix u v)))

def countS (u : Word) : Nat := u.countP (fun x => x == s)
def countH (u : Word) : Nat := u.countP (fun x => x == h)
def countA (u : Word) : Nat := u.countP (fun x => x == a)
def countB (u : Word) : Nat := u.countP (fun x => x == b)

def source : List Word := [[s], [s,h], [h,s,h,h]]
def repaired : List Word := [[s], [h,s], [h,h,s,h]]

theorem repaired_prefix_free : prefixFreeB repaired = true := by decide
theorem naive_rotation_fails : isPrefix [h,s] [h,s,h,h] = true := by decide

theorem repaired_preserves_high_parikh :
    countS [s,h] = countS [h,s] ∧ countH [s,h] = countH [h,s] ∧
    countS [h,s,h,h] = countS [h,h,s,h] ∧
    countH [h,s,h,h] = countH [h,h,s,h] := by decide

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def capacity (i j : Nat) : Nat := choose (i + j - 1) i
def suffixCount (i j : Nat) : Nat := choose (i + j) i

theorem lower_type_capacity : capacity 1 1 = 1 := by decide
theorem upper_type_capacity : capacity 1 3 = 3 := by decide
theorem ascending_upper_budget :
    1 + 1 * suffixCount 0 2 ≤ capacity 1 3 := by decide
theorem descending_lower_budget_fails :
    ¬ (1 + 1 ≤ capacity 1 1) := by decide

def encodeToken (t : Bool) : Word := if t then [b,b] else [a,b]
def encode (w : Word) : Word := w.flatMap encodeToken
def physicalSource : List Word := source.map encode
def physicalRepaired : List Word := repaired.map encode
def marker : Word := List.replicate 8 a

theorem physical_repaired_prefix_free :
    prefixFreeB (physicalRepaired ++ [marker]) = true := by decide

theorem physical_parikh_preserved :
    countA (encode [s,h]) = countA (encode [h,s]) ∧
    countB (encode [s,h]) = countB (encode [h,s]) ∧
    countA (encode [h,s,h,h]) = countA (encode [h,h,s,h]) ∧
    countB (encode [h,s,h,h]) = countB (encode [h,h,s,h]) := by decide

#print axioms repaired_prefix_free
#print axioms physical_repaired_prefix_free

end AscendingPrefixPacking70
