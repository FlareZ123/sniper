import Std

namespace PlanarCapFour34

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def A : Int := 26043
def C : Int := 48831
def B : Int := 18387317
def D1 : Int := 8492817
def D2 : Int := 9562933
def D3 : Int := 9885993
def D4 : Int := 10156927

def m (d : Int) : Int := 3 * (A+C) * d - 2*A*B

theorem lower_four (x y j e : Nat) (hxy : y = x+j)
    (_hj : 2 <= j) (hlo : 3*y <= e) (hhi : e <= 4*x) : 7*j <= x+y := by
  omega

theorem lower_five (x y j e : Nat) (hxy : y = x+j)
    (hlo : 3*y <= e) (hhi : e <= 5*x) (hEuler : e+4 <= 2*(x+y)) :
    j+2*max (j+4) ((3*j+1)/2) <= x+y := by
  omega

theorem marks_literal : (m D1, m D2, m D3, m D4) =
    (949951746912, 1190323343064, 1262889726384, 1323747463332) := by decide

theorem marks_bezout : -1104975250767368995965 * m D1 +
    881838683478250304715 * m D2 + m D4 = 12 := by decide

theorem repeat_bezout : -15*A + 8*C = 3 := by decide

theorem cross_bezout : -4122530*A + 11227*D2 = 1 := by decide

theorem repeat_factor : A = 3*8681 := by decide

theorem repeat_8681_not_square : ¬ (8681^2 : Int) ∣ A := by decide

theorem no_simultaneous_mark_divisibility (p : Int)
    (hp : ¬ p ∣ 12) : ¬ (p ∣ m D1 ∧ p ∣ m D2 ∧ p ∣ m D4) := by
  intro h
  apply hp
  rw [← marks_bezout]
  exact Int.dvd_add (Int.dvd_add (Int.dvd_mul_of_dvd_right h.1) (Int.dvd_mul_of_dvd_right h.2.1)) h.2.2

-- A two-edge splice of positive chromatic coefficient magnitudes.
def splice (u v : Int × Int) : Int × Int :=
  (u.1*v.1, u.1*v.1+u.2*v.1+u.1*v.2)

theorem splice_assoc (u v w : Int × Int) : splice (splice u v) w = splice u (splice v w) := by
  rcases u with ⟨a,b⟩
  rcases v with ⟨c,d⟩
  rcases w with ⟨e,f⟩
  simp [splice, Int.mul_add, Int.add_mul, Int.mul_assoc]
  ac_rfl

def chain : Nat → Int × Int → Int × Int → Int × Int
  | 0, _, y => y
  | n+1, x, y => splice x (chain n x y)

theorem chain_first (n : Nat) (a c b d : Int) :
    (chain n (a,c) (b,d)).1 = a^n*b := by
  induction n with
  | zero => simp [chain]
  | succ n ih => simp [chain, splice, ih, Int.pow_succ, Int.mul_left_comm, Int.mul_comm]

theorem chain_second (n : Nat) (a c b d : Int) :
    a * (chain n (a,c) (b,d)).2 = a^n * (a*d + (n:Int)*(a+c)*b) := by
  induction n with
  | zero => simp [chain]
  | succ n ih =>
    simp only [chain, splice]
    rw [Int.mul_add, Int.mul_add, chain_first]
    have h : a * (a * (chain n (a,c) (b,d)).2) = a * (a^n * (a*d + (n:Int)*(a+c)*b)) := congrArg (a * ·) ih
    rw [h]
    simp only [Int.natCast_succ, Int.pow_succ]
    simp only [Int.add_mul, Int.mul_add]
    -- collect products
    ac_rfl

-- Literal incidence-block certificates, independent of graph library.
def F2 : List (List Nat) := [[0,1,4],[0,1,5],[0,3,4],[0,3,5],
  [1,2,4],[1,2,5],[2,3,4],[2,3,5]]
def T3 : List (List Nat) := [[0,1,7],[0,1,8],[0,5,6],[0,5,7],[0,6,8],
  [1,2,7],[1,2,8],[2,3,4],[2,3,7],[2,4,8],[3,4,5],[3,5,7],[4,5,6],[4,6,8]]
def F3 : List (List Nat) := T3.filter (fun f => f != [0,5,7] && f != [2,4,8])
def validBlock (n : Nat) (fs : List (List Nat)) : Bool :=
  fs.eraseDups.length == fs.length && fs.all (fun f =>
    f.length == 3 && f.eraseDups.length == 3 && f.all (· < n)) &&
  (List.range n).all (fun i => (fs.filter (·.contains i)).length == 4)

theorem block2_degrees : validBlock 6 F2 = true ∧ F2.length = 8 := by decide
theorem block3_degrees : validBlock 9 F3 = true ∧ F3.length = 12 := by decide

def partitions : Nat → List (List Nat × Nat)
  | 0 => [([],0)]
  | n+1 => (partitions n).flatMap (fun (as,r) =>
      (List.range (r+1)).map (fun i => (as ++ [i], max r (i+1))))

def factorial : Nat → Int
  | 0 => 1
  | n+1 => (n+1 : Nat) * factorial n

def weights (colors : List Nat) (fs : List (List Nat)) : Int :=
  (fs.map (fun f => -((f.map (fun i => colors.getD i 0)).eraseDups.length : Int))).prod

def chromaticLinear (n : Nat) (fs : List (List Nat)) : Int :=
  (partitions n).foldl (fun s (a,r) => s + (-1 : Int)^(r-1) * factorial (r-1) * weights a fs) 0

def mark (fs : List (List Nat)) (idx u : Nat) : List (List Nat) :=
  fs.zipIdx |>.map (fun (f,i) => if i == idx then f.filter (· != u) else f)

theorem literal2 : chromaticLinear 6 F2 = -48831 ∧ chromaticLinear 6 (mark F2 0 0) = -26043 := by decide

theorem literal3 : chromaticLinear 9 F3 = 18387317 ∧
  chromaticLinear 9 (mark F3 0 0) = 8492817 ∧
  chromaticLinear 9 (mark F3 1 1) = 9562933 ∧
  chromaticLinear 9 (mark F3 1 0) = 9885993 ∧
  chromaticLinear 9 (mark F3 0 1) = 10156927 := by native_decide

#print axioms lower_four
#print axioms lower_five
#print axioms marks_literal
#print axioms marks_bezout
#print axioms repeat_bezout
#print axioms cross_bezout
#print axioms repeat_factor
#print axioms repeat_8681_not_square
#print axioms no_simultaneous_mark_divisibility
#print axioms splice_assoc
#print axioms chain_first
#print axioms chain_second
#print axioms block2_degrees
#print axioms block3_degrees
#print axioms literal2
#print axioms literal3
end PlanarCapFour34
