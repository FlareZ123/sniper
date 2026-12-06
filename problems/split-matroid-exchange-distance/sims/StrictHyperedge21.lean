import Std

/-! Arithmetic and Boolean core of strict-hyperedge cycle routing.
The manuscript supplies finite-set cardinality identities, cycle extraction,
physical swaps, and the global extremal reorder. No axioms are added. -/
namespace StrictHyperedge21

def bit (b : Bool) : Int := if b then 1 else 0

def ok (u n : Int) (a b : Bool) : Prop := n - bit a + bit b ≤ u

theorem unique_tight (r u v h k inter : Int)
    (hs : inter ≤ u + v - r - 1) (hu : h + k ≤ r + inter)
    (hh : h ≤ u) (hk : k ≤ v) : h < u ∨ k < v := by omega

theorem slack_accept (u n : Int) (a b : Bool) (h : n < u) : ok u n a b := by
  cases a <;> cases b <;> simp [ok,bit] at * <;> omega

theorem tight_accept (u n : Int) (a b : Bool) (h : n ≤ u) (ha : a = true) : ok u n a b := by
  subst a
  cases b <;> simp [ok,bit] at * <;> omega

theorem forbidden_at_tight (u n : Int) (a b : Bool) (h : n ≤ u)
    (hf : ¬ ok u n a b) : n = u ∧ a = false ∧ b = true := by
  cases a <;> cases b <;> simp [ok,bit] at * <;> omega

/-- If one crossed transition is forbidden, the other crosses out of
that tight hyperedge. This is the marked-good-walk shortening invariant. -/
theorem marked_cross (u n : Int) (a b x y : Bool) (h : n ≤ u)
    (h1 : ok u n a x) (h2 : ok u n b y) (hf : ¬ ok u n a y) :
    n = u ∧ b = true ∧ x = false ∧ ok u n b x := by
  cases a <;> cases b <;> cases x <;> cases y <;>
    simp [ok,bit] at * <;> omega

/-- An H-tight pivot has at least one choice in H outside K. -/
theorem buffer_choices (r u v overlap : Int)
    (hs : overlap ≤ u + v - r - 1) (hv : v ≤ r) :
    u - overlap ≥ r - v + 1 := by omega

/-- If K becomes tight after one H element leaves, the original B is
covered by H union K. Here inter is |B∩H∩K| and outside is |B\(H∪K)|. -/
theorem newly_tight_cover (r u v inter outside hOnly kOnly : Int)
    (hs : inter ≤ u + v - r - 1) (ho : 0 ≤ outside)
    (hH : hOnly + inter = u) (hK : kOnly + inter = v - 1)
    (hr : hOnly + kOnly + inter + outside = r) :
    outside = 0 ∧ inter = u + v - r - 1 := by omega

/-- The two outside elements in a nearly completed paving core must
both be in any different tight hyperedge. -/
theorem near_core (r f : Int) (a x : Bool)
    (hf : f ≤ r - 3) (ht : f + bit a + bit x = r - 1) :
    a = true ∧ x = true := by
  cases a <;> cases x <;> simp [bit] at * <;> omega

/-- At the end of the marked-good phase, two distinct tight cores
force the global savings inequality. -/
theorem two_core_savings (r T g u v c d : Int)
    (hT : c + d ≤ T) (hu : u ≤ c + g) (hv : v ≤ d + g)
    (hs : r + 1 ≤ u + v) : r + 1 ≤ T + 2*g := by omega

theorem general_near_sharp (r T g : Int) (hT : 0 ≤ T)
    (h : r + 1 ≤ T + 2*g) : r + 1 ≤ 2*(T+g) := by omega

theorem general_sharp_with_common (r T g : Int)
    (hT : r - 2 ≤ T) (h : r + 1 ≤ T + 2*g) : r ≤ T+g := by omega

theorem paving_sharp_with_common (r T g : Int) (hT : 1 ≤ T)
    (h : 2*(r-1) ≤ T + 2*g) : r ≤ T+g := by omega

theorem paving_equality (r T g : Int) (hT : 0 ≤ T)
    (h : 2*(r-1) ≤ T + 2*g) (hf : T+g < r) : T = 0 ∧ g = r-1 := by omega

#print axioms unique_tight
#print axioms slack_accept
#print axioms tight_accept
#print axioms forbidden_at_tight
#print axioms marked_cross
#print axioms buffer_choices
#print axioms newly_tight_cover
#print axioms near_core
#print axioms two_core_savings
#print axioms general_near_sharp
#print axioms general_sharp_with_common
#print axioms paving_sharp_with_common
#print axioms paving_equality
end StrictHyperedge21
