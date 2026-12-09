import Std

namespace MetricThree

abbrev Aff := Int × Int
def plus (x y : Aff) : Aff := (x.1 + y.1, x.2 + y.2)
def neg (x : Aff) : Aff := (-x.1,-x.2)
def eval (x : Aff) (D : Int) : Int := x.1*D+x.2

def c : Fin 6 → Aff
  | 0 => (0,0)
  | 1 => (0,1)
  | 2 => (1,0)
  | 3 => (0,1)
  | 4 => (0,2)
  | _ => (1,0)
def R : Fin 6 → Aff
  | 1 => (1,-2)
  | 4 => (1,-3)
  | _ => (0,0)
def P : Fin 6 → Aff
  | 2 => (1,-2)
  | 5 => (1,-3)
  | _ => (0,0)
def residue (i : Fin 6) : Int := (i.val % 3 : Nat)
def pos (i : Fin 6) : Int := if i.val=0 then 0 else 1

def s (a b c : Fin 6) : Int := residue a + residue b + residue c
def eVal (e : Bool) : Int := if e then 1 else 0
def q (e : Bool) (a b c : Fin 6) : Int := (2*s a b c+3*eVal e+5)/6
def u (e : Bool) (a b c : Fin 6) : Int :=
  (2*s a b c+3*eVal e-6*q e a b c+(if e then 5 else 6))/2

def valid (e : Bool) (a b c : Fin 6) : Bool :=
  (e || decide (pos a+pos b+pos c ≥ 2)) &&
  (decide (a.val ≥ 3 || b.val ≥ 3 || c.val ≥ 3 || 2*s a b c+3*eVal e ≥ 7))

def base (e : Bool) (a b z : Fin 6) : Aff :=
  plus (plus (plus (c a) (c b)) (c z)) (-q e a b z,1+2*eVal e)

def center (e : Bool) (a b z : Fin 6) : List Aff :=
  if e then
    [plus (plus (R a) (R b)) (R z),
     plus (1,-3-pos a) (neg (P a)),
     plus (1,-3-pos b) (neg (P b)),
     plus (1,-3-pos z) (neg (P z))]
  else
    [(0,0), R a, R b, R z,
     plus (1,-1-pos a-pos b-pos z) (neg (plus (plus (P a) (P b)) (P z)))]

def branches (e : Bool) (a b z : Fin 6) : List Aff :=
  (center e a b z).map (plus (base e a b z))
def qualifies (bound : Int) (x : Aff) : Bool :=
  decide (x.1 ≥ 0 ∧ eval x 3 ≥ bound)
def good (e : Bool) (a b z : Fin 6) : Bool :=
  !valid e a b z || (branches e a b z).any (qualifies (u e a b z))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_certificate : ∀ (e : Bool) (a b z : Fin 6), good e a b z = true := by
  decide

theorem affine_lower (x : Aff) (D bound : Int) (hD : 3 ≤ D)
    (h : qualifies bound x = true) : bound ≤ eval x D := by
  have hh : x.1 ≥ 0 ∧ eval x 3 ≥ bound := of_decide_eq_true h
  have hm := Int.mul_le_mul_of_nonneg_left hD hh.1
  unfold eval at *
  omega

theorem symbolic_certificate (e : Bool) (a b z : Fin 6) (D : Int)
    (hD : D ≥ 3) (hv : valid e a b z = true) :
    ∃ x ∈ branches e a b z, u e a b z ≤ eval x D := by
  have h := finite_certificate e a b z
  simp [good, hv] at h
  obtain ⟨a1, b1, hx, hp⟩ := h
  let x : Aff := (a1,b1)
  exact ⟨x,hx,affine_lower x D _ hD hp⟩

#print axioms finite_certificate
#print axioms symbolic_certificate
end MetricThree
