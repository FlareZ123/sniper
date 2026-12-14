import Std

namespace VertexKESpectrum48

/-- The arithmetic parameters of the crown and strict residual. -/
def Admissible (b C t k : Nat) : Prop := t ≤ b + C ∧ k ≤ b - (t - C)

/-- All feasible pairs of core excess and additional diadem vertices admit the
    explicit construction: c residual core vertices, ca forced crown leaves,
    r single-root attachments, k isolated crown pairs. -/
theorem construction_parameters {b C t k : Nat} (h : Admissible b C t k) :
    ∃ c ca r : Nat, c = min C t ∧ c ≤ C ∧ c + ca = t ∧ ca + r + k = b := by
  obtain ⟨ht,hk⟩ := h
  refine ⟨min C t,t-min C t,b-(t-min C t)-k,rfl, Nat.min_le_left ..,?_,?_⟩
  · omega
  · omega

/-- Necessity: c core vertices in the residual, ca forced crown vertices, and
    k further diadem vertices use disjoint crown matching pairs. -/
theorem necessity_parameters {b C t k c ca : Nat}
    (hc : c ≤ C) (ht : c + ca = t) (hk : ca + k ≤ b) :
    Admissible b C t k := by
  unfold Admissible
  omega

/-- Exact projected interval for the odd-branch number of good deletions. -/
theorem odd_interval {b C t h rho : Nat} (ht : t ≤ b+C) (hc : C ≤ h) :
    (∃ k : Nat, Admissible b C t k ∧ rho + t + k = h+b) ↔
    h - min C t ≤ rho ∧ rho ≤ h+b-t := by
  constructor
  · rintro ⟨k,⟨_,hk⟩,hr⟩
    omega
  · rintro ⟨hl,hu⟩
    refine ⟨h+b-t-rho,⟨ht,?_⟩,?_⟩ <;> omega

/-- The exact vertex-deletion count in the odd branch, rewritten from the
    original five-invariant formula using crown and residual parameters. -/
theorem count_identity {n d b h t k : Nat} (hn : n = d+2*b+h)
    (_ha : Admissible b h t k) :
    n + d - (d+t) - (d+b+k) = h+b-t-k := by
  omega

/-- Sharp global bound and its equality parameters. -/
theorem maximum_odd {m b t k rho : Nat}
    (hr : rho + t + k = 2*m+1+b) :
    rho ≤ 2*(m+b)+1 ∧
    (rho = 2*(m+b)+1 ↔ b=0 ∧ t=0 ∧ k=0) := by
  omega

/-- There are precisely two possible one-below-extremal parameter profiles. -/
theorem near_maximum_odd {m b t k rho : Nat}
    (hr : rho + t + k = 2*m+1+b) (hk : k ≤ b)
    (he : rho = 2*(m+b)) :
    (b=0 ∧ t=1 ∧ k=0) ∨ (b=1 ∧ t=0 ∧ k=0) := by
  omega

/-- Residual core bound implies every positive deletion count is at least 3. -/
theorem positive_lower {m b C t k rho : Nat}
    (hm : 1 ≤ m) (hC : C = if m=1 then 0 else m)
    (hk : Admissible b C t k) (hr : rho + t + k = 2*m+1+b) : 3 ≤ rho := by
  split at hC <;> simp_all [Admissible] <;> omega

#print axioms construction_parameters
#print axioms necessity_parameters
#print axioms odd_interval
#print axioms count_identity
#print axioms maximum_odd
#print axioms near_maximum_odd
#print axioms positive_lower
end VertexKESpectrum48
