import Std

namespace MeteredRelease18

-- Erasing a member removes precisely one factor of the product.
theorem prod_erase_mul (xs : List Nat) (x : Nat) (hx : x ∈ xs) :
    x * (xs.erase x).prod = xs.prod := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    by_cases h : x = y
    · subst y; simp
    · have hxy : y ≠ x := Ne.symm h
      have hm : x ∈ ys := by simpa [h] using hx
      simp only [List.erase_cons, beq_iff_eq, hxy, ite_false, List.prod_cons]
      rw [Nat.mul_left_comm, ih hm]

-- If b is the threshold (the k-th largest element), deleting x from the
-- sites changes the top-k product by exactly max(x,b).
theorem top_delete (as bs : List Nat) (b x : Nat)
    (ha : ∀ a ∈ as, b ≤ a) (hb : ∀ a ∈ bs, a ≤ b)
    (hx : x ∈ as ++ b :: bs) :
    max x b * (((as ++ b :: bs).erase x).take as.length).prod = as.prod * b := by
  by_cases hm : x ∈ as
  · rw [List.erase_append_left _ hm, Nat.max_eq_left (ha x hm)]
    have hl := List.length_erase_of_mem hm
    have hp : as.length = (as.erase x).length + 1 := by
      have hz : 0 < as.length := List.length_pos_of_mem hm
      omega
    have ht : (((as.erase x) ++ b :: bs).take as.length) = (as.erase x) ++ [b] := by
      rw [hp, List.take_length_add_append]
      simp
    rw [ht, List.prod_append, List.prod_cons, List.prod_nil, Nat.mul_one,
      ← Nat.mul_assoc, prod_erase_mul _ _ hm]
  · rw [List.erase_append_right _ hm, List.take_append_length]
    have hxb : x ≤ b := by
      have hr : x ∈ b :: bs := by simpa [List.mem_append, hm] using hx
      rcases List.mem_cons.mp hr with he | he
      · omega
      · exact hb _ he
    rw [Nat.max_eq_right hxb, Nat.mul_comm]

-- Vacancy multiplicities, in increasing order of physical position.
def gaps (p : Nat) : List Nat → List (Nat × Nat)
  | [] => []
  | h :: hs => (h-p,h) :: gaps h hs

def lastFrom (p : Nat) : List Nat → Nat
  | [] => p
  | h :: hs => lastFrom h hs

theorem gaps_mem {p : Nat} {hs : List Nat} {w h : Nat}
    (hm : (w,h) ∈ gaps p hs) : h ∈ hs := by
  induction hs generalizing p with
  | nil => simp [gaps] at hm
  | cons a as ih =>
    simp only [gaps, List.mem_cons] at hm ⊢
    rcases hm with he | he
    · left; exact (congrArg Prod.snd he)
    · right; exact ih he

theorem lastFrom_ge (p : Nat) (hs : List Nat)
    (hp : ∀ h ∈ hs, p ≤ h) (hsort : hs.Pairwise (· ≤ ·)) :
    p ≤ lastFrom p hs := by
  induction hs generalizing p with
  | nil => exact Nat.le_refl _
  | cons h hs ih =>
    rw [lastFrom]
    have hh := hp h (by simp)
    have hh' := List.pairwise_cons.mp hsort
    exact Nat.le_trans hh (ih h hh'.1 hh'.2)

theorem mem_le_lastFrom (p : Nat) (hs : List Nat)
    (hsort : hs.Pairwise (· ≤ ·)) (x : Nat) (hx : x ∈ hs) :
    x ≤ lastFrom p hs := by
  induction hs generalizing p with
  | nil => simp at hx
  | cons h hs ih =>
    rw [lastFrom]
    have hh := List.pairwise_cons.mp hsort
    rcases List.mem_cons.mp hx with he | he
    · subst x; exact lastFrom_ge _ _ hh.1 hh.2
    · exact ih h hh.2 he

theorem sum_gaps (p : Nat) (hs : List Nat)
    (hp : ∀ h ∈ hs, p ≤ h) (hsort : hs.Pairwise (· ≤ ·)) :
    ((gaps p hs).map Prod.fst).sum + p = lastFrom p hs := by
  induction hs generalizing p with
  | nil => simp [gaps, lastFrom]
  | cons h hs ih =>
    have hh := hp h (by simp)
    have hh' := List.pairwise_cons.mp hsort
    have hi := ih h hh'.1 hh'.2
    simp only [gaps, lastFrom, List.map_cons, List.sum_cons]
    omega

theorem weighted_sum_lower (zs : List (Nat × Nat)) (P M : Nat)
    (v : Nat → Nat) (h : ∀ z ∈ zs, P ≤ M * v z.2) :
    P * (zs.map Prod.fst).sum ≤ M * (zs.map (fun z => z.1 * v z.2)).sum := by
  induction zs with
  | nil => simp
  | cons z zs ih =>
    have hz := Nat.mul_le_mul_left z.1 (h z (by simp))
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    rw [Nat.mul_comm P z.1, ← Nat.mul_assoc M z.1, Nat.mul_comm M z.1,
      Nat.mul_assoc z.1 M]
    exact Nat.add_le_add hz ht

-- A pigeonhole fact: if |H|>|bs| and every hole belongs to as++b::bs,
-- at least one is >=b, so the largest hole is >=b.
theorem threshold_le_last (as bs hs : List Nat) (b : Nat)
    (ha : ∀ a ∈ as, b ≤ a) (hsub : hs ⊆ as ++ b :: bs)
    (hnd : hs.Nodup) (hsort : hs.Pairwise (· ≤ ·)) (hl : bs.length < hs.length) :
    b ≤ lastFrom 0 hs := by
  by_cases hc : b ≤ lastFrom 0 hs
  · exact hc
  · exfalso
    have hlt : lastFrom 0 hs < b := by omega
    have hsub' : hs ⊆ bs := by
      intro x hx
      have hxlt : x < b := Nat.lt_of_le_of_lt (mem_le_lastFrom 0 hs hsort x hx) hlt
      have hu := hsub hx
      rcases List.mem_append.mp hu with hm | hm
      · have := ha x hm; omega
      · rcases List.mem_cons.mp hm with he | he
        · omega
        · exact he
    have := hnd.length_le_of_subset hsub'
    omega

-- Inductive step: future continuations after choosing h are at least the
-- product of the k-1 largest elements of U.erase h.  Then the present
-- continuation count is at least the top-k product, provided there are
-- enough holes to ensure some hole reaches the threshold.
theorem release_step (as bs hs : List Nat) (b : Nat) (v : Nat → Nat)
    (ha : ∀ a ∈ as, b ≤ a) (hb : ∀ a ∈ bs, a ≤ b)
    (hsub : hs ⊆ as ++ b :: bs) (hnd : hs.Nodup)
    (hsort : hs.Pairwise (· ≤ ·)) (hl : bs.length < hs.length)
    (hpos : 0 < b)
    (hv : ∀ h ∈ hs, (((as ++ b :: bs).erase h).take as.length).prod ≤ v h) :
    as.prod * b ≤ ((gaps 0 hs).map (fun z => z.1 * v z.2)).sum := by
  let M := lastFrom 0 hs
  let P := as.prod * b
  have hM : b ≤ M := threshold_le_last as bs hs b ha hsub hnd hsort hl
  have hMp : 0 < M := Nat.lt_of_lt_of_le hpos hM
  have hsum : ((gaps 0 hs).map Prod.fst).sum = M := by
    simpa [M] using sum_gaps 0 hs (fun _ _ => Nat.zero_le _) hsort
  have hvalue : ∀ z ∈ gaps 0 hs, P ≤ M * v z.2 := by
    intro z hz
    have hm := gaps_mem hz
    have hmax : max z.2 b ≤ M := Nat.max_le.mpr ⟨(mem_le_lastFrom 0 hs hsort _ hm), hM⟩
    have hd := top_delete as bs b z.2 ha hb (hsub hm)
    change max z.2 b * _ = P at hd
    rw [← hd]
    exact Nat.mul_le_mul hmax (hv _ hm)
  have h := weighted_sum_lower (gaps 0 hs) P M v hvalue
  rw [hsum, Nat.mul_comm P M] at h
  exact Nat.le_of_mul_le_mul_left h hMp

-- Abstract release tree. The hypotheses say that the sites is the union
-- of available holes and distinct future releases, and that every release
-- is scheduled before the last remaining arrival. No finite-size bound.
structure ReleaseTree (S : Type) where
  sites : S → List Nat
  holes : S → List Nat
  next : S → Nat → S
  valid : Nat → S → Prop
  enough : ∀ k s, valid (k+1) s → k+1 ≤ (sites s).length
  sorted : ∀ k s, valid (k+1) s → (sites s).Pairwise (· ≥ ·)
  positive : ∀ k s, valid (k+1) s → ∀ x ∈ sites s, 0 < x
  holes_subset : ∀ k s, valid (k+1) s → holes s ⊆ sites s
  holes_nodup : ∀ k s, valid (k+1) s → (holes s).Nodup
  holes_sorted : ∀ k s, valid (k+1) s → (holes s).Pairwise (· ≤ ·)
  available : ∀ k s, valid (k+1) s → (sites s).length ≤ (holes s).length + k
  next_valid : ∀ k s, valid (k+1) s → ∀ x ∈ holes s, valid k (next s x)
  next_universe : ∀ k s, valid (k+1) s → ∀ x ∈ holes s,
    sites (next s x) = (sites s).erase x

def count {S : Type} (T : ReleaseTree S) : Nat → S → Nat
  | 0, _ => 1
  | k+1, s => ((gaps 0 (T.holes s)).map (fun z => z.1 * count T k (T.next s z.2))).sum

theorem release_tree_lower {S : Type} (T : ReleaseTree S) (k : Nat) (s : S)
    (hv : T.valid k s) : ((T.sites s).take k).prod ≤ count T k s := by
  induction k generalizing s with
  | zero => simp [count]
  | succ k ih =>
    let U := T.sites s
    let H := T.holes s
    let as := U.take k
    have hl := T.enough k s hv
    change k+1 ≤ U.length at hl
    have hdpos : 0 < (U.drop k).length := by simp; omega
    obtain ⟨b, bs, hd⟩ : ∃ b bs, U.drop k = b :: bs := by
      cases he : U.drop k with
      | nil => simp [he] at hdpos
      | cons b bs => exact ⟨b,bs,rfl⟩
    have he : U = as ++ b :: bs := by
      have h := List.take_append_drop k U
      rw [hd] at h
      exact h.symm
    have haLen : as.length = k := List.length_take_of_le (by omega)
    have hsort := T.sorted k s hv
    change U.Pairwise (· ≥ ·) at hsort
    rw [he] at hsort
    have hh := List.pairwise_append.mp hsort
    have ha : ∀ a ∈ as, b ≤ a := by
      intro a hm; exact hh.2.2 a hm b (by simp)
    have hb : ∀ a ∈ bs, a ≤ b := (List.pairwise_cons.mp hh.2.1).1
    have hpos : 0 < b := T.positive k s hv b (by change b ∈ U; rw [he]; simp)
    have hsub : H ⊆ as ++ b :: bs := by rw [← he]; exact T.holes_subset k s hv
    have hav := T.available k s hv
    change U.length ≤ H.length + k at hav
    rw [he, List.length_append, List.length_cons, haLen] at hav
    have hlt : bs.length < H.length := by omega
    have hnext : ∀ x ∈ H,
        (((as ++ b :: bs).erase x).take as.length).prod ≤ count T k (T.next s x) := by
      intro x hx
      rw [← he, haLen, ← T.next_universe k s hv x hx]
      exact ih (T.next s x) (T.next_valid k s hv x hx)
    have step := release_step as bs H b (fun x => count T k (T.next s x)) ha hb hsub
      (T.holes_nodup k s hv) (T.holes_sorted k s hv) hlt hpos hnext
    have htake : U.take (k+1) = as ++ [b] := by
      rw [he, ← haLen, List.take_length_add_append]
      simp
    change (U.take (k+1)).prod ≤ ((gaps 0 H).map (fun z => z.1 * count T k (T.next s z.2))).sum
    rw [htake, List.prod_append, List.prod_cons, List.prod_nil, Nat.mul_one]
    exact step

-- Strict block potential in the two-or-more-hole case.  This evaluates
-- sum_j gap_j * product(H.erase h_j), without division.
def potStep (p : Nat) : List Nat → Nat
  | [] => 0
  | h :: hs => (h-p) * hs.prod + h * potStep h hs

theorem potStep_zero_ge_prod (h : Nat) (hs : List Nat) :
    (h :: hs).prod ≤ potStep 0 (h :: hs) := by
  simp [potStep]

theorem potStep_zero_gt_prod (a b : Nat) (hs : List Nat)
    (ha : 0 < a) (hab : a < b) (hp : ∀ x ∈ hs, 0 < x) :
    (a :: b :: hs).prod < potStep 0 (a :: b :: hs) := by
  have h1 : 0 < b-a := Nat.sub_pos_of_lt hab
  have h2 : 0 < hs.prod := List.prod_pos_iff_forall_pos_nat.mpr hp
  have h3 := Nat.mul_pos h1 h2
  have h4 : 0 < (b-a)*hs.prod+b*potStep b hs := Nat.lt_of_lt_of_le h3 (Nat.le_add_right _ _)
  have h5 := Nat.mul_pos ha h4
  simp only [List.prod_cons, potStep, Nat.sub_zero]
  omega

-- Periodic comparison with the one-hole process.
theorem periodic_compare (n : Nat) (a b : Nat → Nat) (C : Nat)
    (hn : 0 < n) (ha : ∀ m, C * a m ≤ a (m+n))
    (hb : ∀ m, b (m+n) = C * b m)
    (hbase : ∀ r, r < n → b r ≤ a r) : ∀ m, b m ≤ a m := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hm : m < n
    · exact hbase m hm
    · have hlt : m-n < m := by omega
      have he : m-n+n = m := by omega
      calc
        b m = C*b (m-n) := by simpa [he] using hb (m-n)
        _ ≤ C*a (m-n) := Nat.mul_le_mul_left C (ih (m-n) hlt)
        _ ≤ a m := by simpa [he] using ha (m-n)

#print axioms prod_erase_mul
#print axioms top_delete
#print axioms sum_gaps
#print axioms weighted_sum_lower
#print axioms threshold_le_last
#print axioms release_step
#print axioms release_tree_lower
#print axioms potStep_zero_ge_prod
#print axioms potStep_zero_gt_prod
#print axioms periodic_compare
end MeteredRelease18
