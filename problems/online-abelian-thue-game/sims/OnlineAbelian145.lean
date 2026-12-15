import Std.Tactic

set_option warningAsError true
set_option linter.unusedSimpArgs false

namespace OnlineAbelian145

-- Explicit parity-bit implementation, independent of the author's count-equality step.
def flip : Nat → List Bool → List Bool
  | _, [] => []
  | 0, b :: bs => (!b) :: bs
  | i+1, b :: bs => b :: flip i bs

@[simp] theorem flip_length (i : Nat) (bs : List Bool) :
    (flip i bs).length = bs.length := by
  induction bs generalizing i with
  | nil => simp [flip]
  | cons b bs ih => cases i <;> simp [flip, ih]

theorem flip_get (bs : List Bool) (i j : Nat) (hi : i < bs.length) :
    (flip i bs).getD j false =
      if j = i then !(bs.getD j false) else bs.getD j false := by
  induction bs generalizing i j with
  | nil => simp at hi
  | cons b bs ih =>
    cases i <;> cases j <;> simp [flip, ih] at *
    exact ih _ _ (by omega)

theorem flip_count_parity (bs : List Bool) (i : Nat) (hi : i < bs.length) :
    (flip i bs).count true % 2 = (bs.count true + 1) % 2 := by
  induction bs generalizing i with
  | nil => simp at hi
  | cons b bs ih =>
    cases i with
    | zero => cases b <;> simp [flip, List.count_cons] <;> omega
    | succ i =>
      have h := ih i (by simp at hi; omega)
      cases b <;> simp [flip, List.count_cons] at * <;> omega

-- Enumerate exactly one of the two Hamming-weight parity classes.
def masks : Nat → Bool → List (List Bool)
  | 0, false => [[]]
  | 0, true => []
  | n+1, p => (masks n p).map (false :: ·) ++ (masks n (!p)).map (true :: ·)

theorem masks_card (n : Nat) (p : Bool) :
    (masks (n+1) p).length = 2^n := by
  induction n generalizing p with
  | zero => cases p <;> decide
  | succ n ih =>
    change (masks (n+1+1) p).length = 2^(n+1)
    rw [masks, List.length_append, List.length_map, List.length_map, ih p, ih (!p), Nat.pow_succ]
    omega

theorem mem_masks (bs : List Bool) (p : Bool)
    (hp : bs.count true % 2 = if p then 1 else 0) :
    bs ∈ masks bs.length p := by
  induction bs generalizing p with
  | nil => cases p <;> simp_all [masks]
  | cons b bs ih =>
    cases b <;> cases p
    · simp [masks]; exact ih false (by simpa using hp)
    · simp [masks]; exact ih true (by simpa using hp)
    · simp [masks]; apply ih true; simp at hp ⊢; omega
    · simp [masks]; apply ih false; simp at hp ⊢; omega

structure Gap (q : Nat) where
  bits : List Bool
  left : List (Fin q)
  right : List (Fin q)

abbrev init (q : Nat) : Gap q := ⟨List.replicate q false, [], []⟩

def bit (s : Gap q) (i : Nat) : Bool := s.bits.getD i false

def move (s : Gap q) (x : Fin q) : Gap q :=
  if bit s x.val then ⟨flip x.val s.bits, s.left, x :: s.right⟩
  else ⟨flip x.val s.bits, s.left ++ [x], s.right⟩

def word (s : Gap q) := s.left ++ s.right

theorem literal_insert (s : Gap q) (x : Fin q) :
    word (move s x) = s.left ++ [x] ++ s.right := by
  unfold move; split <;> simp [word, List.append_assoc]

@[simp] theorem move_bits (s : Gap q) (x : Fin q) : (move s x).bits = flip x.val s.bits := by
  unfold move; split <;> rfl

def Good (s : Gap q) : Prop :=
  s.bits.length = q ∧ ∀ x : Fin q,
    s.left.count x = s.right.count x + if bit s x.val then 1 else 0

theorem init_good (q : Nat) : Good (init q) := by
  constructor
  · simp
  · intro x; simp [bit,List.getD_eq_getElem?_getD, x.isLt]

theorem move_good (s : Gap q) (x : Fin q) (h : Good s) : Good (move s x) := by
  constructor
  · simpa using h.1
  · intro a
    have hi : x.val < s.bits.length := by rw [h.1]; exact x.isLt
    have hf : bit (move s x) a.val = if a.val = x.val then ! (bit s a.val) else bit s a.val := by
      unfold bit
      rw [move_bits]
      exact flip_get s.bits x.val a.val hi
    have ha := h.2 a
    rw [hf]
    by_cases e : a = x
    · subst a
      cases hx : bit s x.val <;> simp [move, hx, List.count_cons, List.count_append] at * <;> omega
    · have hne : a.val ≠ x.val := fun hh => e (Fin.ext hh)
      have hne' : x ≠ a := Ne.symm e
      cases hx : bit s x.val <;> simp [move, hx, hne, hne', List.count_cons, List.count_append] at *
      all_goals exact ha

theorem run_good (s : Gap q) (xs : List (Fin q)) (h : Good s) : Good (xs.foldl move s) := by
  induction xs generalizing s with
  | nil => exact h
  | cons x xs ih => exact ih (move s x) (move_good s x h)

theorem run_parity (s : Gap q) (xs : List (Fin q)) (h : Good s) :
    (xs.foldl move s).bits.count true % 2 = (s.bits.count true + xs.length) % 2 := by
  induction xs generalizing s with
  | nil => simp
  | cons x xs ih =>
    have hp := flip_count_parity s.bits x.val (by rw [h.1]; exact x.isLt)
    have hm : (move s x).bits.count true % 2 = (s.bits.count true + 1) % 2 := by simpa using hp
    have hr := ih (move s x) (move_good s x h)
    simp only [List.foldl_cons, List.length_cons]
    rw [hr]
    omega

theorem run_extends (s : Gap q) (xs : List (Fin q)) :
    ∃ u v, (xs.foldl move s).left = s.left ++ u ∧
      (xs.foldl move s).right = v ++ s.right ∧ u.length + v.length = xs.length := by
  induction xs generalizing s with
  | nil => exact ⟨[], [], by simp, by simp, by simp⟩
  | cons x xs ih =>
    obtain ⟨u,v,hl,hr,hn⟩ := ih (move s x)
    cases hx : bit s x.val
    · refine ⟨x :: u, v, ?_, ?_, ?_⟩
      · simpa [move, hx, List.append_assoc] using hl
      · simpa [move, hx] using hr
      · simp at *; omega
    · refine ⟨u, v ++ [x], ?_, ?_, ?_⟩
      · simpa [move, hx] using hl
      · simpa [move, hx, List.append_assoc] using hr
      · simp at *; omega

-- The exact segment, not merely a nonempty square, survives the collision.
theorem collide (s : Gap q) (xs : List (Fin q)) (h : Good s)
    (he : (xs.foldl move s).bits = s.bits) :
    ∃ u v, word (xs.foldl move s) = s.left ++ u ++ v ++ s.right ∧
      u.Perm v ∧ 2 * u.length = xs.length := by
  obtain ⟨u,v,hl,hr,hn⟩ := run_extends s xs
  have ht := run_good s xs h
  have hp : u.Perm v := by
    apply List.perm_iff_count.mpr
    intro a
    have h1 := h.2 a
    have h2 := ht.2 a
    unfold bit at h1 h2
    rw [he, hl, hr, List.count_append, List.count_append] at h2
    omega
  refine ⟨u,v,?_,hp,?_⟩
  · simp [word, hl, hr, List.append_assoc]
  · have hh := hp.length_eq; omega

-- Elementary pigeonhole: all samples lie in a known finite list.
theorem collision_of_samples (ls allowed : List (List Bool))
    (hs : ∀ l ∈ ls, l ∈ allowed) (h : allowed.length < ls.length) :
    ∃ (i j : Nat) (hi : i < ls.length) (hj : j < ls.length), i < j ∧ ls[i] = ls[j] := by
  classical
  apply Classical.byContradiction
  intro hn
  have hnd : ls.Nodup := by
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij eq
    exact hn ⟨i,j,hi,hj,hij,eq⟩
  have := hnd.length_le_of_subset hs
  omega

def atTime (xs : List (Fin q)) (t : Nat) : Gap q := (xs.take t).foldl move (init q)

theorem atTime_even (xs : List (Fin q)) (t : Nat) (ht : t ≤ xs.length) (he : t % 2 = 0) :
    (atTime xs t).bits ∈ masks q false := by
  have hg := run_good (init q) (xs.take t) (init_good q)
  have hp := run_parity (init q) (xs.take t) (init_good q)
  have h0 : (init q).bits.count true = 0 := by
    have aux (k : Nat) : (List.replicate k false).count true = 0 := by
      induction k with
      | zero => rfl
      | succ k ih => simp [List.replicate_succ, ih]
    exact aux q
  rw [h0, Nat.zero_add, List.length_take, Nat.min_eq_left ht] at hp
  rw [he] at hp
  have hh := mem_masks (atTime xs t).bits false (by simpa [atTime] using hp)
  rw [show (atTime xs t).bits.length = q from hg.1] at hh
  exact hh

-- Sample at times 0,2m,4m,... . All samples have even weight,
-- so only 2^(q-1) signatures occur. Bound is m*2^q, not twice that.
theorem multiple_half_length (n m : Nat) (hm : 0 < m) (xs : List (Fin (n+1)))
    (hx : m * 2^(n+1) ≤ xs.length) :
    ∃ j k : Nat, 0 < j ∧ j ≤ m * 2^(n+1) ∧ 0 < k ∧
      ∃ a u v b : List (Fin (n+1)), word (atTime xs j) = a ++ u ++ v ++ b ∧
        u.Perm v ∧ u.length = m*k := by
  let ls := List.ofFn (fun i : Fin (2^n+1) => (atTime xs (2*m*i.val)).bits)
  have hlen : ls.length = 2^n+1 := by simp [ls]
  have hbound : 2*m*2^n = m*2^(n+1) := by rw [Nat.pow_succ]; ac_rfl
  have hsample (i : Nat) (hi : i ≤ 2^n) : 2*m*i ≤ xs.length := by
    calc 2*m*i ≤ 2*m*2^n := Nat.mul_le_mul_left _ hi
         _ = m*2^(n+1) := hbound
         _ ≤ xs.length := hx
  have hmem : ∀ l ∈ ls, l ∈ masks (n+1) false := by
    intro l hl
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hl
    exact atTime_even xs _ (hsample i.val (by omega)) (by simp [Nat.mul_assoc, Nat.mul_mod])
  obtain ⟨i,j,hi,hj,hij,he⟩ := collision_of_samples ls (masks (n+1) false) hmem (by rw [masks_card,hlen]; omega)
  have hi' : i ≤ 2^n := by omega
  have hj' : j ≤ 2^n := by omega
  have hc : (atTime xs (2*m*j)).bits = (atTime xs (2*m*i)).bits := by
    simpa only [ls,List.getElem_ofFn] using he.symm
  let t := 2*m*i
  let T := 2*m*j
  have htT : t ≤ T := Nat.mul_le_mul_left _ (Nat.le_of_lt hij)
  have hT : T ≤ xs.length := hsample j hj'
  let seg := (xs.take T).drop t
  have hpref : xs.take t ++ seg = xs.take T := by
    simpa [seg,List.take_take,Nat.min_eq_left htT] using List.take_append_drop t (xs.take T)
  have hf : seg.foldl move (atTime xs t) = atTime xs T := by
    simp only [atTime]
    rw [← hpref, List.foldl_append]
  have hg : Good (atTime xs t) := run_good (init _) (xs.take t) (init_good _)
  obtain ⟨u,v,heq,hperm,hu⟩ := collide (atTime xs t) seg hg (by rw [hf]; exact hc)
  have hseg : seg.length = 2*m*(j-i) := by
    simp [seg,List.length_take,Nat.min_eq_left hT,t,T,Nat.mul_sub_left_distrib]
  have hU : u.length = m*(j-i) := by rw [hseg, Nat.mul_assoc] at hu; omega
  refine ⟨T,j-i,?_,?_,by omega,(atTime xs t).left,u,v,(atTime xs t).right,?_,hperm,hU⟩
  · exact Nat.mul_pos (Nat.mul_pos (by decide) hm) (by omega)
  · calc T ≤ 2*m*2^n := Nat.mul_le_mul_left _ hj'
         _ = m*2^(n+1) := hbound
  · simpa only [hf] using heq

-- Legal fixed surrounding words do not affect the extracted factor.
theorem multiple_from_context (n m : Nat) (hm : 0 < m) (xs a b : List (Fin (n+1)))
    (hx : m*2^(n+1) ≤ xs.length) :
    ∃ j k : Nat, 0 < j ∧ j ≤ m*2^(n+1) ∧ 0 < k ∧
      ∃ pre u v post : List (Fin (n+1)),
        a ++ word (atTime xs j) ++ b = pre ++ u ++ v ++ post ∧
        u.Perm v ∧ u.length = m*k := by
  obtain ⟨j,k,hj,hB,hk,pre,u,v,post,he,hp,hu⟩ := multiple_half_length n m hm xs hx
  exact ⟨j,k,hj,hB,hk,a++pre,u,v,post++b,by simp [he,List.append_assoc],hp,hu⟩

#print axioms literal_insert
#print axioms collide
#print axioms masks_card
#print axioms multiple_half_length
#print axioms multiple_from_context
end OnlineAbelian145
