import Std

namespace BoundaryRun24

-- The two long sides at a pentagon's unique acute vertex are x,y.
-- The opposite parallel sides have lengths x-t,y-t.
theorem pentagon_area_identity (a b t : Int) :
    t*t + 2*t*(a+b) + 2*a*b + t*t = 2*(a+t)*(b+t) := by grind

theorem pentagon_product_bound (x y t K B : Int)
    (ht : 0 <= t) (hx : t <= x) (hy : t <= y)
    (ha : K+t*t = 2*x*y) (hb : K <= B) : x*y <= B := by
  have hy0 : 0 <= y := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hx hy0
  have h2 := Int.mul_le_mul_of_nonneg_left hy ht
  grind

theorem long_step_height (x y t U B : Int)
    (hy : 0 <= y) (ht : U <= t) (hx : t <= x)
    (hp : x*y <= B) : U*y <= B := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show U <= x by omega) hy
  omega

-- Count large drops in a run. Entries are its successive nonnegative
-- drops, not the widths. A tail containing k large drops has total
-- drop at least U*k. The initial width bounds this sum.
def largeCount (U : Nat) (ts : List Nat) : Nat :=
  (ts.filter (fun t => U <= t)).length

theorem large_count_sum (U : Nat) (ts : List Nat) :
    U * largeCount U ts <= ts.sum := by
  induction ts with
  | nil => simp [largeCount]
  | cons t ts ih =>
    by_cases h : U <= t
    · simp [largeCount, h, List.sum_cons]
      rw [Nat.mul_add]
      unfold largeCount at ih
      omega
    · simp [largeCount, h, List.sum_cons]
      unfold largeCount at ih
      omega

theorem large_tail_bound (U y B : Nat) (ts : List Nat)
    (hdrop : ts.sum <= y) (hheight : U*y <= B) :
    U*U*largeCount U ts <= B := by
  have h := large_count_sum U ts
  have h1 := Nat.mul_le_mul_left U (Nat.le_trans h hdrop)
  rw [← Nat.mul_assoc] at h1
  exact Nat.le_trans h1 hheight

-- Each change of the orientation bit is either a double-acute interval
-- or a no-acute interval. The signed difference telescopes.
def bit (b : Bool) : Int := if b then 1 else 0

def rise : Bool → List Bool → Int
  | _, [] => 0
  | b, c::cs => (if !b && c then 1 else 0) + rise c cs

def fall : Bool → List Bool → Int
  | _, [] => 0
  | b, c::cs => (if b && !c then 1 else 0) + fall c cs

def lastBit : Bool → List Bool → Bool
  | b, [] => b
  | _, c::cs => lastBit c cs

theorem sign_telescopes (b : Bool) (cs : List Bool) :
    rise b cs - fall b cs = bit (lastBit b cs) - bit b := by
  induction cs generalizing b with
  | nil => simp [rise, fall, lastBit]
  | cons c cs ih =>
    have h := ih c
    simp only [rise, fall, lastBit]
    cases b <;> cases c <;> simp [bit] at h ⊢ <;> omega

theorem no_acute_switch_bound (b : Bool) (cs : List Bool) :
    fall b cs <= rise b cs+1 := by
  have h := sign_telescopes b cs
  have hb : 0 <= bit b := by cases b <;> decide
  have hl : bit (lastBit b cs) <= 1 := by cases lastBit b cs <;> decide
  have hb' : bit b <= 1 := by cases b <;> decide
  have hl' : 0 <= bit (lastBit b cs) := by cases lastBit b cs <;> decide
  omega

-- Euler count for generic trivalent maps with six degree-two parent
-- corners, all other vertices of degree three.
theorem trivalent_euler (V E r : Int)
    (he : V-E+r=1) (hd : 2*E=3*V-6) : V=2*r+4 := by omega

theorem degrees_of_freedom (I J r Eint : Int)
    (hV : I+J=2*r+4) (hE : Eint=I+r-1) :
    2*I+J-6-Eint=r-1 := by omega

-- The primitive covector normals around an ordinary trivalent vertex.
def normals : List (Int × Int) := [(1,0),(0,1),(1,1),(-1,0),(0,-1),(-1,-1)]
theorem normal_cycle_a : (1:Int)+0+(-1)=0 ∧ 0+1+(-1)=0 := by decide
theorem normal_cycle_b : (-1:Int)+0+1=0 ∧ 0+(-1)+1=0 := by decide

-- For one Laplacian edge, the two endpoint contributions give a square.
theorem laplace_pair (w a b : Int) :
    w*a*(a-b)+w*b*(b-a)=w*(a-b)*(a-b) := by grind

theorem laplace_pair_pos (w a b : Int) (hw : 0 < w) (hne : a ≠ b) :
    0 < w*(a-b)*(a-b) := by
  have hs : 0 < (a-b)*(a-b) := by
    by_cases hh : 0 < a-b
    · exact Int.mul_pos hh hh
    · have hp : 0 < b-a := by omega
      have hm := Int.mul_pos hp hp
      grind
  have h := Int.mul_pos hw hs
  grind

#print axioms pentagon_area_identity
#print axioms pentagon_product_bound
#print axioms long_step_height
#print axioms large_count_sum
#print axioms large_tail_bound
#print axioms sign_telescopes
#print axioms no_acute_switch_bound
#print axioms trivalent_euler
#print axioms degrees_of_freedom
#print axioms normal_cycle_a
#print axioms normal_cycle_b
#print axioms laplace_pair
#print axioms laplace_pair_pos

end BoundaryRun24
