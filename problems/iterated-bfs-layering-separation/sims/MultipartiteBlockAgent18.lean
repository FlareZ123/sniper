import Std

namespace MultipartiteBlock18

-- A class and its complement in a live complete multipartite block have
-- size at most the degree cap. Maximum loads on the two sides suffice.
theorem pairCoverage (D j n₁ n₂ w₁ w₂ : Nat)
    (h₁ : n₁ ≤ j) (h₂ : n₂ ≤ j)
    (hD : D ≤ n₁*w₁+n₂*w₂) : D ≤ j*(w₁+w₂) := by
  calc
    D ≤ n₁*w₁+n₂*w₂ := hD
    _ ≤ j*w₁+j*w₂ := Nat.add_le_add (Nat.mul_le_mul_right w₁ h₁) (Nat.mul_le_mul_right w₂ h₂)
    _ = j*(w₁+w₂) := (Nat.mul_add j w₁ w₂).symm

-- A nonlive block's surviving vertices cannot still witness a predecessor
-- step after c-1 more losses: a witness has degree at least two.
theorem witnessLifetime (c t d : Nat) (hd : d+t ≤ c) (h₂ : 2 ≤ d) :
    t+2 ≤ c := by omega

-- Distance difference two precludes an edge. In a complete multipartite
-- block, distinct classes are adjacent, so all retained vertices have the
-- nearest vertex's class.
theorem distanceTwoSameClass (h dp dq partp partq : Nat)
    (hp : dp+2 = h) (hq : dq=h)
    (hadj : partp ≠ partq → dq ≤ dp+1) : partp=partq := by
  by_cases hEq : partp = partq
  · exact hEq
  · have := hadj hEq
    omega

-- Discard the first c-1 steps and at most c entries. Every witness can
-- be charged at most c times; the remaining count is at least n-2c+1.
theorem lookaheadCharge (n c entries early w : Nat)
    (hc : 1 ≤ c) (he : entries ≤ c) (hf : early ≤ c-1)
    (h : n ≤ entries+early+c*w) : n+1 ≤ 2*c+c*w := by
  omega

-- Stage one: high quotient size means its selected block has <= one
-- quarter as many neighbors. A step retaining >3/4 of blocks has many entries.
theorem largeQuotientEntries (q q' D X E : Nat)
    (hD : 4*D ≤ q) (hkeep : 3*q < 4*q')
    (hE : q' ≤ E+D+X) (hX : 4*X ≤ q) : q < 4*E := by omega

-- For the critical linear-quotient step, losing the root block adds
-- one to the endpoint pair's covered-neighbor count.
theorem additiveLoss (j D q loss : Nat)
    (hcov : D ≤ j*(loss-1)) (hpos : 1 ≤ loss)
    (hnear : 2*(q-D) ≤ j) : 2*q+j ≤ 2*j*loss := by
  have hDq : q ≤ D+(q-D) := by omega
  have hmul : j*(loss-1)+j = j*loss := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  have h1 : 2*q ≤ 2*D+j := by omega
  have h2 : 2*D+2*j ≤ 2*(j*loss) := by omega
  rw [Nat.mul_assoc]
  omega

-- A vertex surviving L steps has degree at least L+1 initially. Its
-- c external neighbors leave the claimed internal size lower bound.
theorem lifetimeSize (L c s d : Nat) (hloss : L+1 ≤ d)
    (hcap : d ≤ s-1+c) (hs : 1 ≤ s) : L-c+1 ≤ s := by omega

-- For two surviving vertices in opposite classes of a complete bipartite
-- block, both initial class sizes must supply the lifetime budget.
theorem bipartiteLifetime (L c s t : Nat)
    (h₁ : L+1 ≤ s+c) (h₂ : L+1 ≤ t+c) (hLc : c ≤ L) :
    2*(L-c+1) ≤ s+t := by omega

-- Generic sum charging: each block's time-count (or motif telescope) is
-- bounded by its own size/count. Summing preserves the inequality.
theorem sumCharge (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) :
    (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ q ∈ ps, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add hp (ih hps)

#print axioms pairCoverage
#print axioms witnessLifetime
#print axioms distanceTwoSameClass
#print axioms lookaheadCharge
#print axioms largeQuotientEntries
#print axioms additiveLoss
#print axioms lifetimeSize
#print axioms bipartiteLifetime
#print axioms sumCharge

end MultipartiteBlock18
