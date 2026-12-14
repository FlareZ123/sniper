import Std

namespace WeightedLocal48

-- A row of signed majority margins, grouped by the two neighbourhoods of z.
-- The internal signed sums vanish; the cross signed sum is +1 on P and -1 on M.
theorem posRow (g t : Int) : (g-2*t)-g = -2*t := by omega
theorem negRow (g t : Int) : -(g+2*t)+g = -2*t := by omega
theorem centerRow (r g t : Int) : r*(g+2*t)-r*(g-2*t) = 4*r*t := by grind

theorem massBalance (r g t : Int) : r*(g+2*t)+r*(g-2*t)+g = (2*r+1)*g := by grind

theorem massPositive (g t : Int) (_hg : 0 < g) (ht : 0 <= t) (h : 2*t < g) :
    0 < g+2*t ∧ 0 < g-2*t := by omega

-- Necessity: nonnegative shifted weights with a maximal signed sum
-- cannot put any positive mass on the negative side.
theorem zeroNegativeMass (p m r : Int) (h₁ : p+m=2*r) (h₂ : p-m=2*r) :
    m=0 ∧ p=2*r := by omega

theorem parityStep (a s : Int) (h : (s-a)%2=0) : a%2=s%2 := by omega

-- The binary heap recurrence is just the complement of the two rank counts.
theorem complementEven (q f : Int) : 2*q-(q+(f+1)/2)=(2*q-f)/2 := by omega
theorem complementOdd (q f : Int) : 2*q-(q+1+f/2)=(2*q-f-1)/2 := by omega

theorem binaryStep (A B D b : Int) (hD : 0 < D) (hB : 0 ≤ B ∧ B < D)
    (hA : A = D * (A/D) + B) :
    (A/D-b)/2 = (A-D*b)/(2*D) := by
  -- A division identity, proved by quotient/remainder and nonnegative residual.
  have h₂ : 0 < 2*D := by omega
  let Q := (A/D-b)/2
  let R := (A/D-b)%2
  have hR : 0 ≤ R ∧ R < 2 := by
    constructor <;> dsimp [R] <;> omega
  have hQ : A/D-b=2*Q+R := by dsimp [Q,R]; omega
  have hDR : 0 ≤ D*R := Int.mul_nonneg (by omega) hR.1
  have hDR' : D*R ≤ D := by
    have h : R=0 ∨ R=1 := by omega
    rcases h with h | h <;> simp [h] <;> omega
  have he : A-D*b=(2*D)*Q+(D*R+B) := by
    calc
      A-D*b = D*(A/D-b)+B := by rw [Int.mul_sub]; omega
      _ = D*(2*Q+R)+B := by rw [hQ]
      _ = (2*D)*Q+(D*R+B) := by
        simp [Int.mul_add, Int.mul_comm, Int.mul_left_comm]; omega
  have hr : 0 ≤ D*R+B ∧ D*R+B < 2*D := by omega
  have hdiv : ((2*D)*Q+(D*R+B))/(2*D)=Q := by
    rw [Int.mul_comm (2*D) Q, Int.add_comm (Q*(2*D))]
    rw [Int.add_mul_ediv_right _ _ (by omega)]
    have hz : (D*R+B)/(2*D)=0 := Int.ediv_eq_zero_of_lt hr.1 hr.2
    omega
  rw [he,hdiv]

abbrev Rank := Nat × Nat × Nat

def rankAt (r : Rank) (j : Nat) : Nat := if j=0 then r.1 else if j=1 then r.2.1 else r.2.2

def rankSum (r : Rank) : Nat := r.1+r.2.1+r.2.2

def votes (a b : Rank) : Nat := (List.range 3).countP (fun j => rankAt a j < rankAt b j)

def check (R : List Rank) : Bool := Id.run do
  let n := R.length
  let r := (n-1)/2
  let z := R[n-1]!
  let P := R.take (n-1) |>.filter (fun a => votes z a == 2)
  let M := R.take (n-1) |>.filter (fun a => votes a z == 2)
  let regular := fun (X : List Rank) => X.all (fun a => X.countP (fun b => votes a b == 2) == (X.length-1)/2)
  return n == 2*r+1 && R.all (fun a => rankSum a == 3*r) &&
    (List.range 3).all (fun j => (List.range n).all (fun k => R.countP (fun a => rankAt a j == k) == 1)) &&
    P.length == r && M.length == r && regular P && regular M && regular R &&
    R.all (fun a => R.all (fun b => a == b || votes a b == 1 || votes a b == 2))

def extra7 : List Rank := [(0,8,13),(1,9,11),(2,5,14),(3,11,7),(4,12,5),(5,14,2),
    (7,10,4),(8,13,0),(9,0,12),(10,1,10),(11,2,8),(12,3,6),
    (13,7,1),(14,4,3),(6,6,9)]

def extra15 : List Rank := [(0, 17, 28), (1, 18, 26), (3, 19, 23), (4, 20, 21), (5, 21, 19), (6, 22, 17), (16, 23, 6), (17, 28, 0), (18, 0, 27), (19, 1, 25), (20, 3, 22), (21, 4, 20), (22, 5, 18), (23, 6, 16), (28, 16, 1), (2, 13, 30), (7, 14, 24), (8, 24, 13), (9, 25, 11), (10, 26, 9), (11, 27, 7), (12, 29, 4), (13, 30, 2), (14, 2, 29), (24, 7, 14), (25, 8, 12), (26, 9, 10), (27, 10, 8), (29, 11, 5), (30, 12, 3), (15, 15, 15)]

theorem extra7_checked : check extra7 = true := by decide

theorem extra15_checked : check extra15 = true := by decide

end WeightedLocal48
