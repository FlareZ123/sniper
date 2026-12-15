import Lean

open List

def xorList : List Bool → Bool
  | [] => false
  | b :: bs => Bool.xor b (xorList bs)

def edges5 : List (Fin 5 × Fin 5) :=
  [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

theorem xor_edges5 (a b c d e : Bool) :
    xorList [Bool.xor a b, Bool.xor a c, Bool.xor a d, Bool.xor a e,
      Bool.xor b c, Bool.xor b d, Bool.xor b e,
      Bool.xor c d, Bool.xor c e, Bool.xor d e] = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

def blockParity (f : Fin 5 → Fin 5 → Bool) (t : Fin 5) : Bool :=
  xorList (edges5.map fun e => Bool.xor (f t e.1) (f t e.2))

theorem blockParity_even (f : Fin 5 → Fin 5 → Bool) (t : Fin 5) :
    blockParity f t = false := by
  simpa [blockParity, edges5] using
    xor_edges5 (f t 0) (f t 1) (f t 2) (f t 3) (f t 4)

def allBlockParity (f : Fin 5 → Fin 5 → Bool) : Bool :=
  xorList ((List.finRange 5).map (blockParity f))

theorem allBlockParity_even (f : Fin 5 → Fin 5 → Bool) :
    allBlockParity f = false := by
  simp [allBlockParity, blockParity_even]

def targetParity : Bool :=
  xorList (List.replicate 25 false ++ List.replicate 25 true)

theorem targetParity_odd : targetParity = true := by
  decide
