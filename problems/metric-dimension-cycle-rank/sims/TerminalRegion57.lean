import BinaryGate57

namespace BinaryGate57.Model
variable {V : Type} (G : Model V)

/-- A terminal region has only strictly descending exits. -/
def Terminal (U : V → Prop) : Prop :=
  ∀ a c, U a → ¬ U c → G.d a c=1 → G.h c+1=G.h a

theorem terminal_not_tight {U : V → Prop} (T : G.Terminal U) {x y : V}
    (hx : U x) (hy : ¬ U y) : G.h y + 2 ≤ G.h x + G.d x y := by
  obtain ⟨a,c,ha,hc,e,hd⟩ := G.exit hx hy
  have down := T a c ha hc e
  have aup := G.tri G.r x a
  have yup := G.tri G.r c y
  change G.d G.r y + 2 ≤ G.d G.r x + G.d x y
  change G.d G.r c + 1 = G.d G.r a at down
  omega

theorem marked_distinct {x y : V} (mx : G.M x) (my : G.M y)
    (C : G.Collision x y) : x=y := by
  have cx := C x mx
  have cy := C y my
  rw [G.self x,G.symm y x] at cx
  rw [G.self y] at cy
  have z : G.d x y=0 := by omega
  exact (G.zero x y).1 z

theorem terminal_marked_no_collision {U : V → Prop} (T : G.Terminal U)
    (marks : ∀ a, U a → G.M a) {x y : V} (hx : U x)
    (C : G.Collision x y) : x=y := by
  by_cases hy : U y
  · exact G.marked_distinct (marks x hx) (marks y hy) C
  · have t := G.terminal_not_tight T hx hy
    have e := C x (marks x hx)
    rw [G.self x,G.symm y x] at e
    omega

/-- A distance-preserving retained-vertex model may discard any vertices in a
fully marked terminal region. If its marks are original marks and it resolves,
then the original marks resolve all vertices. No collision hypothesis is hidden
in the terminal-region condition. -/
theorem lift_terminal_reduction {K U : V → Prop} (R : Model {v : V // K v})
    (T : G.Terminal U) (marks : ∀ a, U a → G.M a)
    (retained : ∀ a, ¬ U a → K a)
    (root : R.r.val=G.r)
    (metric : ∀ a c, R.d a c=G.d a.val c.val)
    (marks_subset : ∀ a, R.M a → G.M a.val)
    (resolve : ∀ a c, R.Collision a c → a=c)
    {x y : V} (C : G.Collision x y) : x=y := by
  by_cases hx : U x
  · exact G.terminal_marked_no_collision T marks hx C
  by_cases hy : U y
  · exact (G.terminal_marked_no_collision T marks hy (G.col_symm C)).symm
  let xx : {v : V // K v} := ⟨x,retained x hx⟩
  let yy : {v : V // K v} := ⟨y,retained y hy⟩
  have CC : R.Collision xx yy := by
    intro s ms
    have e := C s.val (marks_subset s ms)
    change R.d xx s + R.d R.r yy = R.d yy s + R.d R.r xx
    rw [metric xx s,metric R.r yy,metric yy s,metric R.r xx,root]
    exact e
  exact congrArg Subtype.val (resolve xx yy CC)

end BinaryGate57.Model

#print axioms BinaryGate57.Model.terminal_not_tight
#print axioms BinaryGate57.Model.lift_terminal_reduction
