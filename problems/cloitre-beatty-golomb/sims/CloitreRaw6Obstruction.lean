import Std

namespace CloitreRaw6Obstruction

-- Coordinates (a,b) mean (a+b*sqrt 6)/6.
abbrev Pair := Int × Int

def add (u v : Pair) : Pair := (u.1+v.1,u.2+v.2)
def sub (u v : Pair) : Pair := (u.1-v.1,u.2-v.2)
def scale (n : Int) (u : Pair) : Pair := (n*u.1,n*u.2)
def pos (u : Pair) : Bool :=
  if u.1 = 0 then decide (u.2 > 0)
  else if u.2 = 0 then decide (u.1 > 0)
  else if u.1 > 0 then
    if u.2 > 0 then true else decide (u.1*u.1 > 6*u.2*u.2)
  else if u.2 < 0 then false else decide (6*u.2*u.2 > u.1*u.1)
def lt (u v : Pair) : Bool := pos (sub v u)
def le (u v : Pair) : Bool := (u == v) || lt u v
def inHalf (u a b : Pair) : Bool := le a u && lt u b

def c : Pair := (0,1)
def one : Pair := (6,0)
def zero : Pair := (0,0)
def a1 : Pair := (-12,5)
def b1 : Pair := (-9,4)
def a2 : Pair := (-6,3)
def b2 : Pair := (-8,4)
def a3 : Pair := (0,1)
def b3 : Pair := (-7,4)
def strip : Pair := (6,-1)
def t4 : Pair := (-6,4)
def t2 : Pair := (0,2)
def K : Pair := (-6,9)
def inJ (x : Pair) : Bool := inHalf x a1 b1 || inHalf x a2 b2 || inHalf x a3 b3

-- Each floor is explicitly checked by 0 <= x-jc-m < 1; the total is Phi(x).
def fracAt (x : Pair) (j : Nat) (m : Int) : Pair :=
  sub (sub x (scale (Int.ofNat j) c)) (scale m one)
def checkRow (x v : Pair) (ms : List Int) : Bool :=
  ms.length == 6 &&
  (ms.zipIdx.all fun (m,j) => inHalf (fracAt x j m) zero one) &&
  (ms.zipIdx.foldl (fun u (m,j) => add u (fracAt x j m)) zero == v)

def rows : List (Pair × Pair × List Int) := [
  (zero,(54,-15),[0,-1,-1,-2,-2,-3]),
  (a1,(-24,15),[0,-1,-1,-2,-2,-2]),
  (a2,(6,3),[0,-1,-1,-1,-2,-2]),
  (a3,(36,-9),[0,0,-1,-1,-2,-2]),
  (t4,(-6,9),[0,0,-1,-1,-1,-2]),
  (t2,(24,-3),[0,0,0,-1,-1,-2]),
  (strip,(72,-21),[0,0,-1,-1,-2,-2])]

-- The floor rows above are exact certificates, not floating samples.
theorem sawtooth_values : rows.all (fun (x,v,ms) => checkRow x v ms) = true := by decide

theorem sawtooth_order_and_window :
  (lt zero a1 && lt a1 a2 && lt a2 a3 && lt a3 strip && lt strip t4 &&
    lt t4 t2 && lt t2 one &&
    lt K (54,-15) && lt (-24,15) K && lt (6,3) K && lt (36,-9) K &&
    lt K (24,-3) && lt K (72,-21) &&
    (add (-24,15) (scale 6 (sub b1 a1)) == K) &&
    (add (6,3) (scale 6 (sub b2 a2)) == K) &&
    (add (36,-9) (scale 6 (sub b3 a3)) == K) &&
    lt a1 b1 && lt b1 a2 && lt a2 b2 && lt b2 a3 && lt a3 b3 && lt b3 strip) = true := by decide

theorem gap_two_points :
  (inJ a2 && inJ a3 && !inJ (add a2 c) && !inJ (add a3 c) &&
   (sub (add a2 (scale 2 c)) one == a1) &&
   (sub (add a3 (scale 2 c)) one == a2) &&
   lt (1,0) (sub a3 a2)) = true := by decide

-- Strict c bounds 2/5 < c < 5/12, enough for all real arc estimates.
theorem c_bounds : (lt (12,0) (scale 5 c) &&
    lt (scale 12 c) (30,0)) = true := by decide

theorem circle_cut_spacing :
  ([sub b1 a1,sub a2 b1,sub b2 a2,sub a3 b2,sub b3 a3,
    sub (add a1 one) b3].all fun u => lt (1,0) (scale 5 u)) = true := by decide

-- Four positive base displacements, all at most 1/6.
def displacements : List Pair := [(-2,1),(-4,2),(3,-1),(1,0)]
theorem displacement_bounds : displacements.all (fun u => lt zero u && le u (1,0)) = true := by decide

def H (h : Int) : Prop := h=0 ∨ h=3 ∨ h=4 ∨ h=5

theorem pell_mod_six (p q : Int) (hp : p*p-6*q*q=1) : p%6=1 ∨ p%6=5 := by
  have hm := congrArg (fun z : Int => z % 6) hp
  change (p*p-6*q*q)%6=1 at hm
  rw [Int.sub_emod, Int.mul_assoc 6 q q, Int.mul_emod_right] at hm
  simp at hm
  rw [Int.mul_emod] at hm
  have hr : 0 ≤ p%6 ∧ p%6 < 6 := by omega
  have hc : p%6=0 ∨ p%6=1 ∨ p%6=2 ∨ p%6=3 ∨ p%6=4 ∨ p%6=5 := by omega
  rcases hc with h|h|h|h|h|h <;> simp [h] at hm ⊢

-- Each base displacement is positive, <= 1/6, and the transformed cut
-- stays in the same integer rectangle.  All computations are uniform p,q.
theorem rectangle_successor (p q j h : Int) (hp : 0<p) (hq : 0<q)
    (hj : 0≤j ∧ j≤2*p+6*q) (hh : H h) (hm : p%6=1 ∨ p%6=5) :
    ∃ a b : Int,
      ((a=-2 ∧ b=1) ∨ (a=-4 ∧ b=2) ∨ (a=3 ∧ b=-1) ∨ (a=1 ∧ b=0)) ∧
      (0≤j+b*p-a*q ∧ j+b*p-a*q≤2*p+6*q) ∧ H ((h+a*p)%6) := by
  rcases hm with hm|hm <;> rcases hh with rfl|rfl|rfl|rfl
  · by_cases hj' : j+p+2*q ≤ 2*p+6*q
    · refine ⟨-2,1,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨3,-1,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+2*p+4*q ≤ 2*p+6*q
    · refine ⟨-4,2,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨1,0,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+2*p+4*q ≤ 2*p+6*q
    · refine ⟨-4,2,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨1,0,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+p+2*q ≤ 2*p+6*q
    · refine ⟨-2,1,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨1,0,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+2*p+4*q ≤ 2*p+6*q
    · refine ⟨-4,2,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨1,0,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+p+2*q ≤ 2*p+6*q
    · refine ⟨-2,1,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨3,-1,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+p+2*q ≤ 2*p+6*q
    · refine ⟨-2,1,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨1,0,?_,?_,?_⟩ <;> simp [H] <;> omega
  · by_cases hj' : j+2*p+4*q ≤ 2*p+6*q
    · refine ⟨-4,2,?_,?_,?_⟩ <;> simp [H] <;> omega
    · refine ⟨1,0,?_,?_,?_⟩ <;> simp [H] <;> omega

-- Every point of the rectangle, with origin (4-L)c, is one of
-- the six window boundaries translated backward by k in [0,L].
def End (a b : Int) : Prop :=
  (a=-12 ∧ b=5) ∨ (a=-9 ∧ b=4) ∨ (a=-6 ∧ b=3) ∨
  (a=-8 ∧ b=4) ∨ (a=0 ∧ b=1) ∨ (a=-7 ∧ b=4)

theorem rectangle_cuts (L j h : Int) (hL : 1≤L) (hj : 0≤j ∧ j≤L) (hh : H h) :
    ∃ a b k z : Int, End a b ∧ (0≤k ∧ k≤L) ∧
      a=h+6*z ∧ b-k=j+4-L := by
  rcases hh with rfl|rfl|rfl|rfl
  · by_cases htop : j=L
    · refine ⟨-12,5,1,-2,?_,?_,?_,?_⟩ <;> (try simp [End]) <;> omega
    · refine ⟨-6,3,L-j-1,-1,?_,?_,?_,?_⟩ <;> (try simp [End]) <;> omega
  · refine ⟨-9,4,L-j,-2,?_,?_,?_,?_⟩ <;> (try simp [End]) <;> omega
  · refine ⟨-8,4,L-j,-2,?_,?_,?_,?_⟩ <;> (try simp [End]) <;> omega
  · refine ⟨-7,4,L-j,-2,?_,?_,?_,?_⟩ <;> (try simp [End]) <;> omega

-- Six-fold numerator coordinate multiplication by lambda=p-q*sqrt 6.
theorem pell_scaled_pair (a b p q : Int) :
  (p*a-6*q*b, p*b-q*a) = (a*p-6*b*q, b*p-a*q) := by
  apply Prod.ext <;> simp [Int.mul_comm, Int.mul_left_comm]

#print axioms sawtooth_values
#print axioms sawtooth_order_and_window
#print axioms gap_two_points
#print axioms c_bounds
#print axioms circle_cut_spacing
#print axioms displacement_bounds
#print axioms pell_mod_six
#print axioms rectangle_successor
#print axioms rectangle_cuts
#print axioms pell_scaled_pair
end CloitreRaw6Obstruction
