import Std

namespace TriangularNecklace16

-- The arithmetic consequence of the disjoint signature classes on the long
-- side. b0 is pair signatures; b1 is shared-tag triples; b2 ordinary triples.
theorem capacity (q E k t b0 b1 b2 : Nat)
    (hcount : 2*k = b0+b1+b2) (hpairs : b0 = 2*t)
    (hpairCap : b0 ≤ q+1) (hshared : b1+t ≤ q) (hordinary : b2 ≤ E) :
    2*k ≤ E+q+(q+1)/2 := by omega

theorem saturation_five (k t b0 b1 b2 : Nat)
    (hk : k=4) (hcount : 2*k=b0+b1+b2) (hpairs : b0=2*t)
    (hpairCap : b0≤4) (hshared : b1+t≤3) (hordinary : b2≤3) :
    t=2 ∧ b0=4 ∧ b1=1 ∧ b2=3 := by omega

-- Literal incidence graph with k blocks (center, one outer petal, two inner).
def adj (k : Nat) (u v : Fin (2+4*k)) : Bool :=
  let a := u.val; let b := v.val
  let center (x : Nat) := x≥2 && (x-2)%4 == 0
  let outer (x : Nat) := x≥2 && (x-2)%4 == 1
  let inner (x : Nat) := x≥2 && ((x-2)%4 == 2 || (x-2)%4 == 3)
  (a==0 && outer b) || (b==0 && outer a) ||
  (a==1 && inner b) || (b==1 && inner a) ||
  (a≥2 && b≥2 && (a-2)/4 == (b-2)/4 &&
    ((center a && !center b) || (center b && !center a)))

-- Color-image membership over an actual closed neighborhood.
def sig (k h : Nat) (col : Fin (2+4*k) → Fin h) (v : Fin (2+4*k)) (c : Fin h) : Bool :=
  (List.finRange (2+4*k)).any fun w => (w==v || adj k v w) && (col w==c)

def valid (k h : Nat) (col : Fin (2+4*k) → Fin h) : Prop :=
  (∀ u v : Fin (2+4*k), adj k u v = true → col u ≠ col v) ∧
  (∀ u v : Fin (2+4*k), u ≠ v → ∃ c : Fin h, sig k h col u c ≠ sig k h col v c)

def col3 (i : Fin 14) : Fin 5 :=
  (#[0,1,0,1,2,3,1,4,2,3,4,2,2,3] : Array (Fin 5))[i.val]!
def col4 (i : Fin 18) : Fin 6 :=
  (#[0,0,0,1,2,3,1,2,3,4,2,3,4,5,5,4,1,3] : Array (Fin 6))[i.val]!
def col5 (i : Fin 22) : Fin 6 :=
  (#[0,1,0,1,2,3,0,2,4,5,2,3,3,4,3,4,4,5,5,2,2,4] : Array (Fin 6))[i.val]!
def col6 (i : Fin 26) : Fin 6 :=
  (#[0,1,0,1,2,3,1,4,2,5,1,5,3,4,2,3,3,4,3,4,4,5,5,2,2,4] : Array (Fin 6))[i.val]!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem valid3 : valid 3 5 col3 := by unfold valid; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem valid4 : valid 4 6 col4 := by unfold valid; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem valid5 : valid 5 6 col5 := by unfold valid; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem valid6 : valid 6 6 col6 := by unfold valid; decide

#print axioms capacity
#print axioms saturation_five
#print axioms valid3
#print axioms valid4
#print axioms valid5
#print axioms valid6
end TriangularNecklace16
