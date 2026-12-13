import Std

/-! Finite algebraic checks for the leaf-symmetric proxy's fluctuation
    theorem. Probabilistic and operator arguments are in the manuscript. -/
namespace ProxyFluctuations28

-- A centered test vanishing on both allowed jumps is determined by
-- two constants, the leaf value and the value at the birth type (0,1).
def jumpForm (a b : Int) (u j : Nat) : Int := (j : Int)*b - (u : Int)*(a+b)

theorem form_up (a b : Int) (u j : Nat) :
    jumpForm a b (u+1) (j+1) - jumpForm a b u j + a = 0 := by
  simp [jumpForm, Int.natCast_succ]
  grind

theorem form_down (a b : Int) (u j : Nat) (hj : 0 < j) :
    jumpForm a b u (j-1) - jumpForm a b u j + jumpForm a b 0 1 = 0 := by
  have h : ((j-1 : Nat) : Int) = (j : Int)-1 := by omega
  simp [jumpForm,h]
  grind

-- Propagation on the triangular support j<=u+1, without assuming
-- values on the finitely many exceptional initial-type diagonals.
theorem kernel_characterization (f : Nat -> Nat -> Int) (a : Int)
    (hu : forall u j, j <= u+1 -> f (u+1) (j+1) = f u j-a)
    (hd : forall u j, 0<j -> j<=u+1 -> f u (j-1)=f u j-f 0 1) :
    forall u j, j<=u+1 -> f u j=jumpForm a (f 0 1) u j := by
  have top : forall u, f u (u+1)=jumpForm a (f 0 1) u (u+1) := by
    intro u
    induction u with
    | zero => simp [jumpForm]
    | succ u ih =>
      have h := hu u (u+1) (by omega)
      have hf := form_up a (f 0 1) u (u+1)
      omega
  have lower : forall u d, d<=u+1 -> f u (u+1-d)=jumpForm a (f 0 1) u (u+1-d) := by
    intro u d
    induction d with
    | zero => intro _; simpa using top u
    | succ d ih =>
      intro h
      have h0 : d<=u+1 := by omega
      have hpos : 0<u+1-d := by omega
      have hbound : u+1-d<=u+1 := by omega
      have hs : u+1-(d+1) = (u+1-d)-1 := by omega
      rw [hs,hd u (u+1-d) hpos hbound,ih h0]
      have hf := form_down a (f 0 1) u (u+1-d) hpos
      simp [jumpForm] at hf
      simp [jumpForm]
      omega
  intro u j hj
  have h := lower u (u+1-j) (by omega)
  have he : u+1-(u+1-j)=j := by omega
  rwa [he] at h

-- The total size, leaf relation and total ordinary up-count relations.
structure Node where
  u : Nat
  j : Nat
  deriving DecidableEq

def L (xs : List Node) : Nat := (xs.map (·.j)).sum
def U (xs : List Node) : Nat := (xs.map (·.u)).sum

def W (z : Nat) (xs : List Node) : Nat := (xs.map (fun x => z^x.u)).sum

theorem weight_up (z : Nat) (x : Node) (pre post : List Node) :
    W z (pre ++ {u := x.u+1,j := x.j+1} :: post) + z^x.u =
      W z (pre ++ x :: post) + z*z^x.u := by
  simp [W,List.map_append,List.sum_append,Nat.pow_succ,Nat.mul_comm]
  omega

theorem weight_birth (z : Nat) (x : Node) (pre post : List Node) :
    W z ((pre ++ {u := x.u,j := x.j-1} :: post) ++ [{u:=0,j:=1}]) =
      W z (pre ++ x :: post) + 1 := by
  simp [W,List.map_append,List.sum_append]
  omega

theorem conserved_up (x : Node) (pre post : List Node) :
    L (pre ++ {u := x.u+1,j := x.j+1} :: post) + U (pre ++ x :: post) =
    L (pre ++ x :: post) + U (pre ++ {u := x.u+1,j := x.j+1} :: post) := by
  simp [L,U,List.map_append,List.sum_append]
  omega

theorem conserved_birth (x : Node) (pre post : List Node) (h : 0<x.j) :
    L ((pre ++ {u := x.u,j := x.j-1} :: post) ++ [{u:=0,j:=1}]) + U (pre ++ x :: post) =
    L (pre ++ x :: post) + U ((pre ++ {u := x.u,j := x.j-1} :: post) ++ [{u:=0,j:=1}]) := by
  simp [L,U,List.map_append,List.sum_append]
  omega

-- Centering by a total-mass-one increment eliminates the main eigenmode.
theorem centering_cancel (a m p : Int) : (a+p)-(m+1)*p = a-m*p := by
  grind

-- Bernoulli event fluctuation is nonzero in the interior.
theorem leaf_bracket (c r : Int) (h : c+r=1) : c*r*r+r*c*c=c*r := by
  grind

#print axioms form_up
#print axioms form_down
#print axioms kernel_characterization
#print axioms weight_up
#print axioms weight_birth
#print axioms conserved_up
#print axioms conserved_birth
#print axioms centering_cancel
#print axioms leaf_bracket
end ProxyFluctuations28
