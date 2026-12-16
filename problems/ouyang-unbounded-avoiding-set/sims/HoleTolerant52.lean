import Std

/- Local, finite certificates for the near-minimum anchor theorem.
   The group-to-word transport and telescoping are established in the manuscript. -/
namespace HoleTolerant52
set_option maxHeartbeats 0
set_option maxRecDepth 8192

inductive Color where
  | C | TL | TR | OL | OR | L | R | H
  deriving DecidableEq, Repr
open Color

def inA : Color -> Bool
  | C | TL | OL | L => true
  | _ => false

def inD : Color -> Bool
  | C | TR | OR | R => true
  | _ => false

def inT : Color -> Bool
  | TL | TR => true
  | _ => false

def inO : Color -> Bool
  | OL | OR => true
  | _ => false

def one (b : Bool) : Nat := if b then 1 else 0

def allowed (a b : Color) : Bool :=
  (decide (a = TR) == decide (b = TL)) &&
    ((inD a && inA b) == (decide (a = TR) && decide (b = TL)))

-- e means equality of the actual marked labels (irrelevant if not both O).
def penalty (a b : Color) (e : Bool) : Nat :=
  one (decide (a = OL) && inA b && !(decide (b = OL) && e)) +
  one (decide (b = OR) && inD a && !(decide (a = OR) && e)) +
  one (decide (a = OL) && decide (b = OR) && !e)

def lossO (a b : Color) (e : Bool) : Nat := one (inO a && !(inO b && e))
def lossT (a b : Color) : Nat := one (inT a && !inT b)
def occC (a : Color) : Nat := one (decide (a = C))
def occH (a : Color) : Nat := one (decide (a = H))

def p1 : Color -> Nat
  | C | OL | OR | L => 1
  | _ => 0

def p2 : Color -> Color -> Nat
  | C, TR => 1
  | C, OR | C, R | C, H => 2
  | TL, C | TL, OL | TL, OR | TL, L | TL, R | TL, H => 1
  | OL, C | OL, OL | OL, OR | OL, L => 2
  | OL, TR | OL, R | OL, H => 1
  | OR, OR => 2
  | OR, TR | OR, R | OR, H => 1
  | L, TR => 1
  | L, C | L, OL | L, OR | L, L | L, R | L, H => 2
  | R, OR => 1
  | _, _ => 0

-- Three truth values must be the equality pattern of three labels.
def eqOK (e01 e12 e02 : Bool) : Bool :=
  (!(e01 && e12) || e02) && (!(e01 && e02) || e12) &&
    (!(e12 && e02) || e01)

theorem local_pair (a b : Color) (e : Bool) :
    allowed a b = true ->
    lossO a b e + occC a + p1 b <=
      lossT a b + occH a + penalty a b e + p1 a := by
  cases a <;> cases b <;> cases e <;> decide

theorem local_triple (a b c : Color) (e01 e12 e02 : Bool) :
    allowed a b = true -> allowed b c = true -> eqOK e01 e12 e02 = true ->
    lossO a c e02 + occC a + p2 b c <=
      lossT a c + 2 * occH a + penalty a b e01 + penalty b c e12 + p2 a b := by
  cases a <;> cases b <;> cases c <;> cases e01 <;> cases e12 <;> cases e02 <;> decide

-- Disjoint hole charges: P<=h, M3<=P, Q+M1<=h, M2<=m*h.
theorem total_defect (m h p q m1 m2 m3 : Nat)
    (hp : p <= h) (hm3 : m3 <= p) (hqm1 : q+m1 <= h)
    (hm2 : m2 <= m*h) :
    p+q+m1+m2+m3 <= (m+3)*h := by
  simp only [Nat.add_mul]
  omega

theorem pair_budget (m h delta defect own other : Nat)
    (hd : defect <= (m+3)*h)
    (ht : other + (delta+h) <= own+h+defect) :
    other + delta <= own + (m+3)*h := by omega

theorem triple_budget (m h delta defect own other : Nat)
    (hd : defect <= (m+3)*h)
    (ht : other + (delta+h) <= own+2*h+2*defect) :
    other + delta <= own + (2*m+7)*h := by
  simp only [Nat.add_mul, Nat.mul_assoc] at hd ht ⊢
  omega

-- Aggregate cost for v distinct nonzero labels, b doubled coefficients.
theorem relation_cost (v b h delta : Nat) (hv : 0 < v) (hb : b <= v)
    (hs : v*delta <= ((v-b)*(v+2) + b*(2*v+5))*h) :
    delta <= (2*v+5)*h := by
  have h12 : (v-b)*(v+2) <= (v-b)*(2*v+5) := Nat.mul_le_mul_left _ (by omega)
  have he : (v-b)*(2*v+5) + b*(2*v+5) = v*(2*v+5) := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hb]
  have hh : ((v-b)*(v+2) + b*(2*v+5))*h <= v*((2*v+5)*h) := by
    rw [← Nat.mul_assoc, ← he]
    exact Nat.mul_le_mul_right h (Nat.add_le_add_right h12 _)
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans hs hh) hv

#print axioms local_pair
#print axioms local_triple
#print axioms total_defect
#print axioms pair_budget
#print axioms triple_budget
#print axioms relation_cost
end HoleTolerant52
