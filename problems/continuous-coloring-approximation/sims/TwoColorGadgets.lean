import Std

namespace TwoColorGadgets

/-- The arithmetic consequence of two forest capacities on a K4, allowing
    two vertex centers at the same vertex and two interior centers on an edge. -/
theorem clique_capacity (k m s : Nat) (hk : k ≤ 2) (hm : k ≤ m)
    (hl : 6 - k * (k-1) / 2 ≤ s) (hu : s + m ≤ 6) :
    k = 0 ∧ m = 0 ∧ s = 6 := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases h with rfl | rfl | rfl <;> simp at hl <;> omega

/-- Opposite nonempty vertex-color classes use complementary colors. -/
theorem two_sides (L R : List Bool) (a b : Bool) (ha : a ∈ L) (hb : b ∈ R)
    (h : ∀ l ∈ L, ∀ r ∈ R, l ≠ r) :
    (∀ l ∈ L, l = a) ∧ (∀ r ∈ R, r = !a) := by
  have hab := h a ha b hb
  constructor
  · intro l hl
    have hlb := h l hl b hb
    cases a <;> cases b <;> cases l <;> simp_all
  · intro r hr
    have har := h a ha r hr
    cases a <;> cases r <;> simp_all

/-- A K4,4 has at least three vertex-centered vertices on each side.
    `x*y` counts the only possibly unsupported edges. If at least two
    opposite-side vertices are centered, a two-by-two monochromatic support
    cycle forbids two noncentered vertices on this side; those implications
    are encoded as `hleft` and `hright`. -/
theorem bipartite_capacity (x y s : Nat) (hx : x ≤ 4) (hy : y ≤ 4)
    (hl : 16 - x*y ≤ s) (hu : s ≤ 14)
    (hleft : 2 ≤ y → 3 ≤ x) (hright : 2 ≤ x → 3 ≤ y) :
    3 ≤ x ∧ 3 ≤ y := by
  have hxs : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by omega
  have hys : y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 := by omega
  rcases hxs with rfl | rfl | rfl | rfl | rfl <;>
    rcases hys with rfl | rfl | rfl | rfl | rfl <;> simp_all <;> omega

/-- With two spanning trees in K4, both colors have positive degree at
    every vertex. Since their degrees add to 3, either tree has degrees
    1 or 2; total degree 6 yields exactly two leaves in each color. -/
theorem four_balance (a b c d : Nat) (ha : 1 ≤ a ∧ a ≤ 2)
    (hb : 1 ≤ b ∧ b ≤ 2) (hc : 1 ≤ c ∧ c ≤ 2) (hd : 1 ≤ d ∧ d ≤ 2)
    (hs : a+b+c+d=6) :
    (if a=1 then 1 else 0)+(if b=1 then 1 else 0)+
    (if c=1 then 1 else 0)+(if d=1 then 1 else 0)=2 := by
  split <;> split <;> split <;> split <;> omega

/-- If a marked center at distance d from a vertex is distinct from the
    unique center of its color on a neighboring edge, separation forces a
    genuinely uncovered interval. Use doubled integer coordinates for a
    strict midpoint witness, so no divisibility hypothesis is needed. -/
theorem uncovered_gap (R d x : Nat) (hd : d ≤ R) (hx : x < 2*R)
    (hsep : 2*R < d+x) :
    2*(R-d) < x-d ∧ x-d < 2*(x-R) ∧ x-d < 2*R := by omega

/-- A vertex-centered neighbor forbids one support color. The other
    support color must differ from the port's nearest color; with just two
    colors these facts recover the variable value at the port. -/
theorem port_value (v q p : Bool) (h1 : q ≠ v) (h2 : q ≠ p) : p = v := by
  cases v <;> cases q <;> cases p <;> simp_all

def bit (b : Bool) : Nat := if b then 1 else 0

def nae3 (a b c : Bool) : Prop := ¬ (a=b ∧ b=c)
def nae4 (a b c d : Bool) : Prop := ¬ (a=b ∧ b=c ∧ c=d)
def exact2 (a b c d : Bool) : Prop := bit a + bit b + bit c + bit d = 2

theorem nae4_split (a b c d : Bool) : nae4 a b c d ↔
    ∃ z : Bool, nae3 a b z ∧ nae3 (!z) c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [nae4, nae3]

theorem nae3_to_exact2 (a b c : Bool) : nae3 a b c ↔
    ∃ d : Bool, exact2 a b c d := by
  cases a <;> cases b <;> cases c <;> simp [nae3, exact2, bit, Bool.exists_bool]

theorem equality_clause (a b z : Bool) : exact2 a (!b) z (!z) ↔ a=b := by
  cases a <;> cases b <;> cases z <;> simp [exact2, bit]

theorem exact2_complement (a b c d : Bool) :
    exact2 (!a) (!b) (!c) (!d) ↔ exact2 a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [exact2, bit]

/-- Canonical K4 extension: four marked leaves (0,1 in false color; 2,3 in
    true color). Each row is a directed supported edge, offset units 1/48. -/
structure Arc where
  tail : Fin 4
  head : Fin 4
  color : Bool
  off : Nat
  deriving DecidableEq, Repr

def arcs : List Arc := [⟨0,2,false,1⟩,⟨1,3,false,1⟩,⟨3,2,false,3⟩,
                         ⟨2,1,true,1⟩,⟨3,0,true,1⟩,⟨1,0,true,3⟩]

def mark (v : Fin 4) : Bool := v.val ≥ 2

def onEdge (u v : Fin 4) (a : Arc) : Bool :=
  (a.tail == u && a.head == v) || (a.tail == v && a.head == u)

def incomingOffset (v : Fin 4) (a : Arc) : Nat :=
  if a.tail == v then a.off else 48 - a.off

def localOK (a b : Arc) : Bool :=
  if a == b || a.color != b.color then true else
    [0,1,2,3].all (fun v =>
      if v == a.tail || v == a.head then
        if v == b.tail || v == b.head then incomingOffset v a + incomingOffset v b > 48
        else true
      else true)

def clauseCertificate : Bool :=
  [0,1,2,3].all (fun u => [0,1,2,3].all (fun v =>
    if u.val < v.val then (arcs.filter (onEdge u v)).length == 1 else true)) &&
  arcs.all (fun a => a.off > 0 && a.off < 24 &&
    (a.off == 1 || a.color != mark a.tail)) &&
  [0,1,2,3].all (fun v =>
    (arcs.filter (fun a => a.tail == v && a.color == mark v && a.off == 1)).length == 1 &&
    (arcs.filter (fun a => a.tail == v && a.color != mark v)).all (fun a => a.off > 2)) &&
  arcs.all (fun a => arcs.all (localOK a))

theorem clause_certificate : clauseCertificate = true := by decide

/-- Any oriented support with positive offset at least the nearest-head
    distance covers the whole edge together with that nearest ball. -/
theorem cover_lengths (R t d : Nat) (_ht : t ≤ R) (hd : d ≤ t) :
    2*R ≤ (R+t)+(R-d) := by omega

/-- Shared endpoint: incoming centers at offset less than half an edge,
    and incoming-outgoing with a strictly increasing offset, separate. -/
theorem far_far (R t u : Nat) (ht : t < R) (hu : u < R) :
    2*R < (2*R-t)+(2*R-u) := by omega

theorem far_near (R t u : Nat) (ht : t ≤ 2*R) (h : t < u) :
    2*R < (2*R-t)+u := by omega

#print axioms clique_capacity
#print axioms two_sides
#print axioms bipartite_capacity
#print axioms four_balance
#print axioms uncovered_gap
#print axioms port_value
#print axioms nae4_split
#print axioms nae3_to_exact2
#print axioms equality_clause
#print axioms exact2_complement
#print axioms clause_certificate
#print axioms cover_lengths
#print axioms far_far
#print axioms far_near

end TwoColorGadgets
