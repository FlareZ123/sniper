import Std

def kraw (m b r : Nat) : Int := Id.run do
  let x := (m : Int) - 2 * b
  let mut a : Int := 1
  let mut u : Int := x
  if r == 0 then return a
  for k in [1:r] do
    let v := x*u - (k : Int)*((m : Int)-k+1)*a
    a := u
    u := v
  return u

def roots (m : Nat) : List Nat :=
  (List.range (m/2+1)).filter (fun b => kraw m b 41 == 0)

theorem parity8 : ([280,400,616,760,1680,1716,2520,2574] : List Nat).all
    (fun m => roots m == [m/2]) = true := by native_decide

#print axioms parity8
