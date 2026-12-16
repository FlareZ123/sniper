import Std

def memberS (n : Nat) : Bool :=
  (List.range (n / 39 + 1)).any fun a =>
    (List.range (n / 40 + 1)).any fun b =>
      (List.range (n / 47 + 1)).any fun c =>
        39 * a + 40 * b + 47 * c == n

theorem support79 : (List.range 80).filter (fun j => !(memberS (389-j))) = [0,7,39,40,46,47,54,78,79] := by decide

theorem late_rows : ([1,2,3,4,5,6,41,42,43,44,45,81,82,83,84].all fun j => memberS (389-j)) = true := by decide

-- The coefficient of X^j in Z/P^2 for j=81..84 reduces to
-- this quadratic convolution after eliminating rows j-39,j-40.
set_option maxHeartbeats 1000000 in
theorem late_elimination (a b x y z : Int) :
  2*a*(-2*a*x-2*b*y)+2*b*(-2*a*y-2*b*z)+3*a*a*x+6*a*b*y+3*b*b*z =
  -a*a*x-2*a*b*y-b*b*z := by grind

-- Only these shifts can contribute through row 84.
theorem shifts84 : ((List.range 3).flatMap fun m =>
    (List.range 3).filterMap fun n => if 39*m+40*n<=84 then some (39*m+40*n, m,n) else none) =
    [(0,0,0),(40,0,1),(80,0,2),(39,1,0),(79,1,1),(78,2,0)] := by decide
