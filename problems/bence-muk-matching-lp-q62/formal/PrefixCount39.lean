import PrefixLP39
namespace BenceMuk39

def subsets : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => subsets n ++ (subsets n).map (fun e => e++[n])

theorem subsets_bound {n : Nat} {e : List Nat} (h : e ∈ subsets n) : ∀ x ∈ e, x < n := by
  induction n generalizing e with
  | zero => simp [subsets] at h; subst e; simp
  | succ n ih =>
    rw [subsets,List.mem_append,List.mem_map] at h
    rcases h with h | ⟨a,ha,rfl⟩
    · intro x hx; have := ih h x hx; omega
    · intro x hx; rcases List.mem_append.mp hx with hx | hx
      · have := ih ha x hx; omega
      · simp at hx; omega

theorem subsets_sorted {n : Nat} {e : List Nat} (h : e ∈ subsets n) : e.Pairwise (· < ·) := by
  induction n generalizing e with
  | zero => simp [subsets] at h; subst e; simp
  | succ n ih =>
    rw [subsets,List.mem_append,List.mem_map] at h
    rcases h with h | ⟨a,ha,rfl⟩
    · exact ih h
    · rw [List.pairwise_append]
      refine ⟨ih ha,by simp,?_⟩
      intro x hx y hy; simp at hy; subst y
      exact subsets_bound ha x hx

theorem subsets_complete {n : Nat} {e : List Nat} (hs : e.Pairwise (· < ·)) (hb : ∀ x ∈ e, x<n) : e ∈ subsets n := by
  induction n generalizing e with
  | zero =>
    cases e with
    | nil => simp [subsets]
    | cons x xs => have := hb x (by simp); omega
  | succ n ih =>
    rw [subsets,List.mem_append,List.mem_map]
    by_cases hn : n ∈ e
    · rcases List.eq_nil_or_concat e with he | ⟨a,b,he⟩
      · simp [he] at hn
      · rw [List.concat_eq_append] at he
        subst e
        rw [List.pairwise_append] at hs
        have hnb : n=b := by
          rcases List.mem_append.mp hn with ha | hb'
          · have hlt := hs.2.2 n ha b (by simp)
            have hbn := hb b (by simp)
            omega
          · simpa using hb'
        subst b
        right
        refine ⟨a,ih hs.1 ?_,rfl⟩
        intro x hx
        exact hs.2.2 x hx n (by simp)
    · left
      apply ih hs
      intro x hx
      have hx' := hb x hx
      have hne : x≠n := fun h => hn (h ▸ hx)
      omega

theorem subsets_nodup (n : Nat) : (subsets n).Nodup := by
  induction n with
  | zero => simp [subsets]
  | succ n ih =>
    rw [subsets,List.nodup_append]
    refine ⟨ih,?_,?_⟩
    · change ((subsets n).map (fun e => e++[n])).Pairwise (· ≠ ·)
      rw [List.pairwise_map]
      exact ih.imp (fun h he => h (List.append_cancel_right he))
    · intro a ha b hb he
      rcases List.mem_map.mp hb with ⟨c,_,rfl⟩
      have hn : n ∈ a := by rw [he]; simp
      have := subsets_bound ha n hn
      omega

theorem prefix_full {n : Nat} {e : List Nat} (h : e ∈ subsets n) : prefixCount e (n+1) = e.length := by
  apply List.countP_eq_length.mpr
  intro x hx; have := subsets_bound h x hx
  simp; omega

theorem prefix_append_old (e : List Nat) (n t : Nat) (h : t≤n) : prefixCount (e++[n]) t = prefixCount e t := by
  unfold prefixCount
  rw [List.countP_append]
  have hn : ¬ n < t := by omega
  simp [hn]

theorem prefix_append_new {n : Nat} {e : List Nat} (h : e ∈ subsets n) : prefixCount (e++[n]) (n+1) = e.length+1 := by
  unfold prefixCount
  rw [List.countP_append, ←prefixCount, prefix_full h]
  simp

theorem good_append_old (m : Nat → Nat → Bool) (n : Nat) (e : List Nat) : good m n (e++[n]) = good m n e := by
  unfold good
  have h : ∀ i ∈ List.range n, m (i+1) (prefixCount (e++[n]) (i+1)) = m (i+1) (prefixCount e (i+1)) := by
    intro i hi; rw [prefix_append_old e n (i+1) (by have := List.mem_range.mp hi; omega)]
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true]
  constructor <;> intro ha i hi
  · rw [←h i hi]; exact ha i hi
  · rw [h i hi]; exact ha i hi

theorem good_succ (m : Nat → Nat → Bool) (n : Nat) (e : List Nat) : good m (n+1) e = (good m n e && m (n+1) (prefixCount e (n+1))) := by
  unfold good
  rw [List.range_succ,List.all_append]
  simp

def goodCount (m : Nat → Nat → Bool) (n k : Nat) : Nat := (subsets n).countP (fun e => decide (e.length=k) && good m n e)

theorem goodCount_zero (m : Nat → Nat → Bool) (k : Nat) : goodCount m 0 k = if k=0 then 1 else 0 := by
  cases k <;> simp [goodCount,subsets,good]

theorem goodCount_step (m : Nat → Nat → Bool) (n k : Nat) : goodCount m (n+1) k = if m (n+1) k then goodCount m n k + (if k=0 then 0 else goodCount m n (k-1)) else 0 := by
  unfold goodCount
  rw [subsets,List.countP_append,List.countP_map]
  by_cases hm : m (n+1) k = true
  · simp only [hm,ite_true]
    have he : (subsets n).countP (fun e => decide (e.length=k) && good m (n+1) e) = (subsets n).countP (fun e => decide (e.length=k) && good m n e) := by
      apply List.countP_congr
      intro e he
      rw [good_succ,prefix_full he]
      simp only [Bool.and_eq_true,decide_eq_true_eq]
      constructor
      · intro h; exact ⟨h.1,h.2.1⟩
      · intro h; exact ⟨h.1,h.2,h.1 ▸ hm⟩
    rw [he]
    congr 1
    cases k with
    | zero =>
      simp only [ite_true]
      apply List.countP_eq_zero.mpr
      intro e he
      simp
    | succ k =>
      simp only [Nat.succ_ne_zero,ite_false,Nat.succ_sub_one]
      apply List.countP_congr
      intro e he
      simp only [Function.comp_apply,List.length_append,List.length_cons,List.length_nil,Nat.zero_add,good_succ,prefix_append_new he,good_append_old,Bool.and_eq_true,decide_eq_true_eq]
      constructor
      · intro h; exact ⟨by omega,h.2.1⟩
      · intro h; refine ⟨by omega,h.2,?_⟩
        rw [h.1]; exact hm
  · simp only [hm]
    have he : (subsets n).countP (fun e => decide (e.length=k) && good m (n+1) e) = 0 := by
      apply List.countP_eq_zero.mpr
      intro e he
      rw [good_succ,prefix_full he]
      simp only [Bool.and_eq_true,decide_eq_true_eq]
      intro h; exact hm (h.1 ▸ h.2.2)
    have ha : (subsets n).countP ((fun e => decide (e.length=k) && good m (n+1) e) ∘ fun e => e++[n]) = 0 := by
      apply List.countP_eq_zero.mpr
      intro e he
      simp only [Function.comp_apply,List.length_append,List.length_cons,List.length_nil,Nat.zero_add,good_succ,prefix_append_new he,good_append_old,Bool.and_eq_true,decide_eq_true_eq]
      intro h; exact hm (h.1 ▸ h.2.2)
    simp [he,ha]

#print axioms goodCount_step
end BenceMuk39
