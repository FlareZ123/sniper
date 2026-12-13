import Std
namespace Redistribution113
abbrev Coeffs := Nat → Rat
def linear (a : Rat) (p : Coeffs) : Coeffs
 | 0 => a * p 0
 | n+1 => a * p (n+1) + p n
def one : Coeffs
 | 0 => 1
 | _+1 => 0
def poly : List Rat → Coeffs
 | [] => one
 | a::r => linear a (poly r)
theorem nonneg (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a) : ∀ n, 0 ≤ poly xs n := by
 induction xs with
 | nil => intro n; cases n <;> simp [poly, one] <;> grind
 | cons a xs ih =>
   have ha := h a (by simp)
   have hh : ∀ a ∈ xs, 0 ≤ a := fun b hb => h b (by simp [hb])
   intro n
   cases n with
   | zero => exact Rat.mul_nonneg ha (ih hh 0)
   | succ n =>
     change 0 ≤ a * poly xs (n+1) + poly xs n
     have h1 := Rat.mul_nonneg ha (ih hh (n+1))
     have h2 := ih hh n
     grind

-- A length-d product of linear factors with roots at least r.
-- (d-n)*p_n >= (n+1)*r*p_(n+1), including zero coefficients above d.
theorem adjacent (r : Rat) (hr : 0 ≤ r) (xs : List Rat)
    (h : ∀ a ∈ xs, r ≤ a) (n : Nat) :
    ((xs.length : Rat) - (n : Rat)) * poly xs n ≥
      ((n : Rat)+1)*r*poly xs (n+1) := by
  induction xs generalizing n with
  | nil => cases n <;> simp [poly, one] <;> grind
  | cons a xs ih =>
    have ha := h a (by simp)
    have ha0 : 0 ≤ a := by grind
    have hh : ∀ b ∈ xs, r ≤ b := fun b hb => h b (by simp [hb])
    have hp := nonneg xs (fun b hb => by have := hh b hb; grind)
    have har : 0 ≤ a-r := by grind
    cases n with
    | zero =>
      have h0 := ih hh 0
      have h0' : 0 ≤ (xs.length : Rat) * poly xs 0 - r * poly xs 1 := by
        simp at h0; grind
      have h1 := Rat.mul_nonneg ha0 h0'
      have h2 := Rat.mul_nonneg har (hp 0)
      simp [poly, linear]
      grind
    | succ n =>
      have h0 := ih hh n
      have h1 := ih hh (n+1)
      have h1' : 0 ≤ ((xs.length : Rat) - ((n : Rat)+1)) * poly xs (n+1) -
          ((n : Rat)+2)*r*poly xs (n+2) := by
        simp only [Rat.natCast_add] at h1
        grind
      have h2 := Rat.mul_nonneg ha0 h1'
      have h3 := Rat.mul_nonneg har (hp (n+1))
      simp only [poly, linear, List.length_cons, Rat.natCast_add]
      grind

-- Rootwise pairing and the relative coefficient deficit used in the
-- double-root reduction. The right side counts only roots participating
-- in a coefficient, rather than all roots of the product.
theorem paired_mono (xs : List (Rat × Rat))
    (h : ∀ a ∈ xs, 0 ≤ a.2 ∧ a.2 ≤ a.1) (n : Nat) :
    poly (xs.map Prod.snd) n ≤ poly (xs.map Prod.fst) n := by
  induction xs generalizing n with
  | nil => simp
  | cons a xs ih =>
    rcases a with ⟨a,b⟩
    have hb := h (a,b) (by simp)
    have hh : ∀ c ∈ xs, 0 ≤ c.2 ∧ c.2 ≤ c.1 := fun c hc => h c (by simp [hc])
    have hp := nonneg (xs.map Prod.fst) (by
      intro c hc; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
      have := hh d hd; grind)
    cases n with
    | zero =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh 0) hb.1
      have h2 := Rat.mul_le_mul_of_nonneg_right hb.2 (hp 0)
      simp [poly,linear]; grind
    | succ n =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh (n+1)) hb.1
      have h2 := Rat.mul_le_mul_of_nonneg_right hb.2 (hp (n+1))
      have h3 := ih hh n
      simp [poly,linear]; grind

theorem relative_deficit (r δ : Rat) (hr : 0 ≤ r) (hd : 0 ≤ δ)
    (xs : List (Rat × Rat))
    (h : ∀ a ∈ xs, 0 ≤ a.2 ∧ a.2 ≤ a.1 ∧ r ≤ a.1 ∧ a.1-a.2 ≤ δ)
    (n : Nat) :
    r * (poly (xs.map Prod.fst) n - poly (xs.map Prod.snd) n) ≤
      δ * ((xs.length : Rat)-(n : Rat))*poly (xs.map Prod.fst) n := by
  induction xs generalizing n with
  | nil => cases n <;> simp [poly,one] <;> grind
  | cons a xs ih =>
    rcases a with ⟨a,b⟩
    have hb := h (a,b) (by simp)
    have hh : ∀ c ∈ xs, 0 ≤ c.2 ∧ c.2 ≤ c.1 ∧ r ≤ c.1 ∧ c.1-c.2 ≤ δ :=
      fun c hc => h c (by simp [hc])
    have ha : 0 ≤ a := by grind
    have hp := nonneg (xs.map Prod.fst) (by
      intro c hc; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
      have := hh d hd; grind)
    have hq := nonneg (xs.map Prod.snd) (by
      intro c hc; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
      exact (hh d hd).1)
    have hm := paired_mono xs (fun c hc => ⟨(hh c hc).1,(hh c hc).2.1⟩)
    have bound (n : Nat) : r * (a-b) * poly (xs.map Prod.snd) n ≤
        δ * a * poly (xs.map Prod.fst) n := by
      have h1 := Rat.mul_le_mul_of_nonneg_right hb.2.2.2 (hq n)
      have h2 := Rat.mul_le_mul_of_nonneg_left h1 hr
      have h3 := Rat.mul_le_mul_of_nonneg_right hb.2.2.1 (hq n)
      have h4 := Rat.mul_le_mul_of_nonneg_left h3 hd
      have h5 := Rat.mul_le_mul_of_nonneg_left (hm n) ha
      have h6 := Rat.mul_le_mul_of_nonneg_left h5 hd
      grind
    cases n with
    | zero =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh 0) ha
      have h2 := bound 0
      simp [poly,linear,Rat.natCast_add] at *
      grind
    | succ n =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh (n+1)) ha
      have h2 := bound (n+1)
      have h3 := ih hh n
      simp [poly,linear,Rat.natCast_add] at *
      grind

-- The minimum of a bilinear function on a nonnegative rectangle is
-- bounded by its four corner values. This uses the explicit interpolation
-- weights; no unproved continuity or numerical assumptions.
theorem bilinear_corners (c a b d x y L N : Rat)
    (hL : 0 ≤ L) (hN : 0 ≤ N) (hx : 0 ≤ x) (hxl : x ≤ L)
    (hy : 0 ≤ y) (hyn : y ≤ N)
    (h00 : 0 ≤ c) (h10 : 0 ≤ c+a*L) (h01 : 0 ≤ c+b*N)
    (h11 : 0 ≤ c+a*L+b*N+d*L*N) :
    0 ≤ c+a*x+b*y+d*x*y := by
  by_cases hL0 : L=0
  · have hx0 : x=0 := by grind
    subst L; subst x
    simp at *
    by_cases hN0 : N=0
    · have hy0 : y=0 := by grind
      subst y; grind
    · have hNpos : 0 < N := by grind
      have t0 := Rat.mul_nonneg (by grind : 0 ≤ N-y) h00
      have t1 := Rat.mul_nonneg hy h01
      have ht : 0 ≤ N*(c+b*y) := by grind
      by_cases hn : 0 ≤ c+b*y
      · grind
      · have hn' : c+b*y < 0 := by grind
        have hc := Rat.mul_lt_mul_of_pos_left hn' hNpos
        grind
  · have hLpos : 0 < L := by grind
    by_cases hN0 : N=0
    · have hy0 : y=0 := by grind
      subst N; subst y
      simp at *
      have t0 := Rat.mul_nonneg (by grind : 0 ≤ L-x) h00
      have t1 := Rat.mul_nonneg hx h10
      have ht : 0 ≤ L*(c+a*x) := by grind
      by_cases hn : 0 ≤ c+a*x
      · grind
      · have hn' : c+a*x < 0 := by grind
        have hc := Rat.mul_lt_mul_of_pos_left hn' hLpos
        grind
    · have hNpos : 0 < N := by grind
      have h0 := Rat.mul_nonneg (by grind : 0 ≤ L-x) (by grind : 0 ≤ N-y)
      have h1 := Rat.mul_nonneg hx (by grind : 0 ≤ N-y)
      have h2 := Rat.mul_nonneg (by grind : 0 ≤ L-x) hy
      have h3 := Rat.mul_nonneg hx hy
      have t0 := Rat.mul_nonneg h0 h00
      have t1 := Rat.mul_nonneg h1 h10
      have t2 := Rat.mul_nonneg h2 h01
      have t3 := Rat.mul_nonneg h3 h11
      have hLN : 0 < L*N := Rat.mul_pos hLpos hNpos
      have ht : 0 ≤ (L*N)*(c+a*x+b*y+d*x*y) := by grind
      by_cases hn : 0 ≤ c+a*x+b*y+d*x*y
      · grind
      · have hn' : c+a*x+b*y+d*x*y < 0 := by grind
        have hc := Rat.mul_lt_mul_of_pos_left hn' hLN
        grind
end Redistribution113
#print axioms Redistribution113.adjacent
#print axioms Redistribution113.relative_deficit
#print axioms Redistribution113.bilinear_corners
