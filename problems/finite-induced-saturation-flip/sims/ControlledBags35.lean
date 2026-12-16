import Std
namespace ControlledBags35

def parity (n : Nat) : Bool :=
  (List.range 6).foldl (fun a i => a != n.testBit i) false

def kernel (rows : List Nat) (n : Nat) : List Nat :=
  (List.range (2^n)).filter (fun x => rows.all (fun r => !(parity (r &&& x))))

def bull : List Nat := [14,21,3,1,2]
def bullDelete : List Nat := [10,21,2,1,2]
def bullAdd : List Nat := [14,21,3,17,10]
def cone : List Nat := [46,53,35,33,34,31]
def coneDelete : List Nat := [46,53,3,33,34,27]
def coneAdd : List Nat := [46,53,35,49,42,31]

def q1 (rows : List Nat) (x : Nat) : Bool :=
  rows.zipIdx.foldl (fun acc (r,i) =>
    if x.testBit i then acc != parity (r &&& x &&& (2^i-1)) else acc) (parity x)

def gauss1 (rows : List Nat) : Int :=
  (List.range (2^rows.length)).foldl (fun a x => a + if q1 rows x then -1 else 1) 0

theorem baseKernel : kernel bull 5 = [0,28] := by decide
theorem baseRadicalDefect : q1 bull 28 = true := by decide
theorem coreDelete : kernel bullDelete 5 = [0,20] ∧ gauss1 bullDelete = -8 := by decide
theorem coreAdd : kernel bullAdd 5 = [0,27] ∧ gauss1 bullAdd = -8 := by decide
theorem coneNonsingular : kernel cone 6 = [0] := by decide
theorem coneRankDropDelete : kernel coneDelete 6 = [0,28,35,63] := by decide
theorem coneRankDropAdd : kernel coneAdd 6 = [0,27,41,50] := by decide

-- The two independent radical signatures force both coefficients to zero.
theorem independentSignatureForce (f g : Bool)
    (h1 : ((f && false) != (g && true)) = false)
    (h2 : ((f && true) != (g && false)) = false) :
    f = false ∧ g = false := by
  cases f <;> cases g <;> simp_all

-- Evenize the old coordinates by adding their parity to a new isolate.
theorem evenize (oldParity newParity uParity oldQ cliqueQ norm : Bool) :
    (((oldQ != cliqueQ) != (norm && ((oldParity != (newParity != oldParity)) != uParity))) !=
       (uParity && (oldParity != (newParity != oldParity)))) =
    (((oldQ != cliqueQ) != (norm && (newParity != uParity))) != (uParity && newParity)) := by
  cases oldParity <;> cases newParity <;> cases uParity <;> cases oldQ <;> cases cliqueQ <;> cases norm <;> decide

#print axioms baseKernel
#print axioms baseRadicalDefect
#print axioms coreDelete
#print axioms coreAdd
#print axioms coneNonsingular
#print axioms coneRankDropDelete
#print axioms coneRankDropAdd
#print axioms independentSignatureForce
#print axioms evenize
end ControlledBags35
