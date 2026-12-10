import Std
namespace MacroWindows6

def expand (L M R : List Nat) := L ++ M ++ R

def growA (p : List Nat) :=
  let a := p.head!
  let b := p.getLast!
  (2*a-b) :: p.tail.dropLast ++ [a]
def growB (p : List Nat) :=
  match p with
  | a::u::t => (a+2*u)::t++[u]
  | _ => []
def growC (p : List Nat) :=
  match p with
  | a::t => (2*a)::t++[a]
  | _ => []

-- Keeping a shorter prefix and suffix only enlarges the opaque interior.
theorem clip_expand (L M R : List Nat) (i j : Nat) :
    expand L M R = expand (L.take i) (L.drop i ++ M ++ R.take j) (R.drop j) := by
  unfold expand
  simp only [List.append_assoc]
  rw [← List.append_assoc (L.take i) (L.drop i), List.take_append_drop]
  rw [List.take_append_drop]

theorem clip_nonempty (L M R : List Nat) (i j : Nat) (h : M ≠ []) :
    L.drop i ++ M ++ R.take j ≠ [] := by
  intro e
  have hh := congrArg List.length e
  simp at hh
  exact h hh.2.1

theorem reverse_expand (L M R : List Nat) :
    (expand L M R).reverse = expand R.reverse M.reverse L.reverse := by
  simp [expand, List.reverse_append, List.append_assoc]

theorem A_expand (a b : Nat) (L M R : List Nat) :
    growA (expand (a::L) M (R++[b])) = expand ((2*a-b)::L) M (R++[a]) := by
  simp [growA, expand, List.append_assoc, List.getLast?_cons, List.head!]

theorem B_expand (a u : Nat) (L M R : List Nat) :
    growB (expand (a::u::L) M R) = expand ((a+2*u)::L) M (R++[u]) := by
  simp [growB, expand, List.append_assoc]

theorem C_expand (a : Nat) (L M R : List Nat) :
    growC (expand (a::L) M R) = expand ((2*a)::L) M (R++[a]) := by
  simp [growC, expand, List.append_assoc]

-- Two reverse-C operations make a pair of boundary twos, independently of the middle.
def CR (p : List Nat) := growC p.reverse

theorem CR2 (L : List Nat) : CR (CR (L++[1])) = [2]++L++[2,1] := by
  simp [CR,growC,List.reverse_append,List.append_assoc]

-- Each rounded weight is a sound lower bound, even with repeated rounding.
theorem roundedWeight (K n d : Nat) (_h : 0<d) (w : Nat) (c : Nat)
    (hw : w*d^c ≤ K*n^c) :
    (w*n/d)*d^(c+1) ≤ K*n^(c+1) := by
  have hdiv : (w*n/d)*d ≤ w*n := Nat.div_mul_le_self _ _
  calc
    (w*n/d)*d^(c+1) = ((w*n/d)*d)*d^c := by rw [Nat.pow_succ]; ac_rfl
    _ ≤ (w*n)*d^c := Nat.mul_le_mul_right _ hdiv
    _ = (w*d^c)*n := by ac_rfl
    _ ≤ (K*n^c)*n := Nat.mul_le_mul_right _ hw
    _ = K*n^(c+1) := by rw [Nat.pow_succ,Nat.mul_assoc]

-- Multiplying two nonnegative lower bounds, then flooring, remains sound.
theorem roundedProduct (K w v d e n h : Nat) (hK : 0<K)
    (hw : w*d ≤ K*n) (hv : v*e ≤ K*h) :
    (w*v/K)*(d*e) ≤ K*(n*h) := by
  have hd : (w*v/K)*K ≤ w*v := Nat.div_mul_le_self _ _
  have H : K*((w*v/K)*(d*e)) ≤ K*(K*(n*h)) := by
    calc
      K*((w*v/K)*(d*e)) = ((w*v/K)*K)*(d*e) := by ac_rfl
      _ ≤ (w*v)*(d*e) := Nat.mul_le_mul_right _ hd
      _ = (w*d)*(v*e) := by ac_rfl
      _ ≤ (K*n)*(K*h) := Nat.mul_le_mul hw hv
      _ = K*(K*(n*h)) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left H hK

-- The numerical comparison in the final bounded return certificate is exact.
theorem exactReturn : 1000158573066 > (1000000000000 : Nat) := by decide

#print axioms clip_expand
#print axioms clip_nonempty
#print axioms reverse_expand
#print axioms A_expand
#print axioms B_expand
#print axioms C_expand
#print axioms CR2
#print axioms roundedWeight
#print axioms roundedProduct
#print axioms exactReturn
end MacroWindows6
