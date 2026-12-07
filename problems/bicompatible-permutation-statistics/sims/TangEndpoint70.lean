import Std
set_option linter.unusedSimpArgs false

/-! Independent all-size integer certificate for the binary endpoint obstruction.
The signed mixed-difference overlap identity is named `Overlap`. The analytic
bridge from permutation shuffles to this identity is separately documented. -/
namespace Tang70
abbrev Bits := List Bool
abbrev Val := Bits → Int

def ones (t : Nat) : Bits := List.replicate t true
def zeros (t : Nat) : Bits := List.replicate t false

def A (f : Val) (u : Bits) : Int := f (u ++ [false]) - f (u ++ [true])
def B (f : Val) (v : Bits) : Int := f (false :: v) - f (true :: v)

def delta : Nat → Val → Int
| 0, g => g []
| n+1, g => delta n (fun x => g (false::x)) - delta n (fun x => g (true::x))

theorem delta_congr (n : Nat) (f g : Val)
    (h : ∀ s, s.length = n → f s = g s) : delta n f = delta n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    simp only [delta]
    have hl := ih (fun s => f (false::s)) (fun s => g (false::s)) (fun s hs => h (false::s) (by simp [hs]))
    have hr := ih (fun s => f (true::s)) (fun s => g (true::s)) (fun s hs => h (true::s) (by simp [hs]))
    rw [hl, hr]

theorem delta_zero (n : Nat) : delta n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [delta, ih]

theorem delta_sub (n : Nat) (f g : Val) :
    delta n (fun s => f s - g s) = delta n f - delta n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [delta]
    rw [ih, ih]
    omega

theorem delta_last (n : Nat) (g : Val) :
    delta (n+1) g = delta n (fun s => g (s ++ [false]) - g (s ++ [true])) := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    change (delta (n+1) (fun s => g (false::s)) - delta (n+1) (fun s => g (true::s))) =
      delta n (fun s => g (false::(s++[false])) - g (false::(s++[true]))) -
      delta n (fun s => g (true::(s++[false])) - g (true::(s++[true])))
    rw [ih (fun s => g (false::s)), ih (fun s => g (true::s))]

theorem delta_only_false (n : Nat) (g : Val)
    (h : ∀ s, s.length = n → s ≠ zeros n → g s = 0) :
    delta n g = g (zeros n) := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    simp only [delta]
    have hl : delta n (fun s => g (false::s)) = g (false::zeros n) := by
      apply ih
      intro s hs hn
      apply h (false::s) (by simp [hs])
      simpa [zeros, List.replicate_succ] using hn
    have hr : delta n (fun s => g (true::s)) = 0 := by
      rw [← delta_zero n]
      apply delta_congr
      intro s hs
      exact h (true::s) (by simp [hs]) (by simp [zeros, List.replicate_succ])
    rw [hl, hr]
    simp [zeros, List.replicate_succ]

theorem delta_only_true (n : Nat) (g : Val)
    (h : ∀ s, s.length = n → s ≠ ones n → g s = 0) :
    delta n g = (-1 : Int)^n * g (ones n) := by
  induction n generalizing g with
  | zero => simp [delta, ones]
  | succ n ih =>
    simp only [delta]
    have hr : delta n (fun s => g (true::s)) = (-1 : Int)^n * g (true::ones n) := by
      apply ih
      intro s hs hn
      apply h (true::s) (by simp [hs])
      simpa [ones, List.replicate_succ] using hn
    have hl : delta n (fun s => g (false::s)) = 0 := by
      rw [← delta_zero n]
      apply delta_congr
      intro s hs
      exact h (false::s) (by simp [hs]) (by simp [ones, List.replicate_succ])
    rw [hl, hr]
    simp [ones, List.replicate_succ, Int.pow_succ, Int.mul_assoc, Int.mul_neg, Int.neg_mul]

-- Support predicates record an actual prefix/suffix, not a histogram.
def Tail (N t : Nat) (g : Val) : Prop :=
  ∀ s, s.length = N → g s ≠ 0 → ∃ p, s = p ++ ones t

def Head (N t : Nat) (g : Val) : Prop :=
  ∀ s, s.length = N → g s ≠ 0 → ∃ q, s = zeros t ++ q

theorem tail_bit {s : Bits} {t i : Nat} (h : ∃ p, s = p ++ ones t)
    (hi : s.length - t ≤ i) (hi' : i < s.length) : s[i]? = some true := by
  obtain ⟨p, hp⟩ := h
  rw [hp] at hi hi' ⊢
  simp [ones] at hi hi'
  rw [List.getElem?_append_right (by omega)]
  simp [ones, List.getElem?_replicate, show i - p.length < t by omega]

theorem head_bit {s : Bits} {t i : Nat} (h : ∃ q, s = zeros t ++ q)
    (hi : i < t) : s[i]? = some false := by
  obtain ⟨q, hq⟩ := h
  rw [hq, List.getElem?_append_left (by simpa [zeros] using hi)]
  simp [zeros, List.getElem?_replicate, hi]

theorem tail_small {p s : Bits} {t : Nat} (h : ∃ q, p ++ s = q ++ ones t)
    (ht : s.length ≤ t) : s = ones s.length := by
  apply List.ext_getElem?
  intro i
  by_cases hi : i < s.length
  · have hh := tail_bit h (i := p.length+i) (by simp; omega) (by simp; omega)
    rw [List.getElem?_append_right (by omega), show p.length + i - p.length = i by omega] at hh
    rw [hh]
    simp [ones, List.getElem?_replicate, hi]
  · simp [List.getElem?_eq_none (by omega : s.length ≤ i), ones, List.getElem?_replicate, hi]

theorem head_small {p s : Bits} {t : Nat} (h : ∃ q, s ++ p = zeros t ++ q)
    (ht : s.length ≤ t) : s = zeros s.length := by
  apply List.ext_getElem?
  intro i
  by_cases hi : i < s.length
  · have hh := head_bit h (i := i) (by omega)
    rw [List.getElem?_append_left hi] at hh
    rw [hh]
    simp [zeros, List.getElem?_replicate, hi]
  · simp [List.getElem?_eq_none (by omega : s.length ≤ i), zeros, List.getElem?_replicate, hi]

theorem tail_wrong_bit {N t d : Nat} {g : Val} (hs : Tail N t g)
    (p s : Bits) (hl : (p ++ false::s).length = N)
    (hsl : s.length = d) (hd : d < t) : g (p ++ false::s) = 0 := by
  apply Classical.byContradiction
  intro hn
  have h := tail_bit (hs _ hl hn) (i := p.length) (by simp; omega) (by simp)
  rw [List.getElem?_append_right (Nat.le_refl _)] at h
  simp at h

theorem head_wrong_bit {N t d : Nat} {g : Val} (hs : Head N t g)
    (p s : Bits) (hl : (p ++ true::s).length = N)
    (hpl : p.length = d) (hd : d < t) : g (p ++ true::s) = 0 := by
  apply Classical.byContradiction
  intro hn
  have h := head_bit (hs _ hl hn) (i := p.length) (by omega)
  rw [List.getElem?_append_right (Nat.le_refl _)] at h
  simp at h

-- Pull the outermost finite difference first, and use the exact support.
theorem end_eval {N t j : Nat} {f : Val} (hA : Tail N t (A f))
    (p : Bits) (hp : p.length + j + 1 = N) (hj : j ≤ t) :
    delta (j+1) (fun s => f (p ++ true::s)) =
      (-1 : Int)^j * A f (p ++ ones (j+1)) := by
  rw [delta_last]
  have he : delta j (fun s => f (p ++ true::(s ++ [false])) -
      f (p ++ true::(s ++ [true]))) = delta j (fun s => A f ((p ++ [true]) ++ s)) := by
    apply delta_congr
    intro s hsl
    simp [A, List.append_assoc]
  rw [he]
  have hh : ∀ s, s.length = j → s ≠ ones j → A f ((p ++ [true]) ++ s) = 0 := by
    intro s hsl hne
    apply Classical.byContradiction
    intro hn
    have hw := tail_small (hA _ (by simp [hsl]; omega) hn) (by omega : s.length ≤ t)
    exact hne (by simpa [hsl] using hw)
  rw [delta_only_true j _ hh]
  simp [ones, List.replicate_succ, List.append_assoc]

theorem start_eval {N t j : Nat} {f : Val} (hB : Head N t (B f))
    (q : Bits) (hq : q.length + j + 1 = N) (hj : j ≤ t) :
    delta (j+1) (fun s => f (s ++ false::q)) = B f (zeros (j+1) ++ q) := by
  simp only [delta, List.cons_append]
  rw [← delta_sub]
  change delta j (fun s => B f (s ++ false::q)) = B f (zeros (j+1) ++ q)
  have hh : ∀ s, s.length = j → s ≠ zeros j → B f (s ++ false::q) = 0 := by
    intro s hsl hne
    apply Classical.byContradiction
    intro hn
    have hw := head_small (hB _ (by simp [hsl]; omega) hn) (by omega : s.length ≤ t)
    exact hne (by simpa [hsl] using hw)
  rw [delta_only_false j _ hh]
  simp [zeros, List.replicate_succ', List.append_assoc]

-- Here N=n-2, t=k-2, p and q have length N-t-1 and w has length t+2.
-- The index j in the middle sum means a=j+2 small letters in the first window.
def middleTerm (f : Val) (t : Nat) (p w q : Bits) (j : Nat) : Int :=
  delta (j+1) (fun s => f ((p ++ w.take (t-j)) ++ true::s)) *
  delta (t-j) (fun s => f (s ++ false::(w.drop (t-j+1) ++ q)))

def overlapExpr (f : Val) (t : Nat) (p w q : Bits) : Int :=
  -(if w[t+1]? = some false then
      A f (p ++ w.take (t+1)) * delta (t+1) (fun s => f (s ++ false::q))
    else 0)
  + ((List.range t).map (middleTerm f t p w q)).sum
  + (if w[0]? = some true then
      B f (w.drop 1 ++ q) * delta (t+1) (fun s => f (p ++ true::s))
    else 0)

def Overlap (f : Val) (N : Nat) : Prop :=
  ∀ t, t < N → ∀ p w q : Bits,
    p.length = N-t-1 → q.length = N-t-1 → w.length = t+2 →
    overlapExpr f t p w q = 0

theorem base_zero_zero {f : Val} {N : Nat} (ho : Overlap f N) (hN : 0 < N)
    (p q : Bits) (hp : p.length = N-1) (hq : q.length = N-1) :
    A f (p ++ [false]) * B f (false::q) = 0 := by
  have h := ho 0 hN p [false,false] q (by omega) (by omega) rfl
  simp [overlapExpr, delta, A, B, List.append_assoc] at h ⊢
  exact h

theorem base_one_one {f : Val} {N : Nat} (ho : Overlap f N) (hN : 0 < N)
    (p q : Bits) (hp : p.length = N-1) (hq : q.length = N-1) :
    A f (p ++ [true]) * B f (true::q) = 0 := by
  have h := ho 0 hN p [true,true] q (by omega) (by omega) rfl
  simpa [overlapExpr, delta, A, B, List.append_assoc, Int.mul_comm] using h

theorem sum_map_zero (l : List Nat) (g : Nat → Int) (h : ∀ i ∈ l, g i = 0) :
    (l.map g).sum = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h i (by simp), ih (fun j hj => h j (by simp [hj]))]
    decide

theorem sum_map_last (t : Nat) (g : Nat → Int) (ht : 0 < t)
    (h : ∀ j, j < t-1 → g j = 0) : ((List.range t).map g).sum = g (t-1) := by
  have he : t = (t-1)+1 := by omega
  conv => lhs; rw [he, List.range_succ, List.map_append, List.sum_append]
  rw [sum_map_zero _ _ (fun j hj => h j (List.mem_range.mp hj))]
  simp

theorem sum_map_first (t : Nat) (g : Nat → Int) (ht : 0 < t)
    (h : ∀ j, 0 < j → j < t → g j = 0) : ((List.range t).map g).sum = g 0 := by
  have he : t = (t-1)+1 := by omega
  conv => lhs; rw [he, List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  rw [sum_map_zero (List.range (t-1)) (g ∘ Nat.succ) (fun j hj => h (j+1) (by omega) (by have := List.mem_range.mp hj; omega))]
  simp

theorem take_zeros_append (m i : Nat) (b : Bool) (hi : i ≤ m) :
    (zeros m ++ [b]).take i = zeros i := by
  rw [List.take_append_of_le_length (by simpa [zeros] using hi)]
  simp [zeros, List.take_replicate, Nat.min_eq_left hi]

theorem drop_zeros_append (m i : Nat) (b : Bool) (hi : i ≤ m) :
    (zeros m ++ [b]).drop i = zeros (m-i) ++ [b] := by
  rw [List.drop_append_of_le_length (by simpa [zeros] using hi)]
  simp [zeros, List.drop_replicate]

theorem take_cons_ones (m i : Nat) (b : Bool) (hi : 0 < i) (hi' : i ≤ m+1) :
    (b :: ones m).take i = b :: ones (i-1) := by
  rw [List.take_cons hi]
  simp [ones, List.take_replicate, Nat.min_eq_left (show i-1 ≤ m by omega)]

theorem drop_cons_ones (m i : Nat) (b : Bool) (hi : 0 < i) :
    (b :: ones m).drop i = ones (m+1-i) := by
  rw [List.drop_cons hi]
  simp [ones, List.drop_replicate, show m-(i-1)=m+1-i by omega]

theorem middle_eval {f : Val} {N t : Nat} (hA : Tail N t (A f))
    (hB : Head N t (B f)) (p w q : Bits)
    (hp : p.length = N-t-1) (hq : q.length = N-t-1)
    (hw : w.length = t+2) (ht : t < N) (j : Nat) (hj : j < t) :
    middleTerm f t p w q j = (-1 : Int)^j *
      A f ((p ++ w.take (t-j)) ++ ones (j+1)) *
      B f (zeros (t-j) ++ w.drop (t-j+1) ++ q) := by
  unfold middleTerm
  rw [end_eval hA _ (by simp [hp, hw]; omega) (by omega)]
  have he : t-j = (t-j-1)+1 := by omega
  conv => lhs; congr; rfl; rw [he, start_eval hB _ (by simp [hq,hw]; omega) (by omega)]
  rw [← he]
  simp [List.append_assoc]

theorem extend_tail_product {f : Val} {N t : Nat} (ho : Overlap f N)
    (ht : 0 < t) (htN : t < N) (hA : Tail N t (A f)) (hB : Head N t (B f))
    (p q : Bits) (hp : p.length = N-t-1) (hq : q.length = N-t-1) (b : Bool) :
    A f (p ++ [false] ++ ones t) * B f (zeros t ++ b::q) = 0 := by
  let w := zeros (t+1) ++ [b]
  have hw : w.length = t+2 := by simp [w, zeros]
  have h := ho t htN p w q hp hq hw
  have hl : A f (p ++ w.take (t+1)) = 0 := by
    rw [show w.take (t+1) = zeros (t+1) by exact take_zeros_append _ _ _ (by omega)]
    rw [show zeros (t+1) = zeros t ++ [false] by simp [zeros,List.replicate_succ']]
    rw [← List.append_assoc]
    exact tail_wrong_bit hA (p ++ zeros t) [] (by simp [hp,zeros]; omega) rfl ht
  have hr : w[0]? = some false := by simp [w, zeros, List.replicate_succ]
  have hm : ∀ j, j < t-1 → middleTerm f t p w q j = 0 := by
    intro j hj
    rw [middle_eval hA hB p w q hp hq hw htN j (by omega)]
    rw [show w.take (t-j) = zeros (t-j) by exact take_zeros_append _ _ _ (by omega)]
    have he : zeros (t-j) = zeros (t-j-1) ++ [false] := by
      simpa only [zeros, show t-j-1+1=t-j by omega] using (List.replicate_succ' (n := t-j-1) (a := false))
    rw [he]
    have hz : A f ((p ++ (zeros (t-j-1) ++ [false])) ++ ones (j+1)) = 0 := by
      rw [← List.append_assoc, List.append_assoc (p ++ zeros (t-j-1))]
      exact tail_wrong_bit hA _ _ (by simp [hp,zeros,ones]; omega) (by simp [ones]) (by omega : j+1<t)
    rw [hz]; simp
  have hlast : middleTerm f t p w q (t-1) = (-1 : Int)^(t-1) *
      A f (p ++ [false] ++ ones t) * B f (zeros t ++ b::q) := by
    rw [middle_eval hA hB p w q hp hq hw htN (t-1) (by omega)]
    rw [show t-(t-1)=1 by omega, show t-1+1=t by omega]
    rw [show w.take 1 = zeros 1 by exact take_zeros_append _ _ _ (by omega)]
    rw [show w.drop (1+1) = zeros (t+1-2) ++ [b] by exact drop_zeros_append _ _ _ (by omega)]
    have hz : zeros 1 ++ zeros (t+1-2) = zeros t := by
      unfold zeros
      rw [List.replicate_append_replicate, show 1+(t+1-2)=t by omega]
    rw [← List.append_assoc (zeros 1), hz]
    simp [zeros, List.append_assoc]
  unfold overlapExpr at h
  rw [hl, hr, sum_map_last t _ ht hm, hlast] at h
  have hzero : (-1 : Int)^(t-1) * (A f (p ++ [false] ++ ones t) * B f (zeros t ++ b::q)) = 0 := by
    simpa [Int.mul_assoc] using h
  exact (Int.mul_eq_zero.mp hzero).resolve_left (Int.pow_ne_zero (by decide))

theorem extend_head_product {f : Val} {N t : Nat} (ho : Overlap f N)
    (ht : 0 < t) (htN : t < N) (hA : Tail N t (A f)) (hB : Head N t (B f))
    (p q : Bits) (hp : p.length = N-t-1) (hq : q.length = N-t-1) (b : Bool) :
    A f (p ++ b::ones t) * B f (zeros t ++ true::q) = 0 := by
  let w := b :: ones (t+1)
  have hw : w.length = t+2 := by simp [w,ones]
  have h := ho t htN p w q hp hq hw
  have hl : w[t+1]? = some true := by simp [w, ones, List.getElem?_cons_succ,List.getElem?_replicate]
  have hr : B f (w.drop 1 ++ q) = 0 := by
    change B f (ones (t+1) ++ q) = 0
    change B f (true :: (ones t ++ q)) = 0
    exact head_wrong_bit hB [] _ (by simp [hq,ones]; omega) rfl ht
  have hm : ∀ j, 0 < j → j < t → middleTerm f t p w q j = 0 := by
    intro j hj hjt
    rw [middle_eval hA hB p w q hp hq hw htN j hjt]
    rw [show w.drop (t-j+1) = ones ((t+1)+1-(t-j+1)) by exact drop_cons_ones _ _ _ (by omega)]
    rw [show (t+1)+1-(t-j+1)=j+1 by omega]
    have hz : B f (zeros (t-j) ++ ones (j+1) ++ q) = 0 := by
      rw [List.append_assoc]
      exact head_wrong_bit hB _ _ (by simp [hq,zeros,ones]; omega) (by simp [zeros]) (by omega : t-j<t)
    rw [hz]; simp
  have hfirst : middleTerm f t p w q 0 = A f (p ++ b::ones t) * B f (zeros t ++ true::q) := by
    rw [middle_eval hA hB p w q hp hq hw htN 0 ht]
    simp only [Nat.sub_zero, Int.pow_zero, Int.one_mul, Nat.zero_add]
    rw [show w.take t = b :: ones (t-1) by exact take_cons_ones _ _ _ ht (by omega)]
    rw [show w.drop (t+1) = ones ((t+1)+1-(t+1)) by exact drop_cons_ones _ _ _ (by omega)]
    rw [show t+1+1-(t+1)=1 by omega]
    rw [List.append_assoc]
    have hrep : ones (t-1) ++ [true] = ones t := by
      rw [← show ones ((t-1)+1) = ones (t-1) ++ [true] by simp [ones,List.replicate_succ']]
      rw [show t-1+1=t by omega]
    simp [ones, List.cons_append, show List.replicate (t-1) true ++ [true] = List.replicate t true from hrep]
  unfold overlapExpr at h
  rw [hl, hr, sum_map_first t _ ht hm, hfirst] at h
  simp_all [Int.mul_eq_zero]

def NonzeroAt (N : Nat) (g : Val) : Prop := ∃ s, s.length = N ∧ g s ≠ 0

theorem snoc_of_nonempty {s : Bits} (h : s ≠ []) : ∃ p b, s = p ++ [b] := by
  induction s with
  | nil => contradiction
  | cons a s ih =>
    by_cases hn : s = []
    · subst s; exact ⟨[], a, rfl⟩
    · obtain ⟨p,b,hp⟩ := ih hn
      exact ⟨a::p,b,by rw [hp]; rfl⟩

theorem nonzero_tail_form {N t : Nat} {g : Val} (hs : Tail N t g)
    (hn : NonzeroAt N g) (ht : t < N) :
    ∃ p b, p.length = N-t-1 ∧ g (p ++ b::ones t) ≠ 0 := by
  obtain ⟨s,hsl,hsn⟩ := hn
  obtain ⟨pre,hpre⟩ := hs s hsl hsn
  have hlen : pre.length = N-t := by rw [hpre] at hsl; simp [ones] at hsl; omega
  obtain ⟨p,b,hp⟩ := snoc_of_nonempty (s := pre) (by intro h; simp [h] at hlen; omega)
  refine ⟨p,b,?_,?_⟩
  · rw [hp] at hlen; simp at hlen; omega
  · rw [hpre,hp,List.append_assoc] at hsn; exact hsn

theorem nonzero_head_form {N t : Nat} {g : Val} (hs : Head N t g)
    (hn : NonzeroAt N g) (ht : t < N) :
    ∃ q b, q.length = N-t-1 ∧ g (zeros t ++ b::q) ≠ 0 := by
  obtain ⟨s,hsl,hsn⟩ := hn
  obtain ⟨post,hpost⟩ := hs s hsl hsn
  have hlen : post.length = N-t := by rw [hpost] at hsl; simp [zeros] at hsl; omega
  cases post with
  | nil => simp at hlen; omega
  | cons b q =>
    refine ⟨q,b,?_,?_⟩
    · simp at hlen; omega
    · rw [hpost] at hsn; exact hsn

theorem support_step {f : Val} {N t : Nat} (ho : Overlap f N)
    (ht : 0 < t) (htN : t < N) (hA : Tail N t (A f)) (hB : Head N t (B f))
    (hnA : NonzeroAt N (A f)) (hnB : NonzeroAt N (B f)) :
    Tail N (t+1) (A f) ∧ Head N (t+1) (B f) := by
  constructor
  · obtain ⟨q,b,hq,hb⟩ := nonzero_head_form hB hnB htN
    intro s hsl hn
    obtain ⟨pre,hpre⟩ := hA s hsl hn
    have hl : pre.length = N-t := by rw [hpre] at hsl; simp [ones] at hsl; omega
    obtain ⟨p,c,hp⟩ := snoc_of_nonempty (s := pre) (by intro h; simp [h] at hl; omega)
    have hpl : p.length = N-t-1 := by rw [hp] at hl; simp at hl; omega
    cases c with
    | false =>
      have hz := extend_tail_product ho ht htN hA hB p q hpl hq b
      have ha := (Int.mul_eq_zero.mp hz).resolve_right hb
      rw [hpre,hp] at hn
      contradiction
    | true => exact ⟨p, by rw [hpre,hp,List.append_assoc]; rfl⟩
  · obtain ⟨p,b,hp,hb⟩ := nonzero_tail_form hA hnA htN
    intro s hsl hn
    obtain ⟨post,hpost⟩ := hB s hsl hn
    have hl : post.length = N-t := by rw [hpost] at hsl; simp [zeros] at hsl; omega
    cases post with
    | nil => simp at hl; omega
    | cons c q =>
      have hql : q.length = N-t-1 := by simp at hl; omega
      cases c with
      | false =>
        exact ⟨q, by rw [hpost,show zeros (t+1) = zeros t ++ [false] by simp [zeros,List.replicate_succ'],List.append_assoc]; rfl⟩
      | true =>
        have hz := extend_head_product ho ht htN hA hB p q hp hql b
        have ha := (Int.mul_eq_zero.mp hz).resolve_left hb
        rw [hpost] at hn
        contradiction

theorem tail_head_base {f : Val} {N : Nat} (ho : Overlap f N) (hN : 0 < N)
    (hnA : NonzeroAt N (A f)) (hnB : NonzeroAt N (B f)) :
    (Tail N 1 (A f) ∧ Head N 1 (B f)) ∨
    ((∀ s, s.length = N → A f s ≠ 0 → ∃ p, s = p ++ [false]) ∧
      (∀ s, s.length = N → B f s ≠ 0 → ∃ q, s = true::q)) := by
  obtain ⟨s,hs,hsn⟩ := hnA
  obtain ⟨p,b,hp⟩ := snoc_of_nonempty (s := s) (by intro h; simp [h] at hs; omega)
  have hpl : p.length = N-1 := by rw [hp] at hs; simp at hs; omega
  rw [hp] at hsn
  cases b with
  | false =>
    right
    have hb : ∀ s, s.length = N → B f s ≠ 0 → ∃ q, s = true::q := by
      intro s hs hn
      cases s with
      | nil => simp at hs; omega
      | cons c q =>
        have hql : q.length = N-1 := by simp at hs; omega
        cases c with
        | false => exact False.elim (hn ((Int.mul_eq_zero.mp (base_zero_zero ho hN p q hpl hql)).resolve_left hsn))
        | true => exact ⟨q,rfl⟩
    refine ⟨?_,hb⟩
    obtain ⟨v,hv,hvn⟩ := hnB
    obtain ⟨q,hq⟩ := hb v hv hvn
    have hql : q.length = N-1 := by rw [hq] at hv; simp at hv; omega
    rw [hq] at hvn
    intro s hs hn
    obtain ⟨p,b,hp⟩ := snoc_of_nonempty (s := s) (by intro h; simp [h] at hs; omega)
    have hpl : p.length = N-1 := by rw [hp] at hs; simp at hs; omega
    cases b with
    | false => exact ⟨p,hp⟩
    | true =>
      rw [hp] at hn
      exact False.elim (hn ((Int.mul_eq_zero.mp (base_one_one ho hN p q hpl hql)).resolve_right hvn))
  | true =>
    left
    have hb : Head N 1 (B f) := by
      intro s hs hn
      cases s with
      | nil => simp at hs; omega
      | cons c q =>
        have hql : q.length = N-1 := by simp at hs; omega
        cases c with
        | false => exact ⟨q,rfl⟩
        | true => exact False.elim (hn ((Int.mul_eq_zero.mp (base_one_one ho hN p q hpl hql)).resolve_left hsn))
    refine ⟨?_,hb⟩
    obtain ⟨v,hv,hvn⟩ := hnB
    obtain ⟨q,hq⟩ := hb v hv hvn
    have hql : q.length = N-1 := by rw [hq] at hv; simp [zeros] at hv; omega
    rw [hq] at hvn
    change B f (false::q) ≠ 0 at hvn
    intro s hs hn
    obtain ⟨p,b,hp⟩ := snoc_of_nonempty (s := s) (by intro h; simp [h] at hs; omega)
    have hpl : p.length = N-1 := by rw [hp] at hs; simp at hs; omega
    cases b with
    | true => exact ⟨p,hp⟩
    | false =>
      rw [hp] at hn
      exact False.elim (hn ((Int.mul_eq_zero.mp (base_zero_zero ho hN p q hpl hql)).resolve_right hvn))

def complement (f : Val) : Val := fun s => f (s.map Bool.not)

theorem complement_A (f : Val) (s : Bits) : A (complement f) s = -A f (s.map Bool.not) := by
  simp [A,complement,List.map_append]; omega

theorem complement_B (f : Val) (s : Bits) : B (complement f) s = -B f (s.map Bool.not) := by
  simp [B,complement]; omega

theorem flip_twice (s : Bits) : (s.map Bool.not).map Bool.not = s := by
  induction s with
  | nil => rfl
  | cons b s ih => cases b <;> simp [ih]

theorem complement_nonzero_A {f : Val} {N : Nat} (h : NonzeroAt N (A f)) : NonzeroAt N (A (complement f)) := by
  obtain ⟨s,hs,hn⟩ := h
  exact ⟨s.map Bool.not,by simp [hs],by rw [complement_A,flip_twice]; simpa using hn⟩

theorem complement_nonzero_B {f : Val} {N : Nat} (h : NonzeroAt N (B f)) : NonzeroAt N (B (complement f)) := by
  obtain ⟨s,hs,hn⟩ := h
  exact ⟨s.map Bool.not,by simp [hs],by rw [complement_B,flip_twice]; simpa using hn⟩

theorem complement_support {f : Val} {N : Nat}
    (hA : ∀ s, s.length = N → A f s ≠ 0 → ∃ p, s = p ++ [false])
    (hB : ∀ s, s.length = N → B f s ≠ 0 → ∃ q, s = true::q) :
    Tail N 1 (A (complement f)) ∧ Head N 1 (B (complement f)) := by
  constructor
  · intro s hs hn
    rw [complement_A] at hn
    obtain ⟨p,hp⟩ := hA (s.map Bool.not) (by simp [hs]) (by simpa using hn)
    refine ⟨p.map Bool.not,?_⟩
    have hh := congrArg (List.map Bool.not) hp
    rw [flip_twice] at hh
    simpa [List.map_append,ones] using hh
  · intro s hs hn
    rw [complement_B] at hn
    obtain ⟨q,hq⟩ := hB (s.map Bool.not) (by simp [hs]) (by simpa using hn)
    refine ⟨q.map Bool.not,?_⟩
    have hh := congrArg (List.map Bool.not) hq
    rw [flip_twice] at hh
    simpa [zeros] using hh

theorem support_all {f : Val} {N : Nat} (ho : Overlap f N)
    (hA : Tail N 1 (A f)) (hB : Head N 1 (B f))
    (hnA : NonzeroAt N (A f)) (hnB : NonzeroAt N (B f)) (t : Nat)
    (ht : 0 < t) (htN : t ≤ N) : Tail N t (A f) ∧ Head N t (B f) := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hz : t = 0
    · subst t; exact ⟨hA,hB⟩
    · obtain ⟨ha,hb⟩ := ih (by omega) (by omega)
      exact support_step ho (by omega) (by omega) ha hb hnA hnB

theorem oriented_impossible {f : Val} {N : Nat} (hN : 2 ≤ N) (ho : Overlap f N)
    (hA : Tail N 1 (A f)) (hB : Head N 1 (B f))
    (hnA : NonzeroAt N (A f)) (hnB : NonzeroAt N (B f)) : False := by
  obtain ⟨ha,hb⟩ := support_all ho hA hB hnA hnB N (by omega) (by omega)
  obtain ⟨v,hv,hvn⟩ := hnB
  obtain ⟨q,hq⟩ := hb v hv hvn
  have hq0 : q = [] := by
    apply List.eq_nil_of_length_eq_zero
    rw [hq,List.length_append,show (zeros N).length=N by simp [zeros]] at hv
    omega
  have hn : B f (zeros N) ≠ 0 := by rw [hq,hq0] at hvn; simpa using hvn
  let r := zeros (N-1)
  have hr : r.length = N-1 := by simp [r,zeros]
  have h0 : A f (false::r) = 0 := by exact tail_wrong_bit ha [] r (by simp [hr]; omega) hr (by omega)
  have h1 : A f (true::r) = 0 := by
    have hr' : r = false :: zeros (N-2) := by
      change zeros (N-1) = false :: zeros (N-2)
      rw [show N-1=(N-2)+1 by omega]; rfl
    rw [hr']
    exact tail_wrong_bit (d := N-2) ha [true] (zeros (N-2)) (by simp [zeros]; omega) (by simp [zeros]) (by omega)
  have h2 : B f (r ++ [true]) = 0 := by
    exact head_wrong_bit hb r [] (by simp [hr]; omega) hr (by omega)
  have he : zeros N = r ++ [false] := by
    change zeros N = zeros (N-1) ++ [false]
    simpa only [zeros,show N-1+1=N by omega] using (List.replicate_succ' (n:=N-1) (a:=false))
  rw [he] at hn
  apply hn
  unfold A at h0 h1
  unfold B at h2 ⊢
  simp only [List.cons_append] at h0 h1 h2 ⊢
  omega

-- All lengths, both value-order orientations; no bounded search.
theorem endpoint_obstruction {f : Val} {N : Nat} (hN : 2 ≤ N)
    (ho : Overlap f N) (hoc : Overlap (complement f) N) :
    ¬ (NonzeroAt N (A f) ∧ NonzeroAt N (B f)) := by
  intro ⟨hnA,hnB⟩
  rcases tail_head_base ho (by omega) hnA hnB with h | h
  · exact oriented_impossible hN ho h.1 h.2 hnA hnB
  · obtain ⟨ha,hb⟩ := complement_support h.1 h.2
    exact oriented_impossible hN hoc ha hb (complement_nonzero_A hnA) (complement_nonzero_B hnB)

#print axioms endpoint_obstruction

end Tang70
