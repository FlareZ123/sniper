import Std

-- Homogenized integer polynomial evaluation at p/q, q positive.
def hom (cs : List Int) (p q : Int) : Int :=
  match cs with
  | [] => 0
  | c :: tail => c * q ^ tail.length + p * hom tail p q

def signs (cs : List Int) (xs : List (Int × Int)) : Bool :=
  xs.length == cs.length &&
  (xs.zipIdx).all (fun (pq,i) => decide (0 < (-1 : Int)^i * hom cs pq.1 pq.2))

def cases : List (List Int × List (Int × Int)) := [
  ([1,1],[(0,1),(-2,1)]),
  ([4,12],[(0,1),(-1,1)]),
  ([10,66,12],[(0,1),(-1,1),(-6,1)]),
  ([20,248,148],[(0,1),(-1,1),(-2,1)]),
  ([35,739,969,81],[(0,1),(-1,2),(-2,1),(-20,1)]),
  ([1],[(0,1)]),([3,2],[(0,1),(-2,1)]),([6,12],[(0,1),(-1,1)]),
  ([10,42,6],[(0,1),(-1,1),(-8,1)]),
  ([15,112,52],[(0,1),(-1,1),(-3,1)]),
  ([21,252,252,18],[(0,1),(-1,2),(-2,1),(-15,1)]),
  ([2],[(0,1)]),([12,4],[(0,1),(-4,1)]),([42,46],[(0,1),(-1,1)]),
  ([112,272,32],[(0,1),(-1,1),(-10,1)]),([252,1136,436],[(0,1),(-1,1),(-3,1)]),
  ([1],[(0,1)]),([5],[(0,1)]),([15,3],[(0,1),(-6,1)]),
  ([35,23],[(0,1),(-2,1)]),([70,100,9],[(0,1),(-1,1),(-12,1)]),
  ([126,324,93],[(0,1),(-1,1),(-4,1)])]

theorem finite_signs : cases.all (fun c => signs c.1 c.2) = true := by decide

def deriv (cs : List Int) : List Int := (cs.drop 1).zipIdx |>.map (fun (c,i) => c * (i+1 : Nat))
def mixed : List Int :=
  List.zipWith (fun a b => 7241*a+6*b)
    [14,364,2002,3432,2002,364,14]
    [364,90168,2062164,10461200,14776916,5686328,419948]
theorem negative_laguerre :
  (hom (deriv mixed) (-1) 5)^2 - hom mixed (-1) 5 * hom (deriv (deriv mixed)) (-1) 5 = -289220374886260736 := by decide

theorem exponential_lower :
  (3 : Int) * (720*25^6 + 720*42*25^5 + 360*42^2*25^4 + 120*42^3*25^3 + 30*42^4*25^2 + 6*42^5*25 + 42^6) > 16*720*25^6 := by decide
theorem amplitude_constants : (217 : Int)*7*50 > 63*240*5 ∧ (9 : Int)^8 > 33*5^8 ∧ (2 : Int)*63*3*50^2+4*63^3>4*3*50^3 := by decide
#print axioms finite_signs
#print axioms negative_laguerre
#print axioms exponential_lower
#print axioms amplitude_constants
