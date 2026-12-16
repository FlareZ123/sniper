import Std

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace DaviesCore61

/-- The minimum-degree-two predicate, used without assuming connectedness. -/
def TwoCore {V : Type} (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ x, S x → ∃ y z, S y ∧ S z ∧ y ≠ z ∧ E x y ∧ E x z

/-- If a missing vertex sees two members of a two-core, adjoining it retains
    the two-core property. Each of the two neighbours now has three neighbours. -/
theorem adjoining_hole {V : Type} {E : V → V → Prop} {S : V → Prop}
    {x y z : V} (hs : TwoCore E S) (hx : ¬ S x) (hy : S y) (hz : S z)
    (hyz : y ≠ z) (hxy : E x y) (hxz : E x z)
    (symm : ∀ a b, E a b → E b a) :
    TwoCore E (fun v => S v ∨ v = x) ∧
    (∃ a b, a ≠ b ∧ a ≠ x ∧ b ≠ x ∧ S a ∧ S b ∧ E y a ∧ E y b ∧ E y x) ∧
    (∃ a b, a ≠ b ∧ a ≠ x ∧ b ≠ x ∧ S a ∧ S b ∧ E z a ∧ E z b ∧ E z x) := by
  constructor
  · intro v hv
    rcases hv with hv | rfl
    · obtain ⟨a,b,ha,hb,hab,hea,heb⟩ := hs v hv
      exact ⟨a,b,Or.inl ha,Or.inl hb,hab,hea,heb⟩
    · exact ⟨y,z,Or.inl hy,Or.inl hz,hyz,hxy,hxz⟩
  constructor
  · obtain ⟨a,b,ha,hb,hab,hea,heb⟩ := hs y hy
    exact ⟨a,b,hab,by intro h; exact hx (h ▸ ha),by intro h; exact hx (h ▸ hb),ha,hb,hea,heb,symm x y hxy⟩
  · obtain ⟨a,b,ha,hb,hab,hea,heb⟩ := hs z hz
    exact ⟨a,b,hab,by intro h; exact hx (h ▸ ha),by intro h; exact hx (h ▸ hb),ha,hb,hea,heb,symm x z hxz⟩

-- The strict eleven-port instance. Each row is a triple group of ports.
def groups : List (List Nat) :=
  [[1,3,7],[1,2,10],[2,3,10],[4,6,9],[4,5,6],[5,6,7],
   [1,7,8],[8,9,10],[0,2,5],[0,4,9],[0,3,8]]
def cutWidth (m : Nat) : Nat :=
  (groups.filter fun g => g.any (fun v => m.testBit v) && g.any (fun v => !m.testBit v)).length
def portWidth (v : Nat) : Nat := (groups.filter fun g => g.contains v).length
def subsetSize (m : Nat) : Nat := ((List.range 11).filter fun v => m.testBit v).length

theorem literal_widths : (List.range 11).all (fun v => portWidth v == 3) = true := by decide

theorem literal_irreducible : (List.range 1024).all (fun m =>
  if 2 ≤ subsetSize m && subsetSize m ≤ 9 then 4 ≤ cutWidth m else true) = true := by decide

def pref : List (Nat × Nat) :=
  [(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,6),(6,7),(7,3)]
def edges (attach : List Nat) : List (Nat × Nat) := pref ++ attach.map (fun v => (11,v))
def adj (es : List (Nat × Nat)) (u v : Nat) : Bool :=
  es.contains (u,v) || es.contains (v,u)
def degIn (es : List (Nat × Nat)) (vs : List Nat) (u : Nat) : Nat :=
  (vs.filter (adj es u)).length
def peel (es : List (Nat × Nat)) (vs : List Nat) : Nat → List Nat
  | 0 => vs
  | k+1 => peel es (vs.filter fun u => 2 ≤ degIn es vs u) k
def core (es : List (Nat × Nat)) (remove : Nat) : List Nat :=
  peel es ((List.range 12).filter (· != remove)) 12
def deletionCheck (es : List (Nat × Nat)) : Bool :=
  (List.range 12).all fun x => degIn es (core es x) x ≤ 1

theorem literal_holefree :
    ([[ ],[8,9],[8,10],[9,10],[8,9,10]] : List (List Nat)).all
      (fun atts => deletionCheck (edges atts)) = true := by decide

theorem literal_core_nonpseudoforest :
    (core pref 12).length = 8 ∧ pref.length = 9 := by decide

#print axioms adjoining_hole
#print axioms literal_widths
#print axioms literal_irreducible
#print axioms literal_holefree
#print axioms literal_core_nonpseudoforest
end DaviesCore61
