import Std
namespace FixedHostComposite93

/-- Repeated prime multiplication, abstracted as a single operation. -/
def iterate {A : Type} (f : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => iterate f n (f x)

/-- A nonzero stable kernel element killed by some iterate has a nonzero
    predecessor killed by one step.  This is the socle-injectivity reduction,
    without assuming a field or an external group library. -/
theorem first_torsion_witness {A : Type} (f : A → A) (z : A)
    (P : A → Prop) (stable : ∀ x, P x → P (f x))
    (N : Nat) (x : A) (hx : x ≠ z) (hp : P x)
    (hkill : iterate f N x = z) :
    ∃ k, k < N ∧ P (iterate f k x) ∧
      iterate f k x ≠ z ∧ f (iterate f k x) = z := by
  induction N generalizing x with
  | zero => exact (hx hkill).elim
  | succ N ih =>
    by_cases hz : f x = z
    · exact ⟨0, by omega, hp, hx, hz⟩
    · have hkill' : iterate f N (f x) = z := hkill
      obtain ⟨k, hk, hP, hne, hzero⟩ := ih (f x) hz (stable x hp) hkill'
      exact ⟨k+1, by omega, hP, hne, hzero⟩

/-- On the non-erased coordinates, membership in the quotient subgroup is
    exactly the overlap obstruction; this elementary cancellation lemma
    is stated with the needed multiplication and inverse laws explicit. -/
theorem group_coset_overlap {A : Type} (mul : A → A → A) (inv : A → A)
    (one : A) (P : A → Prop)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (right_one : ∀ a, mul a one = a)
    (right_inv : ∀ a, mul a (inv a) = one)
    (one_mem : P one)
    (quot_mem : ∀ x y, P x → P y → P (mul x (inv y)))
    (d : A) : (∃ x y, P x ∧ P y ∧ x = mul d y) ↔ P d := by
  constructor
  · rintro ⟨x, y, hx, hy, hxy⟩
    have h := quot_mem x y hx hy
    rw [hxy, assoc, right_inv, right_one] at h
    exact h
  · intro h
    exact ⟨d, one, h, one_mem, (right_one d).symm⟩

/-- Multiplication by any unit is harmless on an erased coordinate.  If a
    subgroup relation is realized on the retained coordinates, independent
    zero extensions realize the full evaluation collision. -/
theorem zero_extension_collision {I A : Type} (mul : A → A → A)
    (zero : A) (mul_zero : ∀ a, mul a zero = zero)
    (retained : I → Prop) [DecidablePred retained]
    (d x y : I → A)
    (h : ∀ i, retained i → x i = mul (d i) (y i)) :
    (fun i => if retained i then x i else zero) =
      (fun i => mul (d i) (if retained i then y i else zero)) := by
  funext i
  by_cases hi : retained i
  · simpa [hi] using h i hi
  · simp [hi, mul_zero]

/-- A divisor of the global order carries its order-r socle precisely when
    the quotient of orders has not absorbed r.  This lemma does not even
    require r to be prime. -/
theorem carrier_divisibility (m ml r : Nat) (hml : 0 < ml) (hr : 0 < r)
    (hdiv : ml ∣ m) (hrdiv : r ∣ m) :
    ml ∣ m / r ↔ r ∣ m / ml := by
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    have h := Nat.div_mul_cancel hrdiv
    rw [hk] at h
    have hm : m = ml * (r*k) := by
      calc
        m = ml*k*r := h.symm
        _ = ml*(r*k) := by ac_rfl
    rw [hm, Nat.mul_div_cancel_left _ hml]
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    have h := Nat.div_mul_cancel hdiv
    rw [hk] at h
    have hm : m = r * (ml*k) := by
      calc
        m = r*k*ml := h.symm
        _ = r*(ml*k) := by ac_rfl
    rw [hm, Nat.mul_div_cancel_left _ hr]

/-- Once H top-degree feature rows are mandatory, the independent lower
    feature and vector deficits require the maximum of the two, not sum. -/
theorem mandatory_bound (k H D t r : Nat) (hH : H ≤ k)
    (hfree : D-H ≤ k-H) (hvec : t ≤ r+(k-H)) :
    H+max (D-H) (t-r) ≤ k := by
  have hv : t-r ≤ k-H := by omega
  have hh : max (D-H) (t-r) ≤ k-H := Nat.max_le.mpr ⟨hfree,hv⟩
  omega

end FixedHostComposite93
#print axioms FixedHostComposite93.first_torsion_witness
#print axioms FixedHostComposite93.group_coset_overlap
#print axioms FixedHostComposite93.zero_extension_collision
#print axioms FixedHostComposite93.carrier_divisibility
#print axioms FixedHostComposite93.mandatory_bound
