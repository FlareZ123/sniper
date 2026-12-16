import Std

namespace MetricAnticode80

theorem min_triangle (a b z : Nat) :
    min a z + min b z ≤ min a b + z := by omega

def overlap : List (Nat × Nat) → Nat
  | [] => 0
  | (a,b)::xs => min a b + overlap xs

def olap3 : List (Nat × Nat × Nat) → Nat × Nat × Nat × Nat
  | [] => (0,0,0,0)
  | (a,b,z)::xs =>
    let (ab,az,bz,m) := olap3 xs
    (min a b+ab,min a z+az,min b z+bz,z+m)

theorem list_triangle (xs : List (Nat × Nat × Nat)) :
    (olap3 xs).2.1 + (olap3 xs).2.2.1 ≤ (olap3 xs).1 + (olap3 xs).2.2.2 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rcases x with ⟨a,b,z⟩
    have h := min_triangle a b z
    rcases hh : olap3 xs with ⟨ab,az,bz,m⟩
    simp [hh] at ih
    simp [olap3,hh]
    omega

theorem anticode (ab az bz m T R : Nat) (h : az+bz ≤ ab+m)
    (ha : T ≤ az) (hb : T ≤ bz) (hT : R+m < 2*T) : R < ab := by omega

#print axioms min_triangle
#print axioms list_triangle
#print axioms anticode

end MetricAnticode80
