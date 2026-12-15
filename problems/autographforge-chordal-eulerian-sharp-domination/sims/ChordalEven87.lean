import Std

namespace ChordalEven87

-- Local graph-theoretic implication, on an arbitrary type, not a finite test.
def Independent {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ x y, s x → s y → ¬ adj x y

def Dominating {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ x, ¬ s x → ∃ y, s y ∧ adj x y

def Restrained {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  Dominating adj s ∧ ∀ x, ¬ s x → ∃ y, ¬ s y ∧ adj x y

def InTriangle {V : Type} (adj : V → V → Prop) (v : V) : Prop :=
  ∃ x y, adj v x ∧ adj v y ∧ adj x y

theorem triangle_independent_restrained {V : Type} (adj : V → V → Prop) (s : V → Prop)
    (tri : ∀ v, InTriangle adj v) (hi : Independent adj s) (hd : Dominating adj s) :
    Restrained adj s := by
  refine ⟨hd, ?_⟩
  intro v hv
  obtain ⟨x,y,hvx,hvy,hxy⟩ := tri v
  by_cases hx : s x
  · have hy : ¬ s y := fun hy => hi x y hx hy hxy
    exact ⟨y,hy,hvy⟩
  · exact ⟨x,hx,hvx⟩

-- Add only the isolated vertices of the complement. This never introduces a new isolate.
def Bad {V : Type} (adj : V → V → Prop) (s : V → Prop) (v : V) : Prop :=
  ¬ s v ∧ ∀ w, adj v w → s w

theorem bad_triangle_free {V : Type} (adj : V → V → Prop) (s : V → Prop)
    (hi : Independent adj s) (v : V) (hb : Bad adj s v) : ¬ InTriangle adj v := by
  rintro ⟨x,y,hvx,hvy,hxy⟩
  exact hi x y (hb.2 x hvx) (hb.2 y hvy) hxy

theorem bad_independent {V : Type} (adj : V → V → Prop) (s : V → Prop) :
    Independent adj (Bad adj s) := by
  intro x y hx hy hxy
  exact hy.1 (hx.2 y hxy)

theorem repair_by_bad {V : Type} (adj : V → V → Prop) (s : V → Prop)
    (sym : ∀ x y, adj x y → adj y x) (hd : Dominating adj s) :
    Restrained adj (fun v => s v ∨ Bad adj s v) := by
  classical
  refine ⟨?_, ?_⟩
  · intro x hx
    obtain ⟨y,hy,hxy⟩ := hd x (fun h => hx (Or.inl h))
    exact ⟨y,Or.inl hy,hxy⟩
  · intro x hx
    have hsx : ¬ s x := fun h => hx (Or.inl h)
    have hb : ¬ (∀ w, adj x w → s w) := fun h => hx (Or.inr ⟨hsx,h⟩)
    have hex : ∃ y, adj x y ∧ ¬ s y := by
      by_cases h : ∃ y, adj x y ∧ ¬ s y
      · exact h
      · exact False.elim (hb (fun y hxy => Classical.byContradiction (fun hsy => h ⟨y,hxy,hsy⟩)))
    obtain ⟨y,hxy,hsy⟩ := hex
    refine ⟨y, ?_, hxy⟩
    rintro (hy | hy)
    · exact hsy hy
    · exact hsx (hy.2 x (sym x y hxy))

-- Exact block-count arithmetic.  q seed cuts, pv non-cut seeds; a,b,c,d,w,e
-- are strong nontriangle (node seeded / edge seeded), strong triangle
-- (node seeded / edge seeded), weak nontriangle, and empty triangle counts.
-- Each cut seed has two incidences, and each unseeded tree edge has one head.
theorem sharp_order_bound (p q pv a b c d w e n : Nat)
    (hp : p = q + pv) (hnode : a+c ≤ pv) (hedge : 2*b+d+w ≤ 2*q)
    (hact : e+q+1 ≤ a+b+c+d)
    (hn : n ≤ 1+5*(a+b+w)+2*(c+d+e)) : 2*n+3 ≤ 15*p := by
  omega

theorem sharp_order_floor (p q pv a b c d w e n : Nat)
    (hp : p = q + pv) (hnode : a+c ≤ pv) (hedge : 2*b+d+w ≤ 2*q)
    (hact : e+q+1 ≤ a+b+c+d)
    (hn : n ≤ 1+5*(a+b+w)+2*(c+d+e)) : n ≤ (15*p-3)/2 := by
  have h := sharp_order_bound p q pv a b c d w e n hp hnode hedge hact hn
  omega

theorem odd_attainment (k : Nat) :
    1+5*(k+1+2*k) = (15*(2*k+1)-3)/2 := by omega

theorem even_attainment (k : Nat) :
    1+5*(k+2+2*k)+2 = (15*(2*k+2)-3)/2 := by omega

-- Literal 13-vertex graph, two K4-with-two-disjoint-ears joined at a triangle.
abbrev V := Fin 13

def edges : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,5),(3,5),
   (5,10),(5,12),(6,7),(6,8),(6,9),(6,10),(7,8),(7,9),(7,10),
   (8,9),(8,11),(9,11),(10,12)]
def adj (x y : V) : Bool := edges.contains (x.val,y.val) || edges.contains (y.val,x.val)
def verts : List V := List.finRange 13
def neigh (x : V) : List V := verts.filter (adj x)
def degree (x : V) : Nat := (neigh x).length

theorem literal_simple : (∀ x : V, adj x x = false) ∧ (∀ x y : V, adj x y = adj y x) := by decide

theorem literal_degrees : ∀ x : V, degree x = if x.val = 4 ∨ x.val = 11 ∨ x.val = 12 then 2 else 4 := by decide

theorem literal_even : ∀ x : V, degree x % 2 = 0 := by decide

def rank (x : V) : Nat :=
  match x.val with
  | 4 => 0 | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 5 => 5 | 12 => 6
  | 11 => 7 | 8 => 8 | 9 => 9 | 6 => 10 | 7 => 11 | _ => 12

theorem literal_peo_injective : ∀ x y : V, rank x = rank y → x = y := by decide

theorem literal_peo : ∀ x y z : V, rank x < rank y → rank x < rank z → y ≠ z →
    adj x y = true → adj x z = true → adj y z = true := by decide

-- Radius balls via iteration of the closed-neighborhood operator.
def expand (s : List V) : List V := verts.filter (fun v => s.contains v || s.any (adj v))
def ball (x : V) : Nat → List V
  | 0 => [x]
  | r+1 => expand (ball x r)

theorem literal_connected : ∀ x : V, (ball 0 12).contains x = true := by decide

theorem literal_no_two_burn : ∀ x y : V, ∃ z : V, (ball x 1).contains z = false ∧ z ≠ y := by decide

theorem literal_three_burn : ∀ x : V,
    (ball 5 2).contains x = true ∨ (ball 8 1).contains x = true ∨ x = 4 := by decide

-- Explicit observation schedule from seeds 0 and 6.
def init : List V := expand [0,6]
def legal (s : List V) (u v : V) : Prop :=
  s.contains u = true ∧ s.contains v = false ∧ adj u v = true ∧
  (neigh u).filter (fun w => !s.contains w) = [v]

theorem literal_init : init = [0,1,2,3,4,6,7,8,9,10] := by decide

theorem literal_force_1 : legal init 2 5 := by unfold legal; decide

theorem literal_force_2 : legal (5::init) 8 11 := by unfold legal; decide

theorem literal_force_3 : legal (11::5::init) 5 12 := by unfold legal; decide

theorem literal_all_observed : ∀ x : V, (12::11::5::init).contains x = true := by decide

-- Two disjoint closed neighborhoods of forts rule out a singleton PDS.
def fort (s : List V) : Prop := ∀ x : V, s.contains x = false →
    (neigh x).filter s.contains = [] ∨ ((neigh x).filter s.contains).length ≥ 2

def fa : List V := [0,1,2,3,4]
def fb : List V := [6,7,8,9,11]

theorem literal_forts : fort fa ∧ fort fb := by unfold fort; decide

theorem literal_fort_disjoint : ∀ x : V, (expand fa).contains x = false ∨ (expand fb).contains x = false := by decide

theorem literal_subtotal : (∀ x y z : V, degree x+degree y+degree z < 13) ∧
    degree 0+degree 1+degree 2+degree 3 ≥ 13 := by decide

#print axioms triangle_independent_restrained
#print axioms bad_triangle_free
#print axioms bad_independent
#print axioms repair_by_bad
#print axioms sharp_order_floor
#print axioms odd_attainment
#print axioms even_attainment
#print axioms literal_simple
#print axioms literal_degrees
#print axioms literal_even
#print axioms literal_peo_injective
#print axioms literal_peo
#print axioms literal_connected
#print axioms literal_no_two_burn
#print axioms literal_three_burn
#print axioms literal_init
#print axioms literal_force_1
#print axioms literal_force_2
#print axioms literal_force_3
#print axioms literal_all_observed
#print axioms literal_forts
#print axioms literal_fort_disjoint
#print axioms literal_subtotal

end ChordalEven87
