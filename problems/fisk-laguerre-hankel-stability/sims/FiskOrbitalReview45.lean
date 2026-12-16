import Std

/-! Arbitrary-size combinatorial and rational identities for the independent
review of A84's all-order Laguerre stability argument. No mathlib or axioms
introduced. Character theory, orthogonal-polynomial and Haar arguments in the
accompanying review remain analytic. -/
namespace FiskOrbitalReview45
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def even (x : Nat) : Bool := x % 2 == 0
def evens (l : List Nat) := l.filter even
def odds (l : List Nat) := l.filter (fun x => !even x)

-- Number of odd-before-even inversions in the parity grouping of an alternant.
def invParity : List Nat → Nat
  | [] => 0
  | a::l => (if even a then 0 else (evens l).length) + invParity l

theorem even_add_two (x : Nat) : even (x+2) = even x := by
  unfold even
  congr 1
  omega

theorem even_sub_two (x : Nat) (h : 2 ≤ x) : even (x-2) = even x := by
  unfold even
  congr 1
  omega

theorem evens_add_two (l : List Nat) : evens (l.map (·+2)) = (evens l).map (·+2) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    unfold evens at *
    simp only [List.map_cons, List.filter_cons, even_add_two, ih]
    cases even a <;> simp

theorem odds_add_two (l : List Nat) : odds (l.map (·+2)) = (odds l).map (·+2) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    unfold odds at *
    simp only [List.map_cons, List.filter_cons, even_add_two, ih]
    cases even a <;> simp

theorem evens_sub_two (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    evens (l.map (·-2)) = (evens l).map (·-2) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    unfold evens at *
    simp only [List.map_cons, List.filter_cons, even_sub_two a ha, ht]
    cases even a <;> simp

theorem odds_sub_two (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    odds (l.map (·-2)) = (odds l).map (·-2) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    unfold odds at *
    simp only [List.map_cons, List.filter_cons, even_sub_two a ha, ht]
    cases even a <;> simp

theorem inv_add_two (l : List Nat) : invParity (l.map (·+2)) = invParity l := by
  induction l with
  | nil => rfl
  | cons a t ih => simp [invParity, even_add_two, evens_add_two, ih]

theorem inv_sub_two (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    invParity (l.map (·-2)) = invParity l := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have ha := h a (by simp)
    have hh : ∀ x ∈ t, 2 ≤ x := fun x hx => h x (by simp [hx])
    simp [invParity, even_sub_two a ha, evens_sub_two t hh, ih hh]

-- Appending the new exponent pair 1,0 increases the inversion count by
-- exactly the previous number of odd exponents plus one. For a balanced
-- numerator and denominator the correction is identical, not just mod 2.
theorem inv_append_pair (l : List Nat) :
    invParity (l ++ [1,0]) = invParity l + (odds l).length + 1 := by
  induction l with
  | nil => decide
  | cons a t ih =>
    simp only [List.cons_append, invParity, ih, evens, odds, List.filter_append, List.filter_cons]
    cases he : even a <;> simp [even] <;> omega

theorem stable_sign_delta (num den : List Nat) (h : (odds num).length = (odds den).length) :
    invParity (num.map (·+2) ++ [1,0]) + invParity den =
    invParity (den.map (·+2) ++ [1,0]) + invParity num := by
  rw [inv_append_pair, inv_append_pair, inv_add_two, inv_add_two,
      odds_add_two, odds_add_two, List.length_map, List.length_map, h]
  omega

-- A permanent padding zero for odd m: its contribution to the inversion
-- count is the number of genuine odd exponents.
theorem inv_append_zero (l : List Nat) :
    invParity (l ++ [0]) = invParity l + (odds l).length := by
  induction l with
  | nil => decide
  | cons a t ih =>
    simp only [List.cons_append, invParity, ih, evens, odds, List.filter_append, List.filter_cons]
    cases he : even a <;> simp [even] <;> omega

theorem odd_padding_sign_removal (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    invParity (l.map (·-2) ++ [0]) = invParity (l ++ [0]) := by
  rw [inv_append_zero, inv_append_zero, inv_sub_two l h, odds_sub_two l h, List.length_map]

-- Full height of the quotient for even m requires the last even exponent
-- >=2 and the last odd exponent >=3. For odd m the even quotient ends in
-- the permanent padding part 0; its penultimate even exponent must be >=4.
-- The next two equivalences express these thresholds on all genuine beta
-- numbers (equivalent to checking the last members in decreasing order).
def FullEven (l : List Nat) : Prop :=
  (∀ a ∈ evens l, 2 ≤ a) ∧ (∀ a ∈ odds l, 3 ≤ a)
def FullOdd (l : List Nat) : Prop :=
  (∀ a ∈ evens l, 4 ≤ a) ∧ (∀ a ∈ odds l, 3 ≤ a)

theorem full_even_iff (l : List Nat) : FullEven l ↔ (∀ a ∈ l, 2 ≤ a) := by
  constructor
  · intro h a ha
    cases he : even a
    · have hh := h.2 a (List.mem_filter.mpr ⟨ha, by simp [he]⟩)
      omega
    · exact h.1 a (List.mem_filter.mpr ⟨ha, he⟩)
  · intro h
    constructor
    · intro a ha; exact h a (List.mem_filter.mp ha).1
    · intro a ha
      obtain ⟨hm,hp⟩ := List.mem_filter.mp ha
      have hh := h a hm
      unfold even at hp
      simp at hp
      omega

theorem full_odd_iff (l : List Nat) : FullOdd l ↔ (∀ a ∈ l, 3 ≤ a) := by
  constructor
  · intro h a ha
    cases he : even a
    · exact h.2 a (List.mem_filter.mpr ⟨ha, by simp [he]⟩)
    · have hh := h.1 a (List.mem_filter.mpr ⟨ha,he⟩)
      omega
  · intro h
    constructor
    · intro a ha
      obtain ⟨hm,hp⟩ := List.mem_filter.mp ha
      have hh := h a hm
      unfold even at hp
      simp at hp
      omega
    · intro a ha; exact h a (List.mem_filter.mp ha).1

-- Exact quotient parts from the divided beta numbers (largest first).
def subtractStair : List Nat → List Nat
  | [] => []
  | a::l => (a-l.length)::subtractStair l

-- Dividing exponents by two and removing two from each genuine exponent
-- removes one column, with natural subtraction implementing zero truncation.
theorem half_sub_two (a : Nat) (h : 2 ≤ a) : (a-2)/2 = a/2-1 := by omega

theorem subtract_stair_shift (l : List Nat) :
    subtractStair (l.map (·-1)) = (subtractStair l).map (·-1) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, subtractStair, List.length_map, ih]
    congr 1
    omega

def evenQuotient (l : List Nat) := subtractStair ((evens l).map (·/2))
def oddQuotient (l : List Nat) := subtractStair ((odds l).map (·/2))

theorem half_map_shift (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    (l.map (·-2)).map (·/2) = (l.map (·/2)).map (·-1) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hh := h a (by simp)
    simp only [List.map_cons, half_sub_two a hh, ih (fun x hx => h x (by simp [hx]))]

theorem quotient_shift (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    evenQuotient (l.map (·-2)) = (evenQuotient l).map (·-1) ∧
    oddQuotient (l.map (·-2)) = (oddQuotient l).map (·-1) := by
  have he : ∀ a ∈ evens l, 2 ≤ a := fun a ha => h a (List.mem_filter.mp ha).1
  have ho : ∀ a ∈ odds l, 2 ≤ a := fun a ha => h a (List.mem_filter.mp ha).1
  constructor
  · unfold evenQuotient
    rw [evens_sub_two l h, half_map_shift _ he, subtract_stair_shift]
  · unfold oddQuotient
    rw [odds_sub_two l h, half_map_shift _ ho, subtract_stair_shift]

-- Hook-content factors. Transposition negates every content, giving the
-- negative-rank sign exactly, with no negative-dimensional measure.
def contentProd (b : Rat) (l : List Rat) := (l.map (fun c => b+c)).prod

theorem negative_rank (n : Rat) (l : List Rat) :
    contentProd (-n) l = (-1:Rat)^l.length * contentProd n (l.map Neg.neg) := by
  induction l with
  | nil => simp [contentProd, Rat.pow_zero, Rat.mul_one]
  | cons c t ih =>
    simp only [contentProd, List.map_cons, List.prod_cons, List.length_cons]
    change (-n+c)*contentProd (-n) t =
      (-1:Rat)^(t.length+1) * ((n + -c)*contentProd n (t.map Neg.neg))
    rw [ih, Rat.pow_succ]
    grind

theorem content_column_shift (b : Rat) (new old : List Rat) :
    contentProd b (new ++ old.map (·+2)) = contentProd b new * contentProd (b+2) old := by
  induction new with
  | nil =>
    simp only [List.nil_append, contentProd, List.map_nil, List.prod_nil, Rat.one_mul, List.map_map]
    congr 1
    apply List.map_congr_left
    intro c _
    simp only [Function.comp_apply]
    grind
  | cons c t ih =>
    simp only [List.cons_append, contentProd, List.map_cons, List.prod_cons] at *
    rw [ih, Rat.mul_assoc]

-- Pascal differences on the coefficients of the *ordinary* reflected
-- Laguerre polynomials. Defining Pascal's triangle recursively makes the
-- normalization independent of unavailable external polynomial libraries.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def lagCoeff (n k : Nat) : Rat := (choose n k : Rat)/(factorial k : Rat)

def diff : Nat → (Nat → Rat) → Nat → Rat
  | 0, f, n => f n
  | s+1, f, n => diff s f (n+1) - diff s f n

theorem pascal_diff (s n k : Nat) :
    diff s (fun j => (choose j k : Rat)) n =
      if s ≤ k then (choose n (k-s) : Rat) else 0 := by
  induction s generalizing n k with
  | zero => simp [diff]
  | succ s ih =>
    rw [diff, ih, ih]
    by_cases h : s ≤ k
    · simp [h]
      by_cases hh : s+1 ≤ k
      · have hk : k-s = (k-(s+1))+1 := by omega
        rw [ite_eq_left hh, hk, choose]
        push_cast
        grind
      · have hk : k-s=0 := by omega
        rw [ite_eq_right hh, hk]
        cases n <;> simp [choose] <;> grind
    · have hh : ¬s+1 ≤ k := by omega
      simp [h,hh] <;> grind

theorem diff_scale (s : Nat) (f : Nat → Rat) (q : Rat) (n : Nat) :
    diff s (fun j => f j * q) n = diff s f n * q := by
  induction s generalizing n with
  | zero => rfl
  | succ s ih =>
    rw [diff, diff, ih, ih]
    grind

theorem laguerre_diff_coeff (s n k : Nat) :
    diff s (fun j => lagCoeff j k) n =
      if s ≤ k then (choose n (k-s) : Rat)/(factorial k : Rat) else 0 := by
  simp only [lagCoeff, Rat.div_def]
  rw [diff_scale, pascal_diff]
  split <;> simp_all

-- Polynomial identity at enough distinct ranks: exact root bound over Q.
def eval (l : List Rat) (x : Rat) : Rat :=
  match l with
  | [] => 0
  | c::t => c + x*eval t x

def quotient (l : List Rat) (a : Rat) : List Rat :=
  match l with
  | [] => []
  | _::[] => []
  | _::b::t => eval (b::t) a :: quotient (b::t) a

theorem quotient_length (l : List Rat) (a : Rat) :
    (quotient l a).length = l.length-1 := by
  induction l with
  | nil => rfl
  | cons c t ih =>
    cases t with
    | nil => rfl
    | cons b t => simp only [quotient, List.length_cons] at *; omega

theorem synthetic_difference (l : List Rat) (a x : Rat) :
    eval l x - eval l a = (x-a)*eval (quotient l a) x := by
  induction l with
  | nil => simp [eval, quotient] <;> grind
  | cons c t ih =>
    cases t with
    | nil => simp [eval, quotient] <;> grind
    | cons b t =>
      simp only [eval, quotient] at *
      grind

-- If the quotient is identically zero as a coefficient list, the original
-- polynomial is constant. We use the pointwise evaluated variant first.
theorem eval_zero_of_coeff_zero (l : List Rat) (h : ∀ a ∈ l, a=0) (x : Rat) : eval l x = 0 := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    rw [eval, h a (by simp), ih (fun y hy => h y (by simp [hy]))]
    grind

theorem coeff_zero_of_synthetic (l : List Rat) (a : Rat)
    (h : ∀ c ∈ quotient l a, c=0) (he : eval l a=0) : ∀ c ∈ l, c=0 := by
  induction l with
  | nil => simp
  | cons c t ih =>
    cases t with
    | nil => simp only [eval, Rat.mul_zero, Rat.add_zero] at he; simpa using he
    | cons b t =>
      have ht : eval (b::t) a=0 := h _ (by simp [quotient])
      have hq : ∀ d ∈ quotient (b::t) a, d=0 := fun d hd => h d (by simp [quotient,hd])
      have hc : c=0 := by
        change c + a * eval (b::t) a = 0 at he
        rw [ht, Rat.mul_zero, Rat.add_zero] at he
        exact he
      have hrest := ih hq ht
      intro d hd
      simp only [List.mem_cons] at hd
      rcases hd with hd | hd
      · exact hd ▸ hc
      · exact hrest d (by simpa using hd)

-- length is the number of coefficients, so length distinct roots suffice.
-- Leading zero coefficients need not be trimmed.
theorem interpolation (l nodes : List Rat) (hn : nodes.Nodup)
    (hlen : l.length ≤ nodes.length) (hz : ∀ x ∈ nodes, eval l x=0) :
    ∀ c ∈ l, c=0 := by
  induction nodes generalizing l with
  | nil =>
    have hl : l=[] := List.length_eq_zero_iff.mp (by simpa using hlen)
    simp [hl]
  | cons a t ih =>
    have ha := hz a (by simp)
    have hnd := List.nodup_cons.mp hn
    have hl : (quotient l a).length ≤ t.length := by
      rw [quotient_length]; simp only [List.length_cons] at hlen; omega
    have hroot : ∀ x ∈ t, eval (quotient l a) x=0 := by
      intro x hx
      have hx0 := hz x (by simp [hx])
      have he := synthetic_difference l a x
      rw [hx0,ha] at he
      have hprod : (x-a)*eval (quotient l a) x = 0 := by grind
      rcases Rat.mul_eq_zero.mp hprod with h | h
      · have hxa : x=a := by grind
        exact False.elim (hnd.1 (hxa ▸ hx))
      · exact h
    exact coeff_zero_of_synthetic l a (ih (quotient l a) hnd.2 hl hroot) ha

-- Removing the saturated first skew row in the transposed LR tableau is
-- an exact equivalence on lattice words. Shape/column checks are in prose.
def latticeWord (w : List Nat) : Prop :=
    ∀ k i : Nat, 1 ≤ i → (w.take k).count (i+1) ≤ (w.take k).count i

theorem take_map_succ (w : List Nat) (k : Nat) :
    (w.map (·+1)).take k = (w.take k).map (·+1) := by
  induction w generalizing k with
  | nil => simp
  | cons a t ih =>
    cases k with
    | zero => rfl
    | succ k =>
      simp only [List.map_cons, List.take_succ_cons, ih]

theorem count_map_succ (w : List Nat) (i : Nat) :
    (w.map (·+1)).count (i+1) = w.count i := by
  induction w with
  | nil => rfl
  | cons a t ih =>
    simp only [List.map_cons, List.count_cons, ih]
    have he : (a+1 == i+1) = (a == i) := by
      by_cases h : a=i <;> simp_all
    rw [he]

theorem count_map_succ_one (w : List Nat) (h : ∀ a ∈ w, 1 ≤ a) :
    (w.map (·+1)).count 1 = 0 := by
  apply List.count_eq_zero.mpr
  intro hm
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hm
  have hh := h a ha
  omega

theorem count_take_le (w : List Nat) (i k : Nat) : (w.take k).count i ≤ w.count i := by
  have hh := congrArg (List.count i) (List.take_append_drop k w)
  rw [List.count_append] at hh
  omega

theorem saturated_row_word (w : List Nat) (q : Nat) (hp : ∀ a ∈ w, 1 ≤ a) :
    latticeWord (List.replicate q 1 ++ w.map (·+1)) ↔
    latticeWord w ∧ w.count 1 ≤ q := by
  constructor
  · intro h
    constructor
    · intro k i hi
      have hh := h (q+k) (i+1) (by omega)
      rw [List.take_append, List.length_replicate, List.take_replicate,
          List.count_append, List.count_append, List.count_replicate,
          List.count_replicate, take_map_succ, count_map_succ,
          count_map_succ] at hh
      have h1 : (1 == i+1) = false := by simp <;> omega
      have h2 : (1 == i+1+1) = false := by simp <;> omega
      simp only [h1,h2,Bool.false_eq_true,ite_false,Nat.zero_add] at hh
      have hk : q+k-q=k := by omega
      rwa [hk] at hh
    · have hh := h (q+w.length) 1 (by omega)
      rw [List.take_append, List.length_replicate, List.take_replicate,
          List.count_append, List.count_append, List.count_replicate,
          List.count_replicate, take_map_succ, count_map_succ] at hh
      have hk : q+w.length-q=w.length := by omega
      rw [hk,List.take_length,count_map_succ_one w hp] at hh
      simp at hh
      omega
  · rintro ⟨h,hq⟩ k i hi
    rw [List.take_append,List.length_replicate,List.take_replicate,
        List.count_append,List.count_append,List.count_replicate,List.count_replicate,
        take_map_succ]
    by_cases he : i=1
    · subst i
      simp only [Nat.reduceAdd, Nat.reduceBEq, Bool.false_eq_true,ite_false,
          ite_true, Nat.zero_add]
      have hn : ((w.take (k-q)).map (·+1)).count 2 = (w.take (k-q)).count 1 :=
        count_map_succ _ 1
      rw [hn, count_map_succ_one _ (fun a ha => hp a (List.mem_of_mem_take ha)),Nat.add_zero]
      by_cases hk : k≤q
      · have hk' : k-q=0 := by omega
        simp [hk']
      · have hh := count_take_le w 1 (k-q)
        omega
    · have hi2 : 2≤i := by omega
      obtain ⟨j,rfl⟩ : ∃ j, i=j+1 := ⟨i-1, by omega⟩
      have h1 : (1 == j+1) = false := by simp <;> omega
      have h2 : (1 == j+1+1) = false := by simp <;> omega
      simp only [h1,h2,Bool.false_eq_true,ite_false,Nat.zero_add,count_map_succ]
      exact h (k-q) j (by omega)

-- Genuine exponents in odd rank are shifted down while the permanent
-- padding zero is left alone. Flooring after division commutes with the
-- shift (zero truncation precisely retains the padded zero).
theorem padded_quotient_shift (l : List Nat) (h : ∀ a ∈ l, 2 ≤ a) :
    evenQuotient (l.map (·-2) ++ [0]) = (evenQuotient (l++[0])).map (·-1) ∧
    oddQuotient (l.map (·-2) ++ [0]) = (oddQuotient (l++[0])).map (·-1) := by
  have he : ∀ a ∈ evens l, 2 ≤ a := fun a ha => h a (List.mem_filter.mp ha).1
  have ho : ∀ a ∈ odds l, 2 ≤ a := fun a ha => h a (List.mem_filter.mp ha).1
  have eapp : ∀ t : List Nat, evens (t++[0]) = evens t++[0] := by
    intro t; simp [evens, List.filter_append, even]
  have oapp : ∀ t : List Nat, odds (t++[0]) = odds t := by
    intro t; simp [odds, List.filter_append, even]
  constructor
  · unfold evenQuotient
    rw [eapp,eapp,evens_sub_two l h,List.map_append,List.map_append,half_map_shift _ he]
    have hh : ((evens l).map (·/2)).map (·-1) ++ [0/2] =
        (((evens l).map (·/2)) ++ [0/2]).map (·-1) := by simp [List.map_append]
    change subtractStair (((evens l).map (·/2)).map (·-1) ++ [0/2]) =
      (subtractStair (((evens l).map (·/2)) ++ [0/2])).map (·-1)
    rw [hh,subtract_stair_shift]
  · unfold oddQuotient
    rw [oapp,oapp,odds_sub_two l h,half_map_shift _ ho,subtract_stair_shift]

#print axioms saturated_row_word
#print axioms padded_quotient_shift
#print axioms stable_sign_delta
#print axioms odd_padding_sign_removal
#print axioms full_even_iff
#print axioms full_odd_iff
#print axioms quotient_shift
#print axioms negative_rank
#print axioms content_column_shift
#print axioms laguerre_diff_coeff
#print axioms synthetic_difference
#print axioms interpolation
end FiskOrbitalReview45
