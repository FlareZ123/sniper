import Std

/-! Independent graph-semantic core of the CLZ saturation construction.
The vertex universe is an explicit complete, duplicate-free list. The degree
function is the actual number of neighbours, not a freely assigned label. -/
namespace CLZ100

set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

def degree (vertices : List V) (adj : V → V → Bool) (x : V) : Nat :=
  vertices.countP (adj x)

def addEdge (adj : V → V → Bool) (u v x y : V) : Bool :=
  if (x = u ∧ y = v) ∨ (x = v ∧ y = u) then true else adj x y

theorem addEdge_preserves {adj : V → V → Bool} {u v x y : V}
    (h : adj x y = true) : addEdge adj u v x y = true := by
  simp [addEdge, h]

theorem addEdge_new (adj : V → V → Bool) (u v : V) :
    addEdge adj u v u v = true := by simp [addEdge]

theorem count_insert_one (xs : List V) (p : V → Bool) (v : V)
    (hn : xs.Nodup) (hv : v ∈ xs) (hp : p v = false) :
    xs.countP (fun y => if y = v then true else p y) = xs.countP p + 1 := by
  induction xs with
  | nil => simp at hv
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.countP_cons, List.countP_cons]
    by_cases h : x = v
    · subst x
      have he : xs.countP (fun y => if y = v then true else p y) = xs.countP p := by
        apply List.countP_congr
        intro y hy
        have hy' : y ≠ v := by intro e; subst y; exact hn.1 hy
        simp [hy']
      rw [he]
      simp [hp]
    · have hmem : v ∈ xs := by simpa [h, Ne.symm h] using hv
      rw [ih hn.2 hmem]
      simp [h]
      omega

theorem degree_addEdge (vertices : List V) (adj : V → V → Bool)
    (hn : vertices.Nodup) (hc : ∀ x, x ∈ vertices)
    (hs : ∀ x y, adj x y = adj y x) (u v x : V)
    (hne : u ≠ v) (hm : adj u v = false) :
    degree vertices (addEdge adj u v) x = degree vertices adj x +
      (if x = u ∨ x = v then 1 else 0) := by
  by_cases hu : x = u
  · subst x
    have he : addEdge adj u v u = (fun y => if y = v then true else adj u y) := by
      funext y
      simp [addEdge, hne]
    unfold degree
    rw [he, count_insert_one vertices (adj u) v hn (hc v) hm]
    simp
  · by_cases hv : x = v
    · subst x
      have he : addEdge adj u v v = (fun y => if y = u then true else adj v y) := by
        funext y
        simp [addEdge, Ne.symm hne]
      have hm' : adj v u = false := by rw [hs v u, hm]
      unfold degree
      rw [he, count_insert_one vertices (adj v) u hn (hc u) hm']
      simp
    · have he : addEdge adj u v x = adj x := by
        funext y
        simp [addEdge, hu, hv]
      simp [degree, he, hu, hv]

-- A path has no repeated vertices, uses actual graph edges, and has
-- nondecreasing actual degrees. Reversal handles the decreasing convention.
def Edges (adj : V → V → Bool) : List V → Prop
  | [] => True
  | x :: xs => (∀ y, xs.head? = some y → adj x y = true) ∧ Edges adj xs

def MonoPath (vertices : List V) (adj : V → V → Bool) (p : List V) : Prop :=
  p.Nodup ∧ Edges adj p ∧ p.Pairwise (fun a b => degree vertices adj a ≤ degree vertices adj b)

theorem edges_mono {adj adj' : V → V → Bool}
    (h : ∀ x y, adj x y = true → adj' x y = true) (p : List V)
    (hp : Edges adj p) : Edges adj' p := by
  induction p with
  | nil => trivial
  | cons x xs ih =>
    exact ⟨fun y hy => h x y (hp.1 y hy), ih hp.2⟩

theorem edges_append {adj : V → V → Bool} (p q : List V)
    (hp : Edges adj p) (hq : Edges adj q)
    (hj : ∀ x y, p.getLast? = some x → q.head? = some y → adj x y = true) :
    Edges adj (p ++ q) := by
  induction p with
  | nil => simpa using hq
  | cons x xs ih =>
    cases xs with
    | nil =>
      change (∀ y, q.head? = some y → adj x y = true) ∧ Edges adj q
      exact ⟨fun y hy => hj x y (by simp) hy, hq⟩
    | cons z zs =>
      change (∀ y, some z = some y → adj x y = true) ∧ Edges adj ((z :: zs) ++ q)
      constructor
      · intro y hy
        exact hp.1 y hy
      · apply ih hp.2
        intro a b ha hb
        apply hj a b _ hb
        simpa [List.getLast?] using ha

theorem pairwise_of_constant {d : V → Nat} {p : List V} {n : Nat}
    (h : ∀ x ∈ p, d x = n) : p.Pairwise (fun a b => d a ≤ d b) := by
  induction p with
  | nil => simp
  | cons x xs ih =>
    rw [List.pairwise_cons]
    constructor
    · intro y hy
      rw [h x (by simp), h y (by simp [hy])]
      exact Nat.le_refl n
    · exact ih (fun y hy => h y (by simp [hy]))

-- Concatenation of disjoint paths across an increasing degree boundary.
theorem concatenate_mono {vertices : List V} {adj : V → V → Bool}
    (p q : List V) (hp : MonoPath vertices adj p) (hq : MonoPath vertices adj q)
    (hd : ∀ x ∈ p, ∀ y ∈ q, x ≠ y)
    (hj : ∀ x y, p.getLast? = some x → q.head? = some y → adj x y = true)
    (hm : ∀ x ∈ p, ∀ y ∈ q, degree vertices adj x ≤ degree vertices adj y) :
    MonoPath vertices adj (p ++ q) := by
  exact ⟨List.nodup_append.mpr ⟨hp.1, hq.1, hd⟩,
    edges_append p q hp.2.1 hq.2.1 hj,
    List.pairwise_append.mpr ⟨hp.2.2, hq.2.2, hm⟩⟩

-- A concrete certificate of the saturation witness: a low prefix, a high
-- prefix avoiding the endpoints, and a final pair joined by the new edge.
-- This single theorem covers LL, both LH cases and HH. In HH the final pair
-- starts at u, whereas the old high prefix stops at another clique vertex.
theorem two_layer_witness
    (vertices : List V) (adj : V → V → Bool)
    (hn : vertices.Nodup) (hc : ∀ x, x ∈ vertices)
    (hs : ∀ x y, adj x y = adj y x)
    (k : Nat) (u v : V) (hne : u ≠ v) (hm : adj u v = false)
    (l h : List V)
    (hln : l.Nodup) (hhn : h.Nodup)
    (hle : Edges adj l) (hhe : Edges adj h)
    (hll : ∀ x ∈ l, degree vertices adj x = 3)
    (hhh : ∀ x ∈ h, degree vertices adj x = 4)
    (hla : ∀ x ∈ l, x ≠ u ∧ x ≠ v)
    (hha : ∀ x ∈ h, x ≠ u ∧ x ≠ v)
    (hlink : ∀ x y, l.getLast? = some x → h.head? = some y → adj x y = true)
    (huv : degree vertices adj u ≥ 3 ∧ degree vertices adj u ≤ degree vertices adj v)
    (hjoin : ∀ x, (l ++ h).getLast? = some x → adj x u = true)
    (hlen : k ≤ l.length + h.length + 2) :
    ∃ p, MonoPath vertices (addEdge adj u v) p ∧ k ≤ p.length := by
  let d := degree vertices (addEdge adj u v)
  have du : d u = degree vertices adj u + 1 := by
    simp [d, degree_addEdge vertices adj hn hc hs u v u hne hm]
  have dv : d v = degree vertices adj v + 1 := by
    simp [d, degree_addEdge vertices adj hn hc hs u v v hne hm]
  have dl : ∀ x ∈ l, d x = 3 := by
    intro x hx
    have ha := hla x hx
    simp [d, degree_addEdge vertices adj hn hc hs u v x hne hm, ha.1, ha.2, hll x hx]
  have dh : ∀ x ∈ h, d x = 4 := by
    intro x hx
    have ha := hha x hx
    simp [d, degree_addEdge vertices adj hn hc hs u v x hne hm, ha.1, ha.2, hhh x hx]
  have pl : MonoPath vertices (addEdge adj u v) l :=
    ⟨hln, edges_mono (fun _ _ => addEdge_preserves) l hle, pairwise_of_constant dl⟩
  have ph : MonoPath vertices (addEdge adj u v) h :=
    ⟨hhn, edges_mono (fun _ _ => addEdge_preserves) h hhe, pairwise_of_constant dh⟩
  have phl : MonoPath vertices (addEdge adj u v) (l ++ h) := by
    apply concatenate_mono l h pl ph
    · intro x hx y hy he
      subst y
      have a := hll x hx
      have b := hhh x hy
      omega
    · intro x y hx hy
      exact addEdge_preserves (hlink x y hx hy)
    · intro x hx y hy
      change d x ≤ d y
      rw [dl x hx, dh y hy]
      decide
  have pends : MonoPath vertices (addEdge adj u v) [u, v] := by
    refine ⟨?_, ?_, ?_⟩
    · simp [hne]
    · change (∀ y, some v = some y → addEdge adj u v u y = true) ∧ _
      constructor
      · intro y hy
        cases hy
        exact addEdge_new adj u v
      · simp [Edges]
    · rw [List.pairwise_cons]
      constructor
      · intro y hy
        have hy' : y = v := by simpa using hy
        subst y
        change d u ≤ d v
        rw [du,dv]
        omega
      · simp
  refine ⟨(l ++ h) ++ [u,v], ?_, by simpa [Nat.add_assoc] using hlen⟩
  apply concatenate_mono (l ++ h) [u,v] phl pends
  · intro x hx y hy
    have ha : x ≠ u ∧ x ≠ v := (List.mem_append.mp hx).elim (hla x) (hha x)
    have hy' : y = u ∨ y = v := by simpa using hy
    rcases hy' with he | he
    · subst y; exact ha.1
    · subst y; exact ha.2
  · intro x y hx hy
    simp at hy
    subst y
    exact addEdge_preserves (hjoin x hx)
  · intro x hx y hy
    have hdx : d x ≤ 4 := by
      rcases List.mem_append.mp hx with hx | hx
      · rw [dl x hx]; decide
      · rw [dh x hx]; decide
    change d x ≤ d y
    have hy' : y = u ∨ y = v := by simpa using hy
    rcases hy' with he | he <;> subst y <;> omega

-- Restriction to either of two consecutive subpaths.
theorem edges_suffix {adj : V → V → Bool} (p q : List V)
    (hp : Edges adj (p ++ q)) : Edges adj q := by
  induction p with
  | nil => exact hp
  | cons x xs ih => exact ih hp.2

theorem edges_prefix {adj : V → V → Bool} (p q : List V)
    (hp : Edges adj (p ++ q)) : Edges adj p := by
  induction p with
  | nil => trivial
  | cons x xs ih =>
    refine ⟨?_, ih hp.2⟩
    intro y hy
    apply hp.1 y
    simp [List.head?_append, hy]

theorem edges_reverse {adj : V → V → Bool}
    (hs : ∀ x y, adj x y = adj y x) (p : List V) (hp : Edges adj p) :
    Edges adj p.reverse := by
  induction p with
  | nil => trivial
  | cons x xs ih =>
    rw [List.reverse_cons]
    apply edges_append xs.reverse [x] (ih hp.2) (by simp [Edges])
    intro a b ha hb
    rw [List.getLast?_reverse] at ha
    simp at hb
    subst b
    rw [hs a x]
    exact hp.1 a ha

theorem decreasing_reverses (vertices : List V) (adj : V → V → Bool)
    (hs : ∀ x y, adj x y = adj y x) (p : List V)
    (hn : p.Nodup) (he : Edges adj p)
    (hm : p.Pairwise (fun a b => degree vertices adj b ≤ degree vertices adj a)) :
    MonoPath vertices adj p.reverse := by
  refine ⟨?_, edges_reverse hs p he, List.pairwise_reverse.mpr hm⟩
  unfold List.Nodup at hn ⊢
  exact List.pairwise_reverse.mpr (hn.imp (fun h => Ne.symm h))

-- All vertices on an edge-path have the same component label, whenever
-- every traversed edge preserves that label.
theorem edges_same_label {B : Type} (adj : V → V → Bool) (label : V → B)
    (p : List V) (hp : Edges adj p)
    (hl : ∀ a ∈ p, ∀ b ∈ p, adj a b = true → label a = label b) :
    ∀ a ∈ p, ∀ b ∈ p, label a = label b := by
  induction p with
  | nil => simp
  | cons x xs ih =>
    have ht : ∀ a ∈ xs, ∀ b ∈ xs, label a = label b :=
      ih hp.2 (fun a ha b hb he => hl a (by simp [ha]) b (by simp [hb]) he)
    cases xs with
    | nil => simp
    | cons z zs =>
      have hxz : label x = label z := hl x (by simp) z (by simp) (hp.1 z rfl)
      have hx : ∀ a ∈ x :: z :: zs, label x = label a := by
        intro a ha
        rcases List.mem_cons.mp ha with e | e
        · subst a; rfl
        · exact hxz.trans (ht z (by simp) a e)
      intro a ha b hb
      exact (hx a ha).symm.trans (hx b hb)

-- Pairwise nondecreasing degrees taking only values 3 and 4 admit a
-- consecutive low/high split (no extra graph-theoretic assumption).
theorem split_degrees (d : V → Nat) (p : List V)
    (hd : ∀ x ∈ p, d x = 3 ∨ d x = 4)
    (hm : p.Pairwise (fun a b => d a ≤ d b)) :
    ∃ l h : List V, p = l ++ h ∧ (∀ x ∈ l, d x = 3) ∧ (∀ x ∈ h, d x = 4) := by
  induction p with
  | nil => exact ⟨[], [], rfl, by simp, by simp⟩
  | cons x xs ih =>
    rw [List.pairwise_cons] at hm
    rcases hd x (by simp) with h3 | h4
    · obtain ⟨l,h,he,hl,hh⟩ := ih (fun y hy => hd y (by simp [hy])) hm.2
      refine ⟨x :: l, h, by simp [he], ?_, hh⟩
      intro y hy
      rcases List.mem_cons.mp hy with e | e
      · subst y; exact h3
      · exact hl y e
    · refine ⟨[], x :: xs, by simp, by simp, ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with e | e
      · subst y; exact h4
      · have hb := hm.1 y e
        rcases hd y (by simp [e]) with h3 | h4'
        · omega
        · exact h4'

-- Exact pre-addition path bound. Component capacities refer to the real
-- finite vertex universe; the filtered set contains all vertices of a
-- low cycle or high clique, not merely those chosen in the path.
theorem layer_path_bound
    (vertices : List V) (adj : V → V → Bool)
    (hc : ∀ x, x ∈ vertices)
    (block comp : V → Nat) (lowCap highCap : Nat → Nat) (k : Nat)
    (hd : ∀ x, degree vertices adj x = 3 ∨ degree vertices adj x = 4)
    (hb : ∀ x y, adj x y = true → block x = block y)
    (hcomp : ∀ x y, adj x y = true → degree vertices adj x = degree vertices adj y → comp x = comp y)
    (hcap : ∀ x, (vertices.filter (fun y => decide (block y = block x ∧ comp y = comp x ∧
       degree vertices adj y = degree vertices adj x))).length ≤
       if degree vertices adj x = 3 then lowCap (block x) else highCap (block x))
    (hbudget : ∀ b, lowCap b + highCap b < k)
    (p : List V) (hp : MonoPath vertices adj p) : p.length < k := by
  let d := degree vertices adj
  obtain ⟨l,h,he,hl,hh⟩ := split_degrees d p (fun x _ => hd x) hp.2.2
  rw [he] at hp ⊢
  have allBlock := edges_same_label adj block (l ++ h) hp.2.1 (fun a _ b _ hab => hb a b hab)
  have hnd := List.nodup_append.mp hp.1
  have el := edges_prefix l h hp.2.1
  have eh := edges_suffix l h hp.2.1
  have capOne (q : List V) (n b : Nat) (hn : q.Nodup) (hed : Edges adj q)
      (hval : ∀ x ∈ q, d x = n) (hbl : ∀ x ∈ q, block x = b) :
      q.length ≤ if n = 3 then lowCap b else highCap b := by
    cases q with
    | nil => simp
    | cons x xs =>
      have hs := edges_same_label adj comp (x :: xs) hed
        (fun a ha c hc' ha' => hcomp a c ha' ((hval a ha).trans (hval c hc').symm))
      have hsub : (x :: xs) ⊆ vertices.filter (fun y => decide (block y = block x ∧
          comp y = comp x ∧ d y = d x)) := by
        intro y hy
        apply List.mem_filter.mpr
        refine ⟨hc y, ?_⟩
        simp only [decide_eq_true_eq]
        exact ⟨(hbl y hy).trans (hbl x (by simp)).symm,
          hs y hy x (by simp), (hval y hy).trans (hval x (by simp)).symm⟩
      have hlength := hn.length_le_of_subset hsub
      have hbnd := Nat.le_trans hlength (hcap x)
      change (x :: xs).length ≤ (if d x = 3 then lowCap (block x) else highCap (block x)) at hbnd
      rw [hval x (by simp), hbl x (by simp)] at hbnd
      exact hbnd
  by_cases hempty : l ++ h = []
  · have hk := hbudget 0
    simp [hempty]
    omega
  · cases hwhole : l ++ h with
    | nil => contradiction
    | cons x xs =>
      have hx : x ∈ l ++ h := by rw [hwhole]; simp
      have lBound := capOne l 3 (block x) hnd.1 el hl
        (fun y hy => allBlock y (List.mem_append_left _ hy) x hx)
      have hBound := capOne h 4 (block x) hnd.2.1 eh hh
        (fun y hy => allBlock y (List.mem_append_right _ hy) x hx)
      simp at lBound hBound
      have hbud := hbudget (block x)
      have hlen : (x :: xs).length = l.length + h.length := by rw [← hwhole, List.length_append]
      omega

-- Whole literal saturation implication: no increasing or decreasing
-- k-path initially, and a real increasing k-path after every nonedge.
def Saturated (vertices : List V) (adj : V → V → Bool) (k : Nat) : Prop :=
  (∀ p, MonoPath vertices adj p → p.length < k) ∧
  (∀ u v, u ≠ v → adj u v = false →
    ∃ p, MonoPath vertices (addEdge adj u v) p ∧ k ≤ p.length)

-- Orientation is irrelevant to the actual edge addition.
theorem addEdge_comm (adj : V → V → Bool) (u v : V) :
    addEdge adj u v = addEdge adj v u := by
  funext x y
  simp only [addEdge, or_comm]

-- The exact universal prefix obligation used by the four case proof.
def PrefixCertificate (vertices : List V) (adj : V → V → Bool)
    (k : Nat) (u v : V) : Prop :=
  ∃ l h : List V,
    l.Nodup ∧ h.Nodup ∧ Edges adj l ∧ Edges adj h ∧
    (∀ x ∈ l, degree vertices adj x = 3) ∧
    (∀ x ∈ h, degree vertices adj x = 4) ∧
    (∀ x ∈ l, x ≠ u ∧ x ≠ v) ∧
    (∀ x ∈ h, x ≠ u ∧ x ≠ v) ∧
    (∀ x y, l.getLast? = some x → h.head? = some y → adj x y = true) ∧
    (∀ x, (l ++ h).getLast? = some x → adj x u = true) ∧
    k ≤ l.length + h.length + 2

theorem two_layer_saturated
    (vertices : List V) (adj : V → V → Bool)
    (hn : vertices.Nodup) (hc : ∀ x, x ∈ vertices)
    (hs : ∀ x y, adj x y = adj y x)
    (block comp : V → Nat) (lowCap highCap : Nat → Nat) (k : Nat)
    (hd : ∀ x, degree vertices adj x = 3 ∨ degree vertices adj x = 4)
    (hb : ∀ x y, adj x y = true → block x = block y)
    (hcomp : ∀ x y, adj x y = true → degree vertices adj x = degree vertices adj y → comp x = comp y)
    (hcap : ∀ x, (vertices.filter (fun y => decide (block y = block x ∧ comp y = comp x ∧
       degree vertices adj y = degree vertices adj x))).length ≤
       if degree vertices adj x = 3 then lowCap (block x) else highCap (block x))
    (hbudget : ∀ b, lowCap b + highCap b < k)
    (hw : ∀ u v, u ≠ v → adj u v = false → degree vertices adj u ≤ degree vertices adj v →
       PrefixCertificate vertices adj k u v) : Saturated vertices adj k := by
  constructor
  · exact layer_path_bound vertices adj hc block comp lowCap highCap k hd hb hcomp hcap hbudget
  · intro u v huv hm
    have cert (a b : V) (hab : a ≠ b) (hm' : adj a b = false)
        (horder : degree vertices adj a ≤ degree vertices adj b) :
        ∃ p, MonoPath vertices (addEdge adj a b) p ∧ k ≤ p.length := by
      obtain ⟨l,h,hln,hhn,hle,hhe,hll,hhh,hla,hha,hlink,hjoin,hlen⟩ := hw a b hab hm' horder
      have hlow : 3 ≤ degree vertices adj a := by rcases hd a with ha | ha <;> omega
      exact two_layer_witness vertices adj hn hc hs k a b hab hm' l h hln hhn hle hhe hll hhh hla hha hlink ⟨hlow,horder⟩ hjoin hlen
    by_cases horder : degree vertices adj u ≤ degree vertices adj v
    · exact cert u v huv hm horder
    · rw [addEdge_comm adj u v]
      exact cert v u (Ne.symm huv) (by rw [hs v u, hm]) (by omega)

-- Exact arithmetic of the interval-sum and filler argument.
theorem interval_capacity (t : Nat) (ht : 4 ≤ t) (p : Nat) (hp : 4 ≤ p) :
    t - 1 ≤ p * (t / 3) := by
  have hq : 1 ≤ t / 3 := by omega
  have h1 : t - 1 ≤ 4 * (t / 3) := by omega
  exact Nat.le_trans h1 (Nat.mul_le_mul_right (t / 3) hp)

theorem filler_budget (k n B ell : Nat) (hk : 6 ≤ k) (hn : 56*k ≤ n)
    (hB : B ≤ 9*k) (hell : ell ≤ 4) :
    20*(k-2) + ell*B ≤ n := by
  have h1 : ell*B ≤ 4*B := Nat.mul_le_mul_right B hell
  omega

#print axioms layer_path_bound
#print axioms decreasing_reverses
#print axioms degree_addEdge
#print axioms edges_append
#print axioms concatenate_mono
#print axioms two_layer_witness
#print axioms two_layer_saturated
#print axioms interval_capacity
#print axioms filler_budget

end CLZ100
