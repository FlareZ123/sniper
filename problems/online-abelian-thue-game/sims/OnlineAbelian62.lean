import OnlineAbelian99

set_option warningAsError true

namespace OnlineAbelian62
open OnlineAbelian99

theorem exact_statement (q : Nat) (a b xs : List (Fin q)) (h : 2^q ≤ xs.length) :
    ∃ j : Nat, 0 < j ∧ j ≤ 2^q ∧
      ∃ p u v r : List (Fin q),
        a ++ ((xs.take j).foldl step ([], [])).1 ++
          ((xs.take j).foldl step ([], [])).2 ++ b = p ++ u ++ v ++ r ∧
        u ≠ [] ∧ u.Perm v := by
  simpa [abelianSquare, word, List.append_assoc] using arbitrary_start_loses q a b xs h

theorem sig_len (s : State q) : (signature s).length = q := by simp [signature]

theorem signature_flip (s : State q) (x : Fin q) (h : balanced s) :
    signature (step s x) = (signature s).set x.val (!decide (s.1.count x = s.2.count x)) := by
  apply List.ext_getElem
  · simp [signature]
  · intro i hi hj
    have hiq : i < q := by simpa [signature] using hi
    let c : Fin q := ⟨i, hiq⟩
    simp only [List.getElem_set, signature, List.getElem_ofFn]
    change decide ((step s x).1.count c = (step s x).2.count c) =
      if x.val = i then !decide (s.1.count x = s.2.count x) else decide (s.1.count c = s.2.count c)
    by_cases he : x.val = i
    · have hxc : x = c := Fin.ext he
      rw [← hxc]
      simp only [he, ite_true]
      have hb := h x
      by_cases hh : s.1.count x = s.2.count x
      · simp [step, hh, List.count_append]
      · have hh' : s.1.count x = s.2.count x + 1 := by omega
        simp [step, hh']
    · have hxc : x ≠ c := fun e => he (congrArg Fin.val e)
      simp only [he, ite_false]
      by_cases hh : s.1.count x = s.2.count x <;>
        simp [step, hh, List.count_append, hxc]


theorem step_parity (s : State q) (x : Fin q) (h : balanced s) :
    ((signature (step s x)).count false) % 2 = ((signature s).count false + 1) % 2 := by
  have hx : x.val < (signature s).length := by simp [sig_len]
  have he : (signature s)[x.val] = decide (s.1.count x = s.2.count x) := by simp [signature]
  rw [signature_flip s x h, List.count_set hx, he]
  by_cases hh : s.1.count x = s.2.count x
  · simp [hh]
  · have hm : false ∈ signature s := by
      have hm' := List.getElem_mem hx
      rwa [he, decide_eq_false hh] at hm'
    have hp := List.count_pos_iff.mpr hm
    simp [hh]
    omega

theorem fold_parity (s : State q) (xs : List (Fin q)) (h : balanced s) :
    ((signature (xs.foldl step s)).count false) % 2 = ((signature s).count false + xs.length) % 2 := by
  induction xs generalizing s with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons, ih (step s x) (step_balanced s x h)]
    have hp := step_parity s x h
    simp only [List.length_cons]
    omega

theorem init_false_count (q : Nat) : (signature (([], []) : State q)).count false = 0 := by
  apply List.count_eq_zero.mpr
  simp [signature, List.mem_ofFn]

theorem prefix_parity (xs : List (Fin q)) (i : Nat) (hi : i ≤ xs.length) :
    ((signature ((xs.take i).foldl step ([], []))).count false) % 2 = i % 2 := by
  rw [fold_parity _ _ (by intro c; simp), init_false_count, List.length_take, Nat.min_eq_left hi, Nat.zero_add]

theorem same_tail_same_parity (u v : List Bool) (hu : u ≠ []) (hv : v ≠ [])
    (ht : u.tail = v.tail) (hp : u.count false % 2 = v.count false % 2) : u = v := by
  cases u with
  | nil => contradiction
  | cons a u =>
    cases v with
    | nil => contradiction
    | cons b v =>
      simp at ht
      subst v
      cases a <;> cases b <;> simp at hp ⊢ <;> omega


def atTime (xs : List (Fin q)) (i : Nat) : State q := (xs.take i).foldl step ([], [])

theorem sampled_repeat (q m : Nat) (xs : List (Fin (q+1)))
    (hlen : (2*m)*2^q ≤ xs.length) :
    ∃ i j : Nat, i < j ∧ j ≤ 2^q ∧
      signature (atTime xs ((2*m)*i)) = signature (atTime xs ((2*m)*j)) := by
  let ls := (List.range (2^q+1)).map (fun i => (signature (atTime xs ((2*m)*i))).tail)
  have hl : ls.length = 2^q+1 := by simp [ls]
  have hm : ∀ l ∈ ls, l ∈ masks q := by
    intro l h
    simp only [ls, List.mem_map] at h
    obtain ⟨i, _, rfl⟩ := h
    have ht : (signature (atTime xs ((2*m)*i))).tail.length = q := by
      simp [List.length_tail, sig_len]
    simpa [ht] using mem_masks (signature (atTime xs ((2*m)*i))).tail
  obtain ⟨i,j,hi,hj,hij,he⟩ := masks_pigeonhole q ls hm (by omega)
  have hi' : i ≤ 2^q := by omega
  have hj' : j ≤ 2^q := by omega
  have ht : (signature (atTime xs ((2*m)*i))).tail =
      (signature (atTime xs ((2*m)*j))).tail := by simpa [ls] using he
  refine ⟨i,j,hij,hj',same_tail_same_parity _ _ ?_ ?_ ht ?_⟩
  · intro hn
    have h := sig_len (atTime xs ((2*m)*i))
    rw [hn] at h
    simp at h
  · intro hn
    have h := sig_len (atTime xs ((2*m)*j))
    rw [hn] at h
    simp at h
  · have hip := prefix_parity xs ((2*m)*i) (Nat.le_trans (Nat.mul_le_mul_left _ hi') hlen)
    have hjp := prefix_parity xs ((2*m)*j) (Nat.le_trans (Nat.mul_le_mul_left _ hj') hlen)
    change (signature (atTime xs ((2*m)*i))).count false % 2 =
      (signature (atTime xs ((2*m)*j))).count false % 2
    unfold atTime
    rw [hip, hjp, Nat.mul_assoc 2 m i, Nat.mul_assoc 2 m j]
    omega

theorem repeat_has_length (xs : List (Fin q)) (i j : Nat) (hij : i < j) (hj : j ≤ xs.length)
    (he : signature (atTime xs i) = signature (atTime xs j)) :
    ∃ a u v b : List (Fin q), word (atTime xs j) = a ++ u ++ v ++ b ∧
      u.Perm v ∧ u.length + u.length = j-i ∧ u ≠ [] := by
  let s := atTime xs i
  let seg := (xs.take j).drop i
  have hprefix : xs.take i ++ seg = xs.take j := by
    have hh := List.take_append_drop i (xs.take j)
    simpa [seg, List.take_take, Nat.min_eq_left (Nat.le_of_lt hij)] using hh
  have hfold : seg.foldl step s = atTime xs j := by
    simp only [s, atTime, ← hprefix, List.foldl_append]
  have hs : balanced s := fold_balanced _ _ (by intro c; simp)
  have ht := fold_balanced s seg hs
  obtain ⟨u,v,huv,hl⟩ := fold_extends s seg
  have hp : u.Perm v := by
    apply List.perm_iff_count.mpr
    intro c
    have hc := signature_count s (seg.foldl step s) hs ht (by rw [hfold]; exact he) c
    rw [huv] at hc
    simp [List.count_append] at hc
    omega
  have hseg : seg.length = j-i := by simp [seg, List.length_take, Nat.min_eq_left hj]
  have hv := hp.length_eq
  have hn : u ≠ [] := by
    intro h
    rw [h] at hv hl
    simp at hv hl
    omega
  refine ⟨s.1,u,v,s.2,?_,hp,by omega,hn⟩
  rw [← hfold, huv]
  simp [word, List.append_assoc]

theorem divisible_half_length (q m : Nat) (xs : List (Fin (q+1))) (hm : 0 < m)
    (hlen : (2*m)*2^q ≤ xs.length) :
    ∃ t : Nat, 0 < t ∧ t ≤ (2*m)*2^q ∧
      ∃ a u v b : List (Fin (q+1)), word (atTime xs t) = a ++ u ++ v ++ b ∧
        u ≠ [] ∧ u.Perm v ∧ m ∣ u.length ∧ u.length ≤ m*2^q := by
  obtain ⟨i,j,hij,hj,he⟩ := sampled_repeat q m xs hlen
  have hlt : (2*m)*i < (2*m)*j := Nat.mul_lt_mul_of_pos_left hij (by omega)
  have hb : (2*m)*j ≤ (2*m)*2^q := Nat.mul_le_mul_left _ hj
  obtain ⟨a,u,v,b,hw,hp,hl,hn⟩ := repeat_has_length xs _ _ hlt (Nat.le_trans hb hlen) he
  rw [← Nat.mul_sub_left_distrib, Nat.mul_assoc] at hl
  have hu : u.length = m*(j-i) := by omega
  refine ⟨(2*m)*j,by omega,hb,a,u,v,b,hw,hn,hp,⟨j-i,hu⟩,?_⟩
  rw [hu]
  exact Nat.mul_le_mul_left _ (by omega)

-- Independently state the literal contextual insertion semantics.
theorem contextual_step (a b : List (Fin q)) (s : State q) (x : Fin q) :
    a ++ word (step s x) ++ b = a ++ s.1 ++ [x] ++ s.2 ++ b := by
  rw [step_is_insertion]
  simp [List.append_assoc]

theorem divisible_arbitrary_start (q m : Nat) (a b xs : List (Fin (q+1))) (hm : 0 < m)
    (hlen : m*2^(q+1) ≤ xs.length) :
    ∃ t : Nat, 0 < t ∧ t ≤ m*2^(q+1) ∧
      ∃ p u v r : List (Fin (q+1)), a ++ word (atTime xs t) ++ b = p ++ u ++ v ++ r ∧
        u ≠ [] ∧ u.Perm v ∧ m ∣ u.length ∧ m ≤ u.length ∧ u.length ≤ m*2^q := by
  have he : m*2^(q+1) = (2*m)*2^q := by
    rw [Nat.pow_succ]; ac_rfl
  rw [he] at hlen ⊢
  obtain ⟨t,ht,ht',p,u,v,r,hw,hn,hp,hd,hb⟩ := divisible_half_length q m xs hm hlen
  have hl : m ≤ u.length := by
    obtain ⟨k,hk⟩ := hd
    have hk' : 1 ≤ k := by
      by_cases hk0 : k = 0
      · simp [hk0] at hk
        exact False.elim (hn hk)
      · omega
    calc
      m = m*1 := by simp
      _ ≤ m*k := Nat.mul_le_mul_left m hk'
      _ = u.length := hk.symm
  exact ⟨t,ht,ht',a++p,u,v,r++b,by simp [hw,List.append_assoc],hn,hp,hd,hl,hb⟩

#print axioms exact_statement
#print axioms signature_flip
#print axioms divisible_half_length
#print axioms contextual_step
#print axioms divisible_arbitrary_start

end OnlineAbelian62
