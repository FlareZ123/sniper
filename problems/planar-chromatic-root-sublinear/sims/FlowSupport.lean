import Std

namespace FlowSupport

/-- Bit masks with fixed edge count. Head bit selects membership of first edge. -/
inductive Mask : Nat → Type where
  | nil : Mask 0
  | off : Mask n → Mask (n+1)
  | on : Mask n → Mask (n+1)

/-- Sum over all masks, giving present and absent bits weights a and b. -/
def wsum : (n : Nat) → Int → Int → (Mask n → Int) → Int
  | 0, _, _, f => f .nil
  | n+1, a, b, f => b * wsum n a b (fun s => f (.off s)) + a * wsum n a b (fun s => f (.on s))

/-- Subset zeta transform: sum of f over submasks of s. -/
def zeta : (n : Nat) → (Mask n → Int) → Mask n → Int
  | 0, f, .nil => f .nil
  | n+1, f, .off s => zeta n (fun u => f (.off u)) s
  | n+1, f, .on s => zeta n (fun u => f (.off u)) s + zeta n (fun u => f (.on u)) s

/-- Subset Mobius transform: signed submask sum. -/
def mobius : (n : Nat) → (Mask n → Int) → Mask n → Int
  | 0, f, .nil => f .nil
  | n+1, f, .off s => mobius n (fun u => f (.off u)) s
  | n+1, f, .on s => mobius n (fun u => f (.on u)) s - mobius n (fun u => f (.off u)) s

theorem zeta_add (n : Nat) (f g : Mask n → Int) (s : Mask n) :
    zeta n (fun u => f u + g u) s = zeta n f s + zeta n g s := by
  induction n with
  | zero => cases s; rfl
  | succ n ih =>
    cases s with
    | off s => simp only [zeta]; exact ih _ _ _
    | on s => simp only [zeta]; rw [ih,ih]; omega

theorem zeta_sub (n : Nat) (f g : Mask n → Int) (s : Mask n) :
    zeta n (fun u => f u - g u) s = zeta n f s - zeta n g s := by
  induction n with
  | zero => cases s; rfl
  | succ n ih =>
    cases s with
    | off s => simp only [zeta]; exact ih _ _ _
    | on s => simp only [zeta]; rw [ih,ih]; omega

theorem zeta_mobius (n : Nat) (f : Mask n → Int) (s : Mask n) :
    zeta n (mobius n f) s = f s := by
  induction n with
  | zero => cases s; rfl
  | succ n ih =>
    cases s with
    | off s => simp only [zeta, mobius]; exact ih _ _
    | on s =>
      simp only [zeta, mobius]
      simp only [zeta_sub, ih]
      omega

theorem wsum_add (n : Nat) (a b : Int) (f g : Mask n → Int) :
    wsum n a b (fun u => f u + g u) = wsum n a b f + wsum n a b g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [wsum]; rw [ih, ih, Int.mul_add, Int.mul_add]; omega

theorem wsum_zeta (n : Nat) (a b : Int) (f : Mask n → Int) :
    wsum n a b (zeta n f) = wsum n a (a+b) f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [wsum,zeta]
    simp only [wsum_add, ih, Int.mul_add, Int.add_mul]
    omega

/-- Exact support-normalization identity, valid for arbitrary nullity data.
    Instantiate g(s)=q^nullity(s), a=-1 and b=q. -/
theorem flow_support_identity (n : Nat) (q : Int) (g : Mask n → Int) :
    wsum n (-1) q g = wsum n (-1) (q-1) (mobius n g) := by
  have h := wsum_zeta n (-1) q (mobius n g)
  have he : zeta n (mobius n g) = g := funext (zeta_mobius n g)
  rw [he] at h
  have hq : -1 + q = q-1 := by omega
  rw [hq] at h
  exact h

/-- Edge-count exponent of selected bits. -/
def card : (n : Nat) → Mask n → Nat
  | 0, .nil => 0
  | n+1, .off s => card n s
  | n+1, .on s => card n s + 1

theorem card_le (n : Nat) (s : Mask n) : card n s ≤ n := by
  induction n with
  | zero => cases s; decide
  | succ n ih =>
    cases s with
    | off s => simp only [card]; have h := ih s; omega
    | on s => simp only [card]; have h := ih s; omega

/-- Unweighted sum over all masks. -/
def sumMask : (n : Nat) → (Mask n → Int) → Int
  | 0, f => f .nil
  | n+1, f => sumMask n (fun s => f (.off s)) + sumMask n (fun s => f (.on s))

theorem sumMask_mul (n : Nat) (c : Int) (f : Mask n → Int) :
    sumMask n (fun s => c * f s) = c * sumMask n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumMask]; rw [ih,ih,Int.mul_add]

theorem wsum_eq_sum (n : Nat) (a b : Int) (f : Mask n → Int) :
    wsum n a b f = sumMask n (fun s => a ^ card n s * b ^ (n-card n s) * f s) := by
  induction n with
  | zero => simp [wsum, sumMask, card]
  | succ n ih =>
    simp only [wsum,sumMask,card]
    rw [ih,ih]
    congr 1
    · rw [← sumMask_mul]
      congr 1
      funext s
      have hc := card_le n s
      have he : n+1-card n s = (n-card n s)+1 := by omega
      rw [he, Int.pow_succ]
      ac_rfl
    · rw [← sumMask_mul]
      congr 1
      funext s
      have he : n+1-(card n s+1) = n-card n s := by omega
      rw [he, Int.pow_succ]
      ac_rfl

/-- For graph rank r(A), the chromatic FK exponent is N-r(A) and the
    flow-nullity exponent is |A|-r(A). The identity is polynomial after
    clearing q denominators, and hence is the exact algebraic bridge. -/
theorem chromatic_flow_cleared (m N : Nat) (q : Int) (r : Mask m → Nat)
    (hr : ∀ s, r s ≤ card m s) (hN : ∀ s, r s ≤ N) :
    q^m * wsum m (-1) 1 (fun s => q^(N-r s)) =
    q^N * wsum m (-1) (q-1) (mobius m (fun s => q^(card m s-r s))) := by
  rw [← flow_support_identity]
  rw [wsum_eq_sum, wsum_eq_sum, ← sumMask_mul, ← sumMask_mul]
  congr 1
  funext s
  simp only [Int.one_pow, Int.mul_one]
  have hc := card_le m s
  have h := hr s
  have h' := hN s
  have he : m + (N-r s) = N + ((m-card m s)+(card m s-r s)) := by omega
  calc
    q^m * ((-1)^card m s * q^(N-r s))
        = (-1)^card m s * q^(m+(N-r s)) := by rw [Int.pow_add]; ac_rfl
    _ = (-1)^card m s * q^(N+((m-card m s)+(card m s-r s))) := by rw [he]
    _ = q^N * ((-1)^card m s * q^(m-card m s) * q^(card m s-r s)) := by
      rw [Int.pow_add, Int.pow_add]; ac_rfl

/-- A bridge has paired subset ranks that increase by one on inclusion,
    so nullity is unchanged; the support term vanishes. -/
theorem bridge_support_zero (n : Nat) (g : Mask (n+1) → Int)
    (h : ∀ s, g (.on s) = g (.off s)) (s : Mask n) :
    mobius (n+1) g (.on s) = 0 := by
  simp only [mobius]
  have he : (fun u => g (Mask.on u)) = (fun u => g (Mask.off u)) := funext h
  rw [he,Int.sub_self]

#print axioms zeta_mobius
#print axioms wsum_zeta
#print axioms flow_support_identity
#print axioms chromatic_flow_cleared
#print axioms bridge_support_zero

end FlowSupport
