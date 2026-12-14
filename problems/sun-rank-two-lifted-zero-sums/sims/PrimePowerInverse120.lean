import Std
set_option warningAsError true

namespace PrimePowerInverse120

/-- Congruences are expressed by divisibility of differences, so the scalar
lemma applies coordinatewise to the lifted group, including negative values. -/
def Cong (N a b : Int) : Prop := N ∣ a - b

theorem congr_trans {N a b c : Int} (h : Cong N a b) (k : Cong N b c) : Cong N a c := by
  unfold Cong at *
  have t := Int.dvd_add h k
  have e : (a - b) + (b - c) = a - c := by omega
  rwa [e] at t

theorem congr_sub {N a b c d : Int} (h : Cong N a b) (k : Cong N c d) :
    Cong N (a - c) (b - d) := by
  unfold Cong at *
  have t := Int.dvd_sub h k
  have e : (a - b) - (c - d) = (a - c) - (b - d) := by omega
  rwa [e] at t

/-- Iterate a translation, with no assumption that the state space itself is
an additive group. -/
def iter {H : Type} (T : H → H) : Nat → H → H
  | 0, x => x
  | k+1, x => T (iter T k x)

theorem iter_safe {H : Type} (T : H → H) (safe : H → Prop)
    (closed : ∀ x, safe x → safe (T x)) (x : H) (hx : safe x) (k : Nat) :
    safe (iter T k x) := by
  induction k with
  | zero => exact hx
  | succ k ih => exact closed _ ih

/-- The periodic-translation obstruction used both for the binary cross-class
argument and for the higher-digit translation argument. -/
theorem iter_displacement {H : Type} (T : H → H) (safe : H → Prop)
    (f : H → Int) (N c : Int)
    (closed : ∀ x, safe x → safe (T x))
    (step : ∀ x, safe x → Cong N (f (T x) - f x) c)
    (x : H) (hx : safe x) (k : Nat) :
    Cong N (f (iter T k x) - f x) ((k : Int) * c) := by
  induction k with
  | zero => simp [iter, Cong]
  | succ k ih =>
    have h := step (iter T k x) (iter_safe T safe closed x hx k)
    unfold Cong at *
    have t := Int.dvd_add h ih
    have e : (f (T (iter T k x)) - f (iter T k x) - c) +
        (f (iter T k x) - f x - (k : Int) * c) =
        f (iter T (k+1) x) - f x - ((k+1 : Nat) : Int) * c := by
      simp only [iter, Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega
    rwa [e] at t

theorem periodic_displacement {H : Type} (T : H → H) (safe : H → Prop)
    (f : H → Int) (N c : Int)
    (closed : ∀ x, safe x → safe (T x))
    (step : ∀ x, safe x → Cong N (f (T x) - f x) c)
    (x : H) (hx : safe x) (k : Nat) (period : iter T k x = x) :
    N ∣ (k : Int) * c := by
  have h := iter_displacement T safe f N c closed step x hx k
  unfold Cong at h
  rw [period] at h
  simp only [Int.sub_self, Int.zero_sub, Int.dvd_neg] at h
  exact h

/-- Algebraic commutation of lift-section defects.  This identity controls the
projection of possible jumps to the first-digit hyperplanes. -/
def defect {H : Type} (f : H → Int) (T : H → H) (y : Int) (x : H) : Int :=
  f (T x) - f x - y

theorem defect_commute {H : Type} (f : H → Int) (A B : H → H)
    (y z : Int) (h : H) (comm : A (B h) = B (A h)) :
    defect f A y h - defect f A y (B h) =
    defect f B z h - defect f B z (A h) := by
  simp only [defect, comm]
  omega

/-- If the other step moves a point off the first exceptional hyperplane,
a nonzero first defect requires one of the two second defects to survive.
This version is coordinatewise modulo N. -/
theorem support_inclusion {H : Type} (f : H → Int) (A B : H → H)
    (y z N : Int) (h : H) (comm : A (B h) = B (A h))
    (nonzero : ¬ N ∣ defect f A y h)
    (off : N ∣ defect f A y (B h)) :
    (¬ N ∣ defect f B z h) ∨ (¬ N ∣ defect f B z (A h)) := by
  by_cases h1 : N ∣ defect f B z h
  · right
    intro h2
    have q := Int.dvd_sub h1 h2
    rw [← defect_commute f A B y z h comm] at q
    have t := Int.dvd_add q off
    have e : (defect f A y h - defect f A y (B h)) +
        defect f A y (B h) = defect f A y h := by omega
    rw [e] at t
    exact nonzero t
  · exact Or.inl h1

/-- On a common safe set, two translation rules imply a translation by their
difference.  The binary cross-pair proof applies periodic_displacement to this. -/
theorem common_safe_difference {H : Type} (f : H → Int) (A B T : H → H)
    (y z N : Int) (h : H) (rel : T (A h) = B h)
    (ha : Cong N (f (A h) - f h) y)
    (hb : Cong N (f (B h) - f h) z) :
    Cong N (f (T (A h)) - f (A h)) (z-y) := by
  rw [rel]
  have q := congr_sub hb ha
  have e : (f (B h) - f h) - (f (A h) - f h) = f (B h) - f (A h) := by omega
  rwa [e] at q

/-- Both no-carry and carry low-digit types being safe would force the high
digit step to be p times the basis lift. -/
theorem two_carry_obstruction (N y b p x u v : Int)
    (h0 : Cong N (u-x) (y-b))
    (h1 : Cong N (v-x) (y-b+p)) : Cong N (v-u) p := by
  have h := congr_sub h1 h0
  have e : (v-x)-(u-x) = v-u := by omega
  have e' : (y-b+p)-(y-b) = p := by omega
  rwa [e,e'] at h

/-- If a nonzero residue difference has order dividing n, it cannot have the
same order after lifting from modulus n to n squared. -/
theorem strict_lift_order (n d y : Int) (hn : n ≠ 0)
    (hdiv : d ∣ n) (hres : ¬ n ∣ y) : ¬ (n*n) ∣ d*y := by
  intro h
  obtain ⟨k, hk⟩ := hdiv
  obtain ⟨l, hl⟩ := h
  have eq : n*y = n*(n*(l*k)) := by
    calc
      n*y = (d*k)*y := by rw [← hk]
      _ = (d*y)*k := by ac_rfl
      _ = (n*n*l)*k := by rw [hl]
      _ = n*(n*(l*k)) := by ac_rfl
  have hy : y = n*(l*k) := Int.eq_of_mul_eq_mul_left hn eq
  exact hres ⟨l*k, hy⟩

#print axioms congr_trans
#print axioms congr_sub
#print axioms iter_displacement
#print axioms periodic_displacement
#print axioms defect_commute
#print axioms support_inclusion
#print axioms common_safe_difference
#print axioms two_carry_obstruction
#print axioms strict_lift_order
end PrimePowerInverse120
