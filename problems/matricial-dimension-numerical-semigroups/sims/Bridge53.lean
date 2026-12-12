import Std

def memberS (n : Nat) : Bool :=
  (List.range (n / 39 + 1)).any fun a =>
    (List.range (n / 40 + 1)).any fun b =>
      (List.range (n / 47 + 1)).any fun c =>
        39 * a + 40 * b + 47 * c == n

def allowed79 : List Nat := [0,7,39,40,46,47,54,78,79]

theorem support79 : (List.range 80).filter (fun j => !(memberS (389-j))) = allowed79 := by decide

theorem supports :
  (([0,39,40].flatMap fun i => [0,7,39].map fun j => i+j).all
    fun k => allowed79.contains k) = true := by decide

set_option maxHeartbeats 1000000 in
theorem cubic_value (D a e : Int) :
  (D-a)*(D+e)*(D+e) =
    D*D*D + (2*e-a)*D*D + (e*e-2*a*e)*D - a*e*e := by
  grind

theorem missing54 :
  (([0,39,40].flatMap fun i => [0,7,39].map fun j => i+j).contains 54) = false := by decide

theorem support_shifts :
  ((List.range 80).all fun j =>
    if memberS (389-j) then
      ([0,39,40,78,79,80].all fun k =>
        if k <= j then memberS (389-(j-k)) else true)
    else true) = true := by decide
