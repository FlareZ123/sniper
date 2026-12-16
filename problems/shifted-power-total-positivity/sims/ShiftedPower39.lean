import Lean

/-! Independent finite transitions for Conjecture 5.8.
    No Sturm or pseudo-division is used. Coefficients are literally the
    source's finite differences; a negative Newton-moment quadratic form
    excludes all-real roots in the old degree, and strict ordered rational
    sign grids certify all simple interior roots in the new degree.
    The Newton identity and IVT correspondence are proved analytically in
    the accompanying review, not assumed as a Lean real-analysis theorem. -/
namespace ShiftedPower39
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Poly := List Int

def choose : Nat -> Nat -> Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

/-- b^n B_{n,-a/b}(u): coefficient of u^j is
    sum_{k=0}^j (-1)^k choose(j,k) (bk-a)^n. -/
def shifted (n : Nat) (a b : Int) : Poly :=
  (List.range (n+1)).map fun j =>
    (List.range (j+1)).foldl (fun s k =>
      s + (if k%2=0 then 1 else -1) * (choose j k : Int) * (b*(k : Int)-a)^n) 0

def deg (p : Poly) : Nat := p.length-1
def lead (p : Poly) : Int := p.getLastD 0

/-- Coefficient of x^(n-j) in the monic polynomial
    L^(n-1) P(x/L), where L is the leading coefficient. -/
def monicCoeff (p : Poly) (j : Nat) : Int :=
  p.getD (deg p - j) 0 * lead p ^ (j-1)

/-- Newton sums of the roots of L^(n-1) P(x/L), indexed 0..K. -/
def moments (p : Poly) (K : Nat) : List Int :=
  (List.range K).foldl (fun ss k0 =>
    let k := k0+1
    let subtotal := (List.range (min k0 (deg p))).foldl (fun s j0 =>
      let j := j0+1
      s + monicCoeff p j * ss.getD (k-j) 0) 0
    let last := if k <= deg p then (k : Int) * monicCoeff p k else 0
    ss ++ [-subtotal-last]) [(deg p : Int)]

/-- Homogeneous form L^(2D) sum_i g(r_i)^2, with g coefficients v,
    D=degree g and r_i the roots of the original polynomial. -/
def momentForm (p v : Poly) : Int :=
  let D := deg v
  let L := lead p
  let ss := moments p (2*D)
  (List.range v.length).foldl (fun acc j =>
    (List.range v.length).foldl (fun s k =>
      s + v.getD j 0 * v.getD k 0 * L^(2*D-j-k) * ss.getD (j+k) 0) acc) 0

abbrev Point := Int × Int

/-- Homogeneous polynomial value b^degree P(a/b) for b>0. -/
def evalHom (p : Poly) (x : Point) : Int :=
  (List.range p.length).foldl (fun s j =>
    s + p.getD j 0 * x.1^j * x.2^(deg p-j)) 0

def inside (x : Point) : Bool := decide (0 < x.2 ∧ 0 <= x.1 ∧ x.1 <= x.2)
def less (x y : Point) : Bool := decide (x.1*y.2 < y.1*x.2)

def increasing : List Point -> Bool
  | [] => true
  | [_] => true
  | x :: y :: xs => less x y && increasing (y :: xs)

def signs (p : Poly) (xs : List Point) : List Int := xs.map fun x => (evalHom p x).sign

def altern (n : Nat) : List Int := (List.range n).map fun j => if j%2=0 then 1 else -1

def certificate (n : Nat) (a b : Int) (v : Poly) (grid : List Point) : Prop :=
  let p := shifted n a b
  let q := shifted (n+2) a b
  0 < a ∧ 0 < b ∧ 0 < lead p ∧ 0 < lead q ∧
  momentForm p v < 0 ∧
  grid.length = n+3 ∧ grid.all inside = true ∧ increasing grid = true ∧
  signs q grid = altern (n+3)

theorem c2 : certificate 2 11 50
    [-1, 10]
    [(0,1), (1,100), (1,10), (2,5), (1,1)] := by unfold certificate; decide

theorem c4 : certificate 4 49 200
    [-7, 345, -1237, 1000]
    [(0,1), (1,500), (1,10), (1,5), (1,2), (4,5), (1,1)] := by unfold certificate; decide

theorem c6 : certificate 6 259 1000
    [-11, 3679, -46860, 167549, -223801, 100000]
    [(0,1), (1,2500), (1,100), (1,10), (1,5), (1,2), (7,10), (9,10), (1,1)] := by unfold certificate; decide

theorem c8 : certificate 8 133 500
    [-10, 19857, -710135, 6385405, -23215594, 39856894, -32334779, 10000000]
    [(0,1), (1,10000), (1,100), (1,50), (1,10), (3,10), (1,2), (7,10), (9,10), (24,25), (1,1)] := by unfold certificate; decide

theorem c10 : certificate 10 27 100
    [-6, 65598, -6127489, 118626346, -888841895, 3274591374, -6557802326, 7289401024, -4229909618, 1000000000]
    [(0,1), (1,100000), (1,1000), (1,100), (1,10), (1,5), (3,10), (1,2), (7,10), (9,10), (23,25), (99,100), (1,1)] := by unfold certificate; decide

theorem c12 : certificate 12 137 500
    [-2, 145389, -34695234, 1354750600, -18791420837, 125556335777, -467290722300, 1039723067487, -1416331417065, 1158412420324, -522598460322, 100000000000]
    [(0,1), (1,500000), (1,1000), (1,100), (1,50), (1,10), (1,5), (3,10), (1,2), (7,10), (4,5), (9,10), (24,25), (124,125), (1,1)] := by unfold certificate; decide

theorem c14 : certificate 14 553 2000
    [-6, 2336970, -1409710936, 107295441226, -2606374726494, 29159093592475, -179855134917253, 674236218070525, -1619141265359612, 2547318766496467, -2614788422966770, 1687920967449475, -622349735671082, 100000000000000]
    [(0,1), (1,2500000), (1,10000), (1,1000), (1,100), (1,10), (11,100), (1,5), (2,5), (1,2), (7,10), (4,5), (9,10), (93,100), (49,50), (997,1000), (1,1)] := by unfold certificate; decide

/-- The uniform rational starting bound used in the analytic tail proof. -/
theorem nPlusOneBound (n : Nat) (hn : 4 <= n) :
    6*(n+1)*5^n < 12^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 4 <= n
    · calc
        6*(n+1+1)*5^(n+1) = (6*5^n)*(5*(n+2)) := by rw [Nat.pow_succ]; ac_rfl
        _ <= (6*5^n)*(12*(n+1)) := Nat.mul_le_mul_left _ (by omega)
        _ = (6*(n+1)*5^n)*12 := by ac_rfl
        _ < 12^n*12 := Nat.mul_lt_mul_of_pos_right (ih h) (by decide)
        _ = 12^(n+1) := (Nat.pow_succ 12 n).symm
    · have he : n=3 := by omega
      subst n
      decide

theorem squareGrowth (n : Nat) (hn : 5 <= n) : 2*(n+1)^2 <= 3*n^2 := by
  have hmul : 5*n <= n*n := Nat.mul_le_mul_right n hn
  have hlinear : 4*n+2 <= n*n := by omega
  calc
    2*(n+1)^2 = 2*(n*n)+4*n+2 := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add, Nat.mul_one]
      omega
    _ <= 3*n^2 := by simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; omega

/-- n^2 (2/3)^n < 5/9 for every n >=16, without a real-number approximation. -/
theorem tailCutoff (n : Nat) (hn : 16 <= n) :
    9*n^2*2^n < 5*3^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 16 <= n
    · calc
        9*(n+1)^2*2^(n+1) = (9*2^n)*(2*(n+1)^2) := by rw [Nat.pow_succ 2 n]; ac_rfl
        _ <= (9*2^n)*(3*n^2) := Nat.mul_le_mul_left _ (squareGrowth n (by omega))
        _ = (9*n^2*2^n)*3 := by ac_rfl
        _ < (5*3^n)*3 := Nat.mul_lt_mul_of_pos_right (ih h) (by decide)
        _ = 5*3^(n+1) := by rw [Nat.pow_succ]; ac_rfl
    · have he : n=15 := by omega
      subst n
      decide

#print axioms nPlusOneBound
#print axioms squareGrowth
#print axioms tailCutoff
#print axioms c2
#print axioms c4
#print axioms c6
#print axioms c8
#print axioms c10
#print axioms c12
#print axioms c14
end ShiftedPower39
