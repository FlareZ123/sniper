import Std

/-! A finite simple-path core for the density-minor argument.
vs is a duplicate-free list of currently available vertices, including u.
The output stores suffixes of paths starting at u, including the empty suffix.
No external libraries or axioms. -/
namespace CactusMinor43

abbrev Adj := Nat → Nat → Bool

def neighbors (a : Adj) (vs : List Nat) (u : Nat) : List Nat :=
  vs.filter (a u)

def mindeg (a : Adj) (vs : List Nat) (d : Nat) : Prop :=
  ∀ u ∈ vs, d ≤ (neighbors a vs u).length

def P : Nat → Nat
  | 0 => 1
  | d+1 => 1 + (d+1) * P d

-- P d is P_{d+1} in the manuscript.
def suffixes (a : Adj) (vs : List Nat) (u : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | fuel+1 => [] :: (neighbors a (vs.erase u) u).flatMap (fun w =>
      (suffixes a (vs.erase u) w fuel).map (List.cons w))

-- A subset of a duplicate-free finite set loses at most one element on deletion.
theorem erase_filter_length_lower (p : Nat → Bool) (vs : List Nat) (u : Nat)
    (hn : vs.Nodup) :
    (vs.filter p).length ≤ ((vs.erase u).filter p).length + 1 := by
  have hsub : ((vs.filter p).erase u).Sublist ((vs.erase u).filter p) := by
    have hnf : (vs.filter p).Nodup := hn.filter p
    rw [hn.erase_eq_filter, hnf.erase_eq_filter]
    rw [List.filter_filter, List.filter_filter]
    simp only [Bool.and_comm]
    -- equal filters, hence the reflexive sublist
    exact List.Sublist.refl _
  have h1 := hsub.length_le
  have h2 := List.le_length_erase (l := vs.filter p) (a := u)
  omega

theorem neighbors_erase_self (a : Adj) (vs : List Nat) (u : Nat)
    (hn : vs.Nodup) (hir : a u u = false) :
    neighbors a (vs.erase u) u = neighbors a vs u := by
  unfold neighbors
  rw [hn.erase_eq_filter, List.filter_filter]
  apply List.filter_congr
  intro x hx
  by_cases he : x = u
  · subst x; simp [hir]
  · simp [he]

theorem mindeg_erase (a : Adj) (vs : List Nat) (d u : Nat)
    (hn : vs.Nodup) (hd : mindeg a vs (d+1)) : mindeg a (vs.erase u) d := by
  intro w hw
  have hmem := (hn.mem_erase_iff.mp hw).2
  have h := hd w hmem
  have he := erase_filter_length_lower (a w) vs u hn
  unfold neighbors at *
  omega

theorem flatMap_length_lower {α β : Type} (xs : List α) (f : α → List β)
    (b : Nat) (h : ∀ x ∈ xs, b ≤ (f x).length) :
    xs.length * b ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp [Nat.add_mul, Nat.add_comm] at *
    omega

theorem suffixes_count_lower (a : Adj) (vs : List Nat) (u d : Nat)
    (hn : vs.Nodup) (hu : u ∈ vs) (hir : ∀ x, a x x = false)
    (hd : mindeg a vs d) : P d ≤ (suffixes a vs u d).length := by
  induction d generalizing vs u with
  | zero => simp [P, suffixes]
  | succ d ih =>
    have hdeg := hd u hu
    rw [← neighbors_erase_self a vs u hn (hir u)] at hdeg
    have hdel := mindeg_erase a vs d u hn hd
    have hn' := hn.erase u
    have hmap := flatMap_length_lower (neighbors a (vs.erase u) u)
        (fun w => (suffixes a (vs.erase u) w d).map (List.cons w)) (P d) (by
          intro w hw
          have hw' : w ∈ vs.erase u := (List.mem_filter.mp hw).1
          simp only [List.length_map]
          exact ih (vs.erase u) w hn' hw' hdel)
    have hm := Nat.mul_le_mul_right (P d) hdeg
    simp only [P, suffixes, List.length_cons]
    omega

-- Semantic description, independent of fuel and counting.
def validSuffix (a : Adj) (vs : List Nat) (u : Nat) : List Nat → Prop
  | [] => True
  | w :: ws => w ∈ vs.erase u ∧ a u w = true ∧ validSuffix a (vs.erase u) w ws

theorem suffixes_mem_iff (a : Adj) (vs : List Nat) (u fuel : Nat) (p : List Nat) :
    p ∈ suffixes a vs u fuel ↔ validSuffix a vs u p ∧ p.length ≤ fuel := by
  induction fuel generalizing vs u p with
  | zero => cases p <;> simp [suffixes, validSuffix]
  | succ f ih =>
    cases p with
    | nil => simp [suffixes, validSuffix]
    | cons w ws =>
      simp only [suffixes, List.mem_cons, List.cons_ne_nil, false_or, List.mem_flatMap,
        List.mem_map, validSuffix, List.length_cons]
      constructor
      · rintro ⟨x, hx, q, hq, heq⟩
        injection heq with heq1 heq2
        subst x; subst q
        have hx' := List.mem_filter.mp hx
        have hq' := (ih _ _ _).mp hq
        exact ⟨⟨hx'.1, hx'.2, hq'.1⟩, by omega⟩
      · rintro ⟨⟨hw, hadj, hp⟩, hlen⟩
        exact ⟨w, List.mem_filter.mpr ⟨hw, hadj⟩, ws,
          (ih _ _ _).mpr ⟨hp, by omega⟩, rfl⟩

theorem validSuffix_vertices (a : Adj) (vs : List Nat) (u : Nat) (p : List Nat)
    (h : validSuffix a vs u p) : ∀ w ∈ p, w ∈ vs := by
  induction p generalizing vs u with
  | nil => simp
  | cons x xs ih =>
    intro w hw
    have h' : x ∈ vs.erase u ∧ a u x = true ∧ validSuffix a (vs.erase u) x xs := h
    rcases List.mem_cons.mp hw with rfl | hw
    · exact List.mem_of_mem_erase h'.1
    · exact List.mem_of_mem_erase (ih _ _ h'.2.2 w hw)

theorem validSuffix_nodup (a : Adj) (vs : List Nat) (u : Nat) (p : List Nat)
    (hn : vs.Nodup) (h : validSuffix a vs u p) : (u :: p).Nodup := by
  induction p generalizing vs u with
  | nil => simp
  | cons x xs ih =>
    have h' : x ∈ vs.erase u ∧ a u x = true ∧ validSuffix a (vs.erase u) x xs := h
    apply List.nodup_cons.mpr
    refine ⟨?_, ih _ _ (hn.erase u) h'.2.2⟩
    intro hu
    have hu' : u ∈ vs.erase u := by
      rcases List.mem_cons.mp hu with he | hu
      · simpa [he] using h'.1
      · exact validSuffix_vertices a (vs.erase u) x xs h'.2.2 u hu
    exact hn.not_mem_erase hu'

theorem suffixes_nodup (a : Adj) (vs : List Nat) (u fuel : Nat)
    (hn : vs.Nodup) : (suffixes a vs u fuel).Nodup := by
  induction fuel generalizing vs u with
  | zero => simp [suffixes]
  | succ f ih =>
    simp only [suffixes, List.nodup_cons]
    constructor
    · intro he
      rcases List.mem_flatMap.mp he with ⟨w, _, hw⟩
      rcases List.mem_map.mp hw with ⟨p, _, hp⟩
      contradiction
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_flatMap]
      constructor
      · intro w hw
        apply List.Pairwise.map (R := fun x y : List Nat => x ≠ y)
        · intro x y hne he
          exact hne (List.cons.inj he).2
        · exact ih _ _ (hn.erase u)
      · have hneigh : (neighbors a (vs.erase u) u).Nodup := (hn.erase u).filter _
        apply List.Pairwise.imp (l := neighbors a (vs.erase u) u) _ hneigh
        intro x y hxy px hx py hy hp
        rcases List.mem_map.mp hx with ⟨qx, _, rfl⟩
        rcases List.mem_map.mp hy with ⟨qy, _, rfl⟩
        exact hxy (List.cons.inj hp).1

-- Conventional graph-theoretic path predicate: a chain of adjacent vertices,
-- no vertex repeats, all vertices lie in the declared finite set.
def chain (a : Adj) (u : Nat) : List Nat → Prop
  | [] => True
  | w :: ws => a u w = true ∧ chain a w ws

theorem validSuffix_chain (a : Adj) (vs : List Nat) (u : Nat) (p : List Nat)
    (h : validSuffix a vs u p) : chain a u p := by
  induction p generalizing vs u with
  | nil => trivial
  | cons w ws ih =>
    exact ⟨h.2.1, ih _ _ h.2.2⟩

theorem validSuffix_of_chain (a : Adj) (vs : List Nat) (u : Nat) (p : List Nat)
    (hn : vs.Nodup) (hp : (u :: p).Nodup)
    (hs : ∀ w ∈ p, w ∈ vs) (hc : chain a u p) : validSuffix a vs u p := by
  induction p generalizing vs u with
  | nil => trivial
  | cons w ws ih =>
    have hp' := List.nodup_cons.mp hp
    have hw : w ∈ vs.erase u := hn.mem_erase_iff.mpr ⟨by
      intro he; subst w; exact hp'.1 (by simp), hs w (by simp)⟩
    refine ⟨hw, hc.1, ih _ _ (hn.erase u) hp'.2 ?_ hc.2⟩
    intro x hx
    exact hn.mem_erase_iff.mpr ⟨by
      intro he; subst x; exact hp'.1 (by simp [hx]), hs x (by simp [hx])⟩

-- Append one more vertex when all vertices of the chain are adjacent to it.
theorem chain_append_anchor (a : Adj) (u v : Nat) (p : List Nat)
    (hc : chain a u p) (h : ∀ x ∈ u :: p, a x v = true) :
    chain a u (p ++ [v]) := by
  induction p generalizing u with
  | nil => exact ⟨h u (by simp), trivial⟩
  | cons w ws ih =>
    exact ⟨hc.1, ih w hc.2 (fun x hx => h x (by simp [hx]))⟩

-- A cycle through the fixed oriented edge u-v is encoded by the other
-- simple u-to-v path. The path has at least two edges and ends in v.
def cycleCodes (a : Adj) (vs : List Nat) (u v : Nat) : List (List Nat) :=
  (suffixes a vs u vs.length).filter (fun p => decide (2 ≤ p.length) && (p.getLast? == some v))

theorem cycleCodes_mem_iff (a : Adj) (vs : List Nat) (u v : Nat) (p : List Nat)
    (hn : vs.Nodup) (hu : u ∈ vs) :
    p ∈ cycleCodes a vs u v ↔
    (u :: p).Nodup ∧ (∀ x ∈ p, x ∈ vs) ∧ chain a u p ∧ 2 ≤ p.length ∧ p.getLast? = some v := by
  simp only [cycleCodes, List.mem_filter, suffixes_mem_iff, Bool.and_eq_true,
    decide_eq_true_eq, beq_iff_eq]
  constructor
  · rintro ⟨⟨hv, _⟩, hl, hlast⟩
    exact ⟨validSuffix_nodup a vs u p hn hv, validSuffix_vertices a vs u p hv,
      validSuffix_chain a vs u p hv, hl, hlast⟩
  · rintro ⟨hp, hs, hc, hl, hlast⟩
    have hlen : (u::p).length ≤ vs.length := hp.length_le_of_subset (by
      intro x hx; rcases List.mem_cons.mp hx with rfl | hx
      · exact hu
      · exact hs x hx)
    exact ⟨⟨validSuffix_of_chain a vs u p hn hp hs hc, by simp only [List.length_cons] at hlen; omega⟩,
      hl, hlast⟩

theorem cycleCodes_nodup (a : Adj) (vs : List Nat) (u v : Nat) (hn : vs.Nodup) :
    (cycleCodes a vs u v).Nodup := (suffixes_nodup a vs u vs.length hn).filter _

-- Paths in the induced neighborhood of v become cycles containing u-v.
theorem neighborhood_cycle_lower (a : Adj) (vs : List Nat) (u v d : Nat)
    (hn : vs.Nodup) (hu : u ∈ vs) (hv : v ∈ vs)
    (hir : ∀ x, a x x = false) (hsym : ∀ x y, a x y = a y x)
    (huv : a v u = true) (hd : mindeg a (neighbors a vs v) d) :
    P d ≤ (cycleCodes a vs u v).length + 1 := by
  let ns := neighbors a vs v
  have hns : ns.Nodup := hn.filter _
  have hun : u ∈ ns := List.mem_filter.mpr ⟨hu, huv⟩
  let ps := suffixes a ns u d
  let nonempty := ps.filter (fun p => p != [])
  have hpn : ps.Nodup := suffixes_nodup a ns u d hns
  have hnil : [] ∈ ps := (suffixes_mem_iff a ns u d []).mpr (by simp [validSuffix])
  have hlen : ps.length = nonempty.length + 1 := by
    change ps.length = (ps.filter (· != [])).length + 1
    rw [← hpn.erase_eq_filter]
    rw [List.length_erase_of_mem hnil]
    have hpos : 0 < ps.length := List.length_pos_iff.mpr (by intro h; rw [h] at hnil; contradiction)
    omega
  let imgs := nonempty.map (fun p => p ++ [v])
  have himg : imgs.Nodup := by
    change List.Pairwise (· ≠ ·) _
    apply List.Pairwise.map (R := fun x y : List Nat => x ≠ y)
    · intro x y hne he
      exact hne ((List.append_singleton_inj.mp he).1)
    · exact hpn.filter _
  have hsub : ∀ p ∈ imgs, p ∈ cycleCodes a vs u v := by
    intro p hp
    rcases List.mem_map.mp hp with ⟨q, hq, rfl⟩
    have hq' := List.mem_filter.mp hq
    have hqne : q ≠ [] := by simpa using hq'.2
    have hqv := ((suffixes_mem_iff a ns u d q).mp hq'.1).1
    have hqnodup := validSuffix_nodup a ns u q hns hqv
    have hqmem : ∀ x ∈ u :: q, x ∈ ns := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hun
      · exact validSuffix_vertices a ns u q hqv x hx
    have hvn : v ∉ ns := by
      intro h; have h' := (List.mem_filter.mp h).2; simp [hir v] at h'
    have hnd : (u :: (q ++ [v])).Nodup := by
      change ((u :: q) ++ [v]).Nodup
      apply List.nodup_append.mpr
      refine ⟨hqnodup, by simp, ?_⟩
      intro x hx y hy he
      have hy' : y = v := by simpa using hy
      subst y; subst x
      exact hvn (hqmem v hx)
    have hchain := chain_append_anchor a u v q (validSuffix_chain a ns u q hqv) (by
      intro x hx
      have hh := (List.mem_filter.mp (hqmem x hx)).2
      rwa [hsym x v])
    apply (cycleCodes_mem_iff a vs u v _ hn hu).mpr
    refine ⟨hnd, ?_, hchain, ?_, List.getLast?_concat⟩
    · intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · exact (List.mem_filter.mp (hqmem x (by simp [hx]))).1
      · have he : x = v := by simpa using hx
        simpa [he] using hv
    · have hpos := List.length_pos_iff.mpr hqne
      simp; omega
  have hcount := himg.length_le_of_subset hsub
  have himglen : imgs.length = nonempty.length := List.length_map _
  have hP : P d ≤ ps.length := suffixes_count_lower a ns u d hns hun hir hd
  omega

-- Unordered edge count (count each pair in the list order once).
def edges (a : Adj) : List Nat → Nat
  | [] => 0
  | u :: us => (neighbors a us u).length + edges a us

theorem edges_perm (a : Adj) (hsym : ∀ x y, a x y = a y x)
    {xs ys : List Nat} (h : xs.Perm ys) : edges a xs = edges a ys := by
  induction h with
  | nil => rfl
  | cons u h ih =>
    simp only [edges, ih, neighbors, (h.filter (a u)).length_eq]
  | swap x y l =>
    simp only [edges, neighbors, List.filter_cons]
    rw [hsym y x]
    split <;> (try simp only [List.length_cons]) <;> omega
  | trans _ _ h1 h2 => exact h1.trans h2

def contractAdj (a : Adj) (u v : Nat) : Adj := fun x y =>
  if x = y then false
  else if x = u then a u y || a v y
  else if y = u then a x u || a x v
  else a x y

theorem contract_irrefl (a : Adj) (u v : Nat) : ∀ x, contractAdj a u v x x = false := by
  intro x; simp [contractAdj]

theorem contract_symm (a : Adj) (u v : Nat) (hsym : ∀ x y, a x y = a y x) :
    ∀ x y, contractAdj a u v x y = contractAdj a u v y x := by
  intro x y
  by_cases hxy : x = y
  · subst y; rfl
  · by_cases hx : x = u <;> by_cases hy : y = u
    · subst x; subst y; contradiction
    · subst x
      simp [contractAdj, hxy, Ne.symm hxy, hsym y u, hsym y v]
    · subst y
      simp [contractAdj, hxy, Ne.symm hxy, hsym x u, hsym x v]
    · simp [contractAdj, hxy, Ne.symm hxy, hx, hy, hsym x y]

def commonCount (a : Adj) (vs : List Nat) (u v : Nat) : Nat :=
  (vs.filter (fun x => a u x && a v x)).length

theorem filter_union_count (p q : Nat → Bool) (xs : List Nat) :
    (xs.filter p).length + (xs.filter q).length =
      (xs.filter (fun x => p x || q x)).length +
      (xs.filter (fun x => p x && q x)).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [hp, hq] <;> omega

theorem edges_congr (a b : Adj) (vs : List Nat)
    (h : ∀ x ∈ vs, ∀ y ∈ vs, a x y = b x y) : edges a vs = edges b vs := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    have he : neighbors a xs x = neighbors b xs x := by
      apply List.filter_congr
      intro y hy
      exact h x (by simp) y (by simp [hy])
    have hr := ih (fun x hx y hy => h x (by simp [hx]) y (by simp [hy]))
    simp only [edges, he, hr]

theorem contract_count (a : Adj) (vs : List Nat) (u v : Nat)
    (hn : vs.Nodup) (hu : u ∈ vs) (hv : v ∈ vs) (huv : a u v = true)
    (hir : ∀ x, a x x = false) (hsym : ∀ x y, a x y = a y x) :
    edges a vs = edges (contractAdj a u v) (vs.erase v) + 1 + commonCount a vs u v := by
  have hne : u ≠ v := by intro h; subst v; simp [hir u] at huv
  let rest := (vs.erase v).erase u
  have hu' : u ∈ vs.erase v := hn.mem_erase_iff.mpr ⟨hne, hu⟩
  have hperm1 : vs.Perm (v :: u :: rest) :=
    (List.perm_cons_erase hv).trans ((List.perm_cons_erase hu').cons v)
  have hperm2 : (vs.erase v).Perm (u :: rest) := List.perm_cons_erase hu'
  have hr : ∀ x ∈ rest, x ≠ u ∧ x ≠ v := by
    intro x hx
    have h1 := (hn.erase v).mem_erase_iff.mp hx
    have h2 := hn.mem_erase_iff.mp h1.2
    exact ⟨h1.1, h2.1⟩
  rw [edges_perm a hsym hperm1, edges_perm _ (contract_symm a u v hsym) hperm2]
  have hcommon : commonCount a vs u v = commonCount a rest u v := by
    unfold commonCount
    rw [(hperm1.filter (fun x => a u x && a v x)).length_eq]
    simp [hir u, hir v]
  have hvr : a v u = true := by rwa [hsym v u]
  have hnew : neighbors (contractAdj a u v) rest u =
      rest.filter (fun x => a u x || a v x) := by
    apply List.filter_congr
    intro x hx
    simp [contractAdj, Ne.symm (hr x hx).1]
  have he : edges (contractAdj a u v) rest = edges a rest := by
    apply edges_congr
    intro x hx y hy
    by_cases hxy : x = y
    · subst y; simp [contractAdj, hir x]
    · simp [contractAdj, hxy, (hr x hx).1, (hr y hy).1]
  have hcount := filter_union_count (a u) (a v) rest
  simp only [edges, hnew, he, hcommon]
  unfold commonCount neighbors
  simp only [List.filter_cons, hvr, ite_true, List.length_cons]
  omega

def KCactus (a : Adj) (vs : List Nat) (k : Nat) : Prop :=
  ∀ u ∈ vs, ∀ v ∈ vs, a u v = true → (cycleCodes a vs u v).length ≤ k

theorem common_neighborhood_degree (a : Adj) (vs : List Nat) (v w : Nat) :
    (neighbors a (neighbors a vs v) w).length = commonCount a vs v w := by
  simp [neighbors, commonCount, List.filter_filter, Bool.and_comm]

theorem exists_edge_of_pos (a : Adj) (vs : List Nat) (h : 0 < edges a vs) :
    ∃ u ∈ vs, ∃ v ∈ vs, a u v = true := by
  induction vs with
  | nil => simp [edges] at h
  | cons u us ih =>
    by_cases h0 : (neighbors a us u).length = 0
    · have h' : 0 < edges a us := by simpa [edges, h0] using h
      rcases ih h' with ⟨x, hx, y, hy, hxy⟩
      exact ⟨x, by simp [hx], y, by simp [hy], hxy⟩
    · have hne : neighbors a us u ≠ [] := by intro hh; simp [hh] at h0
      cases hns : neighbors a us u with
      | nil => contradiction
      | cons v rest =>
        have hv : v ∈ neighbors a us u := by simp [hns]
        exact ⟨u, by simp, v, by simp [(List.mem_filter.mp hv).1], (List.mem_filter.mp hv).2⟩

theorem low_common_edge (a : Adj) (vs : List Nat) (k d : Nat)
    (hn : vs.Nodup) (hir : ∀ x, a x x = false) (hsym : ∀ x y, a x y = a y x)
    (hk : KCactus a vs k) (hP : k+1 < P d) (he : 0 < edges a vs) :
    ∃ u ∈ vs, ∃ v ∈ vs, a u v = true ∧ commonCount a vs u v < d := by
  by_cases h : ∃ u ∈ vs, ∃ v ∈ vs, a u v = true ∧ commonCount a vs u v < d
  · exact h
  · exfalso
    rcases exists_edge_of_pos a vs he with ⟨u, hu, v, hv, huv⟩
    have hd : mindeg a (neighbors a vs u) d := by
      intro w hw
      have hw' := List.mem_filter.mp hw
      rw [common_neighborhood_degree]
      by_cases hlt : commonCount a vs u w < d
      · exact False.elim (h ⟨u, hu, w, hw'.1, hw'.2, hlt⟩)
      · omega
    have hcycles := neighborhood_cycle_lower a vs v u d hn hv hu hir hsym huv hd
    have hcap := hk v hv u hu (by rwa [hsym v u])
    omega

-- Graph-theoretic contraction closure will be proved below. This predicate is
-- the exact operation, not a stronger vertex-deletion or connectivity axiom.
def ContractionClosed (k : Nat) : Prop :=
  ∀ (a : Adj) (vs : List Nat) (u v : Nat),
    vs.Nodup → (∀ x, a x x = false) → (∀ x y, a x y = a y x) →
    u ∈ vs → v ∈ vs → a u v = true → KCactus a vs k →
    KCactus (contractAdj a u v) (vs.erase v) k

theorem density_bound_of_closed (k d : Nat) (hP : k+1 < P d) (hclosed : ContractionClosed k)
    (a : Adj) (vs : List Nat) (hn : vs.Nodup) (hir : ∀ x, a x x = false)
    (hsym : ∀ x y, a x y = a y x) (hk : KCactus a vs k) :
    edges a vs ≤ d * (vs.length - 1) := by
  by_cases he : edges a vs = 0
  · omega
  · rcases low_common_edge a vs k d hn hir hsym hk hP (by omega) with
      ⟨u, hu, v, hv, huv, hc⟩
    have hne : u ≠ v := by intro h; subst v; simp [hir u] at huv
    have hvs : 2 ≤ vs.length := by
      have hnd : [u,v].Nodup := by simp [hne]
      have hle := hnd.length_le_of_subset (l₂ := vs) (by intro x hx; simp at hx; rcases hx with rfl | rfl <;> assumption)
      simpa using hle
    have hnew := density_bound_of_closed k d hP hclosed (contractAdj a u v) (vs.erase v)
      (hn.erase v) (contract_irrefl a u v) (contract_symm a u v hsym)
      (hclosed a vs u v hn hir hsym hu hv huv hk)
    have hcnt := contract_count a vs u v hn hu hv huv hir hsym
    have hlen := List.length_erase_of_mem hv
    have hmul : d * (vs.length - 1) = d * ((vs.erase v).length - 1) + d := by
      have h' : vs.length - 1 = ((vs.erase v).length - 1) + 1 := by omega
      rw [h', Nat.mul_add, Nat.mul_one]
    omega
termination_by vs.length
decreasing_by simp [List.length_erase_of_mem hv]; omega

-- Deterministic cycle lifting across one contraction.
-- u is the surviving label, v the removed label.
def rep (a : Adj) (u v z : Nat) : Nat := if a u z then u else v

def endpoint (a : Adj) (u v z other : Nat) : Nat := if z = u then rep a u v other else z

def block (a : Adj) (u v prev z next : Nat) : List Nat :=
  if z = u then
    let l := rep a u v prev
    let r := rep a u v next
    if l = r then [l] else [l, r]
  else [z]

def expand (a : Adj) (u v prev after : Nat) : List Nat → List Nat
  | [] => []
  | z :: zs => block a u v prev z (zs.headD after) ++ expand a u v z after zs

def project (u v z : Nat) : Nat := if z = v then u else z

theorem rep_cases (a : Adj) (u v z : Nat) : rep a u v z = u ∨ rep a u v z = v := by
  unfold rep; split <;> simp

theorem block_head (a : Adj) (u v prev z next : Nat) :
    (block a u v prev z next).head? = some (endpoint a u v z prev) := by
  unfold block endpoint
  split <;> simp
  split <;> rfl

theorem block_last (a : Adj) (u v prev z next : Nat) :
    (block a u v prev z next).getLast? = some (endpoint a u v z next) := by
  unfold block endpoint
  split <;> simp
  split <;> rename_i h
  · simpa using h
  · rfl

theorem block_nodup (a : Adj) (u v prev z next : Nat) :
    (block a u v prev z next).Nodup := by
  unfold block
  split <;> simp
  split <;> rename_i h
  · simp
  · simpa using h

theorem block_nonempty (a : Adj) (u v prev z next : Nat) :
    block a u v prev z next ≠ [] := by
  intro h; have hh := block_head a u v prev z next; simp [h] at hh

theorem block_projection (a : Adj) (u v prev z next : Nat) (hz : z ≠ v) :
    ∀ x ∈ block a u v prev z next, project u v x = z := by
  intro x hx
  unfold block at hx
  by_cases hu : z = u
  · simp only [hu, ite_true] at hx
    subst z
    have hl := rep_cases a u v prev
    have hr := rep_cases a u v next
    split at hx
    · have he : x = rep a u v prev := by simpa using hx
      subst x
      rcases hl with h | h <;> simp [h, project, hz]
    · simp at hx
      rcases hx with rfl | rfl
      · rcases hl with h | h <;> simp [h, project, hz]
      · rcases hr with h | h <;> simp [h, project, hz]
  · simp [hu] at hx
    subst x
    simp [project, hz]

theorem block_vertices (a : Adj) (u v prev z next : Nat) (vs : List Nat)
    (hu : u ∈ vs) (hv : v ∈ vs) (hz : z ∈ vs) :
    ∀ x ∈ block a u v prev z next, x ∈ vs := by
  intro x hx
  unfold block at hx
  by_cases h : z = u
  · simp only [h, ite_true] at hx
    have hl := rep_cases a u v prev
    have hr := rep_cases a u v next
    split at hx
    · have he : x = rep a u v prev := by simpa using hx
      subst x; rcases hl with hh | hh <;> simpa [hh]
    · simp at hx
      rcases hx with rfl | rfl
      · rcases hl with hh | hh <;> simpa [hh]
      · rcases hr with hh | hh <;> simpa [hh]
  · simp [h] at hx
    simpa [hx] using hz

theorem expand_head (a : Adj) (u v prev after z : Nat) (zs : List Nat) :
    (expand a u v prev after (z :: zs)).head? = some (endpoint a u v z prev) := by
  simp [expand, List.head?_append, block_head]

theorem expand_nonempty (a : Adj) (u v prev after : Nat) (xs : List Nat) (h : xs ≠ []) :
    expand a u v prev after xs ≠ [] := by
  cases xs with
  | nil => contradiction
  | cons z zs =>
    intro he
    have hh := expand_head a u v prev after z zs
    simp [he] at hh

theorem expand_last (a : Adj) (u v prev after : Nat) (xs : List Nat) (z : Nat)
    (hl : xs.getLast? = some z) :
    (expand a u v prev after xs).getLast? = some (endpoint a u v z after) := by
  induction xs generalizing prev with
  | nil => contradiction
  | cons w ws ih =>
    cases ws with
    | nil =>
      have he : w = z := by simpa using hl
      subst w; simp [expand, block_last]
    | cons w' ws' =>
      have hl' : (w'::ws').getLast? = some z := by simpa using hl
      have hh := ih w hl'
      rw [expand, List.getLast?_append, hh]; rfl

theorem expand_projection (a : Adj) (u v prev after : Nat) (xs : List Nat)
    (hv : v ∉ xs) : ∀ x ∈ expand a u v prev after xs, project u v x ∈ xs := by
  induction xs generalizing prev with
  | nil => simp [expand]
  | cons z zs ih =>
    intro x hx
    have hvz : z ≠ v := by intro he; subst z; exact hv (by simp)
    have hvzs : v ∉ zs := by intro h; exact hv (by simp [h])
    simp only [expand, List.mem_append] at hx
    rcases hx with hx | hx
    · have hh := block_projection a u v prev z (zs.headD after) hvz x hx
      simp [hh]
    · have hh := ih z hvzs x hx
      simp [hh]

theorem expand_vertices (a : Adj) (u v prev after : Nat) (xs vs : List Nat)
    (hu : u ∈ vs) (hv : v ∈ vs) (h : ∀ x ∈ xs, x ∈ vs) :
    ∀ x ∈ expand a u v prev after xs, x ∈ vs := by
  induction xs generalizing prev with
  | nil => simp [expand]
  | cons z zs ih =>
    intro x hx
    simp only [expand, List.mem_append] at hx
    rcases hx with hx | hx
    · exact block_vertices a u v prev z (zs.headD after) vs hu hv (h z (by simp)) x hx
    · exact ih z (fun w hw => h w (by simp [hw])) x hx

theorem expand_nodup (a : Adj) (u v prev after : Nat) (xs : List Nat)
    (hn : xs.Nodup) (hv : v ∉ xs) : (expand a u v prev after xs).Nodup := by
  induction xs generalizing prev with
  | nil => simp [expand]
  | cons z zs ih =>
    have hn' := List.nodup_cons.mp hn
    have hvz : z ≠ v := by intro he; subst z; exact hv (by simp)
    have hvzs : v ∉ zs := by intro h; exact hv (by simp [h])
    rw [expand, List.nodup_append]
    refine ⟨block_nodup a u v prev z (zs.headD after), ih z hn'.2 hvzs, ?_⟩
    intro x hx y hy he
    subst y
    have hp := block_projection a u v prev z (zs.headD after) hvz x hx
    have hq := expand_projection a u v z after zs hvzs x hy
    rw [hp] at hq
    exact hn'.1 hq

theorem expand_length_lower (a : Adj) (u v prev after : Nat) (xs : List Nat) :
    xs.length ≤ (expand a u v prev after xs).length := by
  induction xs generalizing prev with
  | nil => simp [expand]
  | cons z zs ih =>
    have hh : 0 < (block a u v prev z (zs.headD after)).length :=
      List.length_pos_iff.mpr (block_nonempty a u v prev z (zs.headD after))
    simp only [List.length_cons, expand, List.length_append]
    have h := ih z
    omega

def walk (a : Adj) : List Nat → Prop
  | [] => True
  | x :: xs => chain a x xs

theorem chain_join (a : Adj) (x : Nat) (xs ys : List Nat) (l r : Nat)
    (hxs : chain a x xs) (hys : walk a ys)
    (hl : (x::xs).getLast? = some l) (hr : ys.head? = some r)
    (he : a l r = true) : chain a x (xs ++ ys) := by
  induction xs generalizing x with
  | nil =>
    have hx : x = l := by simpa using hl
    subst x
    cases ys with
    | nil => contradiction
    | cons y ys =>
      have hy : y = r := by simpa using hr
      subst y
      exact ⟨he, hys⟩
  | cons y ys ih =>
    have hh : (y::ys).getLast? = some l := by simpa using hl
    exact ⟨hxs.1, ih y hxs.2 hh⟩

theorem walk_join (a : Adj) (xs ys : List Nat) (l r : Nat)
    (hxs : walk a xs) (hys : walk a ys)
    (hl : xs.getLast? = some l) (hr : ys.head? = some r)
    (he : a l r = true) : walk a (xs ++ ys) := by
  cases xs with
  | nil => contradiction
  | cons x xs => exact chain_join a x xs ys l r hxs hys hl hr he

theorem endpoint_edge (a : Adj) (u v x y : Nat)
    (hsym : ∀ i j, a i j = a j i) (hxv : x ≠ v) (hyv : y ≠ v)
    (h : contractAdj a u v x y = true) :
    a (endpoint a u v x y) (endpoint a u v y x) = true := by
  have hxy : x ≠ y := by intro hh; subst y; simp [contractAdj] at h
  by_cases hx : x = u <;> by_cases hy : y = u
  · subst x; subst y; contradiction
  · subst x
    simp only [contractAdj, hxy, ite_false, ite_true, Bool.or_eq_true] at h
    simp only [endpoint, ite_true, hy, ite_false, rep]
    cases h1 : a u y with
    | false => simp; exact h.resolve_left (by simp [h1])
    | true => simp; exact h1
  · subst y
    simp only [contractAdj, hxy, ite_false, ite_true, Bool.or_eq_true] at h
    simp only [endpoint, hx, ite_false, ite_true, rep]
    cases h1 : a u x with
    | false =>
      have h2 : a x u = false := by rwa [hsym x u]
      simp; exact h.resolve_left (by simp [h2])
    | true => simpa using hsym x u ▸ h1
  · simp [contractAdj, hxy, hx, hy] at h
    simpa [endpoint, hx, hy] using h

theorem block_walk (a : Adj) (u v prev z next : Nat)
    (huv : a u v = true) (hsym : ∀ x y, a x y = a y x) : walk a (block a u v prev z next) := by
  unfold block
  by_cases h : z = u
  · simp only [h, ite_true]
    split
    · trivial
    · rename_i hne
      change a (rep a u v prev) (rep a u v next) = true ∧ True
      have hl := rep_cases a u v prev
      have hr := rep_cases a u v next
      rcases hl with hl | hl <;> rcases hr with hr | hr
      · exact False.elim (hne (hl.trans hr.symm))
      · simp [hl, hr, huv]
      · simp [hl, hr, hsym v u, huv]
      · exact False.elim (hne (hl.trans hr.symm))
  · simp [h, walk, chain]

theorem expand_walk (a : Adj) (u v prev after : Nat) (xs : List Nat)
    (huv : a u v = true) (hsym : ∀ x y, a x y = a y x)
    (hv : v ∉ xs) (hw : walk (contractAdj a u v) xs) :
    walk a (expand a u v prev after xs) := by
  induction xs generalizing prev with
  | nil => trivial
  | cons z zs ih =>
    have hblock := block_walk a u v prev z (zs.headD after) huv hsym
    cases zs with
    | nil => simpa [expand] using hblock
    | cons w ws =>
      have hvz : z ≠ v := by intro he; subst z; exact hv (by simp)
      have hvw : w ≠ v := by intro he; subst w; exact hv (by simp)
      have hvrest : v ∉ w::ws := by intro h; exact hv (by simp [h])
      have hw' : contractAdj a u v z w = true ∧ chain (contractAdj a u v) w ws := hw
      have hrest := ih z hvrest hw'.2
      have hleft := block_last a u v prev z w
      have hright := expand_head a u v z after w ws
      have he := endpoint_edge a u v z w hsym hvz hvw hw'.1
      rw [expand]
      exact walk_join a _ _ _ _ hblock hrest hleft hright he

-- Collapse a maximal run of the two merged labels to one surviving label.
-- The flag says that the previous label was one of u,v.
def collapse (u v : Nat) : Bool → List Nat → List Nat
  | _, [] => []
  | flag, x :: xs =>
    if x = u ∨ x = v then
      if flag then collapse u v true xs else u :: collapse u v true xs
    else x :: collapse u v false xs

theorem collapse_merged_block (a : Adj) (u v prev next : Nat) (rest : List Nat) :
    collapse u v false (block a u v prev u next ++ rest) = u :: collapse u v true rest := by
  simp only [block, ite_true]
  split
  · have hl := rep_cases a u v prev
    simp only [List.singleton_append, collapse, hl, ite_true, Bool.false_eq_true, ite_false]
  · have hl := rep_cases a u v prev
    have hr := rep_cases a u v next
    simp only [List.cons_append, List.nil_append, collapse, hl, hr, ite_true, Bool.false_eq_true, ite_false]

theorem collapse_expand (a : Adj) (u v prev after : Nat) (xs : List Nat) (flag : Bool)
    (hn : xs.Nodup) (hv : v ∉ xs) (hf : flag = true → u ∉ xs) :
    collapse u v flag (expand a u v prev after xs) = xs := by
  induction xs generalizing prev flag with
  | nil => rfl
  | cons z zs ih =>
    have hn' := List.nodup_cons.mp hn
    have hvz : z ≠ v := by intro h; subst z; exact hv (by simp)
    have hvzs : v ∉ zs := by intro h; exact hv (by simp [h])
    by_cases hz : z = u
    · subst z
      have hflag : flag = false := by
        cases flag
        · rfl
        · exact False.elim (hf rfl (by simp))
      subst flag
      rw [expand, collapse_merged_block, ih u true hn'.2 hvzs (fun _ => hn'.1)]
    · rw [expand]
      simp only [block, hz, ite_false, List.singleton_append, collapse, hvz, or_self]
      rw [ih z false hn'.2 hvzs (by simp)]

theorem lift_one_cycle (a : Adj) (vs : List Nat) (u v x y : Nat) (p : List Nat)
    (hn : vs.Nodup) (hu : u ∈ vs) (hv : v ∈ vs)
    (_hir : ∀ i, a i i = false) (hsym : ∀ i j, a i j = a j i)
    (huv : a u v = true) (hx : x ∈ vs.erase v) (_hy : y ∈ vs.erase v)
    (hxy : contractAdj a u v x y = true)
    (hp : p ∈ cycleCodes (contractAdj a u v) (vs.erase v) x y) :
    (expand a u v y x (x :: p)).tail ∈
      cycleCodes a vs (endpoint a u v x y) (endpoint a u v y x) := by
  have hp' := (cycleCodes_mem_iff _ _ _ _ p (hn.erase v) hx).mp hp
  let xs := x :: p
  let ys := expand a u v y x xs
  let x0 := endpoint a u v x y
  let y0 := endpoint a u v y x
  have hxs : ∀ w ∈ xs, w ∈ vs.erase v := by
    intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact hx
    · exact hp'.2.1 w hw
  have hvxs : v ∉ xs := fun h => hn.not_mem_erase (hxs v h)
  have hyn : ys.Nodup := expand_nodup a u v y x xs hp'.1 hvxs
  have hym : ∀ w ∈ ys, w ∈ vs := expand_vertices a u v y x xs vs hu hv (by
    intro w hw; exact List.mem_of_mem_erase (hxs w hw))
  have hyw : walk a ys := expand_walk a u v y x xs huv hsym hvxs hp'.2.2.1
  have hylen : 3 ≤ ys.length := by
    have hlen := expand_length_lower a u v y x xs
    have hplen := hp'.2.2.2.1
    change xs.length ≤ ys.length at hlen
    change p.length + 1 ≤ ys.length at hlen
    omega
  have hyhead : ys.head? = some x0 := expand_head a u v y x x p
  have hpne : p ≠ [] := by intro hh; subst p; simp at hp'
  have hxlast : xs.getLast? = some y := by
    change (x::p).getLast? = some y
    rw [List.getLast?_cons_of_ne_nil hpne]
    exact hp'.2.2.2.2
  have hylast : ys.getLast? = some y0 := expand_last a u v y x xs y hxlast
  have hycons : ys = x0 :: ys.tail := by
    cases hh : ys with
    | nil => rw [hh] at hyhead; contradiction
    | cons w ws =>
      have he : w = x0 := by simpa [hh] using hyhead
      simp [he]
  have hx0 : x0 ∈ vs := hym x0 (by rw [hycons]; simp)
  change ys.tail ∈ cycleCodes a vs x0 y0
  apply (cycleCodes_mem_iff a vs x0 y0 _ hn hx0).mpr
  have hl := congrArg List.length hycons
  simp only [List.length_cons] at hl
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [← hycons]; exact hyn
  · intro w hw
    apply hym w
    rw [hycons]; simp [hw]
  · rw [hycons] at hyw
    exact hyw
  · omega
  · have htail : ys.tail ≠ [] := by
      intro he
      simp [he] at hl
      omega
    have he := (congrArg List.getLast? hycons).symm.trans hylast
    rw [List.getLast?_cons_of_ne_nil htail] at he
    exact he

theorem list_eq_cons_tail_of_head {α : Type} (xs : List α) (x : α)
    (h : xs.head? = some x) : xs = x :: xs.tail := by
  cases xs with
  | nil => contradiction
  | cons y ys => have he : y = x := by simpa using h
                 simp [he]

theorem endpoint_mem (a : Adj) (vs : List Nat) (u v x y : Nat)
    (hu : u ∈ vs) (hv : v ∈ vs) (hx : x ∈ vs) :
    endpoint a u v x y ∈ vs := by
  unfold endpoint
  split
  · rcases rep_cases a u v y with h | h <;> simpa [h]
  · exact hx

theorem contraction_closed (k : Nat) : ContractionClosed k := by
  intro a vs u v hn hir hsym hu hv huv hk x hx y hy hxy
  let cs := cycleCodes (contractAdj a u v) (vs.erase v) x y
  let lift := fun p : List Nat => (expand a u v y x (x :: p)).tail
  let images := cs.map lift
  let x0 := endpoint a u v x y
  let y0 := endpoint a u v y x
  have hxn : x ≠ v := (hn.mem_erase_iff.mp hx).1
  have hyn : y ≠ v := (hn.mem_erase_iff.mp hy).1
  have hsub : ∀ p ∈ images, p ∈ cycleCodes a vs x0 y0 := by
    intro p hp
    rcases List.mem_map.mp hp with ⟨q, hq, rfl⟩
    exact lift_one_cycle a vs u v x y q hn hu hv hir hsym huv hx hy hxy hq
  have hinj : ∀ p ∈ cs, ∀ q ∈ cs, lift p = lift q → p = q := by
    intro p hp q hq he
    have hp' := (cycleCodes_mem_iff _ _ _ _ p (hn.erase v) hx).mp hp
    have hq' := (cycleCodes_mem_iff _ _ _ _ q (hn.erase v) hx).mp hq
    have hvp : v ∉ x :: p := by
      intro h; rcases List.mem_cons.mp h with h | h
      · exact hxn h.symm
      · exact hn.not_mem_erase (hp'.2.1 v h)
    have hvq : v ∉ x :: q := by
      intro h; rcases List.mem_cons.mp h with h | h
      · exact hxn h.symm
      · exact hn.not_mem_erase (hq'.2.1 v h)
    have hc1 := collapse_expand a u v y x (x::p) false hp'.1 hvp (by simp)
    have hc2 := collapse_expand a u v y x (x::q) false hq'.1 hvq (by simp)
    have hh1 := list_eq_cons_tail_of_head _ _ (expand_head a u v y x x p)
    have hh2 := list_eq_cons_tail_of_head _ _ (expand_head a u v y x x q)
    have hs : expand a u v y x (x::p) = expand a u v y x (x::q) :=
      hh1.trans ((congrArg (List.cons x0) he).trans hh2.symm)
    have hf := congrArg (collapse u v false) hs
    rw [hc1, hc2] at hf
    exact (List.cons.inj hf).2
  have hncs : cs.Nodup := cycleCodes_nodup _ _ _ _ (hn.erase v)
  have himg : images.Nodup := by
    change List.Pairwise (· ≠ ·) (cs.map lift)
    rw [List.pairwise_map]
    apply hncs.imp_of_mem
    intro p q hp hq hne he
    exact hne (hinj p hp q hq he)
  have hcap := hk x0 (endpoint_mem a vs u v x y hu hv (List.mem_of_mem_erase hx))
    y0 (endpoint_mem a vs u v y x hu hv (List.mem_of_mem_erase hy))
    (endpoint_edge a u v x y hsym hxn hyn hxy)
  have hcount := himg.length_le_of_subset hsub
  have hlen : images.length = cs.length := List.length_map _
  change cs.length ≤ k
  omega

theorem density_bound (a : Adj) (vs : List Nat) (k d : Nat)
    (hn : vs.Nodup) (hir : ∀ x, a x x = false) (hsym : ∀ x y, a x y = a y x)
    (hk : KCactus a vs k) (hP : k+1 < P d) :
    edges a vs ≤ d * (vs.length - 1) :=
  density_bound_of_closed k d hP (contraction_closed k) a vs hn hir hsym hk

-- Factorial-scale growth; the asymptotic inversion uses ordinary real analysis.
def fact : Nat → Nat
  | 0 => 1
  | d+1 => (d+1) * fact d

theorem P_factorial_lower (d : Nat) : fact d ≤ P d := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [fact, P]
    have h := Nat.mul_le_mul_left (d+1) ih
    omega

theorem P_factorial_upper (d : Nat) : P d + 1 ≤ 3 * fact d := by
  induction d with
  | zero => decide
  | succ d ih =>
    cases d with
    | zero => decide
    | succ d =>
      rw [fact, P]
      change 1 + (d+2)*P (d+1) + 1 ≤ 3 * ((d+2)*fact (d+1))
      have h := Nat.mul_le_mul_left (d+2) ih
      rw [Nat.mul_add, Nat.mul_one] at h
      rw [← Nat.mul_assoc, Nat.mul_comm (d+2) 3, Nat.mul_assoc] at h
      omega

theorem P_pos (d : Nat) : 1 ≤ P d := by cases d <;> simp [P]

theorem P_strict_step (d : Nat) : P d < P (d+1) := by
  rw [P]
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem P_linear_lower (d : Nat) : d+1 ≤ P d := by
  induction d with
  | zero => decide
  | succ d ih => have h := P_strict_step d; omega

end CactusMinor43

#print axioms CactusMinor43.suffixes_count_lower
#print axioms CactusMinor43.cycleCodes_mem_iff
#print axioms CactusMinor43.neighborhood_cycle_lower
#print axioms CactusMinor43.contract_count
#print axioms CactusMinor43.contraction_closed
#print axioms CactusMinor43.density_bound
#print axioms CactusMinor43.P_factorial_lower
#print axioms CactusMinor43.P_factorial_upper

