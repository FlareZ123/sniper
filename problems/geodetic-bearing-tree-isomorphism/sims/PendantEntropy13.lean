import Lean

/-! Arithmetic kernels for the pendant-site extremal deck bound.
The graph erasure, rooted automorphism and Burnside arguments are in the manuscript. -/
namespace PendantEntropy13

-- A tree with l leaves, b trivalent vertices and d bivalent vertices has l=b+2.
-- Erased pendant sites are among its leaves; each consumes at least 2h further vertices.
theorem siteBudget (h s r n l b d : Nat)
    (hr : r = l + b + d) (hl : l = b + 2) (hs : s ≤ l)
    (hn : r + 2*h*s ≤ n) : (2*h+2)*s ≤ n+2 := by
  rw [Nat.add_mul]
  omega

-- Burnside on q disjoint transposed pairs of binary sites.
theorem swapBound (q o : Nat) (hq : 1 ≤ q)
    (ho : 2*o = 2^(2*q) + 2^q) : 4*o ≤ 3*2^(2*q) := by
  have hidx : q+1 ≤ 2*q := by omega
  have hpow : 2^(q+1) ≤ 2^(2*q) := Nat.pow_le_pow_right (by decide) hidx
  rw [Nat.pow_succ] at hpow
  omega

-- One independent transposition costs a factor at least 4/3 in the unconstrained count.
theorem swapProduct (bs : List (Nat × Nat))
    (hb : ∀ b ∈ bs, 1 ≤ b.1 ∧ 2*b.2 = 2^(2*b.1) + 2^b.1) :
    4^bs.length * (bs.map Prod.snd).prod ≤
      3^bs.length * 2^(2*(bs.map Prod.fst).sum) := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hb0 := hb b (by simp)
    have htail : ∀ c ∈ bs, 1 ≤ c.1 ∧ 2*c.2 = 2^(2*c.1) + 2^c.1 := by
      intro c hc
      exact hb c (by simp [hc])
    have h0 := swapBound b.1 b.2 hb0.1 hb0.2
    have h1 := ih htail
    have hm := Nat.mul_le_mul h0 h1
    simp only [List.length_cons, List.map_cons, List.prod_cons, List.sum_cons,
      Nat.pow_succ, Nat.mul_add, Nat.pow_add] at *
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hm

-- The central-binomial square estimate is propagated by the adjacent ratio.
-- c and d denote the two adjacent even central coefficients, with p=2^n.
theorem adjacentProduct (n : Nat) : (n+1)*(n+3) ≤ (n+2)*(n+2) := by
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem centralStep (n c d p : Nat)
    (hn : (n+1)*c*c ≤ p*p)
    (hrec : (n+2)*d = 4*(n+1)*c) :
    (n+3)*d*d ≤ (4*p)*(4*p) := by
  have h1 : (n+1)*(n+3) * ((n+1)*c*c) ≤ (n+2)*(n+2) * (p*p) :=
    Nat.mul_le_mul (adjacentProduct n) hn
  have h2 := Nat.mul_le_mul_left 16 h1
  have heq : (n+2)*(n+2) * (d*d) = 16*(n+1)*(n+1)*c*c := by
    have hh := congrArg (fun x : Nat => x*x) hrec
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  have h3 : (n+2)*(n+2) * ((n+3)*d*d) ≤
      (n+2)*(n+2)*((4*p)*(4*p)) := by
    calc
      _ = (n+3)*((n+2)*(n+2)*(d*d)) := by ac_rfl
      _ = (n+3)*(16*(n+1)*(n+1)*c*c) := by rw [heq]
      _ = 16*((n+1)*(n+3)*((n+1)*c*c)) := by ac_rfl
      _ ≤ 16*((n+2)*(n+2)*(p*p)) := h2
      _ = (n+2)*(n+2)*((4*p)*(4*p)) := by
        rw [show (16:Nat) = 4*4 by decide]
        ac_rfl
  exact Nat.le_of_mul_le_mul_left h3 (Nat.mul_pos (by omega) (by omega))

-- Product of orbit-wise square estimates, for histogram-constrained labelled choices.
theorem histogramProduct (bs : List (Nat × Nat))
    (hb : ∀ b ∈ bs, (b.1+1)*b.2*b.2 ≤ 4^b.1) :
    (bs.map (fun b => b.1+1)).prod * (bs.map Prod.snd).prod *
      (bs.map Prod.snd).prod ≤ 4^(bs.map Prod.fst).sum := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have h0 := hb b (by simp)
    have htail : ∀ c ∈ bs, (c.1+1)*c.2*c.2 ≤ 4^c.1 := by
      intro c hc
      exact hb c (by simp [hc])
    have h1 := ih htail
    have hm := Nat.mul_le_mul h0 h1
    simp only [List.map_cons, List.prod_cons, List.sum_cons, Nat.pow_add]
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hm

-- Exact order and site count for the symmetric-comb construction.
theorem combOrder (h m t : Nat) :
    (m-1)+m*t+m*t*(2*h+1) = (2*h+2)*(m*t)+(m-1) := by
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one]
  rw [Nat.mul_comm (m*t) (2*h)]
  omega

#print axioms siteBudget
#print axioms swapBound
#print axioms swapProduct
#print axioms adjacentProduct
#print axioms centralStep
#print axioms histogramProduct
#print axioms combOrder
end PendantEntropy13
