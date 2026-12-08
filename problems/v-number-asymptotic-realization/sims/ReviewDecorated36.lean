import Lean

namespace ReviewDecorated36

-- The coefficient elimination works in every additive cancellative commutative
-- monoid; in particular this is a field-characteristic-independent certificate.
theorem reduced_kernel {G : Type} [Add G] [Zero G]
    (assoc : ∀ x y z : G, (x + y) + z = x + (y + z))
    (comm : ∀ x y : G, x + y = y + x)
    (zeroR : ∀ x : G, x + 0 = x)
    (cancelL : ∀ x y z : G, x + y = x + z → y = z)
    (a b c d e f g h i j : G)
    (h24 : a + b = 0) (h26 : c = a) (h27 : d = c)
    (h38 : e + f = 0) (h47 : h = g) (h48 : b = h)
    (h56 : i + j = 0) (h57 : g = i) (h68 : e + j = 0)
    (h78 : (d + f) + h = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ f = 0 ∧
      g = 0 ∧ h = 0 ∧ i = 0 ∧ j = 0 := by
  have hd : d = a := h27.trans h26
  have hg : g = b := h47.symm.trans h48.symm
  have hi : i = b := h57.symm.trans hg
  have hj : j = a := by
    apply cancelL b
    calc
      b + j = i + j := by rw [hi]
      _ = 0 := h56
      _ = b + a := by rw [comm b a, h24]
  have he : e = b := by
    apply cancelL a
    calc
      a + e = e + a := comm a e
      _ = e + j := by rw [hj]
      _ = 0 := h68
      _ = a + b := h24.symm
  have hf : f = a := by
    apply cancelL b
    calc
      b + f = e + f := by rw [he]
      _ = 0 := h38
      _ = b + a := by rw [comm b a, h24]
  have ha0 : a = 0 := by
    have H := h78
    rw [hd, hf, ← h48, assoc, h24, zeroR] at H
    exact H
  have hb0 : b = 0 := by
    have H := h24
    rw [ha0, comm 0 b, zeroR] at H
    exact H
  exact ⟨ha0, hb0, h26.trans ha0, hd.trans ha0, he.trans hb0,
    hf.trans ha0, hg.trans hb0, h48.symm.trans hb0, hi.trans hb0, hj.trans ha0⟩

-- Threshold membership in squarefree block products; changing one block
-- cannot lower the number of active blocks by more than one.
def hits : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + hits bs

theorem hits_append (xs ys : List Bool) :
    hits (xs ++ ys) = hits xs + hits ys := by
  induction xs with
  | nil => simp [hits]
  | cons x xs ih => simp [hits, ih, Nat.add_assoc]

theorem threshold_delete (pre post : List Bool) (x y : Bool) (h : Nat)
    (mem : h + 1 ≤ hits (pre ++ x :: post)) :
    h ≤ hits (pre ++ y :: post) := by
  rw [hits_append, hits] at mem ⊢
  cases x <;> cases y <;> simp at mem ⊢ <;> omega

-- L_{m,h}=U+A_m V and U∩A_m V=A_m U at the level of
-- exact monomial membership, with h>=1.
theorem threshold_split (n h : Nat) (b : Bool) :
    h + 1 ≤ n + (if b then 1 else 0) ↔
    h + 1 ≤ n ∨ (b = true ∧ h ≤ n) := by
  cases b <;> simp <;> omega

theorem threshold_intersection (n h : Nat) (b : Bool) :
    (h + 1 ≤ n ∧ (b = true ∧ h ≤ n)) ↔
    b = true ∧ h + 1 ≤ n := by
  cases b <;> simp <;> omega

-- Exact Betti-splitting regularity arithmetic, using integer grading.
theorem reg_split (s r h : Int) (hr : 1 ≤ r) (_hs : 0 ≤ s) (_hh : 1 ≤ h) :
    max (s + h) (s + h - 1 + r) = s + r - 1 + h := by omega

theorem reg_split_unit (s r : Int) (hr : 1 ≤ r) (hs : 0 ≤ s) :
    max (max (s + 1) r) (s + 1 + r - 1) = s + r := by omega

-- All intermediate regularity slices, now using exact reg(L)=5m+h.
theorem proper_slice_bound (k t m h r : Int)
    (_hm : 0 ≤ m) (hh : 1 ≤ h) (hmt : m ≤ t) (hrt : r ≤ t - m) :
    2 * (k-h) + 2*m + r + (5*m+h-1) ≤ 2*k+7*t-2 := by omega

theorem proper_slice_attained (k t : Int) :
    2*(k-1)+2*t+(5*t+1-1) = 2*k+7*t-2 := by omega

theorem unrestricted_slice_bound (k t m h r : Int)
    (ht : 1 ≤ t) (hm : 0 ≤ m) (hh : m + 1 ≤ h) (hrt : r ≤ t-m) :
    2*(k-h)+2*m+r ≤ 2*k+7*t-2 := by omega

-- Arithmetic after the nilpotent-variable quotient slices.
theorem linear_padding_v (k j t r : Int) (hj : 1 ≤ j) :
    k-j+(2*j+8*t+r-2) ≥ k+8*t+r-1 := by omega

theorem linear_padding_reg (k j t r : Int) (hj : j ≤ k) :
    k-j+(2*j+7*t+r-1) ≤ 2*k+7*t+r-1 := by omega

theorem padding_parameter (d t : Int) (_ht : 1 ≤ t) (hdt : 7*t ≤ d+1) :
    0 ≤ d+1-7*t ∧ 8*t+(d+1-7*t)-1=d+t ∧
    7*t+(d+1-7*t)-1=d := by omega

#print axioms reduced_kernel
#print axioms hits_append
#print axioms threshold_delete
#print axioms threshold_split
#print axioms threshold_intersection
#print axioms reg_split
#print axioms reg_split_unit
#print axioms proper_slice_bound
#print axioms proper_slice_attained
#print axioms unrestricted_slice_bound
#print axioms linear_padding_v
#print axioms linear_padding_reg
#print axioms padding_parameter

end ReviewDecorated36
