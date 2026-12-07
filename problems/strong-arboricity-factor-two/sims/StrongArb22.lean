import Std
set_option maxRecDepth 10000

/-! A finite explicit counterexample to strong arboricity <= twice arboricity.
An independent, smaller-core variant of Agent61's construction.
The ordinary forest decomposition is explicit, rather than relying on Nash-Williams.
-/
namespace StrongArb22

abbrev Hub := Fin 271
structure HubPair where
  lo : Hub
  hi : Hub
  lt : lo < hi

inductive Vertex where
  | a : Fin 4 → Vertex
  | b : Hub → Vertex
  | x : HubPair → Fin 5 → Vertex

open Vertex

/-- The three rooted Hamilton paths on {0,1,2,3,4,5} and the extra star.
Index 0 is the hub; local j+1 is gadget vertex j. -/
def localParent (i : Fin 4) (j : Fin 5) : Fin 6 :=
  match i.val, j.val with
  | 0, 0 => 0 | 0, 1 => 1 | 0, 2 => 2 | 0, 3 => 3 | 0, _ => 4
  | 1, 0 => 3 | 1, 1 => 5 | 1, 2 => 0 | 1, 3 => 2 | 1, _ => 0
  | 2, 0 => 4 | 2, 1 => 0 | 2, 2 => 5 | 2, 3 => 0 | 2, _ => 1
  | _, _ => 0

def distance (i : Fin 4) (j : Fin 5) : Nat :=
  match i.val, j.val with
  | 0, 0 => 1 | 0, 1 => 2 | 0, 2 => 3 | 0, 3 => 4 | 0, _ => 5
  | 1, 0 => 2 | 1, 1 => 2 | 1, 2 => 1 | 1, 3 => 3 | 1, _ => 1
  | 2, 0 => 2 | 2, 1 => 1 | 2, 2 => 4 | 2, 3 => 1 | 2, _ => 3
  | _, _ => 1

theorem distance_pos : ∀ i j, 0 < distance i j := by decide

theorem local_decreases : ∀ i j k, localParent i j = Fin.succ k →
    distance i k < distance i j := by decide

theorem local_complete : ∀ j k : Fin 5, j ≠ k →
    ∃ i : Fin 4, i ≠ 3 ∧ (localParent i j = Fin.succ k ∨ localParent i k = Fin.succ j) := by decide

theorem local_root : ∀ j : Fin 5, ∃ i : Fin 4, i ≠ 3 ∧ localParent i j = 0 := by decide

def localVertex (p : HubPair) (r : Fin 6) : Vertex :=
  Fin.cases (b p.lo) (x p) r

def parent (i : Fin 4) : Vertex → Option Vertex
  | a j => if i < j then some (a i) else none
  | b _ => some (a i)
  | x p j => if i = 3 then some (b p.hi) else some (localVertex p (localParent i j))

def rank (i : Fin 4) : Vertex → Nat
  | a j => if i = j then 0 else 1
  | b _ => 1
  | x _ j => distance i j + 1

theorem parent_decreases (i : Fin 4) (u v : Vertex) (h : parent i u = some v) :
    rank i v < rank i u := by
  cases u with
  | a j =>
    simp only [parent] at h
    split at h
    · rename_i hlt
      injection h with e
      subst v
      have hn : i ≠ j := by intro he; subst j; exact (Fin.lt_irrefl i) hlt
      simp [rank, hn]
    · contradiction
  | b j =>
    simp [parent] at h
    subst v
    simp [rank]
  | x p j =>
    simp only [parent] at h
    split at h
    · injection h with e
      subst v
      simp [rank, distance_pos]
    · injection h with e
      subst v
      rcases Fin.eq_zero_or_eq_succ (localParent i j) with he | ⟨k, he⟩
      · rw [he]
        simp [localVertex, rank, distance_pos]
      · rw [he]
        simp only [localVertex, Fin.cases_succ, rank]
        exact Nat.add_lt_add_right (local_decreases i j k he) 1

/-- Symmetric undirected graph associated to the four parent maps. -/
def ColorEdge (i : Fin 4) (u v : Vertex) : Prop :=
  parent i u = some v ∨ parent i v = some u

def Adj (u v : Vertex) : Prop := ∃ i : Fin 4, ColorEdge i u v

theorem adj_symm {u v : Vertex} : Adj u v → Adj v u := by
  rintro ⟨i, h⟩
  exact ⟨i, h.symm⟩

theorem adj_irrefl (u : Vertex) : ¬ Adj u u := by
  rintro ⟨i, h⟩
  exact (Nat.lt_irrefl _) (parent_decreases i u u (h.elim id id))

theorem base_adj (i : Fin 4) (j : Hub) : Adj (a i) (b j) :=
  ⟨i, Or.inr rfl⟩

theorem anchor_adj (i j : Fin 4) (h : i ≠ j) : Adj (a i) (a j) := by
  by_cases hij : i < j
  · exact ⟨i, Or.inr (by simp [parent, hij])⟩
  · have hji : j < i := by
      have hv : i.val ≠ j.val := fun hv => h (Fin.ext hv)
      simp only [Fin.lt_def] at *
      omega
    exact ⟨j, Or.inl (by simp [parent, hji])⟩

theorem clique_adj (p : HubPair) (j k : Fin 5) (h : j ≠ k) : Adj (x p j) (x p k) := by
  obtain ⟨i, hi, h'⟩ := local_complete j k h
  refine ⟨i, ?_⟩
  rcases h' with hj | hk
  · left
    simp [parent, hi, hj, localVertex]
  · right
    simp [parent, hi, hk, localVertex]

theorem lo_adj (p : HubPair) (j : Fin 5) : Adj (b p.lo) (x p j) := by
  obtain ⟨i, hi, hj⟩ := local_root j
  exact ⟨i, Or.inr (by simp [parent, hi, hj, localVertex])⟩

theorem hi_adj (p : HubPair) (j : Fin 5) : Adj (b p.hi) (x p j) :=
  ⟨3, Or.inr (by simp [parent])⟩

/-- Finite graph, with explicit exhaustive vertex list. -/
def pairList : List HubPair :=
  (List.finRange 271).flatMap fun lo =>
    (List.finRange 271).filterMap fun hi => if h : lo < hi then some ⟨lo, hi, h⟩ else none

theorem pairList_complete (p : HubPair) : p ∈ pairList := by
  rcases p with ⟨lo, hi, h⟩
  apply List.mem_flatMap.mpr
  refine ⟨lo, List.mem_finRange _, ?_⟩
  apply List.mem_filterMap.mpr
  exact ⟨hi, List.mem_finRange _, by simp [h]⟩

def vertices : List Vertex :=
  (List.finRange 4).map a ++ (List.finRange 271).map b ++
    pairList.flatMap (fun p => (List.finRange 5).map (x p))

theorem vertices_complete (u : Vertex) : u ∈ vertices := by
  cases u with
  | a i => simp [vertices, List.mem_map, List.mem_finRange]
  | b j => simp [vertices, List.mem_map, List.mem_finRange]
  | x p j =>
    apply List.mem_append.mpr
    right
    apply List.mem_flatMap.mpr
    exact ⟨p, pairList_complete p, List.mem_map.mpr ⟨j, List.mem_finRange _, rfl⟩⟩

/-- Every nonempty vertex list has a vertex with at most one neighbor in the list.
For finite simple graphs this is the usual acyclicity (forest) criterion. -/
def Forest (R : Vertex → Vertex → Prop) : Prop :=
  ∀ l : List Vertex, l ≠ [] → ∃ v, v ∈ l ∧
    ∀ u w, u ∈ l → w ∈ l → R v u → R v w → u = w

theorem color_forest (i : Fin 4) : Forest (ColorEdge i) := by
  intro l hn
  let rs := l.map (rank i)
  have hrn : rs ≠ [] := by simpa [rs] using hn
  have hm : rs.max hrn ∈ rs := List.max_mem hrn
  obtain ⟨v,hv,hvr⟩ := List.mem_map.mp hm
  have hmax : ∀ w ∈ l, rank i w ≤ rank i v := by
    intro w hw
    have hw' : rank i w ∈ rs := List.mem_map.mpr ⟨w, hw, rfl⟩
    rw [hvr]
    exact List.le_max_of_mem hw'
  refine ⟨v,hv,?_⟩
  intro u w hu hw hcu hcw
  have hpu : parent i v = some u := by
    rcases hcu with hp | hp
    · exact hp
    · have h := parent_decreases i u v hp
      have h' := hmax u hu
      omega
  have hpw : parent i v = some w := by
    rcases hcw with hp | hp
    · exact hp
    · have h := parent_decreases i w v hp
      have h' := hmax w hw
      omega
  exact Option.some.inj (hpu.symm.trans hpw)

/-- A path is monochromatic when every consecutive directed pair is an edge of that color. -/
def MonoPath (c : Vertex → Vertex → Fin q) (k : Fin q) : List Vertex → Prop
  | [] => True
  | [_] => True
  | u :: v :: rest => Adj u v ∧ c u v = k ∧ MonoPath c k (v :: rest)

/-- Exact broken-cycle prohibition: a simple path of length at least 2 whose
endpoints are adjacent is never monochromatic. -/
def Strong (c : Vertex → Vertex → Fin q) : Prop :=
  (∀ u v, Adj u v → c u v = c v u) ∧
  ∀ (u v : Vertex) (middle : List Vertex), middle ≠ [] →
    (u :: middle ++ [v]).Nodup → Adj u v → ∀ k, ¬ MonoPath c k (u :: middle ++ [v])

theorem no_mono_triangle {c : Vertex → Vertex → Fin q} (hs : Strong c)
    {u v w : Vertex} (huv : Adj u v) (hvw : Adj v w) (huw : Adj u w)
    (he : c u v = c v w) : False := by
  have uv : u ≠ v := by intro h; subst v; exact adj_irrefl _ huv
  have vw : v ≠ w := by intro h; subst w; exact adj_irrefl _ hvw
  have uw : u ≠ w := by intro h; subst w; exact adj_irrefl _ huw
  have hn : ([u,v,w] : List Vertex).Nodup := by simp [List.nodup_cons, uv, vw, uw]
  exact hs.2 u w [v] (by simp) hn huw (c v w) (by simp [MonoPath, huv, hvw, he])

theorem no_mono_quad {c : Vertex → Vertex → Fin q} (hs : Strong c)
    {u v w z : Vertex} (huv : Adj u v) (hvw : Adj v w) (hwz : Adj w z) (huz : Adj u z)
    (huw : u ≠ w) (hvz : v ≠ z) (he : c u v = c v w) (he' : c v w = c w z) : False := by
  have uv : u ≠ v := by intro h; subst v; exact adj_irrefl _ huv
  have vw : v ≠ w := by intro h; subst w; exact adj_irrefl _ hvw
  have wz : w ≠ z := by intro h; subst z; exact adj_irrefl _ hwz
  have uz : u ≠ z := by intro h; subst z; exact adj_irrefl _ huz
  have hn : ([u,v,w,z] : List Vertex).Nodup := by simp [List.nodup_cons, uv, vw, wz, uz, huw, hvz]
  exact hs.2 u z [v,w] (by simp) hn huz (c w z)
    (by simp [MonoPath, huv, hvw, hwz, he, he'])

/-- Pigeonhole for any finite pool of possible images. -/
theorem pigeonhole_pool {α : Type} {n : Nat} (f : Fin n → α) (pool : List α)
    (hall : ∀ j, f j ∈ pool) (hsmall : pool.length < n) : ¬ Function.Injective f := by
  intro hi
  have hn : ((List.finRange n).map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact (List.nodup_finRange n).imp (fun hne he => hne (hi he))
  have hsub : ((List.finRange n).map f).Subset pool := by
    intro y hy
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
    exact hall j
  have hlen := hn.length_le_of_subset hsub
  simp at hlen
  omega

/-- The admissible colors at an anchor exclude its three incident core colors. -/
def allowed (u v w : Fin 8) : List (Fin 8) :=
  (List.finRange 8).filter (fun k => k != u && k != v && k != w)

theorem allowed_length : ∀ u v w : Fin 8, u ≠ v → u ≠ w → v ≠ w →
    (allowed u v w).length = 5 := by decide

theorem mem_allowed {u v w k : Fin 8} (h1 : k ≠ u) (h2 : k ≠ v) (h3 : k ≠ w) :
    k ∈ allowed u v w := by
  simp [allowed, List.mem_filter, List.mem_finRange, h1, h2, h3]

abbrev Tuple := Fin 8 × Fin 8 × Fin 8 × Fin 8

def tuple (c : Vertex → Vertex → Fin 8) (j : Hub) : Tuple :=
  (c (a 0) (b j), c (a 1) (b j), c (a 2) (b j), c (a 3) (b j))

def tuplePool (l0 l1 l2 l3 : List (Fin 8)) : List Tuple :=
  l0.flatMap fun x0 => l1.flatMap fun x1 => l2.flatMap fun x2 => l3.map fun x3 => (x0,x1,x2,x3)

theorem length_flatMap_const {α β : Type} (l : List α) (f : α → List β) (n : Nat)
    (h : ∀ a ∈ l, (f a).length = n) : (l.flatMap f).length = l.length * n := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx])), Nat.add_mul]
    omega

theorem tuplePool_length (l0 l1 l2 l3 : List (Fin 8)) :
    (tuplePool l0 l1 l2 l3).length = l0.length * (l1.length * (l2.length * l3.length)) := by
  unfold tuplePool
  apply length_flatMap_const
  intro x0 hx0
  apply length_flatMap_const
  intro x1 hx1
  apply length_flatMap_const
  intro x2 hx2
  simp

theorem tuplePool_mem {l0 l1 l2 l3 : List (Fin 8)} {x0 x1 x2 x3 : Fin 8}
    (h0 : x0 ∈ l0) (h1 : x1 ∈ l1) (h2 : x2 ∈ l2) (h3 : x3 ∈ l3) :
    (x0,x1,x2,x3) ∈ tuplePool l0 l1 l2 l3 :=
  List.mem_flatMap.mpr ⟨x0,h0,List.mem_flatMap.mpr ⟨x1,h1,List.mem_flatMap.mpr
    ⟨x2,h2,List.mem_map.mpr ⟨x3,h3,rfl⟩⟩⟩⟩

/-- Edges meeting at one vertex of a triangle have distinct colors. -/
theorem distinct_at_triangle {c : Vertex → Vertex → Fin q} (hs : Strong c)
    {u v w : Vertex} (huv : Adj u v) (huw : Adj u w) (hvw : Adj v w) :
    c u v ≠ c u w := by
  intro he
  exact no_mono_triangle hs (adj_symm huv) huw hvw ((hs.1 u v huv).symm.trans he)

theorem core_distinct {c : Vertex → Vertex → Fin 8} (hs : Strong c)
    (i j k : Fin 4) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    c (a i) (a j) ≠ c (a i) (a k) :=
  distinct_at_triangle hs (anchor_adj i j hij) (anchor_adj i k hik) (anchor_adj j k hjk)

theorem base_avoid_core {c : Vertex → Vertex → Fin 8} (hs : Strong c)
    (i j : Fin 4) (hij : i ≠ j) (v : Hub) : c (a i) (b v) ≠ c (a i) (a j) :=
  distinct_at_triangle hs (base_adj i v) (anchor_adj i j hij) (adj_symm (base_adj j v))

theorem base_colors_distinct {c : Vertex → Vertex → Fin 8} (hs : Strong c) (v : Hub) :
    Function.Injective (fun i : Fin 4 => c (a i) (b v)) := by
  intro i j he
  apply Classical.byContradiction
  intro hn
  exact distinct_at_triangle hs (adj_symm (base_adj i v)) (adj_symm (base_adj j v))
    (anchor_adj i j hn) ((hs.1 _ _ (base_adj i v)).symm.trans (he.trans (hs.1 _ _ (base_adj j v))))

/-- Color relabeling by an injective map preserves the literal broken-path condition. -/
theorem monoPath_pullback {c : Vertex → Vertex → Fin q} (r : Fin q → Fin q)
    (hr : Function.Injective r) (k : Fin q) (l : List Vertex)
    (h : MonoPath (fun u v => r (c u v)) (r k) l) : MonoPath c k l := by
  induction l with
  | nil => trivial
  | cons u l ih =>
    cases l with
    | nil => trivial
    | cons v rest =>
      exact ⟨h.1, hr h.2.1, ih h.2.2⟩

theorem strong_relabel {c : Vertex → Vertex → Fin q} (hs : Strong c)
    (r : Fin q → Fin q) (hr : Function.Injective r) : Strong (fun u v => r (c u v)) := by
  refine ⟨fun u v h => congrArg r (hs.1 u v h), ?_⟩
  intro u v middle hmid hn hadj k hmono
  cases middle with
  | nil => contradiction
  | cons a rest =>
    have he : r (c u a) = k := hmono.2.1
    rw [← he] at hmono
    exact hs.2 u v (a::rest) hmid hn hadj (c u a)
      (monoPath_pullback r hr (c u a) _ hmono)

def swap (a b x : Fin 8) : Fin 8 := if x = a then b else if x = b then a else x

theorem swap_left (a b : Fin 8) : swap a b a = b := by simp [swap]

theorem swap_fixed {a b x : Fin 8} (h1 : x ≠ a) (h2 : x ≠ b) : swap a b x = x := by
  simp [swap, h1, h2]

theorem swap_invol : ∀ a b x : Fin 8, swap a b (swap a b x) = x := by decide

theorem swap_inj (a b : Fin 8) : Function.Injective (swap a b) := by
  intro x y he
  have hh := congrArg (swap a b) he
  simpa only [swap_invol] using hh

/-- Normalize the three pairwise distinct colors at the first core vertex. -/
theorem normalize_three (a b c : Fin 8) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ r : Fin 8 → Fin 8, Function.Injective r ∧ r a = 0 ∧ r b = 1 ∧ r c = 2 := by
  let r0 := swap a 0
  let r1 := swap (r0 b) 1
  let r2 := swap (r1 (r0 c)) 2
  have ha0 : r0 a = 0 := swap_left _ _
  have hb0 : r0 b ≠ 0 := by
    intro h
    exact hab (swap_inj a 0 (ha0.trans h.symm))
  have ha1 : r1 (r0 a) = 0 := by
    rw [ha0]
    exact swap_fixed (Ne.symm hb0) (by decide)
  have hb1 : r1 (r0 b) = 1 := swap_left _ _
  have hc0 : r1 (r0 c) ≠ 0 := by
    intro h
    exact hac (swap_inj a 0 (swap_inj (r0 b) 1 (ha1.trans h.symm)))
  have hc1 : r1 (r0 c) ≠ 1 := by
    intro h
    exact hbc (swap_inj a 0 (swap_inj (r0 b) 1 (hb1.trans h.symm)))
  refine ⟨fun x => r2 (r1 (r0 x)), ?_, ?_, ?_, swap_left _ _⟩
  · intro x y h
    exact swap_inj a 0 (swap_inj (r0 b) 1 (swap_inj (r1 (r0 c)) 2 h))
  · change r2 (r1 (r0 a)) = 0
    rw [ha1]
    exact swap_fixed (Ne.symm hc0) (by decide)
  · change r2 (r1 (r0 b)) = 1
    rw [hb1]
    exact swap_fixed (Ne.symm hc1) (by decide)

/-- The six core-edge colors, in order 01,02,03,12,13,23. -/
def properCore (a b c d e f : Fin 8) : Bool :=
  a != b && a != c && b != c &&
  a != d && a != e && d != e &&
  b != d && b != f && d != f &&
  c != e && c != f && e != f

def tupleDistinct (t : Tuple) : Bool :=
  t.1 != t.2.1 && t.1 != t.2.2.1 && t.1 != t.2.2.2 &&
  t.2.1 != t.2.2.1 && t.2.1 != t.2.2.2 && t.2.2.1 != t.2.2.2

def corePool (a b c d e f : Fin 8) : List Tuple :=
  (tuplePool (allowed a b c) (allowed a d e) (allowed b d f) (allowed c e f)).filter tupleDistinct

/-- Normalize the remaining edges. Only opposite edges may share a color.
Fresh colors are sent to 3, 4 and 5, respectively. -/
def restRename (d e f : Fin 8) : Fin 8 → Fin 8 :=
  let r0 := if d = 2 then id else swap d 3
  let r1 := if r0 e = 1 then id else swap (r0 e) 4
  let r2 := if r1 (r0 f) = 0 then id else swap (r1 (r0 f)) 5
  fun x => r2 (r1 (r0 x))

theorem restRename_inj (d e f : Fin 8) : Function.Injective (restRename d e f) := by
  have h (a b : Fin 8) (P : Prop) [Decidable P] :
      Function.Injective (if P then id else swap a b) := by
    split
    · exact fun _ _ h => h
    · exact swap_inj _ _
  unfold restRename
  exact fun _ _ he => h _ _ _ (h _ _ _ (h _ _ _ he))

set_option maxHeartbeats 0 in
theorem restRename_properties : ∀ d e f : Fin 8,
    properCore 0 1 2 d e f = true →
      restRename d e f 0 = 0 ∧ restRename d e f 1 = 1 ∧ restRename d e f 2 = 2 ∧
      (restRename d e f d = 2 ∨ restRename d e f d = 3) ∧
      (restRename d e f e = 1 ∨ restRename d e f e = 4) ∧
      (restRename d e f f = 0 ∨ restRename d e f f = 5) := by decide

set_option maxHeartbeats 0 in
/-- Eight canonical patterns, exact kernel reduction. -/
theorem canonical_pool_bound (d e f : Fin 8) (hd : d = 2 ∨ d = 3)
    (he : e = 1 ∨ e = 4) (hf : f = 0 ∨ f = 5) :
    (corePool 0 1 2 d e f).length ≤ 270 := by
  rcases hd with rfl | rfl <;> rcases he with rfl | rfl <;> rcases hf with rfl | rfl <;> decide

theorem normalized_pool_attained : (corePool 0 1 2 3 4 5).length = 270 := by decide

theorem core_proper {c : Vertex → Vertex → Fin 8} (hs : Strong c)
    (ha : c (a 0) (a 1) = 0) (hb : c (a 0) (a 2) = 1) (hc : c (a 0) (a 3) = 2) :
    properCore 0 1 2 (c (a 1) (a 2)) (c (a 1) (a 3)) (c (a 2) (a 3)) = true := by
  let d := c (a 1) (a 2)
  let e := c (a 1) (a 3)
  let f := c (a 2) (a 3)
  have sym01 := hs.1 (a 0) (a 1) (anchor_adj 0 1 (by decide))
  have sym02 := hs.1 (a 0) (a 2) (anchor_adj 0 2 (by decide))
  have sym03 := hs.1 (a 0) (a 3) (anchor_adj 0 3 (by decide))
  have sym12 := hs.1 (a 1) (a 2) (anchor_adj 1 2 (by decide))
  have sym13 := hs.1 (a 1) (a 3) (anchor_adj 1 3 (by decide))
  have sym23 := hs.1 (a 2) (a 3) (anchor_adj 2 3 (by decide))
  have H (i j k : Fin 4) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :=
    core_distinct hs i j k hij hik hjk
  have hp : properCore 0 1 2 d e f = true := by
    have h01d : (0 : Fin 8) ≠ d := by
      simpa [d, ← sym01, ha] using H 1 0 2 (by decide) (by decide) (by decide)
    have h01e : (0 : Fin 8) ≠ e := by
      simpa [e, ← sym01, ha] using H 1 0 3 (by decide) (by decide) (by decide)
    have hde : d ≠ e := H 1 2 3 (by decide) (by decide) (by decide)
    have h02d : (1 : Fin 8) ≠ d := by
      simpa [d, ← sym02, ← sym12, hb] using H 2 0 1 (by decide) (by decide) (by decide)
    have h02f : (1 : Fin 8) ≠ f := by
      simpa [f, ← sym02, hb] using H 2 0 3 (by decide) (by decide) (by decide)
    have hdf : d ≠ f := by
      simpa [d, f, ← sym12] using H 2 1 3 (by decide) (by decide) (by decide)
    have h03e : (2 : Fin 8) ≠ e := by
      simpa [e, ← sym03, ← sym13, hc] using H 3 0 1 (by decide) (by decide) (by decide)
    have h03f : (2 : Fin 8) ≠ f := by
      simpa [f, ← sym03, ← sym23, hc] using H 3 0 2 (by decide) (by decide) (by decide)
    have hef : e ≠ f := by
      simpa [e, f, ← sym13, ← sym23] using H 3 1 2 (by decide) (by decide) (by decide)
    simp [properCore, h01d, h01e, hde, h02d, h02f, hdf, h03e, h03f, hef]
  exact hp

theorem repeated_tuple_normalized {c : Vertex → Vertex → Fin 8} (hs : Strong c)
    (ha : c (a 0) (a 1) = 0) (hb : c (a 0) (a 2) = 1) (hc : c (a 0) (a 3) = 2)
    (hd : c (a 1) (a 2) = 2 ∨ c (a 1) (a 2) = 3)
    (he : c (a 1) (a 3) = 1 ∨ c (a 1) (a 3) = 4)
    (hf : c (a 2) (a 3) = 0 ∨ c (a 2) (a 3) = 5) :
    ∃ p : HubPair, tuple c p.lo = tuple c p.hi := by
  let d := c (a 1) (a 2)
  let e := c (a 1) (a 3)
  let f := c (a 2) (a 3)
  have sym01 := hs.1 (a 0) (a 1) (anchor_adj 0 1 (by decide))
  have sym02 := hs.1 (a 0) (a 2) (anchor_adj 0 2 (by decide))
  have sym03 := hs.1 (a 0) (a 3) (anchor_adj 0 3 (by decide))
  have sym12 := hs.1 (a 1) (a 2) (anchor_adj 1 2 (by decide))
  have sym13 := hs.1 (a 1) (a 3) (anchor_adj 1 3 (by decide))
  have sym23 := hs.1 (a 2) (a 3) (anchor_adj 2 3 (by decide))
  have hlen : (corePool 0 1 2 d e f).length < 271 := by
    have h := canonical_pool_bound d e f hd he hf
    omega
  have hmem : ∀ v, tuple c v ∈ corePool 0 1 2 d e f := by
    intro v
    apply List.mem_filter.mpr
    constructor
    · apply tuplePool_mem
      · exact mem_allowed (ha ▸ base_avoid_core hs 0 1 (by decide) v)
          (hb ▸ base_avoid_core hs 0 2 (by decide) v) (hc ▸ base_avoid_core hs 0 3 (by decide) v)
      · exact mem_allowed ((sym01.symm.trans ha) ▸ base_avoid_core hs 1 0 (by decide) v)
          (base_avoid_core hs 1 2 (by decide) v) (base_avoid_core hs 1 3 (by decide) v)
      · exact mem_allowed ((sym02.symm.trans hb) ▸ base_avoid_core hs 2 0 (by decide) v)
          (by simpa [d, ← sym12] using base_avoid_core hs 2 1 (by decide) v) (base_avoid_core hs 2 3 (by decide) v)
      · exact mem_allowed ((sym03.symm.trans hc) ▸ base_avoid_core hs 3 0 (by decide) v)
          (by simpa [e, ← sym13] using base_avoid_core hs 3 1 (by decide) v) (by simpa [f, ← sym23] using base_avoid_core hs 3 2 (by decide) v)
    · have inj := base_colors_distinct hs v
      have H' (i j : Fin 4) (hne : i ≠ j) : c (a i) (b v) ≠ c (a j) (b v) :=
        fun he => hne (inj he)
      simp [tupleDistinct, tuple, H' 0 1 (by decide), H' 0 2 (by decide), H' 0 3 (by decide),
        H' 1 2 (by decide), H' 1 3 (by decide), H' 2 3 (by decide)]
  have hn := pigeonhole_pool (tuple c) (corePool 0 1 2 d e f) hmem hlen
  classical
  apply Classical.byContradiction
  intro hnone
  apply hn
  intro u v he
  apply Classical.byContradiction
  intro huv
  by_cases hlt : u < v
  · exact hnone ⟨⟨u,v,hlt⟩,he⟩
  · have hgt : v < u := by
      have hv : u.val ≠ v.val := fun h => huv (Fin.ext h)
      simp only [Fin.lt_def] at *
      omega
    exact hnone ⟨⟨v,u,hgt⟩,he.symm⟩

theorem repeated_tuple {c : Vertex → Vertex → Fin 8} (hs : Strong c) :
    ∃ p : HubPair, tuple c p.lo = tuple c p.hi := by
  obtain ⟨r, hr, h0, h1, h2⟩ := normalize_three (c (a 0) (a 1)) (c (a 0) (a 2)) (c (a 0) (a 3))
    (core_distinct hs 0 1 2 (by decide) (by decide) (by decide))
    (core_distinct hs 0 1 3 (by decide) (by decide) (by decide))
    (core_distinct hs 0 2 3 (by decide) (by decide) (by decide))
  let c1 := fun u v => r (c u v)
  have hs1 : Strong c1 := strong_relabel hs r hr
  let d := c1 (a 1) (a 2)
  let e := c1 (a 1) (a 3)
  let f := c1 (a 2) (a 3)
  have hproper : properCore 0 1 2 d e f = true := core_proper hs1 h0 h1 h2
  let s := restRename d e f
  have hs_inj : Function.Injective s := restRename_inj d e f
  obtain ⟨hs0,hs1',hs2,hd,he,hf⟩ := restRename_properties d e f hproper
  let c2 := fun u v => s (c1 u v)
  have hc2 : Strong c2 := strong_relabel hs1 s hs_inj
  have hc20 : c2 (a 0) (a 1) = 0 := by
    change s (r (c (a 0) (a 1))) = 0
    rw [h0]; exact hs0
  have hc21 : c2 (a 0) (a 2) = 1 := by
    change s (r (c (a 0) (a 2))) = 1
    rw [h1]; exact hs1'
  have hc22 : c2 (a 0) (a 3) = 2 := by
    change s (r (c (a 0) (a 3))) = 2
    rw [h2]; exact hs2
  obtain ⟨p,hp⟩ := repeated_tuple_normalized hc2 hc20 hc21 hc22 hd he hf
  refine ⟨p, ?_⟩
  have e0 := hr (hs_inj (congrArg Prod.fst hp))
  have e1 := hr (hs_inj (congrArg (fun t : Tuple => t.2.1) hp))
  have e2 := hr (hs_inj (congrArg (fun t : Tuple => t.2.2.1) hp))
  have e3 := hr (hs_inj (congrArg (fun t : Tuple => t.2.2.2) hp))
  simp [tuple, e0, e1, e2, e3]

theorem tuple_component {c : Vertex → Vertex → Fin 8} {p : HubPair}
    (h : tuple c p.lo = tuple c p.hi) (i : Fin 4) : c (a i) (b p.lo) = c (a i) (b p.hi) := by
  have hv : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
  rcases hv with hi | hi | hi | hi
  · have e : i = 0 := Fin.ext hi
    subst i
    exact congrArg Prod.fst h
  · have e : i = 1 := Fin.ext hi
    subst i
    exact congrArg (fun t : Tuple => t.2.1) h
  · have e : i = 2 := Fin.ext hi
    subst i
    exact congrArg (fun t : Tuple => t.2.2.1) h
  · have e : i = 3 := Fin.ext hi
    subst i
    exact congrArg (fun t : Tuple => t.2.2.2) h

theorem spoke_colors_distinct {c : Vertex → Vertex → Fin 8} (hs : Strong c) (p : HubPair) :
    Function.Injective (fun j : Fin 5 => c (b p.lo) (x p j)) := by
  intro j k he
  apply Classical.byContradiction
  intro hn
  exact distinct_at_triangle hs (lo_adj p j) (lo_adj p k) (clique_adj p j k hn) he

theorem spoke_avoids_base {c : Vertex → Vertex → Fin 8} (hs : Strong c) (p : HubPair)
    (hp : tuple c p.lo = tuple c p.hi) (i : Fin 4) (j : Fin 5) :
    c (b p.lo) (x p j) ≠ c (a i) (b p.lo) := by
  intro he
  have h0 := lo_adj p j
  have h1 := base_adj i p.lo
  have h2 := base_adj i p.hi
  have h3 := hi_adj p j
  have hne : b p.lo ≠ b p.hi := by
    intro e
    injection e with h
    have hlt := p.lt
    rw [h] at hlt
    exact (Fin.lt_irrefl _) hlt
  exact no_mono_quad hs (adj_symm h0) (adj_symm h1) h2 (adj_symm h3) (by simp) hne
    ((hs.1 _ _ h0).symm.trans (he.trans (hs.1 _ _ h1)))
    ((hs.1 _ _ h1).symm.trans (tuple_component hp i))

theorem no_eight_strong (c : Vertex → Vertex → Fin 8) : ¬ Strong c := by
  intro hs
  obtain ⟨p,hp⟩ := repeated_tuple hs
  let l0 := (List.finRange 4).map (fun i => c (a i) (b p.lo))
  let l1 := (List.finRange 5).map (fun j => c (b p.lo) (x p j))
  have hn0 : l0.Nodup := by
    unfold l0
    rw [List.Nodup, List.pairwise_map]
    exact (List.nodup_finRange 4).imp (fun hne he => hne (base_colors_distinct hs p.lo he))
  have hn1 : l1.Nodup := by
    unfold l1
    rw [List.Nodup, List.pairwise_map]
    exact (List.nodup_finRange 5).imp (fun hne he => hne (spoke_colors_distinct hs p he))
  have hn : (l0 ++ l1).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hn0,hn1,?_⟩
    intro u hu v hv he
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hv
    exact spoke_avoids_base hs p hp i j he.symm
  have hle := hn.length_le_of_subset (fun a _ => List.mem_finRange (n:=8) a)
  simp [l0,l1] at hle

/-- The exact finite counterexample: simple undirected graph, all vertices listed,
covered by four explicitly acyclic edge relations, not strongly woody in eight colors. -/
theorem counterexample :
    (∀ v, v ∈ vertices) ∧ (∀ u v, Adj u v → Adj v u) ∧ (∀ u, ¬ Adj u u) ∧
    (∀ i, Forest (ColorEdge i)) ∧ (∀ u v, Adj u v ↔ ∃ i, ColorEdge i u v) ∧
    (∀ c : Vertex → Vertex → Fin 8, ¬ Strong c) :=
  ⟨vertices_complete, fun _ _ => adj_symm, adj_irrefl, color_forest, fun _ _ => Iff.rfl, no_eight_strong⟩

#print axioms distance_pos
#print axioms local_decreases
#print axioms local_complete
#print axioms local_root
#print axioms parent_decreases
#print axioms vertices_complete
#print axioms color_forest
#print axioms no_mono_triangle
#print axioms no_mono_quad
#print axioms allowed_length
#print axioms normalize_three
#print axioms strong_relabel
#print axioms restRename_properties
#print axioms canonical_pool_bound
#print axioms normalized_pool_attained
#print axioms repeated_tuple_normalized
#print axioms repeated_tuple
#print axioms tuple_component
#print axioms spoke_avoids_base
#print axioms no_eight_strong
#print axioms counterexample
end StrongArb22
