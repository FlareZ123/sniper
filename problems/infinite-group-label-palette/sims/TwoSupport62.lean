import Std

namespace TwoSupport62

inductive Col where
  | bg | red | green
  deriving DecidableEq, Repr
inductive Part where
  | a | b | c
  deriving DecidableEq, Repr

def one (a c : Col) : Int := if a = c then 1 else 0
def cnt (l : List Col) (c : Col) : Int := (l.count c : Nat)
def Good (x y : Col -> Int) : Prop :=
  ∀ p : Nat, 1 < p -> Not (∀ c, (p : Int) ∣ x c - y c)

theorem unit_good (x y : Col -> Int) (c : Col)
    (h : x c - y c = 1 ∨ x c - y c = -1) : Good x y := by
  intro p hp hd
  have h1 : (p : Int) ∣ (1 : Int) := by
    rcases h with h | h
    · simpa [h] using hd c
    · have hneg : (p : Int) ∣ (-1 : Int) := by simpa [h] using hd c
      exact Int.dvd_neg.mp hneg
  have hp1 : p ∣ 1 := Int.natCast_dvd_natCast.mp h1
  have := Nat.dvd_one.mp hp1
  omega

theorem good_symm (x y : Col -> Int) (h : Good x y) : Good y x := by
  intro p hp hd
  apply h p hp
  intro c
  have hneg := Int.dvd_neg.mpr (hd c)
  have he : -(y c - x c) = x c - y c := by omega
  simpa [he] using hneg

theorem odd_two_good (x y : Col -> Int)
    (hr : (x .red - y .red) % 2 = 1)
    (hg : x .green - y .green = -2) : Good x y := by
  intro p hp hd
  have h2 : (p : Int) ∣ (2 : Int) := by
    apply Int.dvd_neg.mp
    simpa [hg] using hd .green
  have hp2 : p ∣ 2 := Int.natCast_dvd_natCast.mp h2
  have hb : p ≤ 2 := Nat.le_of_dvd (by decide) hp2
  have he : p = 2 := by omega
  subst p
  have hz := Int.emod_eq_zero_of_dvd (hd .red)
  omega

theorem count_sum (l : List Col) :
    l.count .bg + l.count .red + l.count .green = l.length := by
  induction l with
  | nil => decide
  | cons a l ih =>
    cases a <;> simp <;> omega

theorem primitive_counts (l : List Col) (hg : l.count .green = 0)
    (hc : Nat.gcd (l.count .red) l.length = 1) : Good (cnt l) (fun _ => 0) := by
  intro p hp hd
  have db : p ∣ l.count .bg := Int.natCast_dvd_natCast.mp (by simpa [cnt] using hd .bg)
  have dr : p ∣ l.count .red := Int.natCast_dvd_natCast.mp (by simpa [cnt] using hd .red)
  have dg : p ∣ l.count .green := by rw [hg]; exact Nat.dvd_zero p
  have dd : p ∣ l.length := by
    rw [← count_sum l]
    exact Nat.dvd_add (Nat.dvd_add db dr) dg
  have h1 := Nat.dvd_gcd dr dd
  rw [hc] at h1
  have := Nat.dvd_one.mp h1
  omega

structure Core (V : Type) where
  edges : List (V × V)
  part : V -> Part
  paint : (V × V) -> Col
  len : V -> Nat

variable {V : Type} [DecidableEq V]

def Core.inc (D : Core V) (v : V) : List Col :=
  (D.edges.filter (fun e => decide (e.1 = v ∨ e.2 = v))).map D.paint

def Core.r (D : Core V) (v : V) : Nat := (D.inc v).count .red
def Core.g (D : Core V) (v : V) : Nat := (D.inc v).count .green
def Core.deg (D : Core V) (v : V) : Nat := (D.inc v).length

def joins (D : Core V) (e : V × V) (pa pb : Part) : Prop :=
  (D.part e.1 = pa ∧ D.part e.2 = pb) ∨ (D.part e.1 = pb ∧ D.part e.2 = pa)

structure Feasible (D : Core V) : Prop where
  pos : ∀ v, 0 < D.len v
  proper : ∀ e, e ∈ D.edges -> D.part e.1 ≠ D.part e.2
  redEnds : ∀ e, e ∈ D.edges -> D.paint e = .red -> joins D e .a .b
  greenEnds : ∀ e, e ∈ D.edges -> D.paint e = .green -> joins D e .b .c
  bcap : ∀ v, D.part v = .b -> D.g v ≤ 1
  cexact : ∀ v, D.part v = .c -> D.g v = 1
  aprim : ∀ v, D.part v = .a -> D.len v = 1 -> Nat.gcd (D.r v) (D.deg v) = 1
  bprim : ∀ v, D.part v = .b -> D.g v = 0 -> D.len v = 1 -> Nat.gcd (D.r v) (D.deg v) = 1

theorem incident_mem (D : Core V) (v : V) (k : Col) (h : k ∈ D.inc v) :
    ∃ e, e ∈ D.edges ∧ (e.1 = v ∨ e.2 = v) ∧ D.paint e = k := by
  obtain ⟨e, he, hc⟩ := List.mem_map.mp h
  have hf := List.mem_filter.mp he
  exact ⟨e, hf.1, of_decide_eq_true hf.2, hc⟩

theorem a_green_zero (D : Core V) (F : Feasible D) (v : V)
    (h : D.part v = .a) : D.g v = 0 := by
  unfold Core.g
  apply List.count_eq_zero.mpr
  intro hm
  obtain ⟨e, he, hv, hc⟩ := incident_mem D v .green hm
  have hj := F.greenEnds e he hc
  rcases hv with hv | hv <;> rcases hj with hj | hj
  all_goals simp_all

theorem c_red_zero (D : Core V) (F : Feasible D) (v : V)
    (h : D.part v = .c) : D.r v = 0 := by
  unfold Core.r
  apply List.count_eq_zero.mpr
  intro hm
  obtain ⟨e, he, hv, hc⟩ := incident_mem D v .red hm
  have hj := F.redEnds e he hc
  rcases hv with hv | hv <;> rcases hj with hj | hj
  all_goals simp_all

def first (D : Core V) (v : V) : Col :=
  match D.part v with
  | .a => if D.r v % 2 = 0 then .red else .bg
  | .b => if D.g v = 0 then .green else .bg
  | .c => .green

def second (D : Core V) (v : V) : Col :=
  if D.g v = 0 then .green else .bg

def rot : Col -> Col
  | .bg => .red
  | .red => .green
  | .green => .bg

theorem rot_ne (k : Col) : rot k ≠ k := by cases k <;> decide

def armColor (a b : Col) : Nat -> Col
  | 0 => a
  | 1 => b
  | n+2 => rot (armColor a b n)

theorem arm_two_ne (a b : Col) (i : Nat) : armColor a b (i+2) ≠ armColor a b i := by
  exact rot_ne _

def profile (D : Core V) (v : V) (i : Nat) (k : Col) : Int :=
  match i with
  | 0 => cnt (D.inc v) k + one (first D v) k
  | n+1 => one (armColor (first D v) (second D v) n) k +
      if n+1 < D.len v then one (armColor (first D v) (second D v) (n+1)) k else 0

theorem a_profile (D : Core V) (F : Feasible D) (v : V)
    (h : D.part v = .a) :
    profile D v 0 .green = 0 ∧ profile D v 0 .red % 2 = 1 := by
  have hg := a_green_zero D F v h
  have hg' : (D.inc v).count .green = 0 := hg
  unfold profile first
  by_cases hp : (D.inc v).count .red % 2 = 0
  <;> simp [h, cnt, hg', one, Core.r, hp] <;> omega

theorem b_profile (D : Core V) (F : Feasible D) (v : V)
    (h : D.part v = .b) : profile D v 0 .green = 1 := by
  have hg := F.bcap v h
  unfold profile first
  unfold Core.g at hg
  by_cases hp : (D.inc v).count .green = 0
  <;> simp [h, cnt, one, Core.g, hp] <;> omega

theorem c_profile (D : Core V) (F : Feasible D) (v : V)
    (h : D.part v = .c) : profile D v 0 .green = 2 ∧ profile D v 0 .red = 0 := by
  have hg := F.cexact v h
  have hr := c_red_zero D F v h
  unfold profile first
  unfold Core.g at hg
  unfold Core.r at hr
  simp [h, cnt, one, hg, hr]

theorem core_good (D : Core V) (F : Feasible D) (u v : V)
    (hp : D.part u ≠ D.part v) : Good (profile D u 0) (profile D v 0) := by
  generalize hu : D.part u = pu at hp
  generalize hv : D.part v = pv at hp
  cases pu <;> cases pv
  all_goals try contradiction
  · have a := (a_profile D F u hu).1
    have b := b_profile D F v hv
    apply unit_good _ _ .green; omega
  · have a := a_profile D F u hu
    have b := c_profile D F v hv
    apply odd_two_good <;> omega
  · have a := b_profile D F u hu
    have b := (a_profile D F v hv).1
    apply unit_good _ _ .green; omega
  · have a := b_profile D F u hu
    have b := (c_profile D F v hv).1
    apply unit_good _ _ .green; omega
  · have a := c_profile D F u hu
    have b := a_profile D F v hv
    apply good_symm
    apply odd_two_good <;> omega
  · have a := (c_profile D F u hu).1
    have b := b_profile D F v hv
    apply unit_good _ _ .green; omega

theorem direct_diff (D : Core V) (v : V) (h : D.len v = 1) (k : Col) :
    profile D v 0 k - profile D v 1 k = cnt (D.inc v) k := by
  simp [profile, armColor, h]

theorem direct_good (D : Core V) (F : Feasible D) (v : V)
    (h : D.len v = 1) : Good (profile D v 0) (profile D v 1) := by
  by_cases hg : D.g v = 0
  · have hc : Nat.gcd (D.r v) (D.deg v) = 1 := by
      cases hp : D.part v with
      | a => exact F.aprim v hp h
      | b => exact F.bprim v hp hg h
      | c => have := F.cexact v hp; omega
    have H := primitive_counts (D.inc v) hg hc
    intro p hp hd
    apply H p hp
    intro k
    simpa [direct_diff D v h k] using hd k
  · have h1 : D.g v = 1 := by
      cases hp : D.part v with
      | a => exact False.elim (hg (a_green_zero D F v hp))
      | b => have := F.bcap v hp; omega
      | c => exact F.cexact v hp
    apply unit_good _ _ .green
    left
    rw [direct_diff D v h]
    unfold Core.g at h1
    simp [cnt, h1]

theorem long_good (D : Core V) (F : Feasible D) (v : V)
    (h : 1 < D.len v) : Good (profile D v 0) (profile D v 1) := by
  have H : profile D v 0 .green - profile D v 1 .green =
      (D.g v : Int) - one (second D v) .green := by
    simp [profile, h, armColor, cnt, Core.g]
    omega
  apply unit_good _ _ .green
  rw [H]
  unfold second
  by_cases hg : D.g v = 0
  · right; simp [hg, one]
  · have h1 : D.g v = 1 := by
      cases hp : D.part v with
      | a => exact False.elim (hg (a_green_zero D F v hp))
      | b => have := F.bcap v hp; omega
      | c => exact F.cexact v hp
    left; simp [h1, one]

theorem inside_good (D : Core V) (v : V) (n : Nat)
    (h : n+1 < D.len v) : Good (profile D v (n+1)) (profile D v (n+2)) := by
  let a := first D v
  let b := second D v
  have hn := arm_two_ne a b n
  apply unit_good _ _ (armColor a b n)
  left
  have hn' : armColor a b (n+2) ≠ armColor a b n := hn
  simp [profile, h, one, a, b] at *
  split <;> simp_all <;> omega

-- The decorated graph is on (v, i), 0 ≤ i ≤ len(v). The edge relation
-- contains both orientations of every listed core edge and every private path edge.
def Arc (D : Core V) (x y : V × Nat) : Prop :=
  (∃ e, e ∈ D.edges ∧ x = (e.1,0) ∧ y = (e.2,0)) ∨
  (∃ v, ∃ i, i < D.len v ∧ x = (v,i) ∧ y = (v,i+1))
def Adj (D : Core V) (x y : V × Nat) : Prop := Arc D x y ∨ Arc D y x

theorem arc_good (D : Core V) (F : Feasible D) (x y : V × Nat)
    (h : Arc D x y) : Good (profile D x.1 x.2) (profile D y.1 y.2) := by
  rcases h with ⟨e, he, rfl, rfl⟩ | ⟨v,i, hi, rfl, rfl⟩
  · exact core_good D F e.1 e.2 (F.proper e he)
  · cases i with
    | zero =>
      by_cases hl : D.len v = 1
      · exact direct_good D F v hl
      · exact long_good D F v (by omega)
    | succ n => exact inside_good D v n hi

theorem decorated_good (D : Core V) (F : Feasible D) (x y : V × Nat)
    (h : Adj D x y) : Good (profile D x.1 x.2) (profile D y.1 y.2) := by
  rcases h with h | h
  · exact arc_good D F x y h
  · exact good_symm _ _ (arc_good D F y x h)

#print axioms count_sum
#print axioms primitive_counts
#print axioms a_green_zero
#print axioms c_red_zero
#print axioms core_good
#print axioms direct_good
#print axioms long_good
#print axioms inside_good
#print axioms decorated_good

-- A literal finite edge list for the decorated graph, including every arm edge.
structure PaintedEdge (V : Type) where
  u : V × Nat
  v : V × Nat
  k : Col

def colorsAt (L : List (PaintedEdge V)) (x : V × Nat) : List Col :=
  (L.filter (fun e => decide (e.u = x ∨ e.v = x))).map PaintedEdge.k

def lifted (D : Core V) : List (PaintedEdge V) :=
  D.edges.map fun e => { u := (e.1,0), v := (e.2,0), k := D.paint e }

def armEdges (D : Core V) (w : V) : List (PaintedEdge V) :=
  (List.range (D.len w)).map fun j =>
    { u := (w,j), v := (w,j+1), k := armColor (first D w) (second D w) j }

def expanded (D : Core V) (vs : List V) : List (PaintedEdge V) :=
  lifted D ++ vs.flatMap (armEdges D)

theorem colors_append (L M : List (PaintedEdge V)) (x : V × Nat) :
    colorsAt (L ++ M) x = colorsAt L x ++ colorsAt M x := by
  simp [colorsAt, List.filter_append, List.map_append]

theorem lift_hub (D : Core V) (v : V) : colorsAt (lifted D) (v,0) = D.inc v := by
  simp [colorsAt, lifted, Core.inc, List.filter_map, List.map_map, Function.comp_def]

theorem lift_inside (D : Core V) (v : V) (i : Nat) :
    colorsAt (lifted D) (v,i+1) = [] := by
  simp [colorsAt, lifted, List.filter_map, Function.comp_def]

theorem range_inc (m i : Nat) :
    (List.range m).filter (fun j => decide (j = i ∨ j+1 = i)) =
      match i with
      | 0 => if 0 < m then [0] else []
      | n+1 => (if n < m then [n] else []) ++ (if n+1 < m then [n+1] else []) := by
  induction m with
  | zero => cases i <;> simp
  | succ m ih =>
    rw [List.range_succ, List.filter_append, ih]
    cases i with
    | zero =>
      cases m <;> simp
    | succ n =>
      by_cases hlt : m < n
      · have h1 : Not (n < m) := by omega
        have h2 : Not (n+1 < m) := by omega
        have h3 : Not (n < m+1) := by omega
        have h4 : Not (n+1 < m+1) := by omega
        have h5 : m ≠ n+1 := by omega
        have h6 : m ≠ n := by omega
        simp [h1,h2,h3,h4,h5,h6]
      · by_cases he : m = n
        · subst m
          simp
        · by_cases he2 : m = n+1
          · subst m
            have h : n < n+1+1 := by omega
            simp [h]
          · have h1 : n < m := by omega
            have h2 : n+1 < m := by omega
            have h3 : n < m+1 := by omega
            have h4 : n+1 < m+1 := by omega
            simp [h1,h2,h3,h4,he2,he]

theorem other_arm (D : Core V) (w v : V) (i : Nat) (h : w ≠ v) :
    colorsAt (armEdges D w) (v,i) = [] := by
  simp [colorsAt, armEdges, List.filter_map, Function.comp_def, h]

theorem own_arm (D : Core V) (v : V) (i : Nat) :
    colorsAt (armEdges D v) (v,i) =
      ((List.range (D.len v)).filter (fun j => decide (j = i ∨ j+1 = i))).map
        (armColor (first D v) (second D v)) := by
  simp [colorsAt, armEdges, List.filter_map, List.map_map, Function.comp_def]

theorem arms_absent (D : Core V) (vs : List V) (v : V) (i : Nat)
    (h : Not (v ∈ vs)) : colorsAt (vs.flatMap (armEdges D)) (v,i) = [] := by
  induction vs with
  | nil => rfl
  | cons w ws ih =>
    have hw : w ≠ v := by intro he; subst w; exact h (by simp)
    have hs : Not (v ∈ ws) := by intro hm; exact h (by simp [hm])
    rw [List.flatMap_cons, colors_append, other_arm D w v i hw, ih hs]
    rfl

theorem arms_present (D : Core V) (vs : List V) (v : V) (i : Nat)
    (hn : vs.Nodup) (hm : v ∈ vs) :
    colorsAt (vs.flatMap (armEdges D)) (v,i) = colorsAt (armEdges D v) (v,i) := by
  induction vs with
  | nil => simp at hm
  | cons w ws ih =>
    have hd := List.nodup_cons.mp hn
    rw [List.flatMap_cons, colors_append]
    by_cases hw : w = v
    · subst w
      rw [arms_absent D ws v i hd.1]
      simp
    · have hmem : v ∈ ws := by simpa [Ne.symm hw] using hm
      rw [other_arm D w v i hw, ih hd.2 hmem]
      rfl

theorem cnt_append (l m : List Col) (k : Col) :
    cnt (l ++ m) k = cnt l k + cnt m k := by
  simp [cnt, List.count_append]

theorem cnt_single (a k : Col) : cnt [a] k = one a k := by
  cases a <;> cases k <;> decide

theorem literal_profile (D : Core V) (F : Feasible D) (vs : List V)
    (hn : vs.Nodup) (v : V) (hm : v ∈ vs) (i : Nat) (hi : i ≤ D.len v) (k : Col) :
    cnt (colorsAt (expanded D vs) (v,i)) k = profile D v i k := by
  rw [expanded, colors_append, arms_present D vs v i hn hm, own_arm, range_inc]
  cases i with
  | zero =>
    rw [lift_hub]
    simp [F.pos v, profile, armColor, cnt_append, cnt_single]
  | succ n =>
    rw [lift_inside]
    have hh : n < D.len v := by omega
    simp [hh, profile]
    by_cases h : n+1 < D.len v
    · simp [h]
      rw [show [armColor (first D v) (second D v) n, armColor (first D v) (second D v) (n+1)] = [armColor (first D v) (second D v) n] ++ [armColor (first D v) (second D v) (n+1)] from rfl, cnt_append, cnt_single, cnt_single]
    · simp [h, cnt_single]

theorem literal_robust (D : Core V) (F : Feasible D) (vs : List V)
    (hn : vs.Nodup) (x y : V × Nat)
    (hx : x.1 ∈ vs) (hy : y.1 ∈ vs)
    (hxi : x.2 ≤ D.len x.1) (hyi : y.2 ≤ D.len y.1) (ha : Adj D x y) :
    Good (cnt (colorsAt (expanded D vs) x)) (cnt (colorsAt (expanded D vs) y)) := by
  intro p hp hd
  apply decorated_good D F x y ha p hp
  intro k
  have h1 := literal_profile D F vs hn x.1 hx x.2 hxi k
  have h2 := literal_profile D F vs hn y.1 hy y.2 hyi k
  simpa [h1,h2] using hd k

#print axioms range_inc
#print axioms literal_profile
#print axioms literal_robust

-- Every edge actually in the expanded list has its endpoints in the
-- vertex domain and satisfies the same primitive-difference property.
theorem all_literal_edges (D : Core V) (F : Feasible D) (vs : List V)
    (hn : vs.Nodup) (hcover : ∀ e, e ∈ D.edges -> e.1 ∈ vs ∧ e.2 ∈ vs)
    (e : PaintedEdge V) (he : e ∈ expanded D vs) :
    Good (cnt (colorsAt (expanded D vs) e.u)) (cnt (colorsAt (expanded D vs) e.v)) := by
  have hm := List.mem_append.mp he
  rcases hm with hm | hm
  · obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hm
    have hc := hcover f hf
    apply literal_robust D F vs hn _ _ hc.1 hc.2 (by simp) (by simp)
    left; left
    exact ⟨f,hf,rfl,rfl⟩
  · obtain ⟨v,hv,hm⟩ := List.mem_flatMap.mp hm
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hm
    have hlt := List.mem_range.mp hj
    apply literal_robust D F vs hn _ _ hv hv (by simp; omega) (by simp; omega)
    left; right
    exact ⟨v,j,hlt,rfl,rfl⟩

#print axioms all_literal_edges

end TwoSupport62
