import Std
namespace FullTensor133
abbrev Bit := Fin 2

def moments (s a b f g j : Bit) : List Bit :=
  [0,s,s,0,0,0,a+s,b+s,s,a,a+s,0,f,f,g+s,j+a+b+g+s]

def tensor (s a b f g j : Bit) : List Bit :=
  [s+a+b+g+j,a+g+j,s+a+b+g+j,a+g+j,
   s+a+b+f+g+j,a+f+g+j,s+b+f+g+j,s+f+g+j,
   a+b+j,j,s+b+j,a+j,a+b+j,j,a+b+j,j]

-- Characters indexed from the low bit in the plus-set mask, but signs
-- written lexicographically with character 3 in the most significant bit.
def plusMask (m : Nat) : Nat :=
  (1-m%2)*8 + (1-(m/2)%2)*4 + (1-(m/4)%2)*2 + (1-(m/8)%2)

def invert (y : List Bit) (m : Fin 16) : Bit :=
  (List.range 16).foldl (fun u i => if i &&& plusMask m.val == plusMask m.val then u + y[i]! else u) 0

theorem tensor_inversion : ∀ (s a b f g j : Bit) (m : Fin 16),
    invert (moments s a b f g j) m = (tensor s a b f g j)[m.val]! := by decide

abbrev Quad := Bit × Bit × Bit × Bit

def shiftDiff (k : Fin 4) (v : Quad) : Quad :=
  let (a,b,c,d) := v
  if k.val = 0 then (0,0,0,0)
  else if k.val = 1 then (a+b,b+c,c+d,d+a)
  else if k.val = 2 then (a+c,b+d,c+a,d+b)
  else (a+d,b+a,c+b,d+c)

theorem four_differences : ∀ (a b c d : Bit) (i j k l : Fin 4),
    shiftDiff i (shiftDiff j (shiftDiff k (shiftDiff l (a,b,c,d)))) = (0,0,0,0) := by decide

theorem cross_independence : ∀ (a b c z : Bit),
    a+c*z=0 → b=0 → c=0 → a=0 ∧ b=0 ∧ c=0 := by decide

def weight (v : List Bit) : Nat := v.foldl (fun u x => u+x.val) 0

theorem squarefree_weight : weight (tensor 1 0 0 0 0 0) = 6 ∧
    weight (tensor 1 0 0 0 0 1) = 10 := by decide

theorem nonsquarefree_weight : weight (tensor 0 0 0 0 0 0) = 0 ∧
    weight (tensor 0 0 0 0 0 1) = 16 := by decide

#print axioms tensor_inversion
#print axioms four_differences
#print axioms cross_independence
#print axioms squarefree_weight
#print axioms nonsquarefree_weight
end FullTensor133
