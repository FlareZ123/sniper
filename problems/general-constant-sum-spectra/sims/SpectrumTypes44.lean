import Std

/-! Agent 44. Exact finite-type spectrum tests and direct-product lifting.
The graph elimination, finite projection formula and algebraic correspondence
are proved separately in the manuscript. This file checks the type compression,
subgroup test, direct-product transfer, and finite choice avoidance arithmetic. -/
namespace SpectrumTypes44
set_option maxHeartbeats 800000

-- Order 0 represents infinite order; a graph on n vertices needs no orders > n.
def capOrder (n d : Nat) : Nat := if d ≤ n then d else 0

theorem cap_dvd {n d a : Nat} (ha : a ≤ n) : capOrder n d ∣ a ↔ d ∣ a := by
  unfold capOrder
  split
  · rfl
  · rename_i h
    constructor
    · intro hd; have hz : a=0 := Nat.zero_dvd.mp hd
      simp [hz]
    · intro hd
      have hz : a=0 := by
        by_cases hn : a=0
        · exact hn
        · have hl := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd
          omega
      simp [hz]

structure LabelType where
  ord : Nat
  oddCoset : Bool
  deriving DecidableEq, Repr

def capType (n : Nat) (t : LabelType) : LabelType := ⟨capOrder n t.ord,t.oddCoset⟩

structure Profile where
  imbalances : List Nat
  oddNonbip : Bool
  deriving Repr

def compatible (p : Profile) (t : LabelType) : Bool :=
  p.imbalances.all (fun a => decide (t.ord ∣ a)) && !(p.oddNonbip && t.oddCoset)

theorem compatible_cap {n : Nat} (p : Profile) (t : LabelType)
    (hp : ∀ a ∈ p.imbalances, a ≤ n) :
    compatible p (capType n t) = compatible p t := by
  have aux (ls : List Nat) (hp : ∀ a ∈ ls, a ≤ n) :
      ls.all (fun a => decide (capOrder n t.ord ∣ a)) =
      ls.all (fun a => decide (t.ord ∣ a)) := by
    induction ls with
    | nil => rfl
    | cons a xs ih =>
      have ha := hp a (by simp)
      have hxs : ∀ b ∈ xs, b ≤ n := fun b hb => hp b (by simp [hb])
      simp only [List.all_cons]
      rw [ih hxs]
      have hc := cap_dvd (d:=t.ord) ha
      by_cases hd : t.ord ∣ a
      · have hd' := hc.mpr hd; simp [hd,hd']
      · have hd' : ¬ capOrder n t.ord ∣ a := fun hh => hd (hc.mp hh)
        simp [hd,hd']
  unfold compatible capType
  rw [aux p.imbalances hp]

-- The rational coefficients encode either exact finite counts or the signed
-- inverse projection sizes in the infinite-group formula.
def score (ps : List (Profile × Rat)) (t : LabelType) : Rat :=
  (ps.map (fun q => if compatible q.1 t then q.2 else 0)).sum

theorem score_cap {n : Nat} (ps : List (Profile × Rat)) (t : LabelType)
    (hp : ∀ q ∈ ps, ∀ a ∈ q.1.imbalances, a ≤ n) :
    score ps (capType n t) = score ps t := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp' := hp p (by simp)
    have hps : ∀ q ∈ ps, ∀ a ∈ q.1.imbalances, a ≤ n := fun q hq => hp q (by simp [hq])
    simp only [score,List.map_cons,List.sum_cons]
    rw [compatible_cap p.1 t hp']
    exact congrArg (fun x => (if compatible p.1 t then p.2 else 0) + x) (ih hps)

theorem cap_lt (n d : Nat) : capOrder n d < n+1 := by
  unfold capOrder; split <;> omega

def finiteType (n : Nat) (t : LabelType) : Fin (n+1) × Bool :=
  (⟨capOrder n t.ord,cap_lt n t.ord⟩,t.oddCoset)

-- A finite table of the actually realizable type triples captures the subgroup
-- closure test. No hypothesis that types form a quotient group is needed.
def SubgroupTest {A : Type} (zero : A) (sub : A → A → A) (P : A → Prop) : Prop :=
  P zero ∧ ∀ x y, P x → P y → P (sub x y)

def Realizable {A T : Type} (sub : A → A → A) (typ : A → T) (a b c : T) : Prop :=
  ∃ x y, typ x = a ∧ typ y = b ∧ typ (sub x y) = c

theorem subgroup_types {A T : Type} (zero : A) (sub : A → A → A)
    (typ : A → T) (ok : T → Prop) :
    SubgroupTest zero sub (fun x => ok (typ x)) ↔
    ok (typ zero) ∧ ∀ a b c, Realizable sub typ a b c → ok a → ok b → ok c := by
  constructor
  · rintro ⟨hz,hs⟩; refine ⟨hz,?_⟩
    intro a b c h ha hb
    obtain ⟨x,y,hx,hy,hxy⟩ := h
    rw [← hxy]
    apply hs x y
    · change ok (typ x); rw [hx]; exact ha
    · change ok (typ y); rw [hy]; exact hb
  · rintro ⟨hz,hs⟩; refine ⟨hz,?_⟩
    intro x y hx hy
    exact hs (typ x) (typ y) (typ (sub x y)) ⟨x,y,rfl,rfl,rfl⟩ hx hy

-- Direct-product transfer does not require either factor to have a nonzero
-- labeling if the other does. Operations are explicit so no Mathlib is needed.
def vsum {E A : Type} (z : A) (add : A → A → A) (lab : E → A) : List E → A
  | [] => z
  | e::es => add (lab e) (vsum z add lab es)

def Index {V E A : Type} (inc : V → List E) (z : A) (add : A → A → A) (h : A) : Prop :=
  ∃ lab : E → A, (∀ e, lab e ≠ z) ∧ ∀ v, vsum z add lab (inc v) = h

def Compatible {V E A : Type} (inc : V → List E) (z : A) (add : A → A → A) (h : A) : Prop :=
  ∃ lab : E → A, ∀ v, vsum z add lab (inc v) = h

def prodAdd {A B : Type} (a : A → A → A) (b : B → B → B) : A×B → A×B → A×B :=
  fun x y => (a x.1 y.1,b x.2 y.2)

theorem vsum_prod {E A B : Type} (za : A) (zb : B) (a : A → A → A) (b : B → B → B)
    (fa : E → A) (fb : E → B) (es : List E) :
    vsum (za,zb) (prodAdd a b) (fun e => (fa e,fb e)) es =
    (vsum za a fa es,vsum zb b fb es) := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [vsum,prodAdd,ih]

theorem product_index {V E A B : Type} (inc : V → List E) (za : A) (zb : B)
    (a : A → A → A) (b : B → B → B) {ha : A} {hb : B}
    (h1 : Index inc za a ha) (h2 : Compatible inc zb b hb) :
    Index inc (za,zb) (prodAdd a b) (ha,hb) := by
  obtain ⟨fa,hfa,hs⟩ := h1
  obtain ⟨fb,ht⟩ := h2
  refine ⟨fun e => (fa e,fb e),?_,?_⟩
  · intro e he; exact hfa e (congrArg Prod.fst he)
  · intro v; rw [vsum_prod,hs v,ht v]

-- Abstract exact finite projection cardinal recursion: every prefix has
-- a fiber of the indicated uniform size, independent of the prefix itself.
def extensions {A B : Type} (xs : List A) (ys : A → List B) : List (A×B) :=
  xs.flatMap (fun x => (ys x).map (fun y => (x,y)))

theorem extension_length {A B : Type} (xs : List A) (ys : A → List B) (c : Nat)
    (h : ∀ x ∈ xs, (ys x).length = c) : (extensions xs ys).length = xs.length*c := by
  induction xs with
  | nil => simp [extensions]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, (ys y).length=c := fun y hy => h y (by simp [hy])
    simp only [extensions,List.flatMap_cons,List.length_append,List.length_map,List.length_cons]
    change (ys x).length+(extensions xs ys).length = (xs.length+1)*c
    rw [hx,ih hxs,Nat.add_mul,Nat.one_mul,Nat.add_comm]

#print axioms SpectrumTypes44.score_cap
#print axioms SpectrumTypes44.subgroup_types
#print axioms SpectrumTypes44.product_index
#print axioms SpectrumTypes44.extension_length
end SpectrumTypes44
