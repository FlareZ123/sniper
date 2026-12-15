import Std

namespace ExactProfile80

/- Theorems in this file check the scalar, path, flow and interval-label
   implications used in the analytic all-field proof.  The actual vector-space
   dimension theorem, adapted-basis construction, and quotient rank identities
   are proved in the manuscript (not axiomatized as Lean theorems here). -/

-- A local edge step in the backward orientation.
inductive BudgetPath : Int → Int → List Int → Prop where
  | nil (s : Int) : BudgetPath s s []
  | cons {s t u b : Int} {bs : List Int}
      (nonneg : 0 ≤ b) (drop : s-t ≤ b) (tail : BudgetPath t u bs) :
      BudgetPath s u (b::bs)

theorem path_budget_telescope {s t : Int} {bs : List Int}
    (h : BudgetPath s t bs) : s-t ≤ bs.sum := by
  induction h with
  | nil s => simp
  | cons hn hd ht ih => simp [List.sum_cons]; omega

theorem omitted_arc_fixed_thread_bound {s t b l total : Int} {bs : List Int}
    (hpath : BudgetPath s t bs) (hl : b = t-l)
    (hrest : bs.sum+b ≤ total) (hln : 0 ≤ l) :
    max 0 (s-total) ≤ l := by
  have h := path_budget_telescope hpath
  omega

theorem same_edge_fixed_thread_bound {u S l : Int}
    (hl : 0 ≤ l) (hpolygon : u-l ≤ S) : max 0 (u-S) ≤ l := by omega

theorem fixed_thread_quotient_budgets {ti tj li bi S R d e h : Int}
    (hrel : li=tj-bi) (hn : 0 ≤ bi) (hnull : h≤bi)
    (hle : e=max 0 (R-S)) (hR : ti+bi≤R) (hh : R≤S+d)
    (hthread : e≤li) (hd : 0≤d) :
    0≤e ∧ e≤d ∧ 0≤bi ∧ h≤bi ∧ bi≤tj-e ∧ ti-e≤S-bi := by omega

theorem quotient_ambient_dim {T L S R e : Int}
    (hs : S=T-L) (he : e=max 0 (R-S)) : T-(L-e)=max S R := by omega

theorem exact_coordinate_bounds {ti tj m b S d r : Int} :
    (0≤tj-b ∧ tj-b≤m ∧ ti+b≤r ∧ ti+b≤S+d ∧
        ti+b-(tj-b)≤S) ↔
    (tj-m≤b ∧ b≤tj ∧ b≤r-ti ∧ b≤S+d-ti ∧
        b≤(S-ti+tj)/2) := by omega

theorem equal_invertible_specialization {t d S B : Int}
    : (t-d+B≤S ∧ 2*B≤S) ↔ B+max B (t-d)≤S := by omega

-- A scalar model of row insertions. Every touched path row drops its
-- survivor dimension by one provided a nonzero final survivor exists.
inductive RowTrace : Nat → List Bool → Nat → Prop where
  | nil (n : Nat) : RowTrace n [] n
  | skip {n z : Nat} {xs : List Bool} (h : RowTrace n xs z) :
      RowTrace n (false::xs) z
  | drop {n z : Nat} {xs : List Bool} (h : RowTrace n xs z) :
      RowTrace (n+1) (true::xs) z

theorem row_trace_exact {n z : Nat} {xs : List Bool}
    (h : RowTrace n xs z) : z+xs.countP id=n := by
  induction h with
  | nil n => simp
  | skip h ih => simp [ih]
  | drop h ih => simp; omega

theorem row_exhaustion {n z : Nat} {xs : List Bool}
    (h : RowTrace n xs z) (hb : n≤xs.countP id) : z=0 := by
  have := row_trace_exact h
  omega

-- Actual deterministic path semantics, with arbitrary states and constraints.
-- Heterogeneous vector spaces may be tagged in one state type.  No
-- injectivity is used for the prefix/suffix projection identity.
structure Step (α : Type) where
  map : α → α
  allowed : α → Prop

def run {α : Type} : List (Step α) → α → α
  | [], x => x
  | a::as, x => run as (a.map x)

def valid {α : Type} : List (Step α) → α → Prop
  | [], _ => True
  | a::as, x => a.allowed x ∧ valid as (a.map x)

theorem run_append {α : Type} (xs ys : List (Step α)) (x : α) :
    run (xs++ys) x=run ys (run xs x) := by
  induction xs generalizing x with
  | nil => rfl
  | cons a as ih => simp [run, ih]

theorem valid_append {α : Type} (xs ys : List (Step α)) (x : α) :
    valid (xs++ys) x ↔ valid xs x ∧ valid ys (run xs x) := by
  induction xs generalizing x with
  | nil => simp [valid,run]
  | cons a as ih => simp [valid,run,ih, and_assoc]

def incoming {α : Type} (xs : List (Step α)) (y : α) : Prop :=
    ∃ x, valid xs x ∧ run xs x=y

def projectedSurvivors {α : Type} (xs ys : List (Step α)) (y : α) : Prop :=
    ∃ x, valid (xs++ys) x ∧ run xs x=y

theorem survivor_projection_two_flags {α : Type} (xs ys : List (Step α)) (y : α) :
    projectedSurvivors xs ys y ↔ incoming xs y ∧ valid ys y := by
  constructor
  · rintro ⟨x,hv,hr⟩
    have hh := (valid_append xs ys x).mp hv
    exact ⟨⟨x,hh.1,hr⟩,hr ▸ hh.2⟩
  · rintro ⟨⟨x,hx,he⟩,hy⟩
    exact ⟨x,(valid_append xs ys x).mpr ⟨hx,he.symm ▸ hy⟩,he⟩

theorem incoming_suffix {α : Type} (xs ys : List (Step α)) (y : α)
    (h : incoming (xs++ys) y) : incoming ys y := by
  rcases h with ⟨x,hv,hr⟩
  exact ⟨run xs x,((valid_append xs ys x).mp hv).2,
    (run_append xs ys x).symm.trans hr⟩

theorem outgoing_prefix {α : Type} (xs ys : List (Step α)) (x : α)
    (h : valid (xs++ys) x) : valid xs x := ((valid_append xs ys x).mp h).1

theorem zero_valid {α : Type} (z : α) (xs : List (Step α))
    (hz : ∀ a ∈ xs, a.allowed z ∧ a.map z=z) : valid xs z := by
  induction xs with
  | nil => trivial
  | cons a as ih =>
    have ha := hz a (by simp)
    simp only [valid,ha.1,ha.2,true_and]
    apply ih
    intro b hb
    exact hz b (by simp [hb])

theorem killed_state_survives_suffix {α : Type} (z x : α)
    (a : Step α) (xs : List (Step α)) (ha : a.allowed x) (hm : a.map x=z)
    (hz : ∀ a ∈ xs, a.allowed z ∧ a.map z=z) : valid (a::xs) x := by
  exact ⟨ha,hm.symm ▸ zero_valid z xs hz⟩

theorem nonzero_path_survival {α : Type} (z x : α) (xs : List (Step α))
    (hv : valid xs x) (hx : x≠z)
    (hi : ∀ a ∈ xs, ∀ y, a.allowed y → a.map y=z → y=z) : run xs x≠z := by
  induction xs generalizing x with
  | nil => exact hx
  | cons a as ih =>
    have hfirst : a.map x≠z := fun h => hx (hi a (by simp) x hv.1 h)
    exact ih (a.map x) hv.2 hfirst (by
      intro b hb y ha hbz
      exact hi b (by simp [hb]) y ha hbz)

-- The actual no-extra-identification path cancellation is an additive
-- telescoping identity; the vector-space interpretation is coordinatewise.
inductive Flow : Int → Int → List (Int × Int) → Prop where
  | nil (s : Int) : Flow s s []
  | cons {s t u : Int} {xs : List (Int × Int)} (h : Flow t u xs) :
      Flow s u ((s,t)::xs)

def flowDiff (xs : List (Int × Int)) : Int := (xs.map (fun p => p.2-p.1)).sum

theorem flow_telescopes {s t : Int} {xs : List (Int × Int)}
    (h : Flow s t xs) : flowDiff xs=t-s := by
  induction h with
  | nil s => simp [flowDiff]
  | cons h ih => simp [flowDiff,List.sum_cons] at *; omega

-- Longest-interval flow contradiction.  Vertices 0,...,m are the
-- chosen interval and m+1 is the next outside vertex; Left is the
-- preceding outside vertex (which can equal the next one).
theorem longest_interval_flow {α : Type} [Zero α] [Sub α]
    (subZero : ∀ x : α, x-0=x) (m : Nat) (w : α)
    (V : Nat → α → Prop) (Left : α → Prop)
    (incoming outgoing : Nat → α)
    (hw : w≠0) (hinside : ∀ j≤m, V j w)
    (hfirst : w=incoming 0-outgoing 0) (hleft : Left (incoming 0))
    (harrive : ∀ j≤m+1, V j (incoming j))
    (hdepart : ∀ j≤m, V j (outgoing j))
    (hcarry : ∀ j≤m, incoming (j+1)=outgoing j)
    (hint : ∀ j, 1≤j → j≤m → incoming j=outgoing j)
    (hmaxR : ∀ x, (∀ j≤m+1, V j x) → x=0)
    (hmaxL : ∀ x, Left x → (∀ j≤m, V j x) → x=0) : False := by
  have hc : ∀ j≤m, outgoing j=outgoing 0 := by
    intro j hj
    induction j with
    | zero => rfl
    | succ j ih =>
      have h1 := hcarry j (by omega)
      have h2 := hint (j+1) (by omega) hj
      exact h2.symm.trans (h1.trans (ih (by omega)))
  have hz : outgoing 0=0 := hmaxR (outgoing 0) (by
    intro j hj
    by_cases h : j≤m
    · rw [←hc j h]; exact hdepart j h
    · have he : j=m+1 := by omega
      subst j
      rw [←hc m (by omega),←hcarry m (by omega)]
      exact harrive (m+1) (by omega))
  have he : w=incoming 0 := by rw [hfirst,hz,subZero]
  exact hw (hmaxL w (he ▸ hleft) hinside)

-- Additive span of integer-vector labels. These label transformations use
-- only addition/subtraction, so integral generation implies spanning after
-- base change to every field. The following interface names elementary group
-- identities explicitly rather than importing a nonlocal linear-algebra library.
class AdditiveLaws (α : Type) extends Add α, Neg α, Zero α where
  add_assoc : ∀ a b c : α, (a+b)+c=a+(b+c)
  add_comm : ∀ a b : α, a+b=b+a
  add_zero : ∀ a : α, a+0=a
  add_neg : ∀ a : α, a+(-a)=0

inductive Gen {α : Type} [AdditiveLaws α] (ls : List α) : α → Prop where
  | zero : Gen ls 0
  | label {x : α} : x∈ls → Gen ls x
  | plus {x y : α} : Gen ls x → Gen ls y → Gen ls (x+y)
  | neg {x : α} : Gen ls x → Gen ls (-x)

theorem gen_substitution {α : Type} [AdditiveLaws α] {a b : List α}
    (h : ∀ x∈a, Gen b x) {x : α} (hx : Gen a x) : Gen b x := by
  induction hx with
  | zero => exact Gen.zero
  | label hx => exact h _ hx
  | plus _ _ ih1 ih2 => exact Gen.plus ih1 ih2
  | neg _ ih => exact Gen.neg ih

theorem gen_mono {α : Type} [AdditiveLaws α] {a b : List α}
    (h : ∀ x∈a, x∈b) {x : α} (hx : Gen a x) : Gen b x :=
  gen_substitution (fun x hx => Gen.label (h x hx)) hx

theorem add_sub_cancel {α : Type} [AdditiveLaws α] (u v : α) :
    (v+u)+(-v)=u := by
  rw [AdditiveLaws.add_comm v u,AdditiveLaws.add_assoc,
    AdditiveLaws.add_neg,AdditiveLaws.add_zero]

theorem overlap_label_span {α : Type} [AdditiveLaws α]
    (ls : List α) (u v x : α) :
    Gen (v::u::ls) x ↔ Gen (v::(v+u)::ls) x := by
  constructor
  · apply gen_substitution
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with hy|hy|hy
    · subst y; exact Gen.label (by simp)
    · subst y
      have h : Gen (v::(v+u)::ls) ((v+u)+(-v)) :=
        Gen.plus (Gen.label (by simp)) (Gen.neg (Gen.label (by simp)))
      rwa [add_sub_cancel] at h
    · exact Gen.label (by simp [hy])
  · apply gen_substitution
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with hy|hy|hy
    · subst y; exact Gen.label (by simp)
    · subst y
      exact Gen.plus (Gen.label (by simp)) (Gen.label (by simp))
    · exact Gen.label (by simp [hy])

theorem singleton_label_shift {α : Type} [AdditiveLaws α]
    (ls : List α) (u v x : α) (hu : Gen ls u) :
    Gen (v::ls) x ↔ Gen ((v+u)::ls) x := by
  constructor
  · apply gen_substitution
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with hy|hy
    · subst y
      have h0 := gen_mono (a:=ls) (b:=(v+u)::ls) (by intro x hx; simp [hx]) hu
      have hh := Gen.plus (Gen.label (ls:=(v+u)::ls) (x:=v+u) (by simp)) (Gen.neg h0)
      rw [AdditiveLaws.add_assoc, AdditiveLaws.add_neg, AdditiveLaws.add_zero] at hh
      exact hh
    · exact Gen.label (by simp [hy])
  · apply gen_substitution
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with hy|hy
    · subst y
      exact Gen.plus (Gen.label (by simp))
        (gen_mono (a:=ls) (b:=v::ls) (by intro x hx; simp [hx]) hu)
    · exact Gen.label (by simp [hy])

-- Pointwise depth accounting for the two arc replacements.
def hit (b : Bool) : Nat := if b then 1 else 0

theorem disjoint_arc_merge_depth (a b : Bool) (h : ¬ (a=true ∧ b=true)) :
    hit a+hit b=hit (a||b) := by cases a <;> cases b <;> simp [hit] at *

theorem overlapping_arc_merge_depth (a b : Bool) (h : a||b=true) :
    hit a+hit b=1+hit (a&&b) := by cases a <;> cases b <;> simp [hit] at *

#print axioms path_budget_telescope
#print axioms omitted_arc_fixed_thread_bound
#print axioms same_edge_fixed_thread_bound
#print axioms fixed_thread_quotient_budgets
#print axioms quotient_ambient_dim
#print axioms exact_coordinate_bounds
#print axioms equal_invertible_specialization
#print axioms row_trace_exact
#print axioms row_exhaustion
#print axioms run_append
#print axioms valid_append
#print axioms survivor_projection_two_flags
#print axioms incoming_suffix
#print axioms outgoing_prefix
#print axioms zero_valid
#print axioms killed_state_survives_suffix
#print axioms nonzero_path_survival
#print axioms flow_telescopes
#print axioms longest_interval_flow
#print axioms gen_substitution
#print axioms gen_mono
#print axioms add_sub_cancel
#print axioms overlap_label_span
#print axioms singleton_label_shift
#print axioms disjoint_arc_merge_depth
#print axioms overlapping_arc_merge_depth

end ExactProfile80
