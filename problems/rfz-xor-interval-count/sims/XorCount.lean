import Std

namespace XorCount

abbrev Cnt (xs ys : List Nat) (p : Nat → Nat → Bool) : Nat :=
  (xs.map (fun x => ys.countP (p x))).sum

def count (a b h : Nat) : Nat :=
  Cnt (List.range a) (List.range b) (fun x y => decide ((x ^^^ y) < h))

private theorem sum_const (xs : List Nat) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

private theorem sum_add (xs : List Nat) (f g : Nat → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem cnt_append_left (xs xs' ys : List Nat) (p : Nat → Nat → Bool) :
    Cnt (xs ++ xs') ys p = Cnt xs ys p + Cnt xs' ys p := by
  simp [Cnt, List.map_append]

private theorem cnt_append_right (xs ys ys' : List Nat) (p : Nat → Nat → Bool) :
    Cnt xs (ys ++ ys') p = Cnt xs ys p + Cnt xs ys' p := by
  simp only [Cnt, List.countP_append]
  exact sum_add xs (fun x => ys.countP (p x)) (fun x => ys'.countP (p x))

private theorem cnt_map_left (xs ys : List Nat) (f : Nat → Nat) (p : Nat → Nat → Bool) :
    Cnt (xs.map f) ys p = Cnt xs ys (fun x y => p (f x) y) := by
  simp [Cnt, List.map_map, Function.comp_def]

private theorem cnt_map_right (xs ys : List Nat) (f : Nat → Nat) (p : Nat → Nat → Bool) :
    Cnt xs (ys.map f) p = Cnt xs ys (fun x y => p x (f y)) := by
  simp [Cnt, List.countP_map, Function.comp_def]

private theorem cnt_congr (xs ys : List Nat) (p q : Nat → Nat → Bool)
    (H : ∀ x ∈ xs, ∀ y ∈ ys, p x y = true ↔ q x y = true) :
    Cnt xs ys p = Cnt xs ys q := by
  unfold Cnt
  congr 1
  apply List.map_congr_left
  intro x hx
  apply List.countP_congr
  exact H x hx

private theorem cnt_rows (xs ys : List Nat) (p : Nat → Nat → Bool) (c : Nat)
    (H : ∀ x ∈ xs, ys.countP (p x) = c) : Cnt xs ys p = xs.length * c := by
  unfold Cnt
  rw [List.map_congr_left (g := fun _ => c) H]
  exact sum_const xs c

private theorem cnt_all (xs ys : List Nat) (p : Nat → Nat → Bool)
    (H : ∀ x ∈ xs, ∀ y ∈ ys, p x y = true) : Cnt xs ys p = xs.length * ys.length := by
  apply cnt_rows
  intro x hx
  exact List.countP_eq_length.mpr (H x hx)

private theorem cnt_none (xs ys : List Nat) (p : Nat → Nat → Bool)
    (H : ∀ x ∈ xs, ∀ y ∈ ys, p x y ≠ true) : Cnt xs ys p = 0 := by
  rw [cnt_rows xs ys p 0 (fun x hx => List.countP_eq_zero.mpr (H x hx))]
  simp

private theorem cnt_single_swap (x : Nat) (ys : List Nat) (p : Nat → Nat → Bool) :
    Cnt [x] ys p = Cnt ys [x] (fun y x => p x y) := by
  induction ys with
  | nil => simp [Cnt]
  | cons y ys ih =>
    simp only [Cnt, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      List.countP_cons, List.countP_nil, Nat.add_zero, Nat.zero_add] at *
    cases p x y <;> simp <;> omega

private theorem cnt_swap (xs ys : List Nat) (p : Nat → Nat → Bool) :
    Cnt xs ys p = Cnt ys xs (fun y x => p x y) := by
  induction xs with
  | nil =>
    simp only [Cnt, List.map_nil, List.sum_nil]
    symm
    exact (cnt_rows ys [] (fun y x => p x y) 0 (by simp)).trans (by simp)
  | cons x xs ih =>
    have he : x :: xs = [x] ++ xs := rfl
    rw [he, cnt_append_left, cnt_append_right, ih, cnt_single_swap]

private theorem xor_inv (x y : Nat) : x ^^^ (x ^^^ y) = y := by
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

private theorem xor_eq_zero_iff (x y : Nat) : x ^^^ y = 0 ↔ x = y := by
  constructor
  · intro h
    have H := xor_inv x y
    rw [h, Nat.xor_zero] at H
    exact H
  · intro h; subst y; exact Nat.xor_self x

-- The exact high/low split for every power-of-two block size.
theorem xor_block (x y k h : Nat) (hh : h ≤ 2^k) :
    x ^^^ y < h ↔ x / 2^k = y / 2^k ∧ (x % 2^k) ^^^ (y % 2^k) < h := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  rw [← Nat.xor_mod_two_pow]
  constructor
  · intro hxy
    have hz : (x ^^^ y) / 2^k = 0 := Nat.div_eq_of_lt (by omega)
    rw [Nat.xor_div_two_pow, xor_eq_zero_iff] at hz
    exact ⟨hz, by rw [Nat.mod_eq_of_lt (by omega : x ^^^ y < 2^k)]; exact hxy⟩
  · intro ⟨hd, hr⟩
    have hz : (x ^^^ y) / 2^k = 0 := by rw [Nat.xor_div_two_pow, hd, Nat.xor_self]
    rw [Nat.mod_eq_of_lt (Nat.lt_of_div_eq_zero hp hz)] at hr
    exact hr

theorem shift_same_block (x y k h : Nat) (hh : h ≤ 2^k) :
    ((2^k + x) ^^^ (2^k + y)) < h ↔ x ^^^ y < h := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  rw [xor_block _ _ _ _ hh, xor_block x y k h hh]
  simp [Nat.add_div_left _ hp, Nat.add_mod_left]

theorem cross_blocks (x y k h : Nat) (hx : x < 2^k) (hh : h ≤ 2^k) :
    ¬ x ^^^ (2^k + y) < h := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  rw [xor_block _ _ _ _ hh, Nat.div_eq_of_lt hx, Nat.add_div_left _ hp]
  intro H
  exact Nat.noConfusion H.1

private theorem nodup_map_inj (xs : List Nat) (f : Nat → Nat)
    (H : ∀ x y, f x = f y → x = y) (hn : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons, List.map_cons, List.mem_map] at *
    exact ⟨fun ⟨y,hy,he⟩ => hn.1 (H _ _ he ▸ hy), ih hn.2⟩

private theorem xor_perm_range (x k : Nat) (hx : x < 2^k) :
    ((List.range (2^k)).map (fun y => x ^^^ y)).Perm (List.range (2^k)) := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ _ (by
    intro a b h
    have H := congrArg (fun z => x ^^^ z) h
    simpa [xor_inv] using H) List.nodup_range) List.nodup_range).mpr
  intro y
  simp only [List.mem_map, List.mem_range]
  constructor
  · rintro ⟨z,hz,rfl⟩; exact Nat.xor_lt_two_pow hx hz
  · intro hy; exact ⟨x ^^^ y, Nat.xor_lt_two_pow hx hy, xor_inv x y⟩

private theorem countP_range_lt (b h : Nat) (hh : h ≤ b) :
    (List.range b).countP (fun y => decide (y < h)) = h := by
  have he : b = h + (b-h) := by omega
  conv => lhs; rw [he, List.range_add, List.countP_append, List.countP_map]
  have h1 : (List.range h).countP (fun y => decide (y<h)) = h := by
    calc
      _ = (List.range h).length := List.countP_eq_length.mpr (by intro a ha; simpa using List.mem_range.mp ha)
      _ = h := List.length_range
  have h2 : (List.range (b-h)).countP ((fun y => decide (y<h)) ∘ (h+·)) = 0 := by
    apply List.countP_eq_zero.mpr; simp
  rw [h1,h2]; simp

-- A complete dyadic block gives exactly h partners for every fixed row.
theorem full_row (x k h : Nat) (hx : x < 2^k) (hh : h ≤ 2^k) :
    (List.range (2^k)).countP (fun y => decide (x ^^^ y < h)) = h := by
  have H := (xor_perm_range x k hx).countP_eq (fun y => decide (y < h))
  simpa [List.countP_map, Function.comp_def, countP_range_lt _ _ hh] using H

-- One full block on the left (or both sides) may be counted directly.
theorem full_rect (a k h : Nat) (ha : a ≤ 2^k) (hh : h ≤ 2^k) :
    count a (2^k) h = a*h := by
  unfold count
  rw [cnt_rows _ _ _ h (by intro x hx; exact full_row x k h (by simp at hx; omega) hh)]
  simp

-- The symmetric count is additive when one removes a complete leading block.
theorem peel (s k h : Nat) (hh : h ≤ 2^k) :
    count (2^k+s) (2^k+s) h = 2^k*h + count s s h := by
  unfold count
  rw [List.range_add, cnt_append_left, cnt_append_right, cnt_append_right]
  rw [cnt_map_right, cnt_map_left, cnt_map_left, cnt_map_right]
  have hfull : Cnt (List.range (2^k)) (List.range (2^k)) (fun x y => decide (x ^^^ y < h)) = 2^k*h :=
    full_rect (2^k) k h (Nat.le_refl _) hh
  have hcross : Cnt (List.range (2^k)) (List.range s) (fun x y => decide (x ^^^ (2^k+y) < h)) = 0 := by
    apply cnt_none; intro x hx y hy; simp only [List.mem_range] at hx
    simpa using cross_blocks x y k h hx hh
  have hcross' : Cnt (List.range s) (List.range (2^k)) (fun x y => decide ((2^k+x) ^^^ y < h)) = 0 := by
    apply cnt_none; intro x hx y hy; simp only [List.mem_range] at hy
    rw [Nat.xor_comm]; simpa using cross_blocks y x k h hy hh
  have hsame : Cnt (List.range s) (List.range s) (fun x y => decide ((2^k+x) ^^^ (2^k+y) < h)) = count s s h := by
    unfold count; apply cnt_congr; intro x hx y hy; simp [shift_same_block x y k h hh]
  rw [hfull,hcross,hcross',hsame]
  simp [count]

-- Peel every complete block; only the final remainder remains.
theorem peel_all (q r k h : Nat) (hh : h ≤ 2^k) :
    count (q*2^k+r) (q*2^k+r) h = (q*2^k)*h + count r r h := by
  induction q with
  | zero => simp
  | succ q ih =>
    have H : (q+1)*2^k+r = 2^k+(q*2^k+r) := by simp [Nat.add_mul, Nat.add_left_comm, Nat.add_comm]
    rw [H, peel _ _ _ hh, ih, Nat.succ_mul, Nat.add_mul]
    omega

-- Two short intervals cannot produce a high bit outside the block.
theorem all_low (a b k h : Nat) (ha : a ≤ 2^k) (hb : b ≤ 2^k) (hh : 2^k ≤ h) :
    count a b h = a*b := by
  unfold count
  rw [cnt_all _ _ _ (by
    intro x hx y hy
    simp only [List.mem_range] at hx hy
    exact decide_eq_true (Nat.lt_of_lt_of_le (Nat.xor_lt_two_pow (by omega : x < 2^k) (by omega : y < 2^k)) hh))]
  simp

theorem count_symm (a b h : Nat) : count a b h = count b a h := by
  unfold count
  rw [cnt_swap]
  apply cnt_congr
  intro x hx y hy
  rw [Nat.xor_comm]

-- If exactly one of two operands has the new high bit, so does their xor.
theorem xor_cross_high (x y k : Nat) (hx : x < 2^k) (hy : y < 2^k) :
    x ^^^ (2^k+y) = 2^k + (x ^^^ y) := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have hd : (x ^^^ (2^k+y)) / 2^k = 1 := by
    rw [Nat.xor_div_two_pow, Nat.div_eq_of_lt hx, Nat.add_div_left _ hp, Nat.div_eq_of_lt hy]
    decide
  have hr : (x ^^^ (2^k+y)) % 2^k = x ^^^ y := by
    rw [Nat.xor_mod_two_pow, Nat.mod_eq_of_lt hx, Nat.add_mod_left, Nat.mod_eq_of_lt hy]
  calc
    _ = 2^k*((x ^^^ (2^k+y))/2^k) + (x ^^^ (2^k+y)) % 2^k := (Nat.div_add_mod _ _).symm
    _ = _ := by rw [hd,hr]; simp

-- Two high operands in adjacent half-blocks lose the shared high bit.
theorem xor_both_high (x y k : Nat) (hx : x < 2^k) (hy : y < 2^k) :
    (2^k+x) ^^^ (2^k+y) = x ^^^ y := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have hd : ((2^k+x) ^^^ (2^k+y)) / 2^k = 0 := by
    rw [Nat.xor_div_two_pow, Nat.add_div_left _ hp, Nat.add_div_left _ hp, Nat.div_eq_of_lt hx, Nat.div_eq_of_lt hy]
    decide
  have hr : ((2^k+x) ^^^ (2^k+y)) % 2^k = x ^^^ y := by
    rw [Nat.xor_mod_two_pow, Nat.add_mod_left, Nat.add_mod_left, Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy]
  calc
    _ = 2^k*(((2^k+x) ^^^ (2^k+y))/2^k) + ((2^k+x) ^^^ (2^k+y)) % 2^k := (Nat.div_add_mod _ _).symm
    _ = _ := by rw [hd,hr]; simp

-- Formula for the final incomplete block of size at most twice 2^k.
theorem remainder_large (u k h : Nat) (hu : u ≤ 2^k) (hh : 2^k ≤ h) (hh' : h ≤ 2^k+2^k) :
    count (2^k+u) (2^k+u) h = (2^k)*(2^k) + u*u + 2*u*(h-2^k) := by
  unfold count
  rw [List.range_add, cnt_append_left, cnt_append_right, cnt_append_right]
  rw [cnt_map_right, cnt_map_left, cnt_map_left, cnt_map_right]
  have hfull : Cnt (List.range (2^k)) (List.range (2^k)) (fun x y => decide (x ^^^ y < h)) = (2^k)*(2^k) :=
    all_low (2^k) (2^k) k h (Nat.le_refl _) (Nat.le_refl _) hh
  have hcross : Cnt (List.range (2^k)) (List.range u) (fun x y => decide (x ^^^ (2^k+y) < h)) = u*(h-2^k) := by
    calc
      _ = count (2^k) u (h-2^k) := by
        unfold count; apply cnt_congr; intro x hx y hy
        simp only [List.mem_range] at hx hy
        rw [xor_cross_high x y k hx (by omega)]
        simp only [decide_eq_true_eq]; omega
      _ = count u (2^k) (h-2^k) := count_symm _ _ _
      _ = _ := full_rect u k _ hu (by omega)
  have hcross' : Cnt (List.range u) (List.range (2^k)) (fun x y => decide ((2^k+x) ^^^ y < h)) = u*(h-2^k) := by
    rw [cnt_swap]
    calc
      _ = Cnt (List.range (2^k)) (List.range u) (fun x y => decide (x ^^^ (2^k+y) < h)) := by
        apply cnt_congr; intro x hx y hy; rw [Nat.xor_comm]
      _ = _ := hcross
  have hsame : Cnt (List.range u) (List.range u) (fun x y => decide ((2^k+x) ^^^ (2^k+y) < h)) = u*u := by
    calc
      _ = count u u h := by
        unfold count; apply cnt_congr; intro x hx y hy
        simp only [List.mem_range] at hx hy
        rw [xor_both_high x y k (by omega) (by omega)]
      _ = _ := all_low u u k h hu hu hh
  rw [hfull,hcross,hcross',hsame]
  rw [Nat.mul_assoc]
  omega

-- Complete, nonrecursive formula for ordered pairs from the same interval.
theorem closed_count (s h k : Nat) (hh : 2^k ≤ h) (hh' : h < 2^(k+1)) :
    let B := 2^k
    let r := s % (2*B)
    count s s h = (s-r)*h + (if r ≤ B then r*r else B*B+(r-B)*(r-B)+2*(r-B)*(h-B)) := by
  dsimp
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have hd : 2^(k+1) = 2*2^k := by rw [Nat.pow_succ, Nat.mul_comm]
  let r := s % (2*2^k)
  have hr : r < 2*2^k := Nat.mod_lt _ (Nat.mul_pos (by decide) hp)
  have hq : s = (s/(2*2^k))*(2*2^k)+r := by
    dsimp [r]; rw [Nat.mul_comm (s / (2 * 2 ^ k))]; exact (Nat.div_add_mod _ _).symm
  have H := peel_all (s/(2*2^k)) r (k+1) h (Nat.le_of_lt hh')
  rw [hd, ← hq] at H
  have H' : (s/(2*2^k))*(2*2^k) = s-r := by omega
  rw [H'] at H
  change count s s h = (s-r)*h + (if r ≤ 2^k then r*r else 2^k*2^k+(r-2^k)*(r-2^k)+2*(r-2^k)*(h-2^k))
  rw [H]
  by_cases hsmall : r ≤ 2^k
  · rw [ite_eq_left hsmall, all_low r r k h hsmall hsmall hh]
  · rw [ite_eq_right hsmall]
    have he : r = 2^k+(r-2^k) := by omega
    have H2 := remainder_large (r-2^k) k h (by omega) hh (by rw [hd] at hh'; omega)
    rw [← he] at H2
    rw [H2]

#print axioms closed_count
-- Complement in the n-bit cube reverses the integer interval.
theorem xor_mask (x n : Nat) (hx : x < 2^n) : (2^n-1) ^^^ x = 2^n-1-x := by
  induction n generalizing x with
  | zero =>
    have he : x = 0 := by simp at hx; omega
    subst x; decide
  | succ n ih =>
    rw [Nat.pow_succ] at hx ⊢
    have hp : 0 < 2^n := Nat.pow_pos (by decide)
    have hm : 2^n*2-1 = 2^n+(2^n-1) := by omega
    rw [hm]
    by_cases h : x < 2^n
    · rw [Nat.xor_comm, xor_cross_high x (2^n-1) n h (by omega), Nat.xor_comm x, ih x h]
      omega
    · have hsmall : x-2^n < 2^n := by omega
      have he : x = 2^n+(x-2^n) := by omega
      calc
        _ = (2^n+(2^n-1)) ^^^ (2^n+(x-2^n)) := by rw [← he]
        _ = (2^n-1) ^^^ (x-2^n) := xor_both_high _ _ n (by omega) hsmall
        _ = _ := by rw [ih _ hsmall]; omega

private theorem xor_cancel_common (m x y : Nat) : (m ^^^ x) ^^^ (m ^^^ y) = x ^^^ y := by
  rw [Nat.xor_assoc, ← Nat.xor_assoc x m y, Nat.xor_comm x m, Nat.xor_assoc m x y, xor_inv]

def tail (n s : Nat) : List Nat := (List.range s).map (fun i => (2^n-1) ^^^ i)

theorem tail_nodup (n s : Nat) : (tail n s).Nodup := by
  unfold tail
  apply nodup_map_inj _ _ _ List.nodup_range
  intro a b h
  have H := congrArg (fun z => (2^n-1) ^^^ z) h
  simpa [xor_inv] using H

theorem tail_mem (n s x : Nat) (hs : s ≤ 2^n) :
    x ∈ tail n s ↔ 2^n-s ≤ x ∧ x < 2^n := by
  unfold tail
  simp only [List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩
    rw [xor_mask i n (by omega)]
    omega
  · intro ⟨hl,hu⟩
    have h : 2^n-1-x < s := by omega
    refine ⟨2^n-1-x,h,?_⟩
    rw [xor_mask _ n (by omega)]
    omega

private theorem countP_complement (ys : List Nat) (p : Nat → Bool) :
    ys.countP p + ys.countP (fun y => !(p y)) = ys.length := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp only [List.countP_cons, List.length_cons]
    cases p y <;> simp <;> omega

private theorem cnt_complement (xs ys : List Nat) (p : Nat → Nat → Bool) :
    Cnt xs ys p + Cnt xs ys (fun x y => !(p x y)) = xs.length * ys.length := by
  unfold Cnt
  rw [← sum_add]
  rw [List.map_congr_left (g := fun _ => ys.length) (fun x _ => countP_complement ys (p x))]
  exact sum_const _ _

-- Count the source's ordered pairs in A_s whose xor belongs to A_t.
-- Each matching pair determines exactly one c, so this is also the triple count.
def r (n s t : Nat) : Nat :=
  Cnt (tail n s) (tail n s) (fun x y => decide ((x ^^^ y) ∈ tail n t))

theorem r_complement (n s t : Nat) (hs : s ≤ 2^n) (ht : t ≤ 2^n) :
    r n s t = s*s-count s s (2^n-t) := by
  unfold r tail
  rw [cnt_map_left,cnt_map_right]
  have he : Cnt (List.range s) (List.range s)
      (fun x y => decide (((2^n-1) ^^^ x) ^^^ ((2^n-1) ^^^ y) ∈ tail n t)) =
      Cnt (List.range s) (List.range s) (fun x y => !(decide (x ^^^ y < 2^n-t))) := by
    apply cnt_congr
    intro x hx y hy
    simp only [List.mem_range] at hx hy
    rw [xor_cancel_common]
    simp only [decide_eq_true_eq, tail_mem n t (x ^^^ y) ht, Bool.not_eq_true', decide_eq_false_iff_not]
    have H := Nat.xor_lt_two_pow (by omega : x < 2^n) (by omega : y < 2^n)
    omega
  unfold tail at he
  rw [he]
  have H := cnt_complement (List.range s) (List.range s) (fun x y => decide (x ^^^ y < 2^n-t))
  simp only [List.length_range] at H
  unfold count
  omega

-- The actual question, including every admissible s,t and all other quadrants.
-- Nonrecursive: one log2, one remainder, two polynomial branches.
theorem source_formula (n s t : Nat) (hs : s ≤ 2^n) (ht : t < 2^n) :
    let h := 2^n-t
    let B := 2^h.log2
    let u := s % (2*B)
    r n s t = s*s-((s-u)*h + (if u ≤ B then u*u else B*B+(u-B)*(u-B)+2*(u-B)*(h-B))) := by
  dsimp
  rw [r_complement n s t hs (Nat.le_of_lt ht)]
  have hp : 2^n-t ≠ 0 := by omega
  rw [closed_count s (2^n-t) (2^n-t).log2 (Nat.log2_self_le hp) Nat.lt_log2_self]

#print axioms tail_mem
#print axioms tail_nodup
#print axioms source_formula
end XorCount
