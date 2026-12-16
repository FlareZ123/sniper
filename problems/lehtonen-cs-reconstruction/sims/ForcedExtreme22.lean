import Std

/- Arithmetic/abstract list cores of the unrestricted forced-class theorem. -/

theorem triple_forced_high (L R Q : Nat) (hL : 2≤L)
    (hR : 8+(L-1)≤R) (hQ : R≤2*Q) : 5≤Q := by omega

theorem quadruple_forced_high (L R Q : Nat) (_hL : 2≤L)
    (hR : 15+2*(L-1)≤R) (hQ : R≤2*Q) : 6≤Q := by omega

theorem safe_replacement (b t R L q : Nat) (hb : 3≤b)
    (ht : 2≤t) (_hL : 1≤L) (hq : q≤t)
    (hR : b*t-1+(b-2)*(L-1)≤R) : t≤R-1-q := by
  have hbt := Nat.mul_le_mul_right t hb
  omega

theorem safe_deletion (b t R L q : Nat) (hb : 3≤b)
    (ht : 2≤t) (hL : 2≤L) (hq : q≤t)
    (hR : b*t-1+(b-2)*(L-1)≤R) : t≤R-2-q := by
  have hbt := Nat.mul_le_mul_right t hb
  have hstep := Nat.mul_le_mul_left (b-2) (show 1≤L-1 by omega)
  simp at hstep
  omega

theorem forced_room (b t k L m q : Nat)
    (hb : 3≤b) (ht : 2≤t) (hL : 2≤L)
    (hk : b*t+(b-1)*(L-1)≤k)
    (hm : (b-1)*(k-1)≤m) (hq : q≤t) :
    2*L≤m ∧ 2*b-1≤m-q-(L+1) := by
  have hb' : 2≤b-1 := by omega
  have h1 := Nat.mul_le_mul_right t (show 3≤b by omega)
  have h2 := Nat.mul_le_mul_left b ht
  have h3 := Nat.mul_le_mul_right (L-1) hb'
  have h4 := Nat.mul_le_mul_right (k-1) hb'
  omega

theorem room_extreme (b t k L m a c : Nat)
    (hb : 3≤b) (ht : 2≤t) (hL : 2≤L)
    (hk : b*t+(b-1)*(L-1)≤k)
    (hm : (b-1)*(k-1)≤m)
    (hcap : m-b-1≤a+c) :
    2*L≤a+c ∧ (a<L → k-2≤c) ∧ (c<L → k-2≤a) := by
  have h1 := Nat.mul_le_mul_left b ht
  have h2 := Nat.mul_le_mul_right (L-1) (show 2≤b-1 by omega)
  have h3 := Nat.mul_le_mul_right (k-1) (show 2≤b-1 by omega)
  omega

theorem prefix_rank_visible (m L s j : Nat)
    (hs : 1≤s) (hsL : s≤L) (hj : 1≤j) (hjm : j≤m)
    (hj' : s≤j) (hj'' : j≤m-L+s) (hroom : L≤m) :
    s-1≤j-1 ∧ L-s≤m-j := by omega

theorem prefix_early_delete (m L s j : Nat)
    (hs : s≤L) (hj : j<s) (hroom : 2*L≤m) : L≤m-j := by omega

theorem prefix_invisible (m L s j l p : Nat)
    (hL : L≤l) (hj : m-L+s<j) (hp : l-p≤m-j)
    (hroom : L≤m) (hs : s≤L) (hjm : j≤m) : s<p := by omega

/- Exact list identities used by the deletion-compression step. -/
theorem erase_adjacent_replace {α β : Type} (F : List α → β)
    (a c : List α) (x y : α)
    (h : F ((a++[x,y]++c).eraseIdx a.length) =
         F ((a++[x,y]++c).eraseIdx (a.length+1))) :
    F (a++[x]++c) = F (a++[y]++c) := by
  have h0 : ((a++[x,y]++c).eraseIdx a.length) = a++[y]++c := by
    rw [List.append_assoc, List.eraseIdx_append]
    simp
  have h1 : ((a++[x,y]++c).eraseIdx (a.length+1)) = a++[x]++c := by
    rw [List.append_assoc, List.eraseIdx_append]
    simp [show ¬ a.length+1<a.length by omega]
  rw [h0,h1] at h
  exact h.symm

theorem delete_first_factor {α β : Type} (F : List α → β) (L U : Nat)
    (h : ∀ a xs, (a::xs).Nodup → L≤xs.length → xs.length+1≤U → F (a::xs)=F xs)
    (xs : List α) (hn : xs.Nodup) (hl : L≤xs.length) (hu : xs.length≤U) :
    F xs = F (xs.drop (xs.length-L)) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases hz : L≤xs.length
    · have htail := (List.nodup_cons.mp hn).2
      have hut : xs.length≤U := by simp at hu; omega
      have he : (a::xs).length-L = (xs.length-L)+1 := by simp; omega
      rw [h a xs hn hz (by simpa using hu), he, List.drop_succ_cons]
      exact ih htail hz hut
    · have he : (a::xs).length-L=0 := by simp at hl ⊢; omega
      rw [he, List.drop_zero]

#print axioms triple_forced_high
#print axioms quadruple_forced_high
#print axioms safe_replacement
#print axioms safe_deletion
#print axioms forced_room
#print axioms room_extreme
#print axioms prefix_rank_visible
#print axioms prefix_early_delete
#print axioms prefix_invisible
#print axioms erase_adjacent_replace
#print axioms delete_first_factor
