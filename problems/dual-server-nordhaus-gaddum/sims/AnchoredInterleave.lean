import Std

set_option warningAsError true
namespace DualServerA1

inductive Colour where
  | white | red | blue
  deriving DecidableEq

structure Graph (n : Nat) where
  edge : Fin n → Fin n → Bool
  loopless : ∀ v, edge v v = false
  symmetric : ∀ u v, edge u v = edge v u

def Graph.compl {n : Nat} (G : Graph n) : Graph n where
  edge u v := if u = v then false else !G.edge u v
  loopless v := by simp
  symmetric u v := by
    by_cases h : u = v
    · subst v; simp
    · simp [h, Ne.symm h, G.symmetric u v]

def HasColour {n : Nat} (G : Graph n) (c : Fin n → Colour)
    (v : Fin n) (k : Colour) : Prop :=
  ∃ w, G.edge v w = true ∧ c w = k

def Feasible {n : Nat} (G : Graph n) (c : Fin n → Colour) : Prop :=
  (∃ v, c v = .red) ∧ (∃ v, c v = .blue) ∧
  ∀ v, c v = .white → HasColour G c v .red ∧ HasColour G c v .blue

def Common {n : Nat} (G : Graph n) (P : Fin n → Prop) (v : Fin n) : Prop :=
  ∀ u, P u → G.edge v u = true

def Rem {n : Nat} (G : Graph n) (P : Fin n → Prop) (v : Fin n) : Prop :=
  ¬ P v ∧ ¬ Common G P v

/-- A common-neighborhood vertex is served by any two opposite anchors. -/
theorem anchor_served {n : Nat} (G : Graph n) (P : Fin n → Prop)
    (c : Fin n → Colour) (v r b : Fin n)
    (hr : P r) (hb : P b) (cr : c r = .red) (cb : c b = .blue)
    (hc : Common G P v) : HasColour G c v .red ∧ HasColour G c v .blue :=
  ⟨⟨r, hc r hr, cr⟩, ⟨b, hc b hb, cb⟩⟩

/-- The anchor set and its common neighbors need no repair; only the
remaining induced graph needs to provide witnesses for its white vertices. -/
theorem anchor_extension {n : Nat} (G : Graph n) (P : Fin n → Prop)
    (c : Fin n → Colour) (r b : Fin n)
    (hr : P r) (hb : P b) (cr : c r = .red) (cb : c b = .blue)
    (hp : ∀ v, P v → c v ≠ .white)
    (hrem : ∀ v, Rem G P v → c v = .white →
      HasColour G c v .red ∧ HasColour G c v .blue) : Feasible G c := by
  refine ⟨⟨r, cr⟩, ⟨b, cb⟩, ?_⟩
  intro v hv
  have hn : ¬ P v := fun h => hp v h hv
  by_cases hc : Common G P v
  · exact anchor_served G P c v r b hr hb cr cb hc
  · exact hrem v ⟨hn, hc⟩ hv

/-- A white non-anchor outside the common neighborhood of P sees
some member of P in the complement. -/
theorem complement_witness {n : Nat} (G : Graph n) (P : Fin n → Prop)
    (v : Fin n) (hv : ¬ P v) (hc : ¬ Common G P v) :
    ∃ u, P u ∧ G.compl.edge v u = true := by
  classical
  apply Classical.byContradiction
  intro h
  apply hc
  intro u hu
  have hne : v ≠ u := fun h => hv (h ▸ hu)
  cases he : G.edge v u with
  | false =>
    exfalso
    apply h
    exact ⟨u, hu, by simp [Graph.compl, hne, he]⟩
  | true => rfl

/-- This is the literal graph predicate behind complement repair.
All vertices common to P or Q must be selected, but no independence
constraint is imposed on either selected class. -/
theorem complement_repair {n : Nat} (G : Graph n)
    (P Q : Fin n → Prop) (c : Fin n → Colour)
    (r b : Fin n) (hr : P r) (hb : Q b)
    (hP : ∀ v, P v → c v = .red)
    (hQ : ∀ v, Q v → c v = .blue)
    (hC : ∀ v, Common G P v ∨ Common G Q v → c v ≠ .white) :
    Feasible G.compl c := by
  refine ⟨⟨r, hP r hr⟩, ⟨b, hQ b hb⟩, ?_⟩
  intro v hv
  have hnP : ¬ P v := by
    intro h
    have h' := hP v h
    rw [hv] at h'
    cases h'
  have hnQ : ¬ Q v := by
    intro h
    have h' := hQ v h
    rw [hv] at h'
    cases h'
  obtain ⟨u, hu, eu⟩ := complement_witness G P v hnP (fun h => hC v (.inl h) hv)
  obtain ⟨w, hw, ew⟩ := complement_witness G Q v hnQ (fun h => hC v (.inr h) hv)
  exact ⟨⟨u, eu, hP u hu⟩, ⟨w, ew, hQ w hw⟩⟩

/-- If two whites lack a color, an outside-other-color common neighbor
is available and covers both. In particular this applies during the
first color's greedy construction whenever every pair has a common neighbor. -/
theorem common_tail {n : Nat} (G : Graph n)
    (Same Other : Fin n → Prop) (x y : Fin n)
    (hmiss : ∀ w, Same w → G.edge x w = false)
    (hcommon : ∃ w, ¬ Other w ∧ G.edge x w = true ∧ G.edge y w = true) :
    ∃ w, ¬ Same w ∧ ¬ Other w ∧ G.edge x w = true ∧ G.edge y w = true := by
  obtain ⟨w, ho, hx, hy⟩ := hcommon
  refine ⟨w, ?_, ho, hx, hy⟩
  intro hs
  rw [hmiss w hs] at hx
  cases hx

/-- Two-reference union construction, after the finite pigeonhole
implication for a minimum common-neighborhood has been established. -/
theorem two_reference_served {n : Nat} (G : Graph n)
    (c : Fin n → Colour) (u v x r b : Fin n)
    (hur : G.edge u r = true) (hvr : G.edge v r = true)
    (hub : G.edge u b = true) (hvb : G.edge v b = true)
    (cr : c r = .red) (cb : c b = .blue)
    (hexR : ∀ w, G.edge u w = true → G.edge v w = false → c w = .red)
    (hexB : ∀ w, G.edge v w = true → G.edge u w = false → c w = .blue)
    (h : x = u ∨ x = v ∨ (G.edge x r = true ∧ G.edge x b = true) ∨
      (∃ w, G.edge x w = true ∧ G.edge u w = true ∧ G.edge v w = false) ∧
      (∃ w, G.edge x w = true ∧ G.edge v w = true ∧ G.edge u w = false)) :
    HasColour G c x .red ∧ HasColour G c x .blue := by
  rcases h with hu | hv | hboth | ⟨⟨a, ha, hua, hva⟩, ⟨d, hd, hvd, hud⟩⟩
  · subst x; exact ⟨⟨r, hur, cr⟩, ⟨b, hub, cb⟩⟩
  · subst x; exact ⟨⟨r, hvr, cr⟩, ⟨b, hvb, cb⟩⟩
  · exact ⟨⟨r, hboth.1, cr⟩, ⟨b, hboth.2, cb⟩⟩
  · exact ⟨⟨a, ha, hexR a hua hva⟩, ⟨d, hd, hexB d hvd hud⟩⟩

/-- Exact bookkeeping for the improved b=4 scalar bound in the q=0
branch. All variables are doubled or scaled to avoid rationals. -/
theorem marked_bound (m s h m0 ell beta2 N d0 E2 K : Int)
    (hs : 0 ≤ s ∧ s ≤ 2) (hh : 0 ≤ h)
    (_hm0 : 0 ≤ m0) (he : 0 ≤ ell ∧ ell ≤ 1 ∧ ell ≤ m0)
    (_hb : 0 ≤ beta2) (hdelta : 2*beta2 ≤ 2*s+4*ell-h-4*m0)
    (hN : N ≤ 3*beta2) (hd : d0 ≤ m0+N)
    (hE : 2*(E2-m) ≤ s+h-4*m0-2*beta2)
    (hK : 2*K ≤ 3*beta2+6*m0)
    (hpack : m ≤ K+3*d0+2*(E2-m)) : m ≤ 21 := by omega

#print axioms anchor_served
#print axioms anchor_extension
#print axioms complement_witness
#print axioms complement_repair
#print axioms common_tail
#print axioms two_reference_served
#print axioms marked_bound
end DualServerA1
