import Std

/- Independent algebraic core of the Speyer D16 obstruction. The geometric
   hypotheses are explicit; no algebraic geometry is claimed formalized. -/
namespace SpeyerReview6

class ExpTwo (X : Type) extends Zero X, Add X where
  assoc : ∀ a b c : X, (a + b) + c = a + (b + c)
  comm : ∀ a b : X, a + b = b + a
  zero_add : ∀ a : X, 0 + a = a
  self : ∀ a : X, a + a = 0

variable {X : Type} [ExpTwo X]
@[simp] theorem zadd (a : X) : 0 + a = a := ExpTwo.zero_add a
@[simp] theorem addz (a : X) : a + 0 = a := by rw [ExpTwo.comm, zadd]
@[simp] theorem selfadd (a : X) : a + a = 0 := ExpTwo.self a

theorem add_cancel (a b c : X) (h : a + b = a + c) : b = c := by
  have h' := congrArg (fun x => a + x) h
  simp only [← ExpTwo.assoc, selfadd, zadd] at h'
  exact h'

theorem add_eq_zero (a b : X) (h : a + b = 0) : a = b := by
  apply add_cancel a
  rwa [selfadd, eq_comm]

/- Commutative top quotient: zero_fiber represents the geometric fact that
   the scalar square-zero fiber through the identity cannot be contained in
   the union of a finite radical and a closed set not containing identity.
   We spell it out for the actual family of evaluation functions L(-,a). -/
theorem commutative_top {H A Z : Type} [Zero H] [Zero A] [ExpTwo Z]
    (C : H → H → A) (S : H → A) (L : H → A → Z) (f : A → Z)
    (fnonzero : ∃ a, f a ≠ 0)
    (Lzero : ∀ y, L y 0 = 0)
    (identity : ∀ x y, L y (S x) = L x (C x y) + f (C x y))
    (surj : ∀ x, (∃ y, C x y ≠ 0) → ∀ a, ∃ y, C x y = a)
    (zero_fiber : ∀ a, f a ≠ 0 →
       ∃ x, S x = 0 ∧ (∃ y, C x y ≠ 0) ∧ L x a ≠ f a) : False := by
  obtain ⟨a, ha⟩ := fnonzero
  obtain ⟨x, hx, hc, hl⟩ := zero_fiber a ha
  obtain ⟨y, hy⟩ := surj x hc a
  have hi := identity x y
  rw [hx, Lzero, hy] at hi
  exact hl (add_eq_zero _ _ hi.symm)

/- Noncommutative top quotient: maps f,h and sections D,M,E,P are the
   ones constructed in the manuscript. f_equal, E_constant, h_constant,
   and two_values encode connectedness/finite-kernel arguments for just
   the regular maps used, not arbitrary functions. -/
theorem noncommutative_top {T U A Z : Type}
    [ExpTwo T] [ExpTwo U] [ExpTwo A] [ExpTwo Z]
    (one : T) (f : A → Z) (h : U → A)
    (D : T → U → A) (M : T → A → Z) (E : U → U → Z) (P : T → U)
    (h_surj : ∀ a, ∃ u, h u = a)
    (f_nonzero : ∃ a, f a ≠ 0)
    (D_surj : ∀ t, (∃ u, D t u ≠ 0) → ∀ a, ∃ u, D t u = a)
    (D_one_nonzero : ∃ u, D one u ≠ 0)
    (D_add : ∀ t t' u, D (t + t') u = D t u + D t' u)
    (M_add : ∀ t t' a, M (t + t') a = M t a + M t' a)
    (M_add_arg : ∀ t a b, M t (a + b) = M t a + M t b)
    (f_add : ∀ a b, f (a + b) = f a + f b)
    (E_add : ∀ a b u, E (a + b) u = E a u + E b u)
    (E_zero : ∀ u, E 0 u = 0)
    (M_zero : ∀ a, M 0 a = 0)
    (f_zero : f 0 = 0)
    (P_zero : P 0 = 0) (P_one : P one = 0)
    (P_nonzero : ∃ t, P t ≠ 0)
    (square : ∀ t u, M t (h u) = f (D t u))
    (selfcomm : ∀ t, D t (P t) = 0)
    (conj_square : ∀ t u, E (P t) u = M t (D t u) + f (D t u))
    (f_equal : (∀ u, f (h u) = f (D one u)) → ∀ u, h u = D one u)
    (E_constant : ∀ u, (∃ v, E v u ≠ 0) →
      (∀ t, E (P (t + one) + P t) u = 0) →
      ∀ t, P (t + one) + P t = P (0 + one) + P 0)
    (h_constant : (∀ t, h (P t) = 0) → ∀ t, P t = P 0)
    (two_values : ∀ a, (∀ t, M t a = 0 ∨ M t a = f a) → ∀ t, M t a = M 0 a) : False := by
  have M_one : ∀ a, M one a = f a := by
    intro a
    obtain ⟨u, hu⟩ := D_surj one D_one_nonzero a
    have H := conj_square one u
    rw [P_one, E_zero, hu] at H
    exact add_eq_zero _ _ H.symm
  have D_one : ∀ u, D one u = h u := by
    intro u
    apply Eq.symm
    apply f_equal
    intro v
    rw [← M_one (h v), square]
  classical
  by_cases Enz : ∃ v u, E v u ≠ 0
  · obtain ⟨v, u, hvu⟩ := Enz
    have transl : ∀ t, E (P (t + one)) u = E (P t) u := by
      intro t
      calc
        E (P (t + one)) u = M (t + one) (D (t + one) u) + f (D (t + one) u) := conj_square _ _
        _ = ((M t (D t u) + M t (h u)) + (f (D t u) + f (h u))) + (f (D t u) + f (h u)) := by
          rw [D_add, D_one, M_add, M_one, M_add_arg, f_add]
        _ = M t (D t u) + M t (h u) := by
          rw [ExpTwo.assoc, selfadd, addz]
        _ = E (P t) u := by rw [square, ← conj_square]
    have Ekern : ∀ t, E (P (t + one) + P t) u = 0 := by
      intro t
      rw [E_add, transl, selfadd]
    have Pperiod : ∀ t, P (t + one) = P t := by
      intro t
      have H := E_constant u ⟨v, hvu⟩ Ekern t
      rw [zadd, P_one, P_zero, zadd] at H
      exact add_eq_zero _ _ H
    have hP : ∀ t, h (P t) = 0 := by
      intro t
      have H := selfcomm (t + one)
      rw [Pperiod, D_add, D_one, selfcomm, zadd] at H
      exact H
    obtain ⟨t, ht⟩ := P_nonzero
    exact ht ((h_constant hP t).trans P_zero)
  · have Eall : ∀ v u, E v u = 0 := by
      intro v u
      by_cases H : E v u = 0
      · exact H
      · exact False.elim (Enz ⟨v, u, H⟩)
    have Mt_cases : ∀ t a, M t a = 0 ∨ M t a = f a := by
      intro t a
      by_cases Dnz : ∃ u, D t u ≠ 0
      · right
        obtain ⟨u, hu⟩ := D_surj t Dnz a
        have H := conj_square t u
        rw [Eall, hu] at H
        exact add_eq_zero _ _ H.symm
      · left
        obtain ⟨u, hu⟩ := h_surj a
        have H := square t u
        have hD : D t u = 0 := by
          by_cases hz : D t u = 0
          · exact hz
          · exact False.elim (Dnz ⟨u, hz⟩)
        rwa [hu, hD, f_zero] at H
    obtain ⟨a, ha⟩ := f_nonzero
    have H := two_values a (fun t => Mt_cases t a) one
    rw [M_one, M_zero] at H
    exact ha H

/- Independent literal D16 encoding: x = a+8b denotes r^a s^b.
   The quotient and center tests do not assume the author's finite tables. -/
abbrev D16 := Fin 16
def mul (x y : D16) : D16 :=
  ⟨((x.val % 8 + (if x.val / 8 = 0 then y.val % 8 else 8 - y.val % 8)) % 8)
    + 8 * ((x.val / 8 + y.val / 8) % 2), by omega⟩
def oneD : D16 := ⟨0, by decide⟩
def inv (x : D16) : D16 := ⟨(if x.val / 8 = 0 then (8 - x.val % 8) % 8 else x.val % 8) + 8 * (x.val / 8), by split <;> omega⟩
def commD (x y : D16) : D16 := mul (mul (mul x y) (inv x)) (inv y)
def r : D16 := ⟨1, by decide⟩
def s : D16 := ⟨8, by decide⟩
def r2 : D16 := ⟨2, by decide⟩
def r4 : D16 := ⟨4, by decide⟩
def inZ (x : D16) : Bool := x.val % 4 == 0 && x.val < 8
def inB (x : D16) : Bool := x.val % 2 == 0 && x.val < 8
def inN (x : D16) : Bool := x.val < 8
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem group_assoc : ∀ x y z : D16, mul (mul x y) z = mul x (mul y z) := by decide

theorem group_id_inv : ∀ x : D16, mul oneD x = x ∧ mul x oneD = x ∧ mul x (inv x) = oneD ∧ mul (inv x) x = oneD := by decide

theorem center_exact : ∀ x : D16, (∀ y : D16, commD x y = oneD) ↔ inZ x = true := by decide

theorem center_mod_Z_exact : ∀ x : D16, (∀ y : D16, inZ (commD x y) = true) ↔ inB x = true := by decide

theorem centralizer_exact : ∀ x : D16, (mul x r2 = mul r2 x) ↔ inN x = true := by decide

theorem quotient_pairing_exact : ∀ x : D16, (∀ y : D16, inZ (commD x y) = true) ↔ inB x = true := center_mod_Z_exact

theorem quotient_exp_two : ∀ x : D16, inB (mul x x) = true := by decide

theorem key_values : mul r r = r2 ∧ mul r2 r2 = r4 ∧ mul s s = oneD ∧ (commD s r).val = 6 := by decide

theorem central_counts : (List.finRange 16 |>.filter inZ).length = 2 ∧ (List.finRange 16 |>.filter inB).length = 4 ∧ (List.finRange 16 |>.filter inN).length = 8 := by decide

#print axioms commutative_top
#print axioms noncommutative_top
#print axioms group_assoc
#print axioms group_id_inv
#print axioms center_exact
#print axioms center_mod_Z_exact
#print axioms centralizer_exact
#print axioms quotient_pairing_exact
#print axioms quotient_exp_two
#print axioms key_values
#print axioms central_counts
end SpeyerReview6
