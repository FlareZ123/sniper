import Std

/- Arithmetic cores of the tail-cone and forbidden-centre arguments.
The graph/reveal interpretation and ball-union bound are in the manuscript. -/
namespace TerminalCone

def oddSum : Nat -> Nat
  | 0 => 0
  | n+1 => oddSum n + (2*n+1)

theorem odd_sum (n : Nat) : oddSum n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [oddSum, ih, Nat.add_mul, Nat.mul_add]
    omega

-- Prefix mark count, with time 0 excluded from the subtraction.
theorem prefix_bound (k : Nat) (F : Nat -> Nat)
    (first : F 1 <= k) (step : forall t, F (t+1) <= F t + k+1)
    (t : Nat) : F (t+1)+1 <= (k+1)*(t+1) := by
  induction t with
  | zero => simpa using Nat.add_le_add_right first 1
  | succ t ih =>
    rw [Nat.mul_succ]
    have h := step (t+1)
    omega

-- Add the marked prefix and the maximum cover of its suffix.
theorem cone_bound (n k t s M : Nat) (hst : s < t)
    (hm : M+1 <= (k+1)*(t-s)) (hc : n <= M+s+oddSum s) :
    n+1+k*s <= (k+1)*t+s*s := by
  rw [odd_sum] at hc
  have he : t-s+s=t := Nat.sub_add_cancel (Nat.le_of_lt hst)
  have hs : (k+1)*(t-s) + (k+1)*s = (k+1)*t := by
    rw [<- Nat.mul_add, he]
  have hsk : (k+1)*s = k*s+s := by simp [Nat.add_mul]
  omega

-- The two inequalities express that a radius-(s-1) ball at c meets
-- the core [s+1,ell] in fewer than 2*s-1-d points.
-- On the left this follows from right end c+s-1; on the right from
-- left end c-(s-1). We work with integer interval endpoints.
theorem left_bad (s d c L R : Int)
    (_hs : 1 <= s) (_hd : 0 <= d) (hc : c < 2*s-d)
    (hL : s+1 <= L) (hR : R <= c+s-1) :
    R-L+1 < 2*s-1-d := by omega

theorem right_bad (s d c L R ell : Int)
    (_hs : 1 <= s) (_hd : 0 <= d) (hc : ell-s+1+d < c)
    (hL : c-s+1 <= L) (hR : R <= ell) :
    R-L+1 < 2*s-1-d := by omega

-- A positive threshold cannot be reached by an empty intersection.
theorem bad_ball_blocks (s d a b : Nat)
    (hpos : d < 2*s-1)
    (hfirst : a+d+1 <= 2*s-1)
    (hrest : b <= (s-1)*(s-1)) :
    a+b+d < s*s := by
  have hs : 1 <= s := by omega
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le hs
  -- hr : s = 1+r
  subst s
  simp [Nat.add_mul, Nat.mul_add] at *
  omega

-- Count the two disjoint bad intervals in the suffix, using d<=s-1.
theorem bad_count (s d k : Nat) (hs : 2 <= s) (_hd : d <= s-1)
    (hk : k+2*d <= 3*s-3) :
    k <= (2*s-d-2)+(s-d-1) := by omega

-- Parity choices give the sharpened numerator. r>=1, k=2r or 2r+1.
theorem even_choice (r : Nat) (hr : 1 <= r) :
    let k := 2*r
    let s := r+1
    let D := r/2
    D <= s-1 /\ k+2*D <= 3*s-3 /\
      k*s + D + 1 = s*s + r*r + r/2 := by
  dsimp
  constructor
  · omega
  constructor
  · omega
  · simp [Nat.mul_add, Nat.add_mul]
    simp [Nat.mul_assoc]
    omega

theorem odd_choice (r : Nat) (hr : 1 <= r) :
    let k := 2*r+1
    let s := r+1
    let D := (r-1)/2
    D <= s-1 /\ k+2*D <= 3*s-3 /\
      k*s + D + 1 = s*s + r*(r+1) + (r+1)/2 := by
  dsimp
  constructor
  · omega
  constructor
  · omega
  · simp [Nat.mul_add, Nat.add_mul]
    simp [Nat.mul_assoc]
    omega

-- Specialization of the strengthened bound to k=3.
theorem three_choice (n t : Nat) (h : n+4 <= 4*t) : (n+3)/4+1 <= t := by omega

#print axioms odd_sum
#print axioms prefix_bound
#print axioms cone_bound
#print axioms left_bad
#print axioms right_bad
#print axioms bad_ball_blocks
#print axioms bad_count
#print axioms even_choice
#print axioms odd_choice
#print axioms three_choice
end TerminalCone
