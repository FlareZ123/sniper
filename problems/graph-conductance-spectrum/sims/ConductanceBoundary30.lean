import Std

namespace ConductanceBoundary30

def ab (x : Int) : Int := if 0 ≤ x then x else -x
def mx (x y : Int) : Int := if x ≤ y then y else x

theorem pairMean (x a : Int) (ha : 0 ≤ a) :
    ab (x+a) + ab (x-a) = 2 * mx (ab x) a := by
  simp only [ab, mx]
  split <;> split <;> split <;> split <;> omega

theorem concentration (x a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ab (x+a+b) + ab (x-a-b) + ab (x+a-b) + ab (x-a+b) ≤
      2 * (ab (x+(a+b)) + ab (x-(a+b))) := by
  simp only [ab]
  split <;> split <;> split <;> split <;> split <;> split <;> omega

-- A finite exact evaluation of the tail losses used in the proof.
def sums : List Int → List Int
  | [] => [0]
  | a::as => (sums as).flatMap fun x => [x+a,x-a]
def excess (c : Int) (as : List Int) : Int :=
  ((sums as).map (fun x => ab (c+x)-c)).foldl (·+·) 0

theorem tail4 : excess 9 [2,2,2,2,3] = 4 := by decide
theorem tail5 : excess 9 [2,2,2,2,2,3] = 8 := by decide
theorem tail6 : excess 9 [2,2,2,2,2,2] = 6 := by decide
theorem tail5d2 : excess 10 [2,2,2,2,2,2] = 4 := by decide

-- This is the exact scaled expected margin (scale sixteen) after using
-- E|9+D|-9 <= 1/8.
theorem gate13 (p M : Int) (hp : 4 ≤ p) (hM : M ≤ 16) :
    -18*16 + 8*(9*p-M+15)-5 > -16 := by omega
theorem gate13Perfect (p M : Int) (hp : 5 ≤ p) (hM : M ≤ 19) :
    -18*16 + 8*(9*p-M+15)-5 > -16 := by omega
theorem gate13Unmatched2 (M : Int) (hM : M ≤ 18) :
    -18*32 + 16*(45-M+10)-5 > -32 := by omega

theorem gate15 (p M : Int) (hp : 3 ≤ p) (hM : M ≤ 15) :
    -28 + 9*p-M+15 > -2 := by omega

-- Walsh coefficient and parity restrictions, used only once the graph
-- argument has established balanced interpair edge counts.
theorem oddPair (a d L : Int) (ha : a = 1 ∨ a = -1)
    (_hd1 : -3 ≤ d) (_hd2 : d ≤ 3) (hpar : (d-a)%2 = 0)
    (h1 : 9*a-5*d ≤ L) (h2 : -(9*a-5*d) ≤ L) : 4 ≤ L := by omega

theorem zeroSlack4 (a d : Int) (ha : -1 ≤ a ∧ a ≤ 1)
    (_hd : -3 ≤ d ∧ d ≤ 3) (hpar : (d-a)%2 = 0)
    (h1 : 9*a-5*d ≤ 4) (h2 : -(9*a-5*d) ≤ 4) : d = a := by omega

theorem order13EvenEdges (M : Int) (h1 : 12 ≤ M) (h2 : M ≤ 15)
    (hp : M%2 = 0) : M = 12 ∨ M = 14 := by omega

theorem degreeDeficit (s t : Int) (hs : 0 ≤ s ∧ s ≤ 3)
    (ht : 0 ≤ t ∧ t ≤ 3) : ab (s-t) ≤ 6-s-t := by
  simp only [ab]; split <;> omega

-- Score using the smaller cardinality side and its missing internal and
-- crossing counts; the actual minimum volume can only lower this score.
theorem scoreIdentity (n t a r : Int) :
    5*(t*(n-1)-2*a-r)-9*(t*(n-t)-r) =
      9*(t*t)-4*(n*t)-5*t+4*r-10*a := by
  simp only [Int.mul_sub, Int.mul_one]
  rw [Int.mul_comm t n]
  omega

def checkSmallSides (n k M a b : Nat) : Bool :=
  (List.range (k-1)).all fun i =>
    let t := i+1
    b*(t*(n-t)-M) > a*(t*(n-1)-M)

theorem small15 : checkSmallSides 15 7 6 4 7 = true := by decide
theorem small17 : checkSmallSides 17 8 1 9 16 = true := by decide

#print axioms pairMean
#print axioms concentration
#print axioms tail4
#print axioms tail5
#print axioms tail6
#print axioms tail5d2
#print axioms gate13
#print axioms gate13Perfect
#print axioms gate13Unmatched2
#print axioms gate15
#print axioms oddPair
#print axioms zeroSlack4
#print axioms order13EvenEdges
#print axioms degreeDeficit
#print axioms scoreIdentity
#print axioms small15
#print axioms small17
end ConductanceBoundary30
