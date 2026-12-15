import Std

/-! Independent formalization of the symmetric three-prefix XOR formula.
   The elementary list-count helpers follow the approach in A131's XorCount.lean;
   the third-coordinate symmetry, complete top-bit recurrence, and direct sum
   theorem below are additional formalization. -/
namespace XorDirect150

abbrev Cnt (xs ys : List Nat) (p : Nat -> Nat -> Bool) : Nat :=
  (xs.map (fun x => ys.countP (p x))).sum

def F (a b c : Nat) : Nat :=
  Cnt (List.range a) (List.range b) (fun x y => decide (x ^^^ y < c))

private theorem xor_inv (x y : Nat) : x ^^^ (x ^^^ y) = y := by
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

private theorem xor_inj (x a b : Nat) (h : x ^^^ a = x ^^^ b) : a = b := by
  have H := congrArg (fun z => x ^^^ z) h
  simpa [xor_inv] using H

private theorem sum_const (xs : List Nat) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

private theorem sum_add (xs : List Nat) (f g : Nat -> Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem cnt_append_left (xs xs' ys : List Nat) (p : Nat -> Nat -> Bool) :
    Cnt (xs ++ xs') ys p = Cnt xs ys p + Cnt xs' ys p := by
  simp [Cnt, List.map_append]

private theorem cnt_append_right (xs ys ys' : List Nat) (p : Nat -> Nat -> Bool) :
    Cnt xs (ys ++ ys') p = Cnt xs ys p + Cnt xs ys' p := by
  simp only [Cnt, List.countP_append]
  exact sum_add xs (fun x => ys.countP (p x)) (fun x => ys'.countP (p x))

private theorem cnt_map_left (xs ys : List Nat) (f : Nat -> Nat) (p : Nat -> Nat -> Bool) :
    Cnt (xs.map f) ys p = Cnt xs ys (fun x y => p (f x) y) := by
  simp [Cnt, List.map_map, Function.comp_def]

private theorem cnt_map_right (xs ys : List Nat) (f : Nat -> Nat) (p : Nat -> Nat -> Bool) :
    Cnt xs (ys.map f) p = Cnt xs ys (fun x y => p x (f y)) := by
  simp [Cnt, List.countP_map, Function.comp_def]

private theorem cnt_congr (xs ys : List Nat) (p q : Nat -> Nat -> Bool)
    (H : ∀ x ∈ xs, ∀ y ∈ ys, p x y = true ↔ q x y = true) :
    Cnt xs ys p = Cnt xs ys q := by
  unfold Cnt
  congr 1
  apply List.map_congr_left
  intro x hx
  apply List.countP_congr
  exact H x hx

private theorem cnt_rows (xs ys : List Nat) (p : Nat -> Nat -> Bool) (c : Nat)
    (H : ∀ x ∈ xs, ys.countP (p x) = c) : Cnt xs ys p = xs.length * c := by
  unfold Cnt
  rw [List.map_congr_left (g := fun _ => c) H]
  exact sum_const xs c

private theorem cnt_all (xs ys : List Nat) (p : Nat -> Nat -> Bool)
    (H : ∀ x ∈ xs, ∀ y ∈ ys, p x y = true) : Cnt xs ys p = xs.length * ys.length := by
  apply cnt_rows
  intro x hx
  exact List.countP_eq_length.mpr (H x hx)

private theorem cnt_none (xs ys : List Nat) (p : Nat -> Nat -> Bool)
    (H : ∀ x ∈ xs, ∀ y ∈ ys, p x y ≠ true) : Cnt xs ys p = 0 := by
  rw [cnt_rows xs ys p 0 (fun x hx => List.countP_eq_zero.mpr (H x hx))]
  simp

private theorem cnt_single_swap (x : Nat) (ys : List Nat) (p : Nat -> Nat -> Bool) :
    Cnt [x] ys p = Cnt ys [x] (fun y x => p x y) := by
  induction ys with
  | nil => simp [Cnt]
  | cons y ys ih =>
    simp only [Cnt, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      List.countP_cons, List.countP_nil, Nat.add_zero, Nat.zero_add] at *
    cases p x y <;> simp <;> omega

private theorem cnt_swap (xs ys : List Nat) (p : Nat -> Nat -> Bool) :
    Cnt xs ys p = Cnt ys xs (fun y x => p x y) := by
  induction xs with
  | nil =>
    simp only [Cnt, List.map_nil, List.sum_nil]
    symm
    exact (cnt_rows ys [] (fun y x => p x y) 0 (by simp)).trans (by simp)
  | cons x xs ih =>
    have he : x :: xs = [x] ++ xs := rfl
    rw [he, cnt_append_left, cnt_append_right, ih, cnt_single_swap]

private theorem nodup_map_inj (xs : List Nat) (f : Nat -> Nat)
    (H : ∀ x y, f x = f y -> x = y) (hn : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons, List.map_cons, List.mem_map] at *
    exact ⟨fun ⟨y,hy,he⟩ => hn.1 (H _ _ he ▸ hy), ih hn.2⟩

-- Fixed x gives an explicit involution between the two filtered lists.
theorem row_symm (x b c : Nat) :
    (List.range b).countP (fun y => decide (x ^^^ y < c)) =
    (List.range c).countP (fun z => decide (x ^^^ z < b)) := by
  let ys := (List.range b).filter (fun y => decide (x ^^^ y < c))
  let zs := (List.range c).filter (fun z => decide (x ^^^ z < b))
  have hyn : ys.Nodup := List.filter_sublist.nodup List.nodup_range
  have hzn : zs.Nodup := List.filter_sublist.nodup List.nodup_range
  have hp : (ys.map (fun y => x ^^^ y)).Perm zs := by
    apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ _ (xor_inj x) hyn) hzn).mpr
    intro z
    simp only [ys, zs, List.mem_map, List.mem_filter, List.mem_range, decide_eq_true_eq]
    constructor
    · rintro ⟨y, ⟨hyb,hyc⟩,rfl⟩
      exact ⟨hyc, by simpa [xor_inv] using hyb⟩
    · intro hz
      exact ⟨x ^^^ z, ⟨hz.2, by simpa [xor_inv] using hz.1⟩, xor_inv x z⟩
  rw [List.countP_eq_length_filter, List.countP_eq_length_filter]
  simpa [ys,zs] using hp.length_eq

theorem symm12 (a b c : Nat) : F a b c = F b a c := by
  unfold F
  rw [cnt_swap]
  apply cnt_congr
  intro x hx y hy
  rw [Nat.xor_comm]

theorem symm23 (a b c : Nat) : F a b c = F a c b := by
  unfold F Cnt
  congr 1
  apply List.map_congr_left
  intro x _
  exact row_symm x b c

-- All inputs below p have xor below p.
theorem all_low (a b k h : Nat) (ha : a <= 2^k) (hb : b <= 2^k) (hh : 2^k <= h) :
    F a b h = a*b := by
  unfold F
  rw [cnt_all _ _ _ (by
    intro x hx y hy
    simp only [List.mem_range] at hx hy
    exact decide_eq_true (Nat.lt_of_lt_of_le (Nat.xor_lt_two_pow (by omega : x < 2^k) (by omega : y < 2^k)) hh))]
  simp

-- Exact low/high xor expressions, via quotient and remainder.
theorem xor_cross (x y k : Nat) (hx : x < 2^k) (hy : y < 2^k) :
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

theorem xor_high_high (x y k : Nat) (hx : x < 2^k) (hy : y < 2^k) :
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

-- Full block, by swapping the threshold and a full operand.
theorem full_rect (a k h : Nat) (ha : a <= 2^k) (hh : h <= 2^k) :
    F a (2^k) h = a*h := by
  rw [symm23]
  exact all_low a h k _ ha hh (Nat.le_refl _)

-- Exactly two large bounds, with the third small.
theorem two_high (a b k c : Nat) (ha : a <= 2^k) (hb : b <= 2^k) (hc : c <= 2^k) :
    F (2^k+a) (2^k+b) c = 2^k*c + F a b c := by
  unfold F
  rw [List.range_add, List.range_add, cnt_append_left, cnt_append_right, cnt_append_right]
  rw [cnt_map_right, cnt_map_left, cnt_map_left, cnt_map_right]
  have hfull : Cnt (List.range (2^k)) (List.range (2^k)) (fun x y => decide (x ^^^ y < c)) = 2^k*c :=
    full_rect (2^k) k c (Nat.le_refl _) hc
  have hcross : Cnt (List.range (2^k)) (List.range b) (fun x y => decide (x ^^^ (2^k+y) < c)) = 0 := by
    apply cnt_none; intro x hx y hy
    simp only [List.mem_range] at hx hy
    rw [xor_cross x y k hx (by omega)]
    simp; omega
  have hcross' : Cnt (List.range a) (List.range (2^k)) (fun x y => decide ((2^k+x) ^^^ y < c)) = 0 := by
    apply cnt_none; intro x hx y hy
    simp only [List.mem_range] at hx hy
    rw [Nat.xor_comm, xor_cross y x k hy (by omega)]
    simp; omega
  have hsame : Cnt (List.range a) (List.range b) (fun x y => decide ((2^k+x) ^^^ (2^k+y) < c)) =
      Cnt (List.range a) (List.range b) (fun x y => decide (x ^^^ y < c)) := by
    apply cnt_congr; intro x hx y hy
    simp only [List.mem_range] at hx hy
    rw [xor_high_high x y k (by omega) (by omega)]
  rw [hfull,hcross,hcross',hsame]
  simp

-- Exactly three large bounds. All branches terminate in products.
theorem three_high (a b c k : Nat) (ha : a <= 2^k) (hb : b <= 2^k) (hc : c <= 2^k) :
    F (2^k+a) (2^k+b) (2^k+c) = 2^k*2^k + a*b + a*c + b*c := by
  unfold F
  rw [List.range_add, List.range_add, cnt_append_left, cnt_append_right, cnt_append_right]
  rw [cnt_map_right, cnt_map_left, cnt_map_left, cnt_map_right]
  have hfull : Cnt (List.range (2^k)) (List.range (2^k)) (fun x y => decide (x ^^^ y < 2^k+c)) = 2^k*2^k :=
    all_low (2^k) (2^k) k _ (Nat.le_refl _) (Nat.le_refl _) (by omega)
  have hcross : Cnt (List.range (2^k)) (List.range b) (fun x y => decide (x ^^^ (2^k+y) < 2^k+c)) = b*c := by
    calc
      _ = F (2^k) b c := by
        unfold F; apply cnt_congr; intro x hx y hy
        simp only [List.mem_range] at hx hy
        rw [xor_cross x y k hx (by omega)]
        simp
      _ = F b (2^k) c := symm12 _ _ _
      _ = _ := full_rect b k c hb hc
  have hcross' : Cnt (List.range a) (List.range (2^k)) (fun x y => decide ((2^k+x) ^^^ y < 2^k+c)) = a*c := by
    calc
      _ = F a (2^k) c := by
        unfold F; apply cnt_congr; intro x hx y hy
        simp only [List.mem_range] at hx hy
        rw [Nat.xor_comm, xor_cross y x k hy (by omega), Nat.xor_comm y x]
        simp
      _ = _ := full_rect a k c ha hc
  have hsame : Cnt (List.range a) (List.range b) (fun x y => decide ((2^k+x) ^^^ (2^k+y) < 2^k+c)) = a*b := by
    calc
      _ = F a b (2^k+c) := by
        unfold F; apply cnt_congr; intro x hx y hy
        simp only [List.mem_range] at hx hy
        rw [xor_high_high x y k (by omega) (by omega)]
      _ = _ := all_low a b k _ ha hb (by omega)
  rw [hfull,hcross,hcross',hsame]
  omega

#print axioms row_symm
#print axioms two_high
#print axioms three_high

-- Each bit contributes a polynomial in the remainders, without recursion.
def term (a b c i : Nat) : Nat :=
  let p := 2^i
  let x := a % p
  let y := b % p
  let z := c % p
  match a.testBit i, b.testBit i, c.testBit i with
  | false, false, false => 0
  | false, false, true => x*y
  | false, true, false => x*z
  | true, false, false => y*z
  | true, true, false => p*z
  | true, false, true => p*y
  | false, true, true => p*x
  | true, true, true => p*p+x*y+x*z+y*z

-- Only indices at or above the highest odd-parity bit contribute.
-- The condition is expressed directly on the original input xor.
def direct (a b c k : Nat) : Nat :=
  ((List.range k).map (fun i =>
    if (a ^^^ b ^^^ c) < 2^(i+1) then term a b c i else 0)).sum

private theorem low_pos (k : Nat) : 0 < 2^k := Nat.pow_pos (by decide)

private theorem top_reconstruct (a k : Nat) (ha : a < 2^(k+1)) :
    a = if a.testBit k then 2^k+a%2^k else a%2^k := by
  by_cases h : a < 2^k
  · simp [Nat.testBit_lt_two_pow h, Nat.mod_eq_of_lt h]
  · have hb := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt (by omega : 2^k <= a) ha
    simp [hb]
    have hp := low_pos k
    have hsmall : a-2^k < 2^k := by rw [Nat.pow_succ] at ha; omega
    have he : a = 2^k+(a-2^k) := by omega
    have hm : a%2^k = a-2^k := by
      conv => lhs; rw [he, Nat.add_mod_left, Nat.mod_eq_of_lt hsmall]
    omega

-- All eight top-bit patterns; the remainder survives only for even parity.
theorem top_step (a b c k : Nat) (ha : a < 2^(k+1)) (hb : b < 2^(k+1))
    (hc : c < 2^(k+1)) :
    F a b c = term a b c k +
      (if (a ^^^ b ^^^ c).testBit k then 0 else F (a%2^k) (b%2^k) (c%2^k)) := by
  have ar := Nat.mod_lt a (low_pos k)
  have br := Nat.mod_lt b (low_pos k)
  have cr := Nat.mod_lt c (low_pos k)
  have ae := top_reconstruct a k ha
  have be := top_reconstruct b k hb
  have ce := top_reconstruct c k hc
  cases hA : a.testBit k <;> cases hB : b.testBit k <;> cases hC : c.testBit k <;>
    simp [hA,hB,hC] at ae be ce <;>
    simp [term,hA,hB,hC] <;>
    (conv => lhs; rw [ae,be,ce])
  · exact all_low (a%2^k) (b%2^k) k (2^k+c%2^k) (Nat.le_of_lt ar) (Nat.le_of_lt br) (by omega)
  · rw [symm23]
    exact all_low (a%2^k) (c%2^k) k (2^k+b%2^k) (Nat.le_of_lt ar) (Nat.le_of_lt cr) (by omega)
  · rw [symm12, symm23]
    rw [two_high (b%2^k) (c%2^k) k (a%2^k) (Nat.le_of_lt br) (Nat.le_of_lt cr) (Nat.le_of_lt ar)]
    rw [symm12 (a%2^k), symm23 (b%2^k)]
  · rw [symm12, symm23]
    exact all_low (b%2^k) (c%2^k) k (2^k+a%2^k) (Nat.le_of_lt br) (Nat.le_of_lt cr) (by omega)
  · rw [symm23]
    rw [two_high (a%2^k) (c%2^k) k (b%2^k) (Nat.le_of_lt ar) (Nat.le_of_lt cr) (Nat.le_of_lt br)]
    rw [symm23 (a%2^k) (b%2^k)]
  · exact two_high (a%2^k) (b%2^k) k (c%2^k) (Nat.le_of_lt ar) (Nat.le_of_lt br) (Nat.le_of_lt cr)
  · exact three_high (a%2^k) (b%2^k) (c%2^k) k (Nat.le_of_lt ar) (Nat.le_of_lt br) (Nat.le_of_lt cr)

private theorem term_mod (a b c i k : Nat) (hik : i < k) :
    term (a%2^k) (b%2^k) (c%2^k) i = term a b c i := by
  have hd : 2^i ∣ 2^k := Nat.pow_dvd_pow 2 (Nat.le_of_lt hik)
  simp [term, Nat.testBit_mod_two_pow, hik, Nat.mod_mod_of_dvd _ hd]

private theorem xor3_mod (a b c k : Nat) :
    (a%2^k ^^^ b%2^k ^^^ c%2^k) = (a ^^^ b ^^^ c)%2^k := by
  rw [Nat.xor_mod_two_pow, Nat.xor_mod_two_pow]

private theorem direct_mod (a b c k : Nat) (h : a ^^^ b ^^^ c < 2^k) :
    direct (a%2^k) (b%2^k) (c%2^k) k = direct a b c k := by
  unfold direct
  congr 1
  apply List.map_congr_left
  intro i hi
  have hik := List.mem_range.mp hi
  rw [xor3_mod, Nat.mod_eq_of_lt h, term_mod _ _ _ _ _ hik]

private theorem direct_zero (a b c k : Nat) (h : 2^k <= a ^^^ b ^^^ c) :
    direct a b c k = 0 := by
  unfold direct
  have H : (List.range k).map (fun i => if a ^^^ b ^^^ c < 2^(i+1) then term a b c i else 0) =
      (List.range k).map (fun _ => 0) := by
    apply List.map_congr_left
    intro i hi
    have hik := List.mem_range.mp hi
    have hp : 2^(i+1) <= 2^k := Nat.pow_le_pow_right (by decide) (by omega)
    rw [ite_eq_right (by omega)]
  rw [H, sum_const]
  simp

private theorem direct_succ (a b c k : Nat) (h : a ^^^ b ^^^ c < 2^(k+1)) :
    direct a b c (k+1) = direct a b c k + term a b c k := by
  unfold direct
  rw [List.range_succ, List.map_append, List.sum_append]
  simp [h]

-- Fully quantified direct formula for every finite bit width containing the bounds.
theorem formula_width (a b c k : Nat) (ha : a < 2^k) (hb : b < 2^k) (hc : c < 2^k) :
    F a b c = direct a b c k := by
  induction k generalizing a b c with
  | zero =>
    have ae : a = 0 := by simp at ha; omega
    have be : b = 0 := by simp at hb; omega
    have ce : c = 0 := by simp at hc; omega
    simp [ae,be,ce,F,Cnt,direct]
  | succ k ih =>
    have hx : a ^^^ b ^^^ c < 2^(k+1) := Nat.xor_lt_two_pow (Nat.xor_lt_two_pow ha hb) hc
    rw [top_step a b c k ha hb hc, direct_succ a b c k hx]
    by_cases h : a ^^^ b ^^^ c < 2^k
    · simp only [Nat.testBit_lt_two_pow h, Bool.false_eq_true, ite_false]
      rw [ih _ _ _ (Nat.mod_lt _ (low_pos k)) (Nat.mod_lt _ (low_pos k)) (Nat.mod_lt _ (low_pos k)),
        direct_mod a b c k h]
      omega
    · have ht := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt (by omega : 2^k <= a ^^^ b ^^^ c) hx
      simp only [ht, ite_true, direct_zero a b c k (by omega)]
      omega

-- The visibility condition is exactly the original highest-set-bit description.
theorem visible_iff (x i : Nat) (hx : x ≠ 0) :
    x < 2^(i+1) ↔ x.log2 <= i := by
  constructor
  · intro h
    by_cases hn : x.log2 <= i
    · exact hn
    · have hp : 2^(i+1) <= 2^x.log2 := Nat.pow_le_pow_right (by decide) (by omega)
      have hl := Nat.log2_self_le hx
      omega
  · intro h
    have hp : 2^(x.log2+1) <= 2^(i+1) := Nat.pow_le_pow_right (by decide) (by omega)
    exact Nat.lt_of_lt_of_le Nat.lt_log2_self hp

-- No externally supplied width or recurrence is needed.
theorem formula (a b c : Nat) : F a b c = direct a b c ((max a (max b c)).log2+1) := by
  have hm : max a (max b c) < 2^((max a (max b c)).log2+1) := Nat.lt_log2_self
  exact formula_width a b c _ (by omega) (by omega) (by omega)

#print axioms top_step
#print axioms formula_width
#print axioms visible_iff
#print axioms formula

-- Literal triple count: count every z, rather than assuming it is unique.
def triples (xs ys zs : List Nat) : Nat :=
  (xs.map (fun x => (ys.map (fun y => zs.countP (fun z => decide (x ^^^ y = z)))).sum)).sum

private theorem unique_count (zs : List Nat) (z : Nat) (hn : zs.Nodup) :
    zs.countP (fun w => decide (z = w)) = if z ∈ zs then 1 else 0 := by
  induction zs with
  | nil => simp
  | cons w ws ih =>
    have h := List.nodup_cons.mp hn
    rw [List.countP_cons, ih h.2]
    by_cases he : z = w
    · subst w
      simp [h.1]
    · simp [he]

private theorem indicator_sum (ys : List Nat) (p : Nat -> Bool) :
    (ys.map (fun y => if p y then 1 else 0)).sum = ys.countP p := by
  induction ys with
  | nil => simp
  | cons y ys ih => simp [List.countP_cons,ih,Nat.add_comm]

-- If the third list enumerates a set, pairs and actual triples count identically.
theorem triples_pairs (xs ys zs : List Nat) (hn : zs.Nodup) :
    triples xs ys zs = Cnt xs ys (fun x y => decide ((x ^^^ y) ∈ zs)) := by
  unfold triples Cnt
  congr 1
  apply List.map_congr_left
  intro x _
  rw [← indicator_sum]
  congr 1
  apply List.map_congr_left
  intro y _
  rw [unique_count zs _ hn]
  simp

theorem literal_prefix_formula (a b c : Nat) :
    triples (List.range a) (List.range b) (List.range c) =
      direct a b c ((max a (max b c)).log2+1) := by
  rw [triples_pairs _ _ _ List.nodup_range]
  calc
    _ = F a b c := by
      unfold F
      apply cnt_congr
      intro x _ y _
      simp
    _ = _ := formula a b c

-- Upper intervals in the original problem, explicitly listed in reverse order.
def tail (n s : Nat) : List Nat := (List.range s).map (fun i => (2^n-1) ^^^ i)

-- Mask reversal and cancellation follow A131's elementary source translation.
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
    · rw [Nat.xor_comm, xor_cross x (2^n-1) n h (by omega), Nat.xor_comm x, ih x h]
      omega
    · have hsmall : x-2^n < 2^n := by omega
      have he : x = 2^n+(x-2^n) := by omega
      calc
        _ = (2^n+(2^n-1)) ^^^ (2^n+(x-2^n)) := by rw [← he]
        _ = (2^n-1) ^^^ (x-2^n) := xor_high_high _ _ n (by omega) hsmall
        _ = _ := by rw [ih _ hsmall]; omega

private theorem xor_cancel_common (m x y : Nat) : (m ^^^ x) ^^^ (m ^^^ y) = x ^^^ y := by
  rw [Nat.xor_assoc, ← Nat.xor_assoc x m y, Nat.xor_comm x m, Nat.xor_assoc m x y, xor_inv]

theorem tail_nodup (n s : Nat) : (tail n s).Nodup := by
  unfold tail
  exact nodup_map_inj _ _ (xor_inj _) List.nodup_range

theorem tail_mem (n s x : Nat) (hs : s <= 2^n) :
    x ∈ tail n s ↔ 2^n-s <= x ∧ x < 2^n := by
  unfold tail
  simp only [List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩
    rw [xor_mask i n (by omega)]
    omega
  · intro h
    have hl := h.1
    have hu := h.2
    have h' : 2^n-1-x < s := by omega
    refine ⟨2^n-1-x,h',?_⟩
    rw [xor_mask _ n (by omega)]
    omega

private theorem cnt_complement (xs ys : List Nat) (p : Nat -> Nat -> Bool) :
    Cnt xs ys p + Cnt xs ys (fun x y => !(p x y)) = xs.length * ys.length := by
  unfold Cnt
  rw [← sum_add]
  rw [List.map_congr_left (g := fun _ => ys.length) (fun x _ => by
    exact (List.length_eq_countP_add_countP (p x)).symm)]
  exact sum_const _ _

-- The actual ordered-triple count, even for UNEQUAL upper interval operands.
theorem upper_triple_complement (n a b t : Nat) (ha : a <= 2^n) (hb : b <= 2^n) (ht : t <= 2^n) :
    triples (tail n a) (tail n b) (tail n t) = a*b-F a b (2^n-t) := by
  rw [triples_pairs _ _ _ (tail_nodup n t)]
  unfold tail
  rw [cnt_map_left,cnt_map_right]
  have he : Cnt (List.range a) (List.range b)
      (fun x y => decide (((2^n-1) ^^^ x) ^^^ ((2^n-1) ^^^ y) ∈ tail n t)) =
      Cnt (List.range a) (List.range b) (fun x y => !(decide (x ^^^ y < 2^n-t))) := by
    apply cnt_congr
    intro x hx y hy
    simp only [List.mem_range] at hx hy
    rw [xor_cancel_common]
    simp only [decide_eq_true_eq, tail_mem n t (x ^^^ y) ht, Bool.not_eq_true', decide_eq_false_iff_not]
    have H := Nat.xor_lt_two_pow (by omega : x < 2^n) (by omega : y < 2^n)
    omega
  unfold tail at he
  rw [he]
  have H := cnt_complement (List.range a) (List.range b) (fun x y => decide (x ^^^ y < 2^n-t))
  simp only [List.length_range] at H
  unfold F
  omega

-- End-to-end, literal triple count of upper intervals, with the direct sum RHS.
theorem upper_triple_formula (n a b t : Nat) (ha : a <= 2^n) (hb : b <= 2^n) (ht : t <= 2^n) :
    triples (tail n a) (tail n b) (tail n t) =
      a*b-direct a b (2^n-t) ((max a (max b (2^n-t))).log2+1) := by
  rw [upper_triple_complement n a b t ha hb ht, formula]

#print axioms triples_pairs
#print axioms literal_prefix_formula
#print axioms tail_mem
#print axioms tail_nodup
#print axioms upper_triple_formula
end XorDirect150
