import Std
namespace BiroWitness43

def f (x : Nat) : Nat :=
  (11 + 8*x^2 + 15*x^4 + 17*x^6 + 16*x^8 +
   8*x^10 + 17*x^12 + 4*x^14) % 19

def U : List Nat := [1,4,5,6,7,9,11,16,17]
def C : List Nat := [1,9,17,11]
def inC (x : Nat) : Bool := C.contains x

def stabilizes (z : Nat) : Bool :=
  U.all (fun x => inC x == inC ((z*x)%19))

theorem all_nonzero_values_are_binary :
    (List.range 18).all (fun n => f (n+1) == 0 || f (n+1) == 1) = true := by decide

theorem both_values_occur :
    (List.range 18).any (fun n => f (n+1) == 0) = true ∧
    (List.range 18).any (fun n => f (n+1) == 1) = true := by decide

theorem leading_coefficient_nonzero : (4 : Nat) % 19 != 0 := by decide
theorem U_is_squares : U.all (fun z => (List.range 19).any (fun x => (x*x)%19 == z)) = true := by decide
theorem C_subset_U : C.all (fun x => U.contains x) = true := by decide
theorem stabilizer_trivial : U.all (fun z => z == 1 || !(stabilizes z)) = true := by decide
theorem C_moments : (1+9+17+11 : Nat)%19=0 ∧
    (1+9*9+17*17+11*11 : Nat)%19=17 := by decide
theorem p23_parameter : 9*2+5=23 := by decide
theorem p41_parameter : 9*4+5=41 := by decide

#print axioms all_nonzero_values_are_binary
#print axioms both_values_occur
#print axioms leading_coefficient_nonzero
#print axioms U_is_squares
#print axioms C_subset_U
#print axioms stabilizer_trivial
#print axioms C_moments
#print axioms p23_parameter
#print axioms p41_parameter
end BiroWitness43
