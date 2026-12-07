import Std

namespace TournamentBallCritic

variable {V : Type}

-- Ordered arc bits in a loopless tournament.
def Tournament (arc : V → V → Bool) : Prop :=
  (∀ v, arc v v = false) ∧
  (∀ u v, u ≠ v → arc u v = !(arc v u))

def indeg (arc : V → V → Bool) (l : List V) (v : V) : Nat :=
  l.countP (fun u => arc u v)

def degreeSum (arc : V → V → Bool) (l : List V) : Nat :=
  (l.map (indeg arc l)).sum

theorem sum_count_cons (arc : V → V → Bool) (a : V) (w l : List V) :
    (l.map (indeg arc (a :: w))).sum =
      (l.map (indeg arc w)).sum + l.countP (arc a) := by
  induction l with
  | nil => simp
  | cons v l ih =>
    simp only [List.map_cons, List.sum_cons, indeg, List.countP_cons] at *
    omega

theorem complementary_counts (arc : V → V → Bool) (h : Tournament arc)
    (a : V) (l : List V) (ha : a ∉ l) :
    l.countP (arc a) + l.countP (fun u => arc u a) = l.length := by
  induction l with
  | nil => simp
  | cons v l ih =>
    have hav : a ≠ v := fun e => ha (e ▸ List.mem_cons_self)
    have hal : a ∉ l := fun e => ha (List.mem_cons_of_mem _ e)
    have hcomp := h.2 a v hav
    have ih' := ih hal
    simp only [List.countP_cons, List.length_cons]
    cases hv : arc v a <;> simp [hv] at hcomp <;> simp [hv, hcomp] <;> omega

theorem degree_sum_exact (arc : V → V → Bool) (h : Tournament arc)
    (l : List V) (hn : l.Nodup) :
    2 * degreeSum arc l + l.length = l.length * l.length := by
  induction l with
  | nil => simp [degreeSum]
  | cons a l ih =>
    have hh := List.nodup_cons.mp hn
    have hc := complementary_counts arc h a l hh.1
    have hs := sum_count_cons arc a l l
    have hi := ih hh.2
    simp only [degreeSum, List.map_cons, List.sum_cons, List.length_cons] at *
    have ha : indeg arc (a :: l) a = l.countP (fun u => arc u a) := by
      simp [indeg, List.countP_cons, h.1 a]
    rw [ha, hs]
    simp only [Nat.succ_eq_add_one, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

theorem sum_map_bound (l : List V) (f : V → Nat) (R : Nat)
    (hf : ∀ v ∈ l, f v ≤ R) : (l.map f).sum ≤ l.length * R := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := hf a (List.mem_cons_self)
    have hl := ih (fun v hv => hf v (List.mem_cons_of_mem _ hv))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_eq_add_one,
      Nat.add_mul, Nat.one_mul]
    omega

theorem small_indegree_set (arc : V → V → Bool) (h : Tournament arc)
    (l : List V) (hn : l.Nodup) (R : Nat)
    (hr : ∀ v ∈ l, indeg arc l v ≤ R) : l.length ≤ 2 * R + 1 := by
  have he := degree_sum_exact arc h l hn
  have hb := sum_map_bound l (indeg arc l) R hr
  change degreeSum arc l ≤ l.length * R at hb
  by_cases ht : l.length ≤ 2 * R + 1
  · exact ht
  · exfalso
    have hpos : 0 < l.length := by omega
    have hlt : 2 * R + 1 < l.length := by omega
    have hm := Nat.mul_lt_mul_of_pos_left hlt hpos
    rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm l.length 2, Nat.mul_assoc] at hm
    omega

theorem count_imp_le (l : List V) (p q : V → Bool)
    (h : ∀ v ∈ l, p v = true → q v = true) : l.countP p ≤ l.countP q := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a List.mem_cons_self
    have hi := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp [hp, hq] at * <;> omega

theorem filter_partition_length (l : List V) (center : V → Bool) :
    (l.filter center).length + (l.filter (fun v => !(center v))).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases h : center a <;> simp [List.filter_cons, h] <;> omega

-- Full deterministic ball-growth lemma: the center may be ANY Boolean vector.
-- Distances only on the listed vertices suffice, so full-vector balls obey it.
theorem tournament_ball (arc : V → V → Bool) (ht : Tournament arc)
    (l : List V) (hn : l.Nodup) (center : V → Bool) (R : Nat)
    (hr : ∀ v ∈ l, l.countP (fun u => arc u v != center u) ≤ R) :
    l.length ≤ 4 * R + 2 := by
  let zeros := l.filter (fun v => !(center v))
  let ones := l.filter center
  have hz : ∀ v ∈ zeros, indeg arc zeros v ≤ R := by
    intro v hv
    have hvl := (List.mem_filter.mp hv).1
    unfold indeg zeros
    rw [List.countP_filter]
    apply Nat.le_trans (count_imp_le l _ _ ?_) (hr v hvl)
    intro u hu hb
    cases ha : arc u v <;> cases hc : center u <;> simp [ha, hc] at *
  let rev := fun u v => arc v u
  have hrev : Tournament rev := by
    constructor
    · intro v; exact ht.1 v
    · intro u v huv; exact ht.2 v u (Ne.symm huv)
  have ho : ∀ v ∈ ones, indeg rev ones v ≤ R := by
    intro v hv
    have hvl := (List.mem_filter.mp hv).1
    unfold indeg ones rev
    rw [List.countP_filter]
    apply Nat.le_trans (count_imp_le l _ _ ?_) (hr v hvl)
    intro u hu hb
    have hh : arc v u = true ∧ center u = true := by simpa using hb
    have hvu : v ≠ u := by
      intro e; subst u; rw [ht.1 v] at hh; simp at hh
    have hcomp := ht.2 u v (Ne.symm hvu)
    simp [hh.1, hh.2] at hcomp ⊢
    exact hcomp
  have hzl := small_indegree_set arc ht zeros (hn.filter _) R hz
  have hol := small_indegree_set rev hrev ones (hn.filter _) R ho
  have hp := filter_partition_length l center
  change ones.length + zeros.length = l.length at hp
  omega

#print axioms degree_sum_exact
#print axioms small_indegree_set
#print axioms tournament_ball
end TournamentBallCritic
