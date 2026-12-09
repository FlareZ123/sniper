import Std

namespace SparseWidth22

abbrev Word := List Bool

def A (w : Word) : Nat := w.count true
def B (w : Word) : Nat := w.count false
def wt (w : Word) : Nat := 2 ^ A w

def runs : List Nat → Word
  | [] => []
  | n :: ns => List.replicate n true ++ [false] ++ runs ns

def PrefixFree (ws : List Word) : Prop :=
  ∀ x ∈ ws, ∀ y ∈ ws, x <+: y → x = y

theorem counts_partition (w : Word) : A w + B w = w.length := by
  induction w with
  | nil => simp [A,B]
  | cons h t ih => cases h <;> simp [A,B] at * <;> omega

@[simp] theorem B_append (x y : Word) : B (x ++ y) = B x + B y := by
  simp [B]

@[simp] theorem A_append (x y : Word) : A (x ++ y) = A x + A y := by
  simp [A]

@[simp] theorem B_runs (ns : List Nat) : B (runs ns) = ns.length := by
  induction ns with
  | nil => simp [runs,B]
  | cons n ns ih =>
    simp only [runs, B_append, ih, List.length_cons]
    have h1 : B (List.replicate n true) = 0 := by
      rw [B, List.count_replicate]
      rfl
    have h2 : B [false] = 1 := by decide
    omega

@[simp] theorem len_runs (ns : List Nat) : (runs ns).length = ns.sum + ns.length := by
  induction ns with
  | nil => simp [runs]
  | cons n ns ih => simp [runs,ih]; omega

theorem runs_last (ns : List Nat) (h : ns ≠ []) : (runs ns).getLast? = some false := by
  induction ns with
  | nil => contradiction
  | cons n ns ih =>
    cases ns with
    | nil => simp [runs]
    | cons m ms =>
      have hn : m :: ms ≠ [] := by simp
      simp only [runs, List.getLast?_append]
      have hh := ih hn
      simp only [runs, List.getLast?_append] at hh
      rw [hh]
      simp

-- Words ending at the same ordinal occurrence of b form an antichain.
theorem equal_B_last_prefix {x y : Word} (h : x <+: y)
    (hc : B x = B y) (hy : y.getLast? = some false) : x = y := by
  obtain ⟨z, rfl⟩ := h
  cases z with
  | nil => simp
  | cons c cs =>
    have hz : (c :: cs : Word).getLast? = some false := by
      have hn : (c :: cs : Word) ≠ [] := by simp
      have he : (c :: cs : Word).getLast?.isSome = true := by simp [hn]
      cases hg : (c :: cs : Word).getLast? with
      | none => simp [hg] at he
      | some a => simpa [List.getLast?_append, hg] using hy
    have hb : 0 < B (c :: cs) := List.count_pos_iff.mpr (List.mem_of_getLast? hz)
    simp only [B_append] at hc
    omega

theorem same_rank_tag_antichain {xs ys : List Nat} (h : xs.length = ys.length)
    (hp : runs xs <+: runs ys) : runs xs = runs ys := by
  by_cases hy : ys = []
  · subst ys; exact hp.eq_of_length_le (by simp [runs])
  · exact equal_B_last_prefix hp (by simpa using h) (runs_last ys hy)

-- A proper prefix comparison between descendants entails a comparison of the tags.
theorem descendant_tags_comparable {x y u v : Word}
    (h : x ++ u <+: y ++ v) : x <+: y ∨ y <+: x :=
  List.prefix_or_prefix_of_prefix ((List.prefix_append x u).trans h) (List.prefix_append y v)

theorem distinct_tag_descendants {x y u v : Word}
    (hx : x.getLast? = some false) (hy : y.getLast? = some false)
    (hr : B x = B y) (hne : x ≠ y) : ¬ (x ++ u <+: y ++ v) := by
  intro h
  rcases descendant_tags_comparable h with hxy | hyx
  · exact hne (equal_B_last_prefix hxy hr hy)
  · exact hne (equal_B_last_prefix hyx hr.symm hx).symm

-- All outputs of a fixed tag have the same prescribed total length.
-- Distinct tags are incomparable, so the entire tagged forest is prefix-free.
theorem tagged_forest_prefix_free (ws : List Word) (tag : Word → Word)
    (hr : ∀ x ∈ ws, B (tag x) = r)
    (hlast : ∀ x ∈ ws, (tag x).getLast? = some false)
    (hp : ∀ x ∈ ws, tag x <+: x)
    (hlen : ∀ x ∈ ws, ∀ y ∈ ws, tag x = tag y → x.length = y.length) :
    PrefixFree ws := by
  intro x hx y hy hxy
  have h1 := (hp x hx).trans hxy
  have h2 := hp y hy
  have he : tag x = tag y := by
    rcases List.prefix_or_prefix_of_prefix h1 h2 with h | h
    · exact equal_B_last_prefix h (by rw [hr x hx,hr y hy]) (hlast y hy)
    · exact (equal_B_last_prefix h (by rw [hr x hx,hr y hy]) (hlast x hx)).symm
  exact hxy.eq_of_length (hlen x hx y hy he)

-- Literal fixed prefix roots for the three disjoint branches.
theorem branch_ua_ubb (u x y : Word) : ¬ (u ++ [true] ++ x <+: u ++ [false,false] ++ y) := by
  simp [List.append_assoc, List.prefix_iff_exists_append_eq]

theorem branch_ua_uba (u x y : Word) : ¬ (u ++ [true] ++ x <+: u ++ [false,true] ++ y) := by
  simp [List.append_assoc, List.prefix_iff_exists_append_eq]

theorem branch_ubb_uba (u x y : Word) : ¬ (u ++ [false,false] ++ x <+: u ++ [false,true] ++ y) := by
  simp [List.append_assoc, List.prefix_iff_exists_append_eq]

theorem branch_ubb_ua (u x y : Word) : ¬ (u ++ [false,false] ++ x <+: u ++ [true] ++ y) := by
  simp [List.append_assoc, List.prefix_iff_exists_append_eq]

theorem branch_uba_ua (u x y : Word) : ¬ (u ++ [false,true] ++ x <+: u ++ [true] ++ y) := by
  simp [List.append_assoc, List.prefix_iff_exists_append_eq]

theorem branch_uba_ubb (u x y : Word) : ¬ (u ++ [false,true] ++ x <+: u ++ [false,false] ++ y) := by
  simp [List.append_assoc, List.prefix_iff_exists_append_eq]

-- Losing exactly d a letters at the same depth means splitting into 2^d leaves.
theorem split_weight (w v : Word) (d : Nat)
    (hl : w.length = v.length) (hb : B v = B w + d) :
    2^d * wt v = wt w := by
  have h1 := counts_partition w
  have h2 := counts_partition v
  have ha : d + A v = A w := by omega
  rw [wt, wt, ← Nat.pow_add, ha]

theorem sum_constant_weight (ws : List Word) (w : Nat)
    (h : ∀ v ∈ ws, wt v = w) : (ws.map wt).sum = ws.length * w := by
  induction ws with
  | nil => simp
  | cons v vs ih =>
    simp only [List.mem_cons, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [h v (Or.inl rfl), ih (fun z hz => h z (Or.inr hz)), Nat.add_mul]
    omega

theorem split_group (w : Word) (vs : List Word) (d : Nat)
    (hc : vs.length = 2^d)
    (h : ∀ v ∈ vs, v.length = w.length ∧ B v = B w + d) :
    (vs.map wt).sum = wt w := by
  have hp : 0 < 2^d := Nat.two_pow_pos d
  cases vs with
  | nil => simp at hc; omega
  | cons v vs =>
    have hv := h v (by simp)
    have he : ∀ z ∈ v :: vs, wt z = wt v := by
      intro z hz
      have hz1 := h z hz
      have h1 := counts_partition v
      have h2 := counts_partition z
      have ha : A z = A v := by omega
      simp [wt,ha]
    rw [sum_constant_weight _ _ he, hc]
    exact split_weight w v d hv.1.symm hv.2

-- The high branch adds b0+1 b's in total, so a group has exactly 2^(b0+1) leaves.
theorem tagged_group (w t : Word) (zs : List Word) (b0 : Nat)
    (ht : B t = b0) (hc : zs.length = 2^(b0+1))
    (hl : ∀ z ∈ zs, (t ++ z).length = w.length ∧ B z = B w+1) :
    ((zs.map (fun z => t ++ z)).map wt).sum = wt w := by
  apply split_group w _ (b0+1)
  · simpa using hc
  · intro v hv
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hv
    have h := hl z hz
    exact ⟨h.1, by simp only [B_append, ht, h.2]; omega⟩

-- Identity for the marker using one maximal coin plus 2^(b+1)-2 next coins.
theorem marker_factor (b r : Nat) :
    2^(r+1) + (2^(b+1)-2) * 2^r = 2^(r+b+1) := by
  have hp : 0 < 2^b := Nat.two_pow_pos b
  have h2 : 2 ≤ 2^(b+1) := by rw [Nat.pow_succ]; omega
  have hr : 2^(r+1) = 2 * 2^r := by rw [Nat.pow_succ]; omega
  have he : 2 * 2^r + (2^(b+1)-2)*2^r = 2^(b+1)*2^r := by
    rw [← Nat.add_mul]
    congr 1
    omega
  rw [hr, he, ← Nat.pow_add]
  congr 1
  omega

theorem marker_weight (N b : Nat) (h : b+1 ≤ N) :
    2^(N-b) + (2^(b+1)-2) * 2^(N-b-1) = 2^N := by
  have h1 : N-b = (N-b-1)+1 := by omega
  have h2 : (N-b-1)+b+1 = N := by omega
  conv => lhs; lhs; rw [h1]
  rw [marker_factor, h2]

#print axioms counts_partition
#print axioms B_runs
#print axioms len_runs
#print axioms runs_last
#print axioms equal_B_last_prefix
#print axioms same_rank_tag_antichain
#print axioms distinct_tag_descendants
#print axioms tagged_forest_prefix_free
#print axioms branch_ua_ubb
#print axioms branch_ua_uba
#print axioms branch_ubb_uba
#print axioms branch_ubb_ua
#print axioms branch_uba_ua
#print axioms branch_uba_ubb
#print axioms split_weight
#print axioms split_group
#print axioms tagged_group
#print axioms marker_weight

end SparseWidth22
