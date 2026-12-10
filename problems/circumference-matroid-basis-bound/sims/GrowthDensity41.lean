import Std

namespace GrowthDensity41

-- The integer-scaled objective for a rank partition: each rank k block
-- contributes 48^k times its normalized Lagrangian coefficient.
def score (a b c : Nat) : Nat := 48^a * 3072^b * 186624^c
def rank (a b c : Nat) : Nat := a+2*b+3*c

theorem pair11 : 48^2 < 3072 := by decide
theorem pair12 : 48*3072 < 186624 := by decide
theorem pair13 : 48*186624 < 3072^2 := by decide
theorem triple22 : 3072^3 < 186624^2 := by decide

theorem replace11 (a b c : Nat) : score (a+2) b c ≤ score a (b+1) c := by
  unfold score
  rw [Nat.pow_add, Nat.pow_succ]
  calc
    48^a * 48^2 * 3072^b * 186624^c = (48^a * 3072^b * 186624^c) * 48^2 := by ac_rfl
    _ ≤ (48^a * 3072^b * 186624^c) * 3072 := Nat.mul_le_mul_left _ (Nat.le_of_lt pair11)
    _ = 48^a * (3072^b * 3072) * 186624^c := by ac_rfl

theorem replace12 (a b c : Nat) : score (a+1) (b+1) c ≤ score a b (c+1) := by
  unfold score
  simp only [Nat.pow_succ]
  calc
    48^a * 48 * (3072^b * 3072) * 186624^c = (48^a * 3072^b * 186624^c) * (48*3072) := by ac_rfl
    _ ≤ (48^a * 3072^b * 186624^c) * 186624 := Nat.mul_le_mul_left _ (Nat.le_of_lt pair12)
    _ = 48^a * 3072^b * (186624^c * 186624) := by ac_rfl

theorem replace13 (a b c : Nat) : score (a+1) b (c+1) ≤ score a (b+2) c := by
  unfold score
  rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_add]
  calc
    48^a * 48 * 3072^b * (186624^c * 186624) = (48^a * 3072^b * 186624^c) * (48*186624) := by ac_rfl
    _ ≤ (48^a * 3072^b * 186624^c) * 3072^2 := Nat.mul_le_mul_left _ (Nat.le_of_lt pair13)
    _ = 48^a * (3072^b * 3072^2) * 186624^c := by ac_rfl

theorem replace222 (a b c : Nat) : score a (b+3) c ≤ score a b (c+2) := by
  unfold score
  rw [Nat.pow_add, Nat.pow_add]
  calc
    48^a * (3072^b * 3072^3) * 186624^c = (48^a * 3072^b * 186624^c) * 3072^3 := by ac_rfl
    _ ≤ (48^a * 3072^b * 186624^c) * 186624^2 := Nat.mul_le_mul_left _ (Nat.le_of_lt triple22)
    _ = 48^a * 3072^b * (186624^c * 186624^2) := by ac_rfl

-- For the class allowing blocks of ranks 1 and 2, all rank partitions
-- normalize to at most one singleton. The equal-rank witness is explicit.
theorem normalA (a b : Nat) :
    ∃ a' b', a'+2*b'=a+2*b ∧ a'≤1 ∧ score a b 0 ≤ score a' b' 0 := by
  by_cases h : 2≤a
  · obtain ⟨x,y,hr,hx,hs⟩ := normalA (a-2) (b+1)
    have he : a-2+2=a := by omega
    have hl := replace11 (a-2) b 0
    rw [he] at hl
    exact ⟨x,y,by omega,hx,Nat.le_trans hl hs⟩
  · exact ⟨a,b,rfl,by omega,Nat.le_refl _⟩
termination_by a

-- For the class allowing ranks 1,2,3, every rank partition normalizes
-- either to the rank-one exception, or to no singletons and <3 rank-2 blocks.
-- The measure 3*a+b strictly decreases under every exchange.
theorem normalB (a b c : Nat) :
    ∃ a' b' c', rank a' b' c' = rank a b c ∧
      ((a'=0 ∧ b'≤2) ∨ (a'=1 ∧ b'=0 ∧ c'=0)) ∧
      score a b c ≤ score a' b' c' := by
  by_cases ha : 2≤a
  · obtain ⟨x,y,z,hr,hn,hs⟩ := normalB (a-2) (b+1) c
    have he : a-2+2=a := by omega
    have hl := replace11 (a-2) b c
    rw [he] at hl
    refine ⟨x,y,z,?_,hn,Nat.le_trans hl hs⟩
    unfold rank at *; omega
  · by_cases hab : a=1 ∧ 0<b
    · obtain ⟨x,y,z,hr,hn,hs⟩ := normalB 0 (b-1) (c+1)
      have hl := replace12 0 (b-1) c
      have he : b-1+1=b := by omega
      rw [he] at hl
      refine ⟨x,y,z,?_,hn,Nat.le_trans (by simpa [hab.1] using hl) hs⟩
      unfold rank at *; omega
    · by_cases hac : a=1 ∧ 0<c
      · obtain ⟨x,y,z,hr,hn,hs⟩ := normalB 0 (b+2) (c-1)
        have hl := replace13 0 b (c-1)
        have he : c-1+1=c := by omega
        rw [he] at hl
        refine ⟨x,y,z,?_,hn,Nat.le_trans (by simpa [hac.1] using hl) hs⟩
        unfold rank at *; omega
      · by_cases hb : 3≤b
        · obtain ⟨x,y,z,hr,hn,hs⟩ := normalB a (b-3) (c+2)
          have hl := replace222 a (b-3) c
          have he : b-3+3=b := by omega
          rw [he] at hl
          refine ⟨x,y,z,?_,hn,Nat.le_trans hl hs⟩
          unfold rank at *; omega
        · refine ⟨a,b,c,rfl,?_,Nat.le_refl _⟩
          omega
termination_by 3*a+b

-- Rank and objective normal forms determine the exact maximum (the normal
-- form for B is unique once rank is fixed).
theorem normal_unique (a b c x y z : Nat)
    (h1 : (a=0 ∧ b≤2) ∨ (a=1 ∧ b=0 ∧ c=0))
    (h2 : (x=0 ∧ y≤2) ∨ (x=1 ∧ y=0 ∧ z=0))
    (hr : rank a b c = rank x y z) : a=x ∧ b=y ∧ c=z := by
  unfold rank at hr; omega

-- Simple-size growth function for both block classes: a singleton has
-- one point, a triangle three, and rank-3 circuit four.
theorem growth_upper (a b c : Nat) : 2*(a+3*b+4*c) ≤ 3*rank a b c := by
  unfold rank; omega

theorem growth_attain (r : Nat) : rank (r%2) (r/2) 0=r ∧
    r%2+3*(r/2) = (3*r)/2 := by
  unfold rank; omega

-- Exact projective point count, without division or finite-field axioms.
def geom (q : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 1+q*geom q n

theorem geom_step (q n : Nat) : geom q (n+1)-1=q*geom q n := by simp [geom]

theorem geom_closed (q n : Nat) (hq : 1≤q) : (q-1)*geom q n+1=q^n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    simp only [geom, Nat.pow_succ, Nat.mul_add, Nat.mul_one]
    have he : q-1+1=q := by omega
    calc
      (q-1)+(q-1)*(q*geom q n)+1 = (q-1+1)+q*((q-1)*geom q n) := by grind
      _ = q+q*((q-1)*geom q n) := by rw [he]
      _ = q*((q-1)*geom q n+1) := by rw [Nat.mul_add]; omega
      _ = q*q^n := by rw [ih]
      _ = q^n*q := Nat.mul_comm _ _

-- Ordered independent point choices in an (r+m)-dimensional projective
-- geometry: each step contributes q^i geom(q,r+m-i). Recursing on rank
-- factors out q^(r-1) and the first-step point count.
def ordered (q m : Nat) : Nat → Nat
  | 0 => 1
  | r+1 => geom q (r+m+1) * q^r * ordered q m r

-- Cross-multiplied probability recurrence, exact for every integer rank
-- and truncation depth, no approximate arithmetic or division by zero.
theorem pg_probability_step (q m r : Nat) :
    ordered q m (r+1) * geom q (r+m)^r =
      ordered q m r * (geom q (r+m+1)-1)^r * geom q (r+m+1) := by
  rw [ordered, geom_step, Nat.mul_pow]
  ac_rfl

#print axioms normalA
#print axioms normalB
#print axioms normal_unique
#print axioms growth_upper
#print axioms growth_attain
#print axioms geom_step
#print axioms geom_closed
#print axioms pg_probability_step
end GrowthDensity41
