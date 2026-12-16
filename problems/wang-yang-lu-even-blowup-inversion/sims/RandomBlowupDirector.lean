import Std

namespace RandomBlowupDirector

/-- Backward bit: original direction differs from the chosen total order. -/
def backward (originalForward : Bool) (x y : Nat) : Bool :=
  originalForward != decide (x < y)

/-- Two arcs out of the first cycle vertex, one outgoing and one incoming,
    have opposite backward bits. This is a literal directed-cycle witness. -/
theorem cycle_difference (u v w : Nat) (hv : u < v) (hw : u < w) :
    backward true u v != backward false u w := by
  simp [backward, hv, hw]

/-- Between distinct blow-up blocks both original arcs have the same direction.
    If x is before the first vertex of the other cycle, it is before both
    neighbors, so their two backward bits cancel. -/
theorem cross_difference (b : Bool) (x u v w : Nat)
    (hx : x < u) (hv : u < v) (hw : u < w) :
    backward b x v = backward b x w := by
  have h1 : x < v := Nat.lt_trans hx hv
  have h2 : x < w := Nat.lt_trans hx hw
  simp [backward, h1, h2]

/-- A column of the representative-versus-cycle-difference pairing, with
    cyclic witness positions u,v,w and inter-block orientations B. -/
def pairing {n : Nat} (u v w : Fin n → Nat) (B : Fin n → Fin n → Bool)
    (i j : Fin n) : Bool :=
  if i = j then backward true (u i) (v j) != backward false (u i) (w j)
  else backward (B i j) (u i) (v j) != backward (B i j) (u i) (w j)

theorem pairing_diagonal {n : Nat} (u v w : Fin n → Nat)
    (B : Fin n → Fin n → Bool) (hv : ∀ i, u i < v i)
    (hw : ∀ i, u i < w i) (i : Fin n) : pairing u v w B i i = true := by
  simp [pairing, backward, hv i, hw i]

theorem pairing_above_diagonal {n : Nat} (u v w : Fin n → Nat)
    (B : Fin n → Fin n → Bool) (hu : ∀ i j, i < j → u i < u j)
    (hv : ∀ i, u i < v i) (hw : ∀ i, u i < w i)
    (i j : Fin n) (hij : i < j) : pairing u v w B i j = false := by
  have hne : i ≠ j := by
    intro h
    subst j
    exact (Nat.lt_irrefl _) hij
  simp [pairing, hne, cross_difference (B i j) (u i) (u j) (v j) (w j)
    (hu i j hij) (hv j) (hw j)]

/-- Finite XOR sum, recursively peeling the last coordinate. -/
def xsum : (n : Nat) → (Fin n → Bool) → Bool
  | 0, _ => false
  | n+1, f => xsum n (fun i => f i.castSucc) != f (Fin.last n)

theorem xsum_false (n : Nat) (f : Fin n → Bool) (h : ∀ i, f i = false) :
    xsum n f = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [xsum, ih (fun i => f i.castSucc) (fun i => h i.castSucc), h (Fin.last n)]

/-- Full triangular independence: the map from row coefficients to all
    pairings is injective, for every n and every unit lower triangular matrix.
    No matrix-rank library or assumed rank fact is needed. -/
theorem triangular_injective (n : Nat) (M : Fin n → Fin n → Bool)
    (hd : ∀ i, M i i = true)
    (hz : ∀ i j, i < j → M i j = false) :
    Function.Injective (fun c : Fin n → Bool => fun j =>
      xsum n (fun i => c i && M i j)) := by
  induction n with
  | zero =>
    intro a b _
    funext i
    exact Fin.elim0 i
  | succ n ih =>
    intro a b hab
    have hlast (c : Fin (n+1) → Bool) :
        xsum (n+1) (fun i => c i && M i (Fin.last n)) = c (Fin.last n) := by
      have hall : ∀ i : Fin n, (c i.castSucc && M i.castSucc (Fin.last n)) = false := by
        intro i
        have hi : i.castSucc < Fin.last n := by
          exact Fin.castSucc_lt_last i
        simp [hz _ _ hi]
      simp [xsum, xsum_false n _ hall, hd (Fin.last n)]
    have heq : a (Fin.last n) = b (Fin.last n) := by
      have h := congrFun hab (Fin.last n)
      change xsum (n+1) (fun i => a i && M i (Fin.last n)) = xsum (n+1) (fun i => b i && M i (Fin.last n)) at h
      rw [hlast a, hlast b] at h
      exact h
    have hs : (fun i : Fin n => a i.castSucc) = (fun i : Fin n => b i.castSucc) := by
      apply ih (fun i j => M i.castSucc j.castSucc)
      · intro i; exact hd _
      · intro i j hij; exact hz _ _ hij
      · funext j
        have h := congrFun hab j.castSucc
        change xsum (n+1) (fun i => a i && M i j.castSucc) = xsum (n+1) (fun i => b i && M i j.castSucc) at h
        change xsum n (fun i => a i.castSucc && M i.castSucc j.castSucc) = xsum n (fun i => b i.castSucc && M i.castSucc j.castSucc)
        simp only [xsum] at h
        rw [heq] at h
        generalize xsum n (fun i => a i.castSucc && M i.castSucc j.castSucc) = x at h ⊢
        generalize xsum n (fun i => b i.castSucc && M i.castSucc j.castSucc) = y at h ⊢
        generalize (b (Fin.last n) && M (Fin.last n) j.castSucc) = z at h
        cases x <;> cases y <;> cases z <;> simp_all
    funext i
    exact Fin.lastCases heq (fun j => congrFun hs j) i

/-- The selected cycle differences give n independent pairings against
    first vertices, uniformly over arbitrary interleavings. -/
theorem cycle_pairing_injective {n : Nat} (u v w : Fin n → Nat)
    (B : Fin n → Fin n → Bool) (hu : ∀ i j, i < j → u i < u j)
    (hv : ∀ i, u i < v i) (hw : ∀ i, u i < w i) :
    Function.Injective (fun c : Fin n → Bool => fun j =>
      xsum n (fun i => c i && pairing u v w B i j)) := by
  exact triangular_injective n _ (pairing_diagonal u v w B hv hw)
    (pairing_above_diagonal u v w B hu hv hw)

/-- Integer bookkeeping for the Schur-complement rank budget:
    rank = r + 2s + (n-s-nullity), and r+s >= n. -/
theorem residual_nullity_ge (n r s nu h : Nat)
    (_hs : s ≤ n) (_hnu : nu ≤ n-s) (hpair : n ≤ r+s)
    (hrank : r+2*s+(n-s-nu)+h ≤ 2*n) : h ≤ nu := by
  omega

/-- A sharper useful necessary condition for a low-excess blow-up. -/
theorem low_excess_constraints (n r s q k : Nat)
    (hpair : n ≤ r+s) (hrank : r+2*s+q ≤ n+k) :
    s+q ≤ k ∧ r+s ≤ n+k := by omega

/-- Number of independent off-diagonal constraints imposed by a prescribed
    t-dimensional kernel of an alternating m-by-m variable matrix.
    Multiplying exponents by 2 avoids all division-rounding issues. -/
theorem exponent_identity (m t : Int) :
    2*t*(m-t) - (2*t*(m-t)+t*(t-1)) = -(t*(t-1)) := by
  omega

#print axioms cycle_difference
#print axioms cross_difference
#print axioms pairing_diagonal
#print axioms pairing_above_diagonal
#print axioms triangular_injective
#print axioms cycle_pairing_injective
#print axioms residual_nullity_ge
#print axioms low_excess_constraints
#print axioms exponent_identity

end RandomBlowupDirector
