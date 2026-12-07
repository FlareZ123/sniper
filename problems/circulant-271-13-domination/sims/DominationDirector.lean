import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace P3846

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_add (f : Nat → Nat) (a b : Nat) :
    sumN f (a+b) = sumN f a + sumN (fun i => f (a+i)) b := by
  induction b with
  | zero => simp [sumN]
  | succ b ih =>
    rw [Nat.add_succ, sumN, ih, sumN]
    omega

theorem sumN_congr (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_plus (f g : Nat → Nat) (n : Nat) :
    sumN (fun i => f i + g i) n = sumN f n + sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_lower (f : Nat → Nat) (n : Nat) (k : Nat)
    (h : ∀ i, i < n → k ≤ f i) : n*k ≤ sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN, Nat.succ_mul]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    omega

theorem sumN_point (f : Nat → Nat) (n i : Nat) (hi : i < n) : f i ≤ sumN f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sumN]
    by_cases h : i = n
    · subst i; omega
    · have h1 := ih (by omega); omega

theorem sumN_period_shift (f : Nat → Nat) (n j : Nat)
    (period : ∀ i, f (i+n) = f i) :
    sumN (fun i => f (j+i)) n = sumN f n := by
  have h := sumN_add f j n
  have h' := sumN_add f n j
  have he : sumN (fun i => f (n+i)) j = sumN f j := by
    apply sumN_congr
    intro i _
    rw [Nat.add_comm n i, period]
  rw [he, Nat.add_comm n j] at h'
  omega

def cover (d : Nat → Bool) (i : Nat) : Nat :=
  (d i).toNat + (d (i+12)).toNat + (d (i+13)).toNat +
  (d (i+14)).toNat + (d (i+26)).toNat

def card (d : Nat → Bool) : Nat := sumN (fun i => (d i).toNat) 271

def periodic (d : Nat → Bool) : Prop := ∀ i, d (i+271) = d i

def dominates (d : Nat → Bool) : Prop := ∀ i, i < 271 → 1 ≤ cover d i

def excess (d : Nat → Bool) (i : Nat) := cover d i - 1

theorem cover_period (d : Nat → Bool) (hp : periodic d) :
    ∀ i, cover d (i+271) = cover d i := by
  intro i
  unfold cover
  rw [hp i]
  rw [show i+271+12 = i+12+271 by omega, hp]
  rw [show i+271+13 = i+13+271 by omega, hp]
  rw [show i+271+14 = i+14+271 by omega, hp]
  rw [show i+271+26 = i+26+271 by omega, hp]

theorem cover_sum (d : Nat → Bool) (hp : periodic d) :
    sumN (cover d) 271 = 5 * card d := by
  let f := fun i => (d i).toNat
  have hf : ∀ i, f (i+271) = f i := by intro i; simp [f, hp i]
  have hs (j : Nat) : sumN (fun i => (d (i+j)).toNat) 271 = card d := by
    unfold card
    have h := sumN_period_shift f 271 j hf
    simpa [f, Nat.add_comm] using h
  unfold cover
  repeat rw [sumN_plus]
  rw [hs 12, hs 13, hs 14, hs 26]
  change card d + card d + card d + card d + card d = 5 * card d
  omega

theorem sumN_ones (n : Nat) : sumN (fun _ => 1) n = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

theorem excess_sum (d : Nat → Bool) (hp : periodic d) (hd : dominates d) :
    sumN (excess d) 271 + 271 = 5 * card d := by
  have he : sumN (cover d) 271 = sumN (fun i => excess d i + 1) 271 := by
    apply sumN_congr
    intro i hi
    have h := hd i hi
    unfold excess
    omega
  rw [sumN_plus, sumN_ones, cover_sum d hp] at he
  exact he.symm

theorem sumN_blocks (f : Nat → Nat) (m k : Nat) :
    sumN f (m*k) = sumN (fun j => sumN (fun i => f (j*k+i)) k) m := by
  induction m with
  | zero => simp [sumN]
  | succ m ih => rw [Nat.succ_mul, sumN_add, ih]; rfl

theorem zero_block (f : Nat → Nat) (h : sumN f 271 ≤ 9) :
    ∃ j, j < 10 ∧ ∀ i, i < 27 → f (27*j+i) = 0 := by
  apply Classical.byContradiction
  intro hn
  have hblock : ∀ j, j < 10 → 1 ≤ sumN (fun i => f (j*27+i)) 27 := by
    intro j hj
    apply Classical.byContradiction
    intro hsmall
    apply hn
    refine ⟨j,hj,?_⟩
    intro i hi
    have hh := sumN_point (fun i => f (j*27+i)) 27 i hi
    rw [Nat.mul_comm j 27] at hh hsmall
    omega
  have hlo := sumN_lower (fun j => sumN (fun i => f (j*27+i)) 27) 10 1 hblock
  rw [← sumN_blocks] at hlo
  change 10 ≤ sumN f 270 at hlo
  have hh : sumN f 271 = sumN f 270 + f 270 := rfl
  omega

theorem zero_run (d : Nat → Bool) (hp : periodic d) (hd : dominates d)
    (hc : card d ≤ 56) :
    ∃ j, j < 10 ∧ ∀ i, i < 27 → cover d (27*j+i) = 1 := by
  have he := excess_sum d hp hd
  obtain ⟨j,hj,hzero⟩ := zero_block (excess d) (by omega)
  refine ⟨j,hj,?_⟩
  intro i hi
  have hz := hzero i hi
  have hl := hd (27*j+i) (by omega)
  unfold excess at hz
  omega

-- The exact-budget bridge.  The edge lengths are indexed by their position.
theorem budget_bridge (cost : Nat → Nat) (l : Nat)
    (h : sumN cost l ≤ 9) :
    sumN cost l ≤ 4 ∨ ∃ i, i < l ∧ sumN cost i ≤ 4 ∧ 5 ≤ sumN cost i + cost i ∧
      sumN (fun j => cost (i+1+j)) (l-i-1) ≤ 4 ∧
      sumN cost i + cost i + sumN (fun j => cost (i+1+j)) (l-i-1) = sumN cost l := by
  induction l with
  | zero => exact Or.inl (by simp [sumN])
  | succ l ih =>
    have hs : sumN cost (l+1) = sumN cost l + cost l := rfl
    have hpre : sumN cost l ≤ 9 := by omega
    rcases ih hpre with hsmall | ⟨i, hi, hp, hcross, ht, he⟩
    · by_cases hh : sumN cost (l+1) ≤ 4
      · exact Or.inl hh
      · refine Or.inr ⟨l, by omega, hsmall, by omega, ?_, ?_⟩
        · simp [sumN]
        · simp [sumN]
    · have htlen : l+1-i-1 = (l-i-1)+1 := by omega
      have hidx : i+1+(l-i-1) = l := by omega
      refine Or.inr ⟨i, by omega, hp, hcross, ?_, ?_⟩
      · rw [htlen, sumN, hidx]
        omega
      · rw [htlen, sumN, hidx, hs]
        omega

-- A periodic Boolean sequence is the indicator of a subset of Z/271Z.
def lift (d : Fin 271 → Bool) (i : Nat) : Bool := d ⟨i % 271, Nat.mod_lt _ (by decide)⟩

theorem lift_period (d : Fin 271 → Bool) : periodic (lift d) := by
  intro i
  unfold lift
  congr 1
  apply Fin.ext
  simp

theorem periodic_eq_lift (d : Nat → Bool) (hp : periodic d) :
    lift (fun i : Fin 271 => d i.val) = d := by
  funext i
  change d (i % 271) = d i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : i < 271
    · rw [Nat.mod_eq_of_lt h]
    · have hlt : i-271 < i := by omega
      have he : i-271+271 = i := by omega
      have hm : i % 271 = (i-271) % 271 := by omega
      rw [hm,ih (i-271) hlt]
      exact (hp (i-271)).symm.trans (congrArg d he)


def graphCover (d : Nat → Bool) (i : Nat) : Nat :=
  (d (i+258)).toNat + (d (i+270)).toNat + (d i).toNat +
  (d (i+1)).toNat + (d (i+13)).toNat

def graphDominates (d : Nat → Bool) : Prop := ∀ i, 1 ≤ graphCover d i

theorem graphCover_shift (d : Nat → Bool) (hp : periodic d) (i : Nat) :
    graphCover d (i+13) = cover d i := by
  unfold graphCover cover
  rw [show i+13+258 = i+271 by omega, hp]
  rw [show i+13+270 = i+12+271 by omega, hp]

theorem cover_shift (d : Nat → Bool) (hp : periodic d) (i : Nat) :
    cover d (i+258) = graphCover d i := by
  unfold graphCover cover
  rw [show i+258+12 = i+270 by omega]
  rw [show i+258+13 = i+271 by omega, hp]
  rw [show i+258+14 = i+1+271 by omega, hp]
  rw [show i+258+26 = i+13+271 by omega, hp]

theorem dom_all (d : Nat → Bool) (hp : periodic d) (hd : dominates d) (i : Nat) :
    1 ≤ cover d i := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : i < 271
    · exact hd i h
    · have he : i-271+271 = i := by omega
      rw [← he, cover_period d hp]
      exact ih (i-271) (by omega)

def witness (i : Nat) : Bool :=
  let k := i % 271
  k % 5 == 0 || k == 4 || k == 9

theorem witness_period : periodic witness := by
  intro i
  unfold witness
  simp

theorem witness_card : card witness = 57 := by decide

theorem witness_dom : dominates witness := by
  have h : ∀ i : Fin 271, 1 ≤ cover witness i.val := by decide
  intro i hi
  exact h ⟨i,hi⟩

theorem witness_graph : graphDominates witness := by
  intro i
  rw [← cover_shift witness witness_period]
  exact dom_all witness witness_period witness_dom _

-- Encode a window in chronological big-endian order: bit 25 is the oldest.
def pack (d : Nat → Bool) (i : Nat) : (n : Nat) → BitVec n
  | 0 => 0#0
  | n+1 => BitVec.cons (d i) (pack d (i+1) n)

theorem pack_bit (d : Nat → Bool) (i n j : Nat) (h : j < n) :
    (pack d i n).getLsbD j = d (i+n-1-j) := by
  induction n generalizing i j with
  | zero => omega
  | succ n ih =>
    rw [pack, BitVec.getLsbD_cons]
    by_cases he : j = n
    · rw [ite_eq_left he]
      congr 1
      omega
    · rw [ite_eq_right he, ih (i+1) j (by omega)]
      congr 1
      omega

abbrev Window := BitVec 26

def window (d : Nat → Bool) (i : Nat) : Window := pack d i 26

def next (s : Window) (b : Bool) : Window := s.shiftConcat b

def score (s : Window) (b : Bool) : Nat :=
  (s.getLsbD 25).toNat + (s.getLsbD 13).toNat +
  (s.getLsbD 12).toNat + (s.getLsbD 11).toNat + b.toNat

theorem window_next (d : Nat → Bool) (i : Nat) :
    window d (i+1) = next (window d i) (d (i+26)) := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  unfold window next
  rw [BitVec.getLsbD_shiftConcat, pack_bit d (i+1) 26 j hj]
  simp only [decide_eq_true hj, Bool.true_and]
  by_cases h : j = 0
  · subst j; simp
  · rw [ite_eq_right h, pack_bit d i 26 (j-1) (by omega)]
    congr 1
    omega

theorem window_score (d : Nat → Bool) (i : Nat) :
    score (window d i) (d (i+26)) = cover d i := by
  unfold score window cover
  rw [pack_bit d i 26 25 (by decide), pack_bit d i 26 13 (by decide),
      pack_bit d i 26 12 (by decide), pack_bit d i 26 11 (by decide)]
  have h0 : i+26-1-25 = i := by omega
  have h1 : i+26-1-13 = i+12 := by omega
  have h2 : i+26-1-12 = i+13 := by omega
  have h3 : i+26-1-11 = i+14 := by omega
  rw [h0,h1,h2,h3]

theorem window_period (d : Nat → Bool) (hp : periodic d) (i : Nat) :
    window d (i+271) = window d i := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  unfold window
  rw [pack_bit d (i+271) 26 j hj, pack_bit d i 26 j hj]
  rw [show i+271+26-1-j = (i+26-1-j)+271 by omega, hp]

def prev (s : Window) (b : Bool) : Window := BitVec.cons b ((s >>> 1).truncate 25)

def revScore (s : Window) (b : Bool) : Nat :=
  b.toNat + (s.getLsbD 14).toNat + (s.getLsbD 13).toNat +
  (s.getLsbD 12).toNat + (s.getLsbD 0).toNat

theorem prev_next (s : Window) (b : Bool) : prev (next s b) (s.getLsbD 25) = s := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  unfold prev next
  rw [BitVec.getLsbD_cons]
  by_cases h : i = 25
  · simp [h]
  · rw [ite_eq_right h]
    have h25 : i < 25 := by omega
    have h26 : 1+i < 26 := by omega
    simp [h25, h26]
    rw [← BitVec.getLsbD_eq_getElem, BitVec.getLsbD_shiftConcat]
    simp [h26]

theorem reverse_score (s : Window) (b : Bool) :
    revScore (next s b) (s.getLsbD 25) = score s b := by
  unfold revScore score next
  rw [BitVec.getLsbD_shiftConcat, BitVec.getLsbD_shiftConcat,
      BitVec.getLsbD_shiftConcat, BitVec.getLsbD_shiftConcat]
  simp

theorem rotated_small (d : Nat → Bool) (hp : periodic d) (hd : dominates d)
    (hc : card d ≤ 56) : ∃ e : Nat → Bool, periodic e ∧ dominates e ∧
      card e ≤ 56 ∧ (∀ i, i < 27 → cover e i = 1) := by
  obtain ⟨j,_,hj⟩ := zero_run d hp hd hc
  let a := 27*j
  let e := fun i => d (a+i)
  have ep : periodic e := by
    intro i
    unfold e
    rw [show a+(i+271) = a+i+271 by omega, hp]
  have ec : ∀ i, cover e i = cover d (a+i) := by
    intro i
    unfold cover e
    simp only [Nat.add_assoc]
  have ed : dominates e := by
    intro i _
    rw [ec]
    exact dom_all d hp hd _
  have hcard : card e = card d := by
    unfold card e
    apply sumN_period_shift (fun i => (d i).toNat) 271 a
    intro i
    rw [hp]
  exact ⟨e,ep,ed,hcard ▸ hc, fun i hi => (ec i).trans (hj i hi)⟩

-- The finite statement a certificate must exclude: a length-271 closed walk,
-- first 27 edges exactly covered, and total nonnegative excess at most nine.
def BadWalk : Prop := ∃ (w : Nat → Window) (b : Nat → Bool),
  w 271 = w 0 ∧
  (∀ i, i < 271 → w (i+1) = next (w i) (b i) ∧ 1 ≤ score (w i) (b i)) ∧
  (∀ i, i < 27 → score (w i) (b i) = 1) ∧
  sumN (fun i => score (w i) (b i) - 1) 271 ≤ 9

theorem bad_walk_of_small (d : Nat → Bool) (hp : periodic d) (hd : dominates d)
    (hc : card d ≤ 56) : BadWalk := by
  obtain ⟨j,_,hj⟩ := zero_run d hp hd hc
  let a := 27*j
  let e := fun i => d (a+i)
  have ep : periodic e := by
    intro i
    unfold e
    rw [show a+(i+271) = a+i+271 by omega, hp]
  have ec : ∀ i, cover e i = cover d (a+i) := by
    intro i
    unfold cover e
    simp only [Nat.add_assoc]
  have ed : dominates e := by
    intro i _
    rw [ec]
    exact dom_all d hp hd _
  have hcard : card e = card d := by
    unfold card e
    apply sumN_period_shift (fun i => (d i).toNat) 271 a
    intro i
    rw [hp]
  refine ⟨window e, fun i => e (i+26), ?_, ?_, ?_, ?_⟩
  · exact window_period e ep 0
  · intro i hi
    exact ⟨window_next e i, by rw [window_score]; exact ed i hi⟩
  · intro i hi
    rw [window_score, ec]
    exact hj i hi
  · have hsum : sumN (fun i => score (window e i) (e (i+26)) - 1) 271 =
        sumN (excess e) 271 := by
      apply sumN_congr
      intro i _
      rw [window_score]
      rfl
    rw [hsum]
    have he := excess_sum e ep ed
    omega

-- This is the precise graph-level theorem conditional on the remaining finite certificate.
theorem graph_lower_from_certificate (h : ¬ BadWalk) (d : Nat → Bool)
    (hp : periodic d) (hd : graphDominates d) : 57 ≤ card d := by
  apply Classical.byContradiction
  intro hn
  apply h
  apply bad_walk_of_small d hp
  · intro i _
    rw [← graphCover_shift d hp]
    exact hd _
  · omega

#print axioms rotated_small
#print axioms witness_graph
#print axioms witness_card
#print axioms zero_run
#print axioms budget_bridge
#print axioms prev_next
#print axioms reverse_score
#print axioms bad_walk_of_small
#print axioms graph_lower_from_certificate

end P3846
