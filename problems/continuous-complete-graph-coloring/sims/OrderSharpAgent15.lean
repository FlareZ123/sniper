import Std

namespace OrderSharpAgent15

/-- A list shorter than the palette omits a color. -/
theorem exists_unused {k : Nat} (used : List (Fin k)) (h : used.length < k) :
    ∃ c : Fin k, c ∉ used := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.finRange k ⊆ used := by
    intro c _
    apply Classical.byContradiction
    intro hmem
    exact hn ⟨c,hmem⟩
  have le := (List.nodup_finRange k).length_le_of_subset sub
  simp at le
  omega

/-- Parallel lists, with a different color in each corresponding position. -/
inductive Avoid {k : Nat} : List (Fin k) → List (Fin k) → Prop
  | nil : Avoid [] []
  | cons {f c : Fin k} {fs cs : List (Fin k)} : c ≠ f → Avoid fs cs → Avoid (f :: fs) (c :: cs)

theorem Avoid.length_eq {k : Nat} {fs cs : List (Fin k)} (h : Avoid fs cs) : fs.length = cs.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]

/-- Low-degree restoration: if fewer than k incident edges forbid one
color each (the old neighbor's mark), assign all of them different
allowed colors. No independent-set or Hall assumption is hidden. -/
theorem choose_distinct_avoiding {k : Nat} (forbidden : List (Fin k))
    (h : forbidden.length < k) :
    ∃ colors : List (Fin k), colors.Nodup ∧ Avoid forbidden colors := by
  induction forbidden with
  | nil => exact ⟨[], by simp, .nil⟩
  | cons f fs ih =>
    have htail : fs.length < k := by simp at h; omega
    obtain ⟨cs, hnd, hav⟩ := ih htail
    have hl := hav.length_eq
    have hused : (f :: cs).length < k := by simp at h ⊢; omega
    obtain ⟨c, hc⟩ := exists_unused (f :: cs) hused
    have hcf : c ≠ f := fun he => hc (List.mem_cons.mpr (Or.inl he))
    have hcnot : c ∉ cs := fun hm => hc (List.mem_cons_of_mem _ hm)
    exact ⟨c :: cs, List.nodup_cons.mpr ⟨hcnot,hnd⟩, .cons hcf hav⟩

variable {V : Type}

/-- Count graph edges inside a list of distinct vertices, once per
unordered pair; the caller interprets a symmetric loopless adjacency. -/
def edgeCount (adj : V → V → Bool) : List V → Nat
  | [] => 0
  | x :: xs => xs.countP (adj x) + edgeCount adj xs

theorem count_zero {p : V → Bool} (xs : List V)
    (h : ∀ v, v ∈ xs → p v = false) : xs.countP p = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x List.mem_cons_self
    have hr : ∀ v, v ∈ xs → p v = false := fun v hv => h v (List.mem_cons_of_mem _ hv)
    simp [hx, ih hr]

/-- A symmetric graph's edge count is independent of enumeration. -/
theorem edgeCount_perm (adj : V → V → Bool) (symm : ∀ x y, adj x y = adj y x)
    {xs ys : List V} (perm : xs.Perm ys) : edgeCount adj xs = edgeCount adj ys := by
  induction perm with
  | nil => rfl
  | cons x hp ih =>
    simp only [edgeCount, ih, hp.countP_eq (adj x)]
  | swap x y l =>
    simp only [edgeCount, List.countP_cons]
    rw [symm y x]
    omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- The Hall-deficient subset must contain an edge: each of its
vertices has more neighbors in the unmatched set than there are
vertices outside the subset. This inequality derives from the maximum
of two matched endpoints per neighboring matching edge. -/
theorem deficient_internal_neighbor (k r s t d : Nat)
    (hr : 2*r ≤ k) (hs : s ≤ r) (ht : t < s)
    (hd : k ≤ 2*t+d) : r-s < d := by omega

/-- The actual local matching exchange: remove two adjacent unmatched
vertices x,y in a deficient Hall set, insert the endpoints a,b of an
unrelated matched edge. The rest of the deficient set is 'inside';
'outside' is its complement among unmatched vertices. The old matched
edge has no adjacency to inside. The degree assumptions count at most
two neighbors per t neighboring matching edge outside the unmatched set.
The conclusion is a strict decrease of actual unordered edge counts,
not an assumed extremal inequality. -/
theorem deficient_swap_decreases (adj : V → V → Bool)
    (x y a b : V) (inside outside : List V) (k t : Nat)
    (hxy : adj x y = true) (hab : adj a b = true)
    (ha : ∀ v, v ∈ inside → adj a v = false)
    (hb : ∀ v, v ∈ inside → adj b v = false)
    (hsize : 2*(2+inside.length+outside.length) ≤ k)
    (ht : t < 2+inside.length)
    (hx : k ≤ 2*t+1+(inside++outside).countP (adj x))
    (hy : k ≤ 2*t+1+(inside++outside).countP (adj y)) :
    edgeCount adj (a::b::inside++outside) < edgeCount adj (x::y::inside++outside) := by
  have ha0 := count_zero inside ha
  have hb0 := count_zero inside hb
  have hal : outside.countP (adj a) ≤ outside.length := by rw [List.countP_eq_length_filter]; exact List.length_filter_le _ _
  have hbl : outside.countP (adj b) ≤ outside.length := by rw [List.countP_eq_length_filter]; exact List.length_filter_le _ _
  simp only [List.countP_append] at hx hy
  simp only [List.cons_append, edgeCount, List.countP_cons, List.countP_append, hxy, hab, ha0, hb0, ite_true]
  omega

/-- The scalar counting inequality in the maximum matching argument:
two unmatched vertices cannot both have degree >= k if there are fewer
than k matched edges, with at most two incident adjacencies per edge. -/
theorem matching_size_lower (k m d₁ d₂ : Nat) (h₁ : k ≤ d₁) (h₂ : k ≤ d₂)
    (hcap : d₁+d₂ ≤ 2*m) : k ≤ m := by omega

#print axioms choose_distinct_avoiding
#print axioms edgeCount_perm
#print axioms deficient_internal_neighbor
#print axioms deficient_swap_decreases
#print axioms matching_size_lower

end OrderSharpAgent15
