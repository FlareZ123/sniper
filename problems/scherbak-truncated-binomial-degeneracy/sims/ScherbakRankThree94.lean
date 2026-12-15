import Lean

/- Exact symbolic resultant coefficient certificate. The mathematical bridge
   to the rank-three ordinary-point flag conditions is in the companion note.
   Variables: Z=d-c and T=1/x. A polynomial is a coefficient list, low first. -/
namespace ScherbakRankThree94
abbrev Poly := List Int
abbrev Bi := List Poly

def coeff (p : Poly) (i : Nat) : Int := p[i]?.getD 0

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def add (p q : Poly) : Poly := trim ((List.range (max p.length q.length)).map
  (fun i => coeff p i + coeff q i))

def neg (p : Poly) : Poly := p.map (fun x => -x)
def sub (p q : Poly) : Poly := add p (neg q)
def scale (k : Int) (p : Poly) : Poly := trim (p.map (k * ·))

def mul (p q : Poly) : Poly :=
  if p.isEmpty || q.isEmpty then [] else
  trim ((List.range (p.length + q.length - 1)).map fun i =>
    ((List.range (i+1)).map fun j => coeff p j * coeff q (i-j)).foldl (· + ·) 0)

-- Product (d-i), i=lo+1,...,hi, with d=c+Z.
def dprod (c lo hi : Nat) : Poly :=
  (List.range (hi-lo)).foldl (fun p j => mul p [Int.ofNat c-Int.ofNat (lo+j+1),1]) [1]

-- Q_0=0, Q_m=m(D_(m-1)+T Q_(m-1)).
def qpoly (c : Nat) : Nat → Bi
  | 0 => []
  | m+1 => scale (Int.ofNat (m+1)) (dprod c 0 m) ::
      (qpoly c m).map (scale (Int.ofNat (m+1)))

-- G_ab = Q_b - (D_b/D_a)Q_a.
def gpoly (c a b : Nat) : Bi :=
  let p := qpoly c b
  let q := qpoly c a
  let prod := dprod c a b
  (List.range b).map (fun i => sub (p[i]?.getD []) (mul prod (q[i]?.getD [])))

def eraseIndex (j : Nat) (xs : List α) : List α := xs.take j ++ xs.drop (j+1)

-- Exact sparse Laplace determinant over Z[Z].
def det : Nat → List (List Poly) → Poly
  | 0, _ => [1]
  | _n+1, [] => []
  | n+1, row::rest =>
    (List.range (n+1)).foldl (fun acc j =>
      let e := row[j]?.getD []
      if e.isEmpty then acc else
      let term := mul e (det n (rest.map (eraseIndex j)))
      add acc (if j % 2 = 0 then term else neg term)) []

-- Sylvester matrix for G_ab and G_bc, known T-degrees b-1 and c-1.
def sylvester (a b c : Nat) : List (List Poly) :=
  let p := (gpoly c a b).reverse
  let q := (gpoly c b c).reverse
  let n := b-1
  let m := c-1
  let rows : Bi → Nat → List (List Poly) := fun f count =>
    (List.range count).map (fun i => List.replicate i ([] : Poly) ++ f ++
      List.replicate (count-1-i) ([] : Poly))
  rows p m ++ rows q n

def res (a b c : Nat) : Poly := det (b+c-2) (sylvester a b c)

def positive (p : Poly) : Bool := p.all (fun a => decide (0 ≤ a)) &&
  p.any (fun a => decide (0 < a))
def coherent (p : Poly) : Bool := positive p || positive (neg p)

def checkC (c : Nat) : Bool := (List.range c).all fun b =>
  (List.range b).all fun a => coherent (res a b c)

def eval (p : Poly) (z : Int) : Int := p.foldr (fun a v => a + z*v) 0

-- A positive coefficient gives a strictly positive value at any positive Z.
theorem eval_nonneg (p : Poly) (z : Int) (hz : 0 ≤ z)
    (hp : ∀ a ∈ p, 0 ≤ a) : 0 ≤ eval p z := by
  induction p with
  | nil => simp [eval]
  | cons a p ih =>
    have ha : 0 ≤ a := hp a (by simp)
    have ht : ∀ x ∈ p, 0 ≤ x := fun x hx => hp x (by simp [hx])
    have hv := ih ht
    simp only [eval, List.foldr_cons]
    exact Int.add_nonneg ha (Int.mul_nonneg hz hv)

theorem eval_pos (p : Poly) (z : Int) (hz : 0 < z)
    (hp : ∀ a ∈ p, 0 ≤ a) (hex : ∃ a ∈ p, 0 < a) : 0 < eval p z := by
  induction p with
  | nil => simp at hex
  | cons a p ih =>
    have ha : 0 ≤ a := hp a (by simp)
    have ht : ∀ x ∈ p, 0 ≤ x := fun x hx => hp x (by simp [hx])
    obtain ⟨x, hx, hpos⟩ := hex
    simp only [List.mem_cons] at hx
    simp only [eval, List.foldr_cons]
    cases hx with
    | inl he =>
      subst x
      exact Int.add_pos_of_pos_of_nonneg hpos (Int.mul_nonneg (Int.le_of_lt hz) (eval_nonneg p z (Int.le_of_lt hz) ht))
    | inr hm =>
      have hv := ih ht ⟨x, hm, hpos⟩
      exact Int.add_pos_of_nonneg_of_pos ha (Int.mul_pos hz hv)

theorem eval_neg (p : Poly) (z : Int) : eval (neg p) z = -(eval p z) := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [neg, List.map_cons, eval, List.foldr_cons] at *
    rw [ih, Int.mul_neg, Int.neg_add]

theorem positive_eval (p : Poly) (z : Int) (hz : 0 < z)
    (hp : positive p = true) : 0 < eval p z := by
  simp [positive, Bool.and_eq_true, List.all_eq_true, List.any_eq_true] at hp
  exact eval_pos p z hz hp.1 hp.2

theorem coherent_eval (p : Poly) (z : Int) (hz : 0 < z)
    (hp : coherent p = true) : eval p z ≠ 0 := by
  simp only [coherent, Bool.or_eq_true] at hp
  cases hp with
  | inl h => exact Int.ne_of_gt (positive_eval p z hz h)
  | inr h =>
    have hpos := positive_eval (neg p) z hz h
    rw [eval_neg] at hpos
    omega

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem c2_certificate : checkC 2 = true := by decide +kernel
theorem c3_certificate : checkC 3 = true := by decide +kernel
theorem c4_certificate : checkC 4 = true := by decide +kernel
theorem c5_235_certificate : coherent (res 2 3 5) = true := by decide +kernel
-- Further small c certificates can be added without modifying the model.

#print axioms eval_nonneg
#print axioms eval_pos
#print axioms coherent_eval
#print axioms c2_certificate
#print axioms c3_certificate
#print axioms c4_certificate
#print axioms c5_235_certificate
end ScherbakRankThree94
