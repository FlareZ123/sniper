import Std

namespace DDIPower24

-- For a fixed exterior target, at most cap long vertices have its chosen
-- minimizing connector in their defect signatures. Count these incidences.
def countRows (rows : List (List Nat)) (x : Nat) : Nat :=
  (rows.filter (fun row => row.contains x)).length

def countPairs (rows : List (List Nat)) (xs : List Nat) : Nat :=
  (xs.map (countRows rows)).sum

theorem countPairsBound (rows : List (List Nat)) (xs : List Nat) (cap : Nat)
    (h : ∀ x ∈ xs, countRows rows x ≤ cap) :
    countPairs rows xs ≤ xs.length * cap := by
  induction xs with
  | nil => simp [countPairs]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun y hy => h y (by simp [hy]))
    simp [countPairs] at hr ⊢
    rw [Nat.add_mul]
    omega

theorem unionBound (u l cap r incid : Nat)
    (h1 : u*(l-cap) ≤ incid) (h2 : incid ≤ l*r) :
    u*(l-cap) ≤ l*r := Nat.le_trans h1 h2

theorem balancedSmall (d r a b z : Nat)
    (hr : 1≤r) (hdeg : a+b+z=d) (hz : z≤r-1)
    (hcount : a+b+min a b ≤ d+r+2) :
    min a b ≤ 2*r+1 := by omega

theorem heavySide (d r a b z : Nat)
    (hr : 1≤r) (hdeg : a+b+z=d) (hz : z≤r-1) (hm : min a b≤2*r+1) :
    d≤max a b+3*r := by omega

theorem profileBall (d n a2 a3 a4 b2 b3 b4 c2 c3 x2 x3 y2 y3 : Nat)
    (ha : 1+d+a2+a3+a4=n) (hb : 1+d+b2+b3+b4=n)
    (h2a : 1+d+a2+x2=c2) (h3a : 1+d+a2+a3+x3=c3)
    (h2b : 1+d+b2+y2=c2) (h3b : 1+d+b2+b3+y3=c3)
    (hx : x2=y2) (hy : x3=y3) : a2=b2 ∧ a3=b3 ∧ a4=b4 := by omega

def layerCount : Nat → Nat
  | 0 => 1
  | k+1 => layerCount k + k+2

def layerMass : Nat → Nat
  | 0 => 0
  | k+1 => layerMass k + (k+1)*(k+2)

theorem triangleCount (k : Nat) : 2*layerCount k=(k+1)*(k+2) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [layerCount]
    rw [Nat.mul_add, Nat.mul_add, ih]
    simp [Nat.add_mul, Nat.mul_add]
    omega

theorem triangleMass (k : Nat) : 3*layerMass k=k*(k+1)*(k+2) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [layerMass]
    rw [Nat.mul_add, ih]
    simp [Nat.add_mul, Nat.mul_add]
    omega

#print axioms countPairsBound
#print axioms unionBound
#print axioms balancedSmall
#print axioms heavySide
#print axioms profileBall
#print axioms triangleCount
#print axioms triangleMass
end DDIPower24
