import Std

theorem no_affine_binary_zero_pair (p : Nat) (hp : 3 <= p)
    (b0 b1 bu : Fin p)
    (h0 : b0 = ⟨1, by omega⟩) (h1 : b1 = ⟨1, by omega⟩)
    (hu : bu = ⟨1, by omega⟩) (hadd : bu = b0 + b1) : False := by
  subst b0
  subst b1
  subst bu
  have h := congrArg Fin.val hadd
  simp [Fin.add_def] at h
  have hp2 : 2 < p := by omega
  rw [Nat.mod_eq_of_lt hp2] at h
  omega

def xor4 (x y : Fin 4) : Fin 4 := ⟨Nat.xor x.val y.val % 4, Nat.mod_lt _ (by decide)⟩

def row0 : Fin 4 := 1
def row1 : Fin 4 := 2
def row2 : Fin 4 := 3

def j0 : List (Fin 4 × Fin 4) := [(row0,0),(row1,0),(row2,0)]
def j1 : List (Fin 4 × Fin 4) := [(row0,1),(row1,2),(row2,3)]

def xorList : List (Fin 4) -> Fin 4
  | [] => 0
  | x :: xs => xor4 x (xorList xs)

def rowXor (J : List (Fin 4 × Fin 4)) : Fin 4 := xorList (J.map Prod.fst)
def colXor (J : List (Fin 4 × Fin 4)) : Fin 4 := xorList (J.map Prod.snd)

theorem j0_binary_zero : rowXor j0 = 0 ∧ colXor j0 = 0 := by decide
theorem j1_binary_zero : rowXor j1 = 0 ∧ colXor j1 = 0 := by decide
theorem j0_j1_disjoint : ∀ x, x ∈ j0 -> x ∉ j1 := by decide
theorem j0_j1_union_proper : j0.length + j1.length < 12 := by decide
theorem union_binary_zero : rowXor (j0 ++ j1) = 0 ∧ colXor (j0 ++ j1) = 0 := by decide
theorem union_nodup : (j0 ++ j1).Nodup := by decide

#print axioms no_affine_binary_zero_pair
#print axioms j0_binary_zero
#print axioms j1_binary_zero
#print axioms j0_j1_disjoint
#print axioms j0_j1_union_proper
#print axioms union_binary_zero
#print axioms union_nodup
