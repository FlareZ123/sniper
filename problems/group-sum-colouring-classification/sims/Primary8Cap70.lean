import Std

namespace Primary8Cap70

/-- Exact polynomial evaluation in increasing coefficient order. -/
def packed (b : Int) : List Int → Int
  | [] => 0
  | x :: xs => x + b * packed b xs

/-- A single evaluation at a base larger than every coefficient magnitude
    is injective against zero. No floating point or reduction axiom. -/
theorem packed_zero (b : Int) (hb : b ≠ 0) (xs : List Int)
    (hbound : ∀ x ∈ xs, x.natAbs < b.natAbs)
    (hz : packed b xs = 0) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons c cs ih =>
    have heq : c + b * packed b cs = 0 := hz
    have hdvd : b ∣ c := by
      refine ⟨-packed b cs, ?_⟩
      rw [Int.mul_neg]
      omega
    have hc : c = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdvd (hbound c (by simp))
    have ht : packed b cs = 0 := by
      rw [hc, Int.zero_add] at heq
      exact (Int.mul_eq_zero.mp heq).resolve_left hb
    have hall := ih (fun x hx => hbound x (by simp [hx])) ht
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hc
    · exact hall x hx

/-- Literal number of solutions of a one-coordinate congruence. -/
def pivotCount (m d r : Nat) : Nat :=
  (List.range m).countP (fun x => (d*x)%m == r)

/-- The nonunit pivot law used by the order-eight row-module enumerator. -/
theorem pivot8 : ∀ r : Fin 8, ∀ d : Fin 5,
    d.val = 1 ∨ d.val = 2 ∨ d.val = 4 →
    pivotCount 8 d.val r.val = (if r.val % d.val = 0 then d.val else 0) := by decide

theorem pivot4 : ∀ r : Fin 4, ∀ d : Fin 3,
    d.val = 1 ∨ d.val = 2 →
    pivotCount 4 d.val r.val = (if r.val % d.val = 0 then d.val else 0) := by decide

theorem pivot2 : ∀ r : Fin 2, pivotCount 2 1 r.val = 1 := by decide

theorem annihilator8 : ∀ r : Fin 8, ∀ d : Fin 5,
    d.val = 1 ∨ d.val = 2 ∨ d.val = 4 →
    (((8 / d.val) * r.val) % 8 = 0 ↔ r.val % d.val = 0) := by decide

theorem annihilator4 : ∀ r : Fin 4, ∀ d : Fin 3,
    d.val = 1 ∨ d.val = 2 →
    (((4 / d.val) * r.val) % 4 = 0 ↔ r.val % d.val = 0) := by decide

/-- Matrix polynomial for a relay sector, with epsilon equal to plus or minus one
    and b0 chosen according to its label-space eigenspace. -/
structure M2 where
  x00 : Int
  x01 : Int
  x10 : Int
  x11 : Int
  deriving DecidableEq

def mul (A B : M2) : M2 :=
  ⟨A.x00*B.x00+A.x01*B.x10, A.x00*B.x01+A.x01*B.x11,
   A.x10*B.x00+A.x11*B.x10, A.x10*B.x01+A.x11*B.x11⟩

def relay (q e b : Int) : M2 := ⟨0,b*q,e,e*(q-1)⟩

theorem relay_quadratic (q e b : Int) :
    mul (relay q e b) (relay q e b) =
    ⟨e*b*q, (e*(q-1))*(b*q), (e*(q-1))*e,
      (e*(q-1))*(e*(q-1))+e*b*q⟩ := by
  simp [mul, relay]
  grind

/-- Product of the constant terms of the four factors of the universal
    relay annihilator is nonzero for h=q+1>=4. -/
theorem relay_constant (q : Int) (hq : 3 ≤ q) :
    (-1 : Int) * (-q*(q-1)) * q * q ≠ 0 := by
  have hq0 : q ≠ 0 := by omega
  have hq1 : q-1 ≠ 0 := by omega
  simp [Int.mul_eq_zero, hq0, hq1]

/-- The order bound N+(3N/2)*8*40 is 481N when N is even.
    A cubic multigraph has 2m=3N. -/
theorem relay_order (N m : Nat) (h : 2*m = 3*N) :
    N + m*8*40 = 481*N := by omega

#print axioms packed_zero
#print axioms pivot8
#print axioms pivot4
#print axioms pivot2
#print axioms annihilator8
#print axioms annihilator4
#print axioms relay_quadratic
#print axioms relay_constant
#print axioms relay_order

end Primary8Cap70
