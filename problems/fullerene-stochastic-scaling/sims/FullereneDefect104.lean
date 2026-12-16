import Std
set_option warningAsError true
namespace FullereneDefect104

variable {V : Type} (E : V -> V -> Prop)

/-- Exact simple-graph assumptions in the length-three shortcut lemma. -/
def NoLoops : Prop := forall a, Not (E a a)
def Symmetric : Prop := forall a b, E a b -> E b a
def NoTriangles : Prop := forall a b c, E a b -> E b c -> E c a -> False
def NoSquares : Prop := forall a b c d, a ≠ c -> b ≠ d -> E a b -> E b c -> E c d -> E d a -> False

def Path3 (a b c d : V) : Prop := E a b /\ E b c /\ E c d /\ a ≠ c /\ b ≠ d

def Shortcut (a d w : V) : Prop := E a w /\ E w d

def Cycle5 (a b c d w : V) : Prop :=
    E a b /\ E b c /\ E c d /\ E d w /\ E w a /\
    a ≠ b /\ a ≠ c /\ a ≠ d /\ a ≠ w /\ b ≠ c /\ b ≠ d /\ b ≠ w /\ c ≠ d /\ c ≠ w /\ d ≠ w

theorem path3_distinct_endpoints (nt : NoTriangles E) {a b c d : V}
    (hp : Path3 E a b c d) : a ≠ d := by
  rintro rfl
  exact nt a b c hp.1 hp.2.1 hp.2.2.1

theorem path3_no_edge (sym : Symmetric E) (ns : NoSquares E) {a b c d : V}
    (hp : Path3 E a b c d) : Not (E a d) := by
  intro h
  exact ns a b c d hp.2.2.2.1 hp.2.2.2.2 hp.1 hp.2.1 hp.2.2.1 (sym _ _ h)

/-- Any two-edge shortcut of a nonbacktracking three-step path closes a
    simple five-cycle, and every five-cycle gives such a shortcut. -/
theorem shortcut_cycle_iff (nl : NoLoops E) (sym : Symmetric E) (nt : NoTriangles E)
    {a b c d w : V} (hp : Path3 E a b c d) :
    Shortcut E a d w <-> Cycle5 E a b c d w := by
  constructor
  · rintro ⟨haw,hwd⟩
    obtain ⟨hab,hbc,hcd,hac,hbd⟩ := hp
    have had : a ≠ d := path3_distinct_endpoints E nt ⟨hab,hbc,hcd,hac,hbd⟩
    have ne_edge : forall x y, E x y -> x ≠ y := by
      intro x y heq hh
      subst y
      exact nl x heq
    have hbw : b ≠ w := by
      intro he
      subst w
      exact nt b c d hbc hcd (sym _ _ hwd)
    have hcw : c ≠ w := by
      intro he
      subst w
      exact nt a b c hab hbc (sym _ _ haw)
    exact ⟨hab,hbc,hcd,sym _ _ hwd,sym _ _ haw,
      ne_edge _ _ hab,hac,had,ne_edge _ _ haw,ne_edge _ _ hbc,hbd,hbw,
      ne_edge _ _ hcd,hcw,Ne.symm (ne_edge _ _ hwd)⟩
  · intro h
    exact ⟨sym _ _ h.2.2.2.2.1,sym _ _ h.2.2.2.1⟩

/-- The connector is unique because two distinct two-edge paths between
    distinct endpoints would form a forbidden four-cycle. -/
theorem shortcut_unique (sym : Symmetric E) (ns : NoSquares E) {a d w z : V}
    (had : a ≠ d) (hw : Shortcut E a d w) (hz : Shortcut E a d z) : w = z := by
  by_cases h : w = z
  · exact h
  · exact False.elim (ns a w d z had h hw.1 hw.2 (sym _ _ hz.2) (sym _ _ hz.1))

/-- Squared radial norm of a centroid in integer coordinates scaled by 3.
    PE squared radius is Q/9. Across seams the 60 degree rotation preserves Q. -/
def Q (a b : Int) : Int := a*a+a*b+b*b

theorem rotate_norm (a b : Int) : Q (-b) (a+b) = Q a b := by
  simp only [Q,Int.add_mul,Int.mul_add,Int.neg_mul,Int.mul_neg,Int.neg_neg]
  rw [Int.mul_comm b a]
  omega

/-- In a local development the up-center neighbors are shifted by
    (1,1),(1,-2),(-2,1). Sum of Q changes is 9; drift of PE radius^2 is 1/3. -/
theorem radial_drift_up (a b : Int) :
    Q (a+1) (b+1)+Q (a+1) (b-2)+Q (a-2) (b+1) = 3*Q a b+9 := by
  simp only [Q,Int.add_mul,Int.mul_add,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one]
  omega

theorem radial_drift_down (a b : Int) :
    Q (a-1) (b-1)+Q (a-1) (b+2)+Q (a+2) (b-1) = 3*Q a b+9 := by
  simp only [Q,Int.add_mul,Int.mul_add,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one]
  omega

/-- The deterministic tail estimate behind the planar fourth-moment cutoff. -/
theorem tail_fourth (L M R : Nat) (h : L*L*M <= R*R) :
    (L*L*M)*(R*R) <= (R*R)*(R*R) := Nat.mul_le_mul_right (R*R) h

/-- Three-step array law changes by transferring a mass q from the long
    nonbacktracking path type to the shortcut type. The L1 change is 2q. -/
theorem transfer_mass (a b q : Int) (hq : 0 <= q) :
    ((a-q)-a).natAbs + ((b+q)-b).natAbs = 2*q.toNat := by
  have h1 : (a-q)-a = -q := by omega
  have h2 : (b+q)-b = q := by omega
  rw [h1,h2,Int.natAbs_neg]
  omega

#print axioms path3_distinct_endpoints
#print axioms path3_no_edge
#print axioms shortcut_cycle_iff
#print axioms shortcut_unique
#print axioms rotate_norm
#print axioms radial_drift_up
#print axioms radial_drift_down
#print axioms tail_fourth
#print axioms transfer_mass
end FullereneDefect104
