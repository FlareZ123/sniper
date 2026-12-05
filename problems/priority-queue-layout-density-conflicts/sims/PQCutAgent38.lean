import Std

namespace PQ38

abbrev Cell := Nat × Nat

def diag (c : Cell) : Nat := c.1 + c.2

def base (r d : Nat) : Nat := d + 1 - r

def dc (xs : List Cell) (d : Nat) : Nat :=
  (xs.filter fun c => decide (diag c = d)).length

theorem dc_cons (a : Cell) (xs : List Cell) (d : Nat) :
    dc (a :: xs) d = if diag a = d then dc xs d + 1 else dc xs d := by
  by_cases h : diag a = d <;> simp [dc, h]

theorem dc_mono (a : Cell) (xs : List Cell) (d : Nat) : dc xs d ≤ dc (a :: xs) d := by
  rw [dc_cons]; split <;> omega

theorem nodup_map_on {α β : Type} (f : α → β) (xs : List α)
    (hn : xs.Nodup) (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
      have hab := hi b (List.mem_cons_of_mem _ hb) a (List.mem_cons_self ..) he
      exact hn.1 (hab ▸ hb)
    · exact ih hn.2 (fun b hb c hc => hi b (List.mem_cons_of_mem _ hb) c (List.mem_cons_of_mem _ hc))

theorem diag_capacity (t r d : Nat) (xs : List Cell)
    (hn : xs.Nodup) (hv : ∀ c ∈ xs, c.1 < t ∧ c.2 < r) :
    dc xs d ≤ min t (d+1) - base r d := by
  let ys := xs.filter fun c => decide (diag c = d)
  have hyn : ys.Nodup := hn.sublist (List.filter_sublist ..)
  have hym : ∀ c ∈ ys, diag c = d ∧ c.1 < t ∧ c.2 < r := by
    intro c hc
    have hh := List.mem_filter.mp hc
    exact ⟨of_decide_eq_true hh.2, hv c hh.1⟩
  have hmap : (ys.map Prod.fst).Nodup := nodup_map_on _ _ hyn (by
    intro a ha b hb he
    have hda := (hym a ha).1
    have hdb := (hym b hb).1
    rcases a with ⟨i,j⟩
    rcases b with ⟨u,v⟩
    simp [diag] at he hda hdb ⊢
    omega)
  have hsub : ys.map Prod.fst ⊆ List.range' (base r d) (min t (d+1) - base r d) := by
    intro i hi
    obtain ⟨c, hc, he⟩ := List.mem_map.mp hi
    have hh := hym c hc
    rcases c with ⟨u,v⟩
    simp [diag] at he hh
    rw [List.mem_range'_1]
    simp [base]
    omega
  have hlen := hmap.length_le_of_subset hsub
  simpa [ys, dc] using hlen

def pack (r : Nat) : List Cell → List Cell
  | [] => []
  | c :: cs =>
    let d := diag c
    let i := base r d + dc cs d
    (i, d - i) :: pack r cs

theorem pack_length (r : Nat) (xs : List Cell) : (pack r xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [pack, ih]

theorem pack_invariant (t r k : Nat) (xs : List Cell)
    (hn : xs.Nodup) (hv : ∀ c ∈ xs, c.1 < t ∧ c.2 < r)
    (hk : ∀ d, dc xs d ≤ k) :
    (pack r xs).Nodup ∧
      ∀ c ∈ pack r xs, c.1 < t ∧ c.2 < r ∧
        (c.1 < k ∨ r-k ≤ c.2) ∧ c.1 < base r (diag c) + dc xs (diag c) := by
  induction xs with
  | nil => simp [pack]
  | cons a xs ih =>
    have hnt := (List.nodup_cons.mp hn).2
    have hvt : ∀ c ∈ xs, c.1 < t ∧ c.2 < r := fun c hc => hv c (List.mem_cons_of_mem _ hc)
    have hkt : ∀ d, dc xs d ≤ k := fun d => Nat.le_trans (dc_mono a xs d) (hk d)
    obtain ⟨hp, hi⟩ := ih hnt hvt hkt
    let d := diag a
    let i := base r d + dc xs d
    let b : Cell := (i, d-i)
    have hcount : dc (a::xs) d = dc xs d + 1 := by rw [dc_cons]; simp [d]
    have hcap := diag_capacity t r d (a::xs) hn hv
    have hkd := hk d
    have hbd : diag b = d := by
      simp [diag, b]
      dsimp [i]
      omega
    have hhead : b.1 < t ∧ b.2 < r ∧ (b.1 < k ∨ r-k ≤ b.2) ∧
        b.1 < base r (diag b) + dc (a::xs) (diag b) := by
      rw [hbd]
      simp only [b]
      have hvr := (hv a (List.mem_cons_self ..)).2
      dsimp [i, base] at *
      omega
    change (b :: pack r xs).Nodup ∧ ∀ c ∈ b :: pack r xs, _
    constructor
    · rw [List.nodup_cons]
      refine ⟨?_, hp⟩
      intro hb
      have hbnd := (hi b hb).2.2.2
      rw [hbd] at hbnd
      change base r d + dc xs d < base r d + dc xs d at hbnd
      omega
    · intro c hc
      rcases List.mem_cons.mp hc with he | he
      · subst c; exact hhead
      · obtain ⟨h1,h2,h3,h4⟩ := hi c he
        exact ⟨h1,h2,h3,Nat.lt_of_lt_of_le h4 (Nat.add_le_add_left (dc_mono a xs (diag c)) _)⟩

def rectangle (i n j m : Nat) : List Cell :=
  (List.range' i n).flatMap (fun x => (List.range' j m).map (fun y => (x,y)))

theorem rectangle_length (i n j m : Nat) : (rectangle i n j m).length = n*m := by
  unfold rectangle
  have aux : ∀ (xs : List Nat), (xs.flatMap (fun x => (List.range' j m).map (fun y => (x,y)))).length = xs.length*m := by
    intro xs; induction xs with
    | nil => simp
    | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]
  rw [aux]; simp

theorem mem_rectangle (a : Cell) (i n j m : Nat) :
    a ∈ rectangle i n j m ↔ i ≤ a.1 ∧ a.1 < i+n ∧ j ≤ a.2 ∧ a.2 < j+m := by
  rcases a with ⟨x,y⟩
  simp [rectangle, List.mem_range'_1, List.mem_map]
  omega

theorem rectangular_bound (t r k : Nat) (xs : List Cell)
    (hn : xs.Nodup) (hv : ∀ c ∈ xs, c.1 < t ∧ c.2 < r)
    (hk : ∀ d, dc xs d ≤ k) (hkt : k ≤ t) (hkr : k ≤ r) :
    xs.length ≤ k*(t+r-k) := by
  obtain ⟨hp, hi⟩ := pack_invariant t r k xs hn hv hk
  let cap := rectangle 0 k 0 r ++ rectangle k (t-k) (r-k) k
  have hsub : pack r xs ⊆ cap := by
    intro c hc
    obtain ⟨h1,h2,h3,_⟩ := hi c hc
    simp only [cap, List.mem_append, mem_rectangle]
    by_cases h : c.1 < k
    · left; omega
    · right; omega
  have hlen := hp.length_le_of_subset hsub
  rw [pack_length] at hlen
  have hc : cap.length = k*(t+r-k) := by
    simp only [cap, List.length_append, rectangle_length]
    have he : t+r-k = r+(t-k) := by omega
    rw [he, Nat.mul_add, Nat.mul_comm (t-k) k]
  omega

def descending (c d : Cell) : Prop :=
  (c.1 < d.1 ∧ d.2 < c.2) ∨ (d.1 < c.1 ∧ c.2 < d.2)

theorem diagonal_descending (a b : Cell) (hdiag : diag a = diag b) (hne : a ≠ b) : descending a b := by
  rcases a with ⟨i,j⟩
  rcases b with ⟨u,v⟩
  simp [diag, descending] at *
  omega

theorem diagonal_cap_of_pages (xs : List Cell) (page : Cell → Nat) (k : Nat)
    (hn : xs.Nodup) (hv : ∀ c ∈ xs, page c < k)
    (hp : ∀ a ∈ xs, ∀ b ∈ xs, descending a b → page a ≠ page b) :
    ∀ d, dc xs d ≤ k := by
  intro d
  let ys := xs.filter fun c => decide (diag c = d)
  have hyn : ys.Nodup := hn.sublist (List.filter_sublist ..)
  have hym : ∀ c ∈ ys, c ∈ xs ∧ diag c = d := by
    intro c hc
    have hh := List.mem_filter.mp hc
    exact ⟨hh.1, of_decide_eq_true hh.2⟩
  have hmap : (ys.map page).Nodup := nodup_map_on _ _ hyn (by
    intro a ha b hb he
    by_cases h : a = b
    · exact h
    · exact False.elim (hp a (hym a ha).1 b (hym b hb).1
        (diagonal_descending a b ((hym a ha).2.trans (hym b hb).2.symm) h) he))
  have hsub : ys.map page ⊆ List.range k := by
    intro p hp'
    obtain ⟨c, hc, he⟩ := List.mem_map.mp hp'
    rw [← he, List.mem_range]
    exact hv c (hym c hc).1
  have hlen := hmap.length_le_of_subset hsub
  simpa [ys, dc] using hlen

theorem rectangular_bound_from_pages (t r k : Nat) (xs : List Cell) (page : Cell → Nat)
    (hn : xs.Nodup) (hv : ∀ c ∈ xs, c.1 < t ∧ c.2 < r)
    (hpage : ∀ c ∈ xs, page c < k)
    (hp : ∀ a ∈ xs, ∀ b ∈ xs, descending a b → page a ≠ page b)
    (hkt : k ≤ t) (hkr : k ≤ r) : xs.length ≤ k*(t+r-k) :=
  rectangular_bound t r k xs hn hv (diagonal_cap_of_pages xs page k hn hpage hp) hkt hkr

-- Finite rank encoding: actual real weights may be replaced by their weak-order ranks.
structure Edge where
  l : Nat
  r : Nat
  w : Nat
  id : Nat
  valid : l < r

-- Direct source F.1; e and f may have equal endpoints or equal weights.
def conflict (e f : Edge) : Prop :=
  (e.r < f.r ∧ f.l < e.r ∧ f.w < e.w) ∨
  (f.r < e.r ∧ e.l < f.r ∧ e.w < f.w)

def active (cut : Nat) (e : Edge) : Prop := e.l < cut ∧ cut ≤ e.r

def rankConflict (e f : Edge) : Prop :=
  (e.r < f.r ∧ f.w < e.w) ∨ (f.r < e.r ∧ e.w < f.w)

theorem conflict_symm (e f : Edge) : conflict e f ↔ conflict f e := by
  unfold conflict; omega

theorem common_cut_pair (e f : Edge) (cut : Nat) (he : active cut e) (hf : active cut f) :
    conflict e f ↔ rankConflict e f := by
  unfold conflict rankConflict active at *
  omega

theorem common_cut_for_clique (e : Edge) (xs : List Edge)
    (hmin : ∀ f ∈ xs, e.r ≤ f.r) (hc : ∀ f ∈ xs, conflict e f) :
    ∀ f ∈ e::xs, active e.r f := by
  intro f hf
  rcases List.mem_cons.mp hf with h | h
  · subst f; exact ⟨e.valid, Nat.le_refl _⟩
  · have hm := hmin f h
    have hh := hc f h
    unfold active conflict at *
    omega

theorem clique_at_cut (xs : List Edge) (cut : Nat)
    (ha : ∀ e ∈ xs, active cut e) : xs.Pairwise conflict ↔ xs.Pairwise rankConflict := by
  induction xs with
  | nil => simp
  | cons e xs ih =>
    have he := ha e (List.mem_cons_self ..)
    have ht : ∀ f ∈ xs, active cut f := fun f hf => ha f (List.mem_cons_of_mem _ hf)
    simp only [List.pairwise_cons]
    constructor
    · intro h
      exact ⟨fun f hf => (common_cut_pair e f cut he (ht f hf)).mp (h.1 f hf), (ih ht).mp h.2⟩
    · intro h
      exact ⟨fun f hf => (common_cut_pair e f cut he (ht f hf)).mpr (h.1 f hf), (ih ht).mpr h.2⟩

-- Anchor order (right endpoint, weak weight rank, ID).
def xLess (e f : Edge) : Prop := e.r < f.r ∨
  (e.r = f.r ∧ (e.w < f.w ∨ (e.w = f.w ∧ e.id < f.id)))
-- Height order (weak weight rank, right endpoint, ID).
def hLess (e f : Edge) : Prop := e.w < f.w ∨
  (e.w = f.w ∧ (e.r < f.r ∨ (e.r = f.r ∧ e.id < f.id)))
-- Left-facing L-shapes: start at coordinate l+1/2, anchors in (r,r+1/3).
-- For distinct anchors the x-overlap inequality is exactly l(f)<r(e).
def lIntersection (e f : Edge) : Prop :=
  (xLess e f ∧ f.l < e.r ∧ hLess f e) ∨
  (xLess f e ∧ e.l < f.r ∧ hLess e f)

theorem tie_safe_L_equivalence (e f : Edge) : conflict e f ↔ lIntersection e f := by
  unfold conflict lIntersection xLess hLess
  omega

-- From a crossing cut, choose a representative edge for each occupied (row,weight) cell.
-- Same diagonal implies conflict: active edges and inverse endpoint/weight ranks.
theorem descending_cells_conflict (e f : Edge) (cut : Nat) (he : active cut e) (hf : active cut f)
    (hd : descending (e.r,e.w) (f.r,f.w)) : conflict e f := by
  apply (common_cut_pair e f cut he hf).mpr
  exact hd

-- Exact cut arithmetic with non-truncated lower bounds written by adding the losses.
theorem bipartite_cut_arithmetic (k D n : Nat) (hk : 0 < k)
    (hl : (2*k)*D ≤ n + (2*k)*k) (hu : n ≤ k*(D+k)) : D ≤ 3*k := by
  have hh : k*(2*D) ≤ k*(D+3*k) := by
    have h := Nat.le_trans hl (Nat.add_le_add_right hu ((2*k)*k))
    rw [Nat.mul_comm 2 k, Nat.mul_assoc, Nat.mul_assoc, ← Nat.mul_add] at h
    rw [show D+k+2*k = D+3*k by omega] at h
    exact h
  have hh' : 2*D ≤ D+3*k := Nat.le_of_mul_le_mul_left hh hk
  omega

theorem triangle_free_cut_arithmetic (k D n : Nat) (hk : 0 < k)
    (hl : (2*k)*D ≤ n + (2*k)*k) (hu : n ≤ k*(D+k+1)) : D ≤ 3*k+1 := by
  have hh : k*(2*D) ≤ k*(D+3*k+1) := by
    have h := Nat.le_trans hl (Nat.add_le_add_right hu ((2*k)*k))
    rw [Nat.mul_comm 2 k, Nat.mul_assoc, Nat.mul_assoc, ← Nat.mul_add] at h
    rw [show D+k+1+2*k = D+3*k+1 by omega] at h
    exact h
  have hh' : 2*D ≤ D+3*k+1 := Nat.le_of_mul_le_mul_left hh hk
  omega

theorem general_cut_arithmetic (k D n : Nat) (hk : 0 < k)
    (hl : (2*k)*(D+1) ≤ n + (2*k)*(2*k)) (hu : n ≤ k*(D+k+1)) : D ≤ 5*k-1 := by
  have hh : k*(2*(D+1)) ≤ k*(D+5*k+1) := by
    have h := Nat.le_trans hl (Nat.add_le_add_right hu ((2*k)*(2*k)))
    rw [Nat.mul_comm 2 k, Nat.mul_assoc, Nat.mul_assoc, ← Nat.mul_add] at h
    rw [show D+k+1+2*(k*2) = D+5*k+1 by omega] at h
    exact h
  have hh' : 2*(D+1) ≤ D+5*k+1 := Nat.le_of_mul_le_mul_left hh hk
  omega

#print axioms rectangular_bound_from_pages
#print axioms common_cut_for_clique
#print axioms clique_at_cut
#print axioms tie_safe_L_equivalence
#print axioms descending_cells_conflict
#print axioms bipartite_cut_arithmetic
#print axioms triangle_free_cut_arithmetic
#print axioms general_cut_arithmetic

end PQ38
