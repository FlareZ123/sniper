import Std

namespace BinCover24

-- A first-layer label shrink chooses one group per start. The resulting
-- fibres remain inside every old second-layer label reached by that group.
theorem shrink_to_fibres {X Y Z : Type} (old : Y → X → Prop)
    (next : Y → Z → Prop) (last : Z → X → Prop) (choose : X → Y)
    (hchoose : ∀ x, old (choose x) x)
    (hmono : ∀ y z x, old y x → next y z → last z x) :
    ∀ x y z, choose x = y → next y z → last z x := by
  intro x y z h hn
  subst y
  exact hmono (choose x) z x (hchoose x) hn

theorem fibre_count_append {X : Type} (p : X → Bool) (xs ys : List X) :
    (xs ++ ys).countP p = xs.countP p + ys.countP p := List.countP_append

theorem fibre_replicate {X : Type} (p : X → Bool) (x : X) (w : Nat) :
    (List.replicate w x).countP p = if p x then w else 0 := List.countP_replicate

theorem fibre_weight_sum {X : Type} (groups : List (X × Nat)) (p : X → Bool) :
    (groups.flatMap (fun x => List.replicate x.2 x.1)).countP p =
      (groups.map (fun x => if p x.1 then x.2 else 0)).sum := by
  induction groups with
  | nil => rfl
  | cons a xs ih => simp [List.flatMap_cons, List.countP_append, List.countP_replicate, ih]

def blockMax : List Nat → Nat
  | [] => 0
  | a :: xs => max a (blockMax xs)

theorem le_blockMax (l : List Nat) (a : Nat) (ha : a ∈ l) : a ≤ blockMax l := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih ha) (Nat.le_max_right _ _)

def high (x : Nat) (l : List Nat) : Nat := l.countP (fun a => x < a)

def highBlocks (x : Nat) (blocks : List (List Nat)) : Nat :=
  blocks.countP (fun l => x < blockMax l)

-- Every high load is in a high block, which has only f positions.
theorem high_load_bound (f x : Nat) (blocks : List (List Nat))
    (hlen : ∀ l ∈ blocks, l.length = f) :
    high x blocks.flatten ≤ f * highBlocks x blocks := by
  induction blocks with
  | nil => simp [high, highBlocks]
  | cons b bs ih =>
    have hb := hlen b (by simp)
    have ht := ih (fun l hl => hlen l (by simp [hl]))
    have H : high x b ≤ f := by
      simpa [high, hb] using (List.countP_le_length (l := b) (p := fun a => x < a))
    by_cases h : x < blockMax b
    · simp [high, highBlocks, List.countP_append, h, Nat.mul_add] at ht ⊢
      unfold high at H
      omega
    · have hzero : high x b = 0 := by
        apply List.countP_eq_zero.mpr
        intro a ha
        have h1 := le_blockMax b a ha
        simp
        omega
      simp [high, highBlocks, List.countP_append, h] at ht ⊢
      unfold high at hzero
      omega

-- In a descending list, a low value at index j bounds the number of high
-- values by j, while a high value at index j forces at least j+1 high values.
theorem high_le_index (x : Nat) (l : List Nat) (j : Nat) (hj : j < l.length)
    (hs : l.Pairwise (fun a b => b ≤ a)) (h : l[j] ≤ x) : high x l ≤ j := by
  induction l generalizing j with
  | nil => simp at hj
  | cons a l ih =>
    rw [List.pairwise_cons] at hs
    cases j with
    | zero =>
      apply Nat.le_of_eq
      apply List.countP_eq_zero.mpr
      intro b hb
      simp only [List.mem_cons] at hb
      simp at h
      rcases hb with rfl | hb
      · simp; omega
      · have hb' := hs.1 b hb
        simp; omega
    | succ j =>
      have hj' : j < l.length := by simpa using hj
      have h' : l[j] ≤ x := by simpa using h
      have hrest := ih j hj' hs.2 h'
      unfold high at hrest ⊢
      rw [List.countP_cons]
      split <;> omega

theorem high_ge_index (x : Nat) (l : List Nat) (j : Nat) (hj : j < l.length)
    (hs : l.Pairwise (fun a b => b ≤ a)) (h : x < l[j]) : j+1 ≤ high x l := by
  induction l generalizing j with
  | nil => simp at hj
  | cons a l ih =>
    rw [List.pairwise_cons] at hs
    cases j with
    | zero => simp [high, (show x < a from h)]
    | succ j =>
      have hj' : j < l.length := by simpa using hj
      have h' : x < l[j] := by simpa using h
      have ha := hs.1 l[j] (List.getElem_mem hj')
      have hx : x < a := by omega
      have hrest := ih j hj' hs.2 h'
      unfold high at hrest ⊢
      simp [hx]
      omega

-- Sort the old block maxima, and sort the loads globally. The first
-- (largest) entry of each new length-f block is at most the corresponding
-- old sorted maximum. Perm hypotheses preserve the multisets.
theorem sorted_block_rank (f j : Nat) (old : List (List Nat)) (loads maxima : List Nat)
    (hj : j < maxima.length) (hl : j*f < loads.length)
    (hlen : ∀ l ∈ old, l.length = f)
    (hload : loads.Perm old.flatten) (hmax : maxima.Perm (old.map blockMax))
    (hsload : loads.Pairwise (fun a b => b ≤ a))
    (hsmax : maxima.Pairwise (fun a b => b ≤ a)) :
    loads[j*f] ≤ maxima[j] := by
  apply Nat.le_of_not_gt
  intro hgt
  have hb := high_load_bound f maxima[j] old hlen
  have hp := high_ge_index maxima[j] loads (j*f) hl hsload hgt
  have hm := high_le_index maxima[j] maxima j hj hsmax (Nat.le_refl _)
  have heq : high maxima[j] loads = high maxima[j] old.flatten := by
    exact hload.countP_eq _
  have heq2 : high maxima[j] maxima = highBlocks maxima[j] old := by
    unfold high highBlocks
    rw [hmax.countP_eq, List.countP_map]
    rfl
  rw [← heq, ← heq2] at hb
  have hmul := Nat.mul_le_mul_left f hm
  rw [Nat.mul_comm f j] at hmul
  omega

-- If at most L*f heavy-bin loads are positive, no new block after L
-- can have a positive maximum.
theorem no_late_positive (loads : List Nat) (L f j : Nat)
    (hj : j*f < loads.length) (hs : loads.Pairwise (fun a b => b ≤ a))
    (hcount : high 0 loads ≤ L*f) (hL : L ≤ j) : loads[j*f] = 0 := by
  apply Nat.eq_zero_of_not_pos
  intro hpos
  have hp := high_ge_index 0 loads (j*f) hj hs hpos
  have hm := Nat.mul_le_mul_right f hL
  omega

def light (k w : Nat) : Bool := 2*w ≤ k

theorem double_sum_bound (k : Nat) (ws : List Nat)
    (h : ∀ w ∈ ws, w ≤ k) :
    2*ws.sum + (ws.countP (light k))*k ≤ 2*ws.length*k := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hw := h w (by simp)
    have ht := ih (fun v hv => h v (by simp [hv]))
    by_cases h' : 2*w ≤ k
    · simp [light, h', Nat.mul_add, Nat.add_mul] at ht ⊢
      omega
    · simp [light, h', Nat.mul_add, Nat.add_mul] at ht ⊢
      omega

theorem light_count_lt (k q t : Nat) (ws : List Nat)
    (h : ∀ w ∈ ws, w ≤ k) (hlen : ws.length ≤ q+t)
    (htotal : q*k < ws.sum) : ws.countP (light k) < 2*t := by
  have hh := double_sum_bound k ws h
  have hm := Nat.mul_le_mul_right k hlen
  apply Nat.lt_of_not_ge
  intro hge
  have hl := Nat.mul_le_mul_right k hge
  simp [Nat.add_mul, Nat.mul_assoc] at hh hm hl
  omega

-- Nonheavy bins must carry more than p*f*k light load, where
-- p=q-e and b=e*k+p*k+r. Each incidence weighs at most k/2.
theorem outside_incidence (f k p r O N : Nat) (hf : 0 < f) (hr : 0 < r)
    (hload : f*(p*k+r) ≤ O) (hsmall : 2*O ≤ N*k) :
    2*(p*f) < N := by
  have hprod : 0 < f*r := Nat.mul_pos hf hr
  have heq : f*(p*k+r) = (p*f)*k + f*r := by
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm f p]
  rw [heq] at hload
  apply Nat.lt_of_mul_lt_mul_right (a := k)
  rw [Nat.mul_assoc]
  omega

theorem outside_incidence_half (f k p r O N : Nat) (hk : 0 < k)
    (hr : k ≤ 2*r) (hload : f*(p*k+r) ≤ O) (hsmall : 2*O ≤ N*k) :
    2*(p*f)+f ≤ N := by
  have heq : f*(p*k+r) = (p*f)*k + f*r := by
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm f p]
  rw [heq] at hload
  have hm := Nat.mul_le_mul_left f hr
  rw [← Nat.mul_assoc, Nat.mul_comm f 2, Nat.mul_assoc] at hm
  apply Nat.le_of_mul_le_mul_right _ hk
  rw [Nat.add_mul, Nat.mul_assoc]
  omega

-- Count all L*f light incidences, subtract the nonheavy ones. C is
-- the number of positive heavy-bin loads, delta is 0 or 1.
theorem positive_load_bound (L t p f N C delta : Nat) (hf : 0 < f)
    (hL : L=p+t) (hN : (2*p+delta)*f ≤ N) (hall : N+C ≤ L*f) :
    C ≤ (2*t-L-delta)*f := by
  have hmul : (2*p+delta)*f ≤ L*f := by omega
  have hle : 2*p+delta ≤ L := Nat.le_of_mul_le_mul_right hmul hf
  have heq : L-(2*p+delta) = 2*t-L-delta := by omega
  rw [← heq, Nat.sub_mul]
  omega

theorem peel_count (q t t' L c e delta : Nat) (ht : 1 ≤ t') (htt : t' ≤ t)
    (he : e+L = q+t') (hL : L+delta ≤ 2*t')
    (hc : c ≤ 2*t'-L-delta) : q-(t-delta) ≤ e-c := by omega

-- Scalar capacity implications for the surplus-three case.
theorem all_pairs_bound (a b c k D R r : Nat)
    (hab : a ≤ b) (hbc : b ≤ c) (hA : a+b+c ≤ k)
    (hD : r+D = a+b+c) (hR : R ≤ D) (hpair : b+c ≤ R) : 3*r ≤ k := by omega

theorem two_pairs_bound (a b c k D R r : Nat)
    (_hab : a ≤ b) (hbc : b ≤ c) (hA : a+b+c ≤ k)
    (hD : r+D = a+b+c) (hR : R ≤ D) (hpair : a+c ≤ R) : 2*r ≤ k := by omega

theorem one_pair_bound (a b c k D R r : Nat)
    (hA : a+b+c ≤ k) (hD : r+D = a+b+c) (hR : R ≤ D)
    (hc : c ≤ R) (hab : a+b ≤ R) : 2*r ≤ k := by omega

theorem quarter_bound (a b c k D R R' r : Nat)
    (hab : a ≤ b) (hA : a+b+c ≤ k) (hD : r+D = a+b+c)
    (hR : R+R' ≤ D) (hc : c ≤ R) (hp : a+b ≤ R) (hb : b ≤ R') :
    4*r ≤ k := by omega

theorem singles_two_thirds (a b c k D r : Nat)
    (hab : a ≤ b) (hbc : b ≤ c) (hA : a+b+c ≤ k)
    (hD : r+D = a+b+c) (hc : c ≤ D) : 3*r ≤ 2*k := by omega

-- AB, AC, BC and C-only multiplicities.
theorem pair_schedule (d m : Nat) (h : 3*d ≤ 2*m) :
    ∃ ab ac bc c : Nat,
      ab+ac=d ∧ ab+bc=d ∧ ac+bc+c=d ∧ ab+ac+bc+c≤m := by
  refine ⟨d/2+d%2, d/2, d/2, d%2, ?_⟩
  omega

theorem third_stock (f s : Nat) (hs : s ≤ f) (h : f ≤ 3*s) :
    3*(f-s) ≤ 2*f := by omega

theorem two_thirds_stock (f s : Nat) (hs : s ≤ f) (h : 2*f ≤ 3*s) :
    3*(f-s) ≤ f := by omega

theorem quarter_stock (f s : Nat) (hs : s ≤ f) (h : f ≤ 4*s) :
    ∃ u v : Nat, u≤s ∧ u+v=f-s ∧ 2*v≤f := by
  refine ⟨min s (f-s), (f-s)-min s (f-s), ?_⟩
  omega

#print axioms shrink_to_fibres
#print axioms fibre_weight_sum
#print axioms high_load_bound
#print axioms sorted_block_rank
#print axioms no_late_positive
#print axioms double_sum_bound
#print axioms light_count_lt
#print axioms outside_incidence
#print axioms outside_incidence_half
#print axioms positive_load_bound
#print axioms peel_count
#print axioms all_pairs_bound
#print axioms two_pairs_bound
#print axioms one_pair_bound
#print axioms quarter_bound
#print axioms singles_two_thirds
#print axioms pair_schedule
#print axioms third_stock
#print axioms two_thirds_stock
#print axioms quarter_stock
end BinCover24
