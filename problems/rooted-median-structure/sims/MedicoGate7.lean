import Std

/-! Independent arithmetic and metric lemmas for gates on arbitrary subsets.
The rooted-order and modular-interval construction is analytic. -/
namespace MedicoGate7
structure Metric (V : Type) where
  d : V → V → Nat
  symm : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z

variable {V : Type} (M : Metric V)

def GateOn (C : V → Prop) (a g : V) : Prop :=
  ∀ v, C v → M.d a v = M.d a g + M.d g v

def Gate (C : V → Prop) (a g : V) : Prop := C g ∧ GateOn M C a g

/-- The gate equation characterizes an external gate if it lies on an
interval between two members of C. No convexity assumption. -/
theorem external_gate_iff (C : V → Prop) (m w p q : V)
    (hp : C p) (hq : C q)
    (hw : GateOn M C m w)
    (hbetween : M.d p w + M.d w q = M.d p q) :
    (∃ g, Gate M C m g) ↔ C w := by
  constructor
  · rintro ⟨g, hg, he⟩
    have e0 := hw g hg
    have e1 := hw p hp
    have e2 := hw q hq
    have f1 := he p hp
    have f2 := he q hq
    have t := M.tri p g q
    have sp := M.symm w p
    have sg := M.symm p g
    have hz : M.d w g = 0 := by omega
    have e := M.zero w g hz
    simpa [e] using hg
  · intro h
    exact ⟨w, h, hw⟩

/-- For gates of two roots to an arbitrary subset, the two offsets to the
pair-root interval are equal, and the endpoints project without shortening. -/
theorem arbitrary_pair_offsets (A B H sg sz D : Nat)
    (h1 : A + sg + D = B + sz)
    (h2 : H + sz + D + A = H + sg + B) :
    sg = sz ∧ A + D = B := by omega

/-- Equal-offset lifts transfer the gate identity on the interval of images
into an actual external gate identity. -/
theorem external_gate_transfer (m w v W P : V) (s0 s : Nat)
    (hmv : M.d m v = M.d m P + s)
    (hmw : M.d m w = M.d m W + s0)
    (hW : M.d m P = M.d m W + M.d W P)
    (hwv : M.d w v + s0 = M.d W P + s) :
    M.d m v = M.d m w + M.d w v := by omega

/-- Any nonempty subset closed under a rooted median operation has a gate
from that root, by taking a minimum natural distance. -/
theorem meet_closed_gate (C : V → Prop) (r : V) (f : V → V → V)
    (hne : ∃ v, C v)
    (hclose : ∀ x y, C x → C y → C (f x y))
    (hmed : ∀ x y, M.d r (f x y) + M.d (f x y) x = M.d r x ∧
      M.d r (f x y) + M.d (f x y) y = M.d r y) :
    ∃ g, Gate M C r g := by
  classical
  have hmin : ∀ n : Nat, (∃ x, C x ∧ M.d r x ≤ n) →
      ∃ g, C g ∧ ∀ x, C x → M.d r g ≤ M.d r x := by
    intro n
    induction n with
    | zero =>
      rintro ⟨x, hx, hx0⟩
      exact ⟨x, hx, fun y _ => by omega⟩
    | succ n ih =>
      intro h
      by_cases k : ∃ x, C x ∧ M.d r x ≤ n
      · exact ih k
      · rcases h with ⟨x, hx, hxn⟩
        refine ⟨x, hx, ?_⟩
        intro y hy
        have hy' : ¬ M.d r y ≤ n := fun le => k ⟨y, hy, le⟩
        omega
  obtain ⟨x,hx⟩ := hne
  obtain ⟨g,hg,hleast⟩ := hmin (M.d r x) ⟨x,hx,Nat.le_refl _⟩
  refine ⟨g, hg, ?_⟩
  intro v hv
  have hfg := hclose g v hg hv
  have hl := hleast (f g v) hfg
  obtain ⟨h1,h2⟩ := hmed g v
  have he : f g v = g := M.zero _ _ (by omega)
  rw [he] at h2
  exact h2.symm

/-- Projection from an external medico transfers both existence and
uniqueness of rooted medians to a meet-closed subset. -/
theorem medico_transfer (C : V → Prop) (r g x y z : V)
    (hg : Gate M C r g) (hx : C x) (hy : C y) (hz : C z)
    (hmed : M.d r z + M.d z x = M.d r x ∧
      M.d r z + M.d z y = M.d r y ∧ M.d x z + M.d z y = M.d x y) :
    M.d g z + M.d z x = M.d g x ∧
    M.d g z + M.d z y = M.d g y ∧ M.d x z + M.d z y = M.d x y := by
  have ex := hg.2 x hx
  have ey := hg.2 y hy
  have ez := hg.2 z hz
  rcases hmed with ⟨h1,h2,h3⟩
  exact ⟨by omega, by omega, h3⟩

/-- Converse transfer, needed for uniqueness. -/
theorem medico_transfer_back (C : V → Prop) (r g x y z : V)
    (hg : Gate M C r g) (hx : C x) (hy : C y) (hz : C z)
    (hmed : M.d g z + M.d z x = M.d g x ∧
      M.d g z + M.d z y = M.d g y ∧ M.d x z + M.d z y = M.d x y) :
    M.d r z + M.d z x = M.d r x ∧
    M.d r z + M.d z y = M.d r y ∧ M.d x z + M.d z y = M.d x y := by
  have ex := hg.2 x hx
  have ey := hg.2 y hy
  have ez := hg.2 z hz
  rcases hmed with ⟨h1,h2,h3⟩
  exact ⟨by omega, by omega, h3⟩

/-- Distinct lattice elements with the same meet and join with a fixed
point are impossible in a distributive lattice. Only the displayed
lattice identities are used, so no finite-lattice hypothesis is hidden. -/
theorem distributive_pair_inj {L : Type} (meet join : L → L → L)
    (comm : ∀ x y, meet x y = meet y x)
    (absorb : ∀ x y, meet x (join x y) = x)
    (distrib : ∀ x y z, meet x (join y z) = join (meet x y) (meet x z))
    (p x y : L) (hm : meet x p = meet y p) (hj : join x p = join y p) : x = y := by
  calc
    x = meet x (join x p) := (absorb _ _).symm
    _ = meet x (join y p) := by rw [hj]
    _ = join (meet x y) (meet x p) := distrib _ _ _
    _ = join (meet y x) (meet y p) := by rw [comm x y, hm]
    _ = meet y (join x p) := (distrib _ _ _).symm
    _ = meet y (join y p) := by rw [hj]
    _ = y := absorb _ _

#print axioms external_gate_iff
#print axioms arbitrary_pair_offsets
#print axioms external_gate_transfer
#print axioms meet_closed_gate
#print axioms medico_transfer
#print axioms medico_transfer_back
#print axioms distributive_pair_inj
end MedicoGate7
