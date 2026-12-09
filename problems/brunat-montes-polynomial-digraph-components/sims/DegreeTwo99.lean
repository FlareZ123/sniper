import Std

/-! Finite certificate for the directed bidegree-(2,2) counterexample. -/
namespace DegreeTwo99
abbrev GI := Int × Int
def add (u v : GI) : GI := (u.1+v.1,u.2+v.2)
def sub (u v : GI) : GI := (u.1-v.1,u.2-v.2)
def mul (u v : GI) : GI := (u.1*v.1-u.2*v.2,u.1*v.2+u.2*v.1)
def scale (t : Int) (u : GI) : GI := (t*u.1,t*u.2)
structure Point where
  re : Int
  im : Int
  den : Int
  deriving DecidableEq, Inhabited, Repr
def z (p : Point) : GI := (p.re,p.im)
def same (p q : Point) : Prop := scale q.den (z p) = scale p.den (z q)
instance (p q : Point) : Decidable (same p q) := inferInstanceAs (Decidable (_ = _))
def aa (j : Fin 2) : GI := #[(3,0),(-1,2)][j.val]!
def bb (j : Fin 2) : GI := #[(1,0),(0,1)][j.val]!
def cc (j : Fin 2) : GI := #[(-6,1),(3,-2)][j.val]!
def dd (j : Fin 2) : GI := #[(-2,1),(0,-1)][j.val]!
def det (j : Fin 2) : GI := sub (mul (aa j) (dd j)) (mul (bb j) (cc j))
def leadY (j : Fin 2) (p : Point) : GI := add (mul (cc j) (z p)) (scale p.den (dd j))
def leadX (j : Fin 2) (q : Point) : GI := sub (mul (cc j) (z q)) (scale q.den (aa j))
def ev (j : Fin 2) (p q : Point) : GI := sub (mul (leadY j p) (z q)) (scale q.den (add (mul (aa j) (z p)) (scale p.den (bb j))))
def pts6 (i : Fin 6) : Point := #[⟨0,0,1⟩,⟨-2,-1,5⟩,⟨-1,0,1⟩,⟨-1,0,3⟩,⟨-1,0,2⟩,⟨-2,1,5⟩][i.val]!
def rows6 (i : Fin 6) : Fin 6 × Fin 6 := #[(1,2),(3,4),(4,5),(0,1),(5,3),(2,0)][i.val]!
def nbr6 (i : Fin 6) (j : Fin 2) : Fin 6 := if j.val=0 then (rows6 i).1 else (rows6 i).2
def pts12 (i : Fin 12) : Point := #[⟨1,0,2⟩,⟨-50,-15,109⟩,⟨-19,8,25⟩,⟨-49,8,145⟩,⟨-4,0,9⟩,⟨-4,0,7⟩,⟨-18,15,61⟩,⟨-18,-15,61⟩,⟨-49,-8,145⟩,⟨-50,15,109⟩,⟨-19,-8,25⟩,⟨-1,0,6⟩][i.val]!
def rows12 (i : Fin 12) : Fin 12 × Fin 12 := #[(1,2),(3,4),(5,6),(0,7),(6,8),(9,3),(10,0),(8,5),(11,1),(2,11),(4,9),(7,10)][i.val]!
def nbr12 (i : Fin 12) (j : Fin 2) : Fin 12 := if j.val=0 then (rows12 i).1 else (rows12 i).2

def Good {n : Nat} (pts : Fin n → Point) (nbr : Fin n → Fin 2 → Fin n) : Prop :=
  (∀ i, (pts i).den > 0) ∧
  (∀ i k, same (pts i) (pts k) → i=k) ∧
  (∀ i j, leadY j (pts i) ≠ (0,0) ∧ leadX j (pts i) ≠ (0,0) ∧ ev j (pts i) (pts (nbr i j))=(0,0) ∧ nbr i j ≠ i) ∧
  (∀ i j k, nbr i j = nbr i k → j=k) ∧
  (∀ i k j l, nbr i j=nbr k l → j=l ∨ i≠k) ∧
  (∀ i k j, nbr i j=nbr k j → i=k) ∧
  (∀ i k, nbr i 0=nbr k 1 → i≠k) ∧
  (∀ i, i.val>0 → ∃ k j, k.val<i.val ∧ nbr k j=i)
-- Separate color permutations plus distinct outgoing targets imply distinct incoming sources.
instance {n : Nat} (pts : Fin n → Point) (nbr : Fin n → Fin 2 → Fin n) : Decidable (Good pts nbr) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

theorem det_nonzero : ∀ j, det j ≠ (0,0) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_good : Good pts6 nbr6 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem twelve_good : Good pts12 nbr12 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem disjoint_points : ∀ i j, ¬ same (pts6 i) (pts12 j) := by decide
#print axioms det_nonzero
#print axioms six_good
#print axioms twelve_good
#print axioms disjoint_points
end DegreeTwo99
