import Std

def witness : List Int := [0,1,3,7,8,9,10,11,12,13,14,15,16,17,24]
def sumset (a : List Int) : List Int := (a.flatMap fun x => a.map fun y => x+y).eraseDups
def diffset (a : List Int) : List Int := (a.flatMap fun x => a.map fun y => x-y).eraseDups

theorem witness_sums : (sumset witness).length = 42 := by decide
theorem witness_diffs : (diffset witness).length = 41 := by decide

def conway : List Nat := [0,2,3,4,7,11,12,14]
def hasAP5 (a : Nat) (d : Nat) : Bool := (List.range 5).all fun i => conway.contains (a+i*d)
theorem conway_no_ap5 : (conway.any fun a => ([1,2,3] : List Nat).any fun d => hasAP5 a d) = false := by decide
#print axioms witness_sums
#print axioms witness_diffs
#print axioms conway_no_ap5
