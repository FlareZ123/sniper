import Lean

/-! Discrete arithmetic for the second-order extremal pendant-site theorem.
The manuscript supplies the Sperner, tree group, and asymptotic bridges. -/
namespace PendantSecondOrder13

-- Consecutive central binomial ratio at an even index 2k, k>=1.
theorem centralRatioEven (k c d : Nat) (hk : 1 ≤ k)
    (hr : (k+1)*d = (2*k+1)*c) : 3*c ≤ 2*d := by
  have h : 3*(k+1) ≤ 2*(2*k+1) := by omega
  have h1 := Nat.mul_le_mul_right c h
  have h2 : (k+1)*(3*c) ≤ (k+1)*(2*d) := by
    calc
      _ = (3*(k+1))*c := by ac_rfl
      _ ≤ (2*(2*k+1))*c := h1
      _ = 2*((2*k+1)*c) := by ac_rfl
      _ = 2*((k+1)*d) := by rw [← hr]
      _ = (k+1)*(2*d) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left h2 (by omega)

-- Odd index: B(n+1)=2B(n).
theorem centralRatioOdd (c d : Nat) (hr : d=2*c) : 3*c ≤ 2*d := by omega

-- A cycle merger reduces the maximum fixed-histogram count by at least 2/3.
theorem centralRatioChain (B : Nat → Nat)
    (hB : ∀ i, 1 ≤ i → 3*B i ≤ 2*B (i+1)) (c d : Nat) (hc : 1 ≤ c) :
    3^d*B c ≤ 2^d*B (c+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := hB (c+d) (by omega)
    calc
      _ = 3*(3^d*B c) := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ 3*(2^d*B (c+d)) := Nat.mul_le_mul_left _ ih
      _ = 2^d*(3*B (c+d)) := by ac_rfl
      _ ≤ 2^d*(2*B (c+d+1)) := Nat.mul_le_mul_left _ h
      _ = 2^(d+1)*B (c+(d+1)) := by rw [Nat.pow_succ]; ac_rfl

-- Combine exact integer ratio estimates over all site orbits.
theorem ratioProduct (bs : List (Nat × Nat × Nat))
    (hb : ∀ b ∈ bs, 3^b.1 * b.2.1 ≤ 2^b.1 * b.2.2) :
    3^(bs.map Prod.fst).sum * (bs.map (fun b => b.2.1)).prod ≤
      2^(bs.map Prod.fst).sum * (bs.map (fun b => b.2.2)).prod := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have h0 := hb b (by simp)
    have htail : ∀ c ∈ bs, 3^c.1*c.2.1 ≤ 2^c.1*c.2.2 := by
      intro c hc
      exact hb c (by simp [hc])
    have hm := Nat.mul_le_mul h0 (ih htail)
    simp only [List.map_cons, List.prod_cons, List.sum_cons, Nat.pow_add]
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hm

-- For z=3/2 the smallest nontrivial binary cycle-index penalty exceeds 1/4 bit.
theorem smallPenalty : (6:Nat)^4 > 2*5^4 := by decide

-- Cycle-index product: numerator minus denominator for (1+p/y)(1+q/v).
-- The squared growth bound 4(Z-1)^2>=number of sites is multiplicative.
theorem productGrowth (p q y v s t : Nat)
    (hp : s*y*y ≤ 4*p*p) (hq : t*v*v ≤ 4*q*q) :
    (s+t)*(y*v)*(y*v) ≤ 4*(p*v+q*y+p*q)*(p*v+q*y+p*q) := by
  have h1 := Nat.mul_le_mul_right (v*v) hp
  have h2 := Nat.mul_le_mul_right (y*y) hq
  have h3 : s*(y*v)*(y*v) ≤ 4*(p*v)*(p*v) := by
    simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h1
  have h4 : t*(y*v)*(y*v) ≤ 4*(q*y)*(q*y) := by
    simpa only [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h2
  calc
    _ = s*(y*v)*(y*v)+t*(y*v)*(y*v) := by simp [Nat.add_mul]
    _ ≤ 4*(p*v)*(p*v)+4*(q*y)*(q*y) := Nat.add_le_add h3 h4
    _ ≤ 4*(p*v+q*y+p*q)*(p*v+q*y+p*q) := by
      simp only [Nat.add_mul,Nat.mul_add]
      omega

-- Two identical rooted child subtrees: (Z^2+Z)/2.
-- If Z=(y+p)/y, the excess numerator is 3yp+p^2, denominator 2y^2.
theorem wreathGrowth (p y s : Nat) (hp : s*y*y ≤ 4*p*p) :
    (2*s)*(2*y*y)*(2*y*y) ≤ 4*(3*y*p+p*p)*(3*y*p+p*p) := by
  have h1 := Nat.mul_le_mul_right (8*y*y) hp
  have h2 : (2*s)*(2*y*y)*(2*y*y) ≤ 32*(y*p)*(y*p) := by
    rw [show (32:Nat)=4*8 by decide]
    -- Normalize the two products before using the known inequality.
    have e1 : (2*s)*(2*y*y)*(2*y*y) = (s*y*y)*(8*y*y) := by
      rw [show (8:Nat)=2*2*2 by decide]
      ac_rfl
    have e2 : (4*8)*(y*p)*(y*p) = (4*p*p)*(8*y*y) := by ac_rfl
    rw [e1,e2]
    exact h1
  have h3 : 32*(y*p)*(y*p) ≤ 4*(3*y*p+p*p)*(3*y*p+p*p) := by
    have hh := Nat.mul_le_mul_right ((y*p)*(y*p)) (show (32:Nat) ≤ 4*(3*3) by decide)
    have h : 3*(y*p) ≤ 3*y*p+p*p := by
      rw [← Nat.mul_assoc]
      omega
    have hm := Nat.mul_le_mul_left 4 (Nat.mul_le_mul h h)
    calc
      _ ≤ (4*(3*3))*(y*p)*(y*p) := by simpa only [Nat.mul_assoc] using hh
      _ = 4*(3*(y*p))*(3*(y*p)) := by ac_rfl
      _ ≤ 4*(3*y*p+p*p)*(3*y*p+p*p) := by simpa only [Nat.mul_assoc] using hm
  exact Nat.le_trans h2 h3

-- Exact local cycle-index excess numerator (checked separately from growth).
theorem wreathNumerator (p y : Nat) :
    (y+p)*((y+p)+y) = 2*y*y+(3*y*p+p*p) := by
  simp only [Nat.add_mul,Nat.mul_add,Nat.mul_assoc]
  rw [Nat.mul_comm p y]
  omega

-- Terminal child slots of marked binary splits.
theorem terminalSlots (b occupied terminals : Nat)
    (hb : occupied+1 ≤ b) (ht : terminals+occupied=2*b) : b+1 ≤ terminals := by omega

-- Site budget with excess vertices and small local symmetries pays for all terminal modules.
theorem overheadBudget (a w small big : Nat) (ha : 1 ≤ a)
    (hcover : big+1 ≤ w+small) :
    big+1 ≤ a*(w/a)+small+(a-1) := by
  have hm := Nat.mod_lt w (by omega : 0 < a)
  have he := Nat.mod_add_div w a
  omega

-- The ternary-core construction has m-2 internal core vertices.
theorem ternaryCombOrder (h m t : Nat) :
    (m-2)+m*t+m*t*(2*h+1) = (2*h+2)*(m*t)+(m-2) := by
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one]
  rw [Nat.mul_comm (m*t) (2*h)]
  omega

#print axioms centralRatioEven
#print axioms centralRatioOdd
#print axioms centralRatioChain
#print axioms ratioProduct
#print axioms smallPenalty
#print axioms productGrowth
#print axioms wreathGrowth
#print axioms wreathNumerator
#print axioms terminalSlots
#print axioms overheadBudget
#print axioms ternaryCombOrder
end PendantSecondOrder13
