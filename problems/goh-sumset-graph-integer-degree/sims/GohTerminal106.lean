import Std

namespace GohTerminal106

def translate (X : Int → Prop) (b z : Int) : Prop := X (z-b)
def sumset (A B : Int → Prop) (z : Int) : Prop :=
  ∃ a b, A a ∧ B b ∧ z = a+b
def terminal (X : Int → Prop) (w z : Int) : Prop := X z ∧ ¬ X (z+w)

/-- A neighbor of c=b+w must terminate both the A and S runs. -/
theorem neighbor_terminates (A B : Int → Prop) (b w y : Int)
    (hb : B b) (hy : A y) (hn : ¬ sumset A B ((b+w)+y)) :
    terminal A w y ∧ terminal (sumset A B) w (y+b) := by
  constructor
  · refine ⟨hy, ?_⟩
    intro hyw
    apply hn
    exact ⟨y+w, b, hyw, hb, by omega⟩
  · refine ⟨⟨y,b,hy,hb,rfl⟩, ?_⟩
    intro hs
    apply hn
    have he : b+w+y = y+b+w := by omega
    rwa [he]

/-- Terminals of S inside a two-translate union lie in the shifted A terminals. -/
theorem pair_terminal (A S : Int → Prop) (b1 b2 w z : Int)
    (hw : b2 = b1+w)
    (h1 : ∀ a, A a → S (a+b1))
    (h2 : ∀ a, A a → S (a+b2))
    (hz : terminal S w z)
    (hu : translate A b1 z ∨ translate A b2 z) :
    terminal A w (z-b2) := by
  have hnot1 : ¬ translate A b1 z := by
    intro h
    apply hz.2
    have hh := h2 (z-b1) h
    have he : z-b1+b2 = z+w := by omega
    rwa [he] at hh
  have ha := hu.resolve_left hnot1
  refine ⟨ha, ?_⟩
  intro h
  apply hz.2
  have hh := h2 (z-b2+w) h
  have he : z-b2+w+b2 = z+w := by omega
  rwa [he] at hh

/-- One complete fiber gap: a candidate shifted site cannot be its last hole. -/
theorem gap_candidate (left right r y z : Int)
    (hr : 1 ≤ r) (hz : left < z ∧ z < right)
    (hs : z = y+r) (hy : y ≤ left ∨ right ≤ y)
    (hnext : z+1 ≠ right) :
    left+1 ≤ z ∧ z ≤ left+r ∧ z ≤ right-2 := by
  omega

/-- The arithmetic bookkeeping from the two-translate and B-terminal count. -/
theorem terminal_budget (m g d R k t e h ell p : Nat)
    (hg : g = R + k) (hd : R = d + t + e)
    (hh : g = d + h) (hl : m - 1 ≤ ell + k)
    (hp : ell ≤ p + t) :
    h = k+t+e ∧ m ≤ p+h-e+1 := by
  omega

/-- Zero slack implies at most two blue points. -/
theorem saturated_overlap (m p : Nat) (hp : m ≤ p+1) (hs : p ≤ 1) : m ≤ 2 := by
  omega

/-- No missing neighbors among the C terminals. -/
theorem full_neighbor_branch (m h p : Nat)
    (hl : m ≤ p+h+1) (hu : p ≤ h+1) : m ≤ 2*h+2 := by
  omega

/-- Positive slack in the neighborhood and a bounded collection of popular differences. -/
theorem missing_neighbor_branch (m h k t e p : Nat)
    (hh : h = k+t+e) (he : 0 < e)
    (hl : m+e ≤ p+h+1) (hu : p ≤ 2*h+k) : m+1 ≤ 4*h := by
  omega

/-- The small-terminal-set case is weaker than the full-neighbor bound. -/
theorem small_terminal_case (m d R h : Nat) (hm : m ≤ d) (hd : d ≤ R)
    (hr : R ≤ 2*h) : m ≤ 2*h+2 := by
  omega

/-- Exact conversion of the improved slack bound into the plateau exclusion. -/
theorem plateau_bound (m d h : Nat) (hm : 5 ≤ m)
    (hd : d+h = 2*m-2) (hp : m ≤ 2*h+2 ∨ m+1 ≤ 4*h) :
    2 ≤ h ∧ m+1 ≤ 4*h ∧ d+(m+4)/4 ≤ 2*m-2 := by
  omega

/-- Arithmetic progression, one-fiber case: one extra forbidden site. -/
theorem one_fiber_bound (m r G Q d : Nat)
    (hG : G = m-1) (hQ : Q+r ≤ G) (hd : d ≤ r+Q) : d ≤ m-1 := by
  omega

#print axioms neighbor_terminates
#print axioms pair_terminal
#print axioms gap_candidate
#print axioms terminal_budget
#print axioms saturated_overlap
#print axioms full_neighbor_branch
#print axioms missing_neighbor_branch
#print axioms small_terminal_case
#print axioms plateau_bound
#print axioms one_fiber_bound
end GohTerminal106
