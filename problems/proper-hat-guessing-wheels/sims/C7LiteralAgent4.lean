import C7PathAgent4
import Std.Tactic

namespace C7LiteralAgent4
open C7PathAgent4
abbrev V := Fin 7
abbrev World (q : Nat) := V → Fin q
abbrev Rules (q : Nat) := V → Fin q → Fin q → Fin q
abbrev F := Rules 5

def next (i : V) : V := i+1
def prev (i : V) : V := i-1
def Proper {q : Nat} (w : World q) : Prop := ∀ i, w i ≠ w (next i)
def Wins {q : Nat} (f : Rules q) : Prop := ∀ w : World q, Proper w → ∃ i, f i (w (prev i)) (w (next i)) = w i
def CanWin (q : Nat) := ∃ f : Rules q, Wins f

def w7 (a b c d e f g : C) : World 5 := fun i =>
  if i=0 then a else if i=1 then b else if i=2 then c else if i=3 then d else if i=4 then e else if i=5 then f else g

theorem vertex_cases : ∀ i : V, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by decide

theorem w7_proper {a b c d e f g : C} (h0 : a≠b) (h1 : b≠c) (h2 : c≠d) (h3 : d≠e)
    (h4 : e≠f) (h5 : f≠g) (h6 : g≠a) : Proper (w7 a b c d e f g) := by
  intro i
  rcases vertex_cases i with h|h|h|h|h|h|h <;> subst i
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5
  · exact h6

-- Fix the edge 0,1 with colors a,b. Prefixes start at both endpoints.
def EdgeR (f : F) (a b : C) : R := fun c u =>
  u≠b ∧ f 1 a u≠b ∧ u≠c ∧ f 2 b c≠u

def EdgeS (f : F) (a b : C) : R := fun c v =>
  v≠a ∧ f 0 v b≠a ∧ v≠c ∧ f 6 c a≠v

theorem literal_edge_joins (f : F) (hw : Wins f) {a b : C} (hab : a≠b) :
    Joins (Advance [f 3,f 4] (EdgeR f a b)) (EdgeS f a b) (f 5) := by
  intro c u v hR hS
  change Step (Step (EdgeR f a b) (f 3)) (f 4) c u at hR
  obtain ⟨huc,y,⟨hyu,x,⟨hxb,h1,hxy,h2⟩,h3⟩,h4⟩ := hR
  obtain ⟨hva,h0,hvc,h6⟩ := hS
  let w := w7 a b x y u c v
  have hp : Proper w := w7_proper hab (Ne.symm hxb) hxy hyu huc (Ne.symm hvc) hva
  obtain ⟨i,hi⟩ := hw w hp
  rcases vertex_cases i with h|h|h|h|h|h|h <;> subst i
  · exact False.elim (h0 hi)
  · exact False.elim (h1 hi)
  · exact False.elim (h2 hi)
  · exact False.elim (h3 hi)
  · exact False.elim (h4 hi)
  · exact hi
  · exact False.elim (h6 hi)

theorem literal_edge_graphs (f : F) (hw : Wins f) {a b : C} (hab : a≠b)
    {g h : G} (hg : Sub g (Overlap (EdgeR f a b))) (hh : Sub h (Overlap (EdgeS f a b))) : Compatible 2 g h :=
  actual_compatible [f 3,f 4] (EdgeR f a b) (EdgeS f a b) g h (f 5) hg hh (literal_edge_joins f hw hab)

-- Fix a missed vertex 0 of color b and its two neighbor colors a,c.
def TripleR (f : F) (b c : C) : R := fun z u =>
  u≠c ∧ f 1 b u≠c ∧ u≠z ∧ f 2 c z≠u

def TripleS (f : F) (a b : C) : R := fun z v =>
  v≠a ∧ f 6 v b≠a ∧ v≠z ∧ f 5 z a≠v

theorem literal_triple_joins (f : F) (hw : Wins f) {a b c : C} (hab : a≠b) (hbc : b≠c)
    (hm : f 0 a c≠b) : Joins (Advance [f 3] (TripleR f b c)) (TripleS f a b) (f 4) := by
  intro z y v hR hS
  change Step (TripleR f b c) (f 3) z y at hR
  obtain ⟨hyz,x,⟨hxc,h1,hxy,h2⟩,h3⟩ := hR
  obtain ⟨hva,h6,hvz,h5⟩ := hS
  let w := w7 b c x y z v a
  have hp : Proper w := w7_proper hbc (Ne.symm hxc) hxy hyz (Ne.symm hvz) hva hab
  obtain ⟨i,hi⟩ := hw w hp
  rcases vertex_cases i with h|h|h|h|h|h|h <;> subst i
  · exact False.elim (hm hi)
  · exact False.elim (h1 hi)
  · exact False.elim (h2 hi)
  · exact False.elim (h3 hi)
  · exact hi
  · exact False.elim (h5 hi)
  · exact False.elim (h6 hi)

theorem literal_triple_graphs (f : F) (hw : Wins f) {a b c : C} (hab : a≠b) (hbc : b≠c)
    (hm : f 0 a c≠b) {g h : G} (hg : Sub g (Overlap (TripleR f b c))) (hh : Sub h (Overlap (TripleS f a b))) : Compatible 1 g h :=
  actual_compatible [f 3] (TripleR f b c) (TripleS f a b) g h (f 4) hg hh (literal_triple_joins f hw hab hbc hm)

-- Four colors: the strategy uses just three consecutive vertices.
def center4 (a c : Fin 4) : Fin 4 :=
  if (0 : Fin 4) ≠ a ∧ 0 ≠ c ∧ a ≠ 0+1 ∧ c ≠ 0+2 then 0 else
  if (1 : Fin 4) ≠ a ∧ 1 ≠ c ∧ a ≠ 1+1 ∧ c ≠ 1+2 then 1 else
  if (2 : Fin 4) ≠ a ∧ 2 ≠ c ∧ a ≠ 2+1 ∧ c ≠ 2+2 then 2 else 3

def rule4 : Rules 4 := fun i a c => if i=0 then c+1 else if i=1 then center4 a c else if i=2 then a+2 else 0

theorem triple4 : ∀ a b c : Fin 4, a≠b → b≠c → b+1=a ∨ center4 a c=b ∨ b+2=c := by decide

theorem win4 : CanWin 4 := by
  refine ⟨rule4,?_⟩
  intro w hp
  have h01 : w 0 ≠ w 1 := hp 0
  have h12 : w 1 ≠ w 2 := hp 1
  rcases triple4 (w 0) (w 1) (w 2) h01 h12 with h|h|h
  · exact ⟨0,h⟩
  · exact ⟨1,h⟩
  · exact ⟨2,h⟩

def embed {k q : Nat} (h : k≤q) (c : Fin k) : Fin q := ⟨c.val,Nat.lt_of_lt_of_le c.isLt h⟩
def cut {k q : Nat} (hk : 0<k) (c : Fin q) : Fin k := if hc:c.val<k then ⟨c.val,hc⟩ else ⟨0,hk⟩
theorem embed_injective {k q : Nat} (h : k≤q) {a b : Fin k} : embed h a=embed h b → a=b := by
  intro he; exact Fin.ext (congrArg (fun c : Fin q => c.val) he)
theorem cut_embed {k q : Nat} (hk : 0<k) (h : k≤q) (c : Fin k) : cut hk (embed h c)=c := by simp [cut,embed,c.isLt]
theorem monotone {k q : Nat} (hk : 0<k) (h : k≤q) : CanWin q → CanWin k := by
  rintro ⟨f,hf⟩
  refine ⟨fun i a c => cut hk (f i (embed h a) (embed h c)),?_⟩
  intro w hw
  let w' : World q := fun i => embed h (w i)
  have hp : Proper w' := fun i he => hw i (embed_injective h he)
  obtain ⟨i,hi⟩ := hf w' hp
  refine ⟨i,?_⟩
  change cut hk (f i (embed h (w (prev i))) (embed h (w (next i))))=w i
  change f i (embed h (w (prev i))) (embed h (w (next i)))=embed h (w i) at hi
  rw [hi,cut_embed]

theorem exact_from_five (h5 : ¬CanWin 5) : CanWin 4 ∧ ∀ q, 5≤q → ¬CanWin q := by
  refine ⟨win4,?_⟩; intro q hq hwin; exact h5 (monotone (by decide : 0<5) hq hwin)

#print axioms literal_edge_joins
#print axioms literal_edge_graphs
#print axioms literal_triple_joins
#print axioms literal_triple_graphs
#print axioms win4
#print axioms monotone
#print axioms exact_from_five
end C7LiteralAgent4
