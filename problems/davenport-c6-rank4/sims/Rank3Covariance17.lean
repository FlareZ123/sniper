import Std

abbrev F := Fin 5

def point (n : Nat) : F × F × F :=
  (Fin.ofNat 5 n, Fin.ofNat 5 (n/5), Fin.ofNat 5 (n/25))

def ys : List Nat := [17,23,55,80,68,93]

def cubic (v : F × F × F) : F :=
  let (x,y,z) := v
  x*x*x + 2*x*x*y + 3*x*z*z + y*y*y

def double (v : F × F × F) : F × F × F :=
  let (x,y,z) := v
  (2*x,2*y,2*z)

def obstruction (v : F × F × F) : F :=
  let (x,y,_) := v
  1-y-(4*x*x+y*y)

theorem doubled_obstruction : ys.all (fun n => obstruction (double (point n)) == 0) = true := by decide

theorem singleton_cubic_nonzero : ys.all (fun n => cubic (point n) != 0) = true := by decide

theorem covariance_impossible : ((13 : F)-0-4) ≠ 0 := by decide

#print axioms doubled_obstruction
#print axioms singleton_cubic_nonzero
#print axioms covariance_impossible
