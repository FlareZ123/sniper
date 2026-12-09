import Std

/-! Exact finite arithmetic for the connected-matching stability argument.
The classical Erdos-Gallai matching bound is supplied as its stated
integer inequalities; the regularity lemma and graph embedding are analytic. -/
namespace CactusDenseScale46

/-- `a` is an upper bound on the number of vertices covered by a matching
in any component. `s` is a component's order, `e` is twice its size.
The two alternatives in `eg` are the integer-relaxed Erdos-Gallai bound. -/
def Cap (a s e : Nat) : Prop :=
  e ≤ s*(s-1) ∧ (a+1 < s → e ≤ a*(a+1) ∨ 4*e+a*a ≤ 4*a*s)

 theorem component_cap (a s e : Nat) (h : Cap a s e) : e ≤ a*s := by
  by_cases hs : s ≤ a+1
  · have hh : s-1 ≤ a := by omega
    calc
      e ≤ s*(s-1) := h.1
      _ ≤ s*a := Nat.mul_le_mul_left s hh
      _ = a*s := Nat.mul_comm _ _
  · have hs' : a+1 < s := by omega
    rcases h.2 hs' with h1 | h2
    · exact Nat.le_trans h1 (Nat.mul_le_mul_left a (by omega))
    · have h4 : 4*e+a*a ≤ 4*(a*s) := by simpa [Nat.mul_assoc] using h2
      omega

/-- A component smaller than the global matching cap by `g` has at
least `g` missing degree per vertex relative to that cap. -/
theorem small_component_deficit (a s e g : Nat) (h : Cap a s e)
    (hs : s+g ≤ a+1) : e+g*s ≤ a*s := by
  by_cases hz : s=0
  · subst s
    have he : e = 0 := by have hh := h.1; simp at hh; exact hh
    simp [he]
  · have hh : s-1+g ≤ a := by omega
    calc
      e+g*s ≤ s*(s-1)+g*s := Nat.add_le_add_right h.1 _
      _ = s*(s-1+g) := by rw [Nat.mul_add, Nat.mul_comm g s]
      _ ≤ s*a := Nat.mul_le_mul_left s hh
      _ = a*s := Nat.mul_comm _ _

/-- A component larger than the cap by `g+1` has a strict absolute
size deficit `a*g` (take g at most a/4). -/
theorem large_component_deficit (a s e g : Nat) (h : Cap a s e)
    (hg : 0 < g) (hs : a+g+1 ≤ s) (hga : 4*g ≤ a) : e+a*g ≤ a*s := by
  rcases h.2 (by omega) with h1 | h2
  · calc
      e+a*g ≤ a*(a+1)+a*g := Nat.add_le_add_right h1 _
      _ = a*(a+g+1) := by simp only [Nat.mul_add]; omega
      _ ≤ a*s := Nat.mul_le_mul_left a hs
  · have hm := Nat.mul_le_mul_left a hga
    have hm' : 4*(a*g) ≤ a*a := by
      calc
        4*(a*g) = a*(4*g) := by ac_rfl
        _ ≤ a*a := hm
    have he : 4*e+a*a ≤ 4*(a*s) := by simpa [Nat.mul_assoc] using h2
    have hf : 4*(e+a*g) ≤ 4*(a*s) := by rw [Nat.mul_add]; omega
    exact Nat.le_of_mul_le_mul_left hf (by decide)

structure Component where
  size : Nat
  twiceEdges : Nat

def sizeSum : List Component → Nat
  | [] => 0
  | c::cs => c.size + sizeSum cs

def edgeSum : List Component → Nat
  | [] => 0
  | c::cs => c.twiceEdges + edgeSum cs

def badMass (bad : Component → Bool) : List Component → Nat
  | [] => 0
  | c::cs => (if bad c then c.size else 0)+badMass bad cs

/-- Summing exact deficits over any family of components. A bad component
loses at least `b` times its vertex count; good components have no
negative deficit. This is the stability/pigeonhole step. -/
theorem sum_deficits (a b : Nat) (bad : Component → Bool) (cs : List Component)
    (h : ∀ c ∈ cs, c.twiceEdges + (if bad c then b*c.size else 0) ≤ a*c.size) :
    edgeSum cs + b*badMass bad cs ≤ a*sizeSum cs := by
  induction cs with
  | nil => simp [edgeSum,badMass,sizeSum]
  | cons c cs ih =>
    have hc := h c (by simp)
    have hcs := ih (fun x hx => h x (by simp [hx]))
    cases hb : bad c <;> simp [edgeSum,badMass,sizeSum,hb,Nat.mul_add] at * <;> omega

/-- Literal conversion of a far-component absolute deficit into the
per-vertex deficit used by the summation lemma. -/
theorem absolute_to_relative (a s e g b t : Nat)
    (h : e+a*g ≤ a*s) (hst : s ≤ t) (hbt : b*t ≤ a*g) : e+b*s ≤ a*s := by
  have hbs := Nat.le_trans (Nat.mul_le_mul_left b hst) hbt
  omega

/-- All components together have at most `a` twice-edges per vertex. -/
theorem total_cap (a : Nat) (cs : List Component)
    (h : ∀ c ∈ cs, Cap a c.size c.twiceEdges) : edgeSum cs ≤ a*sizeSum cs := by
  induction cs with
  | nil => simp [edgeSum,sizeSum]
  | cons c cs ih =>
    have hc := component_cap a c.size c.twiceEdges (h c (by simp))
    have hcs := ih (fun x hx => h x (by simp [hx]))
    simp [edgeSum,sizeSum,Nat.mul_add]
    omega

#print axioms component_cap
#print axioms small_component_deficit
#print axioms large_component_deficit
#print axioms sum_deficits
#print axioms absolute_to_relative
#print axioms total_cap

end CactusDenseScale46
