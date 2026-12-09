import Std
namespace CyclicMixed83

/-- The two top-fiber averages cannot have an interior quotient digit. -/
theorem paired_digit (p q H I I' N N' : Int)
    (_hp : 3 <= p) (hq : 0 < q) (hu : q < p-1)
    (hH : 0 < H) (hN : 0 <= N) (hN' : 0 <= N')
    (hi : I+I'=q)
    (ha : 2*(p-q-1)*N = H*(2*p*I-2*p*q+q*(q+1)))
    (hb : 2*(p-q-1)*N' = H*(2*p*I'-2*p*q+q*(q+1))) : False := by
  have hz : 0 < p-q-1 := by omega
  have hsum : 0 <= N+N' := by omega
  have hl : 0 <= 2*(p-q-1)*(N+N') :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.le_of_lt hz)) hsum
  have hr : 0 < 2*H*q*(p-q-1) :=
    Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) hH) hq) hz
  have he : 2*(p-q-1)*(N+N') = -(2*H*q*(p-q-1)) := by
    grind
  omega

/-- On the top digit q=p-1 the averaging condition fixes I=(p-1)/2. -/
theorem top_digit (p H I : Int) (hp : 0 < p) (hH : 0 < H)
    (h : 0 = H*(2*p*I-2*p*(p-1)+(p-1)*p)) : 2*I=p-1 := by
  have h1 : H*(p*(2*I-(p-1))) = 0 := by grind
  have h2 : p*(2*I-(p-1)) = 0 := by
    rcases Int.mul_eq_zero.mp h1 with hz | hz
    · omega
    · exact hz
  rcases Int.mul_eq_zero.mp h2 with hz | hz
  · omega
  · omega

/-- For q=0 the two residual lengths cannot both be <=1 when k>=4. -/
theorem zero_digit (k s s' : Nat) (hk : 4 <= k)
    (hs : s <= 1) (hs' : s' <= 1) (he : s+s'=k) : False := by omega

/-- A raw one-multiplier event in a modulus d<=k exists in every interval. -/
theorem small_interval (d k x : Nat) (hd : 0 < d) (hk : d <= k) :
    x % d < k ∧ (x-x%d)%d=0 := by
  have h := Nat.mod_lt x hd
  constructor
  · omega
  · have he : x-x%d = d*(x/d) := by
      have := Nat.mod_add_div x d
      omega
    rw [he]
    exact Nat.mul_mod_right d (x/d)

/-- For n>=192, the exponential lower bound used in both margins dominates n^7. -/
theorem exponential_u (u : Nat) (hu : 64 <= u) : (4*u)^7 < 2^u := by
  induction u with
  | zero => omega
  | succ u ih =>
    by_cases h : 64 <= u
    · have h1 : 64*(4*(u+1)) <= 65*(4*u) := by omega
      have h2 := Nat.pow_le_pow_left h1 7
      have h3 : 65^7 < 2*64^7 := by decide
      have hp : 0 < (4*u)^7 := Nat.pow_pos (by omega)
      have h4 : 65^7 * (4*u)^7 < (2*64^7)*(4*u)^7 :=
        Nat.mul_lt_mul_of_pos_right h3 hp
      rw [Nat.mul_pow, Nat.mul_pow] at h2
      have h5 : 64^7*(4*(u+1))^7 < 64^7*(2*(4*u)^7) := by
        grind
      have h6 : (4*(u+1))^7 < 2*(4*u)^7 := Nat.lt_of_mul_lt_mul_left h5
      have hi := ih h
      calc
        (4*(u+1))^7 < 2*(4*u)^7 := h6
        _ < 2*2^u := Nat.mul_lt_mul_of_pos_left hi (by decide)
        _ = 2^(u+1) := by rw [Nat.pow_succ, Nat.mul_comm]
    · have he : u=63 := by omega
      subst u
      decide

#print axioms paired_digit
#print axioms top_digit
#print axioms zero_digit
#print axioms small_interval
#print axioms exponential_u
end CyclicMixed83
