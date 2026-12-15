import Std

namespace PrincipalCutoff20

/-- The extra anchor payment falls by at most one per new marked edge. -/
theorem added_edge_margin (n w v delta k w' v' delta' : Int)
    (hw : w' = w+k) (hv : v' <= v+k)
    (hd : delta' >= delta-k) :
    n + 3*w' - v' + delta' >= n + 3*w - v + delta + k := by omega

/-- Three or more negative singletons cost at least n+3 net. The
    four alternatives follow from disjoint port pairs and marked contact. -/
theorem many_singletons_margin (n m w delta : Int)
    (hm : m >= 1) (hd : delta >= 0)
    (h1 : m = 1 -> w >= 1 /\ delta >= 2)
    (h2 : m = 2 -> w >= 2 /\ (w = 2 -> delta >= 1))
    (h3 : m = 3 -> w >= 3)
    (h4 : m >= 4 -> w >= 2*m-2) :
    n+3*w-2*m+delta >= n+3 := by
  by_cases a : m = 1
  · have := h1 a; omega
  by_cases b : m = 2
  · obtain ⟨hw, hh⟩ := h2 b
    by_cases c : w = 2
    · have := hh c; omega
    · omega
  by_cases c : m = 3
  · have := h3 c; omega
  · have := h4 (by omega); omega

/-- If there are three negative singleton pieces, every remaining
    budget unit is exhausted, and there is a negative clean link. -/
theorem triple_equality (B K U Q eps nf nl : Int)
    (hb : B >= 0) (hk : K >= 0) (he : eps <= 2)
    (hf : nf >= 3) (hl : nl <= 1)
    (hc : U+Q-nf >= nf+3)
    (bad : B+K+(U+Q-nf) <= eps+nl+3) :
    nf = 3 /\ nl = 1 /\ eps = 2 /\ B = 0 /\ K = 0 /\ U+Q = 9 := by omega

/-- Rigid resource budget after the three-piece graph exclusion. -/
theorem sharpened_budget (B U Q K eps nf nl qA : Int)
    (hb : B >= 0) (hu : U >= 2) (hq : Q >= 0) (hk : K >= 0)
    (he : eps <= 2) (hf : 0 <= nf /\ nf <= 2) (hl : 0 <= nl /\ nl <= 1)
    (ha : qA <= U+1)
    (contact : nf = 2 -> U+Q >= 5+nl)
    (bad : B+K+(U+Q-nf) <= eps+nl+3) :
    B <= 5 /\ B+U+Q+K <= 8 /\ U <= 8 /\ qA <= 9 /\
    (nf = 2 -> B+K <= 2) := by
  by_cases h : nf = 2
  · have := contact h; omega
  · omega

/-- Positive local pieces: the good-link/twig estimate, for w<=12. -/
theorem positive_size (b r s t D w : Int)
    (hr : r >= 0) (hs : s >= 0) (ht : t >= 0)
    (hw : w = r+s+t) (h12 : w <= 12)
    (hD : D <= 25*s+25*r+7*t)
    (hsize : b <= 5*D+2*r-2+3*t+2*(t*t)) : b <= 127*w := by
  have ht12 : t <= 12 := by omega
  have hm : t*t <= t*12 := Int.mul_le_mul_of_nonneg_left ht12 ht
  omega

/-- Two bounds on the number of literal profiles, both paid by an
    affine expression on the only possible eight-unit interval. -/
theorem profile_affine (U : Int) (h2 : U >= 2) (h8 : U <= 8) :
    3*(2*U+3)*(2*U+3)+17*(2*U+3) <= 2*(89*U-9) /\
    (2*U+9)*(2*U+9) <= 89*U-9 := by
  have h : U = 2 \/ U = 3 \/ U = 4 \/ U = 5 \/ U = 6 \/ U = 7 \/ U = 8 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst U <;> decide

/-- Final simultaneous bounds. All graph-to-scalar inequalities are
    hypotheses, established in the companion manuscript. -/
theorem principal_cutoff
    (B U Q K nf nl S b t r M order EJ EM f : Int)
    (hb : B >= 0) (hu : U >= 2) (hq : Q >= 0) (hk : K >= 0)
    (hf : 0 <= nf /\ nf <= 2) (hl : 0 <= nl /\ nl <= 1)
    (budget : B+U+Q+K <= 8)
    (profiles : S <= 89*U-9)
    (ports : t <= 4*B+2*(3+U)+nf)
    (ranks : r <= 4*B)
    (base : b <= 508*B+nf+2*nl+23*(3+U)+28*(2*t+K+3+U)+23*S+96*(U+1))
    (marks : M <= b+t)
    (ho : order <= 3*b+2*r+7*M+5*U)
    (hj : EJ <= b+2*r+2*t+M+U)
    (hm : EM <= M+U)
    (hfar : f <= 2*b+2*r) :
    b <= 18942 /\ order <= 189628 /\ EJ <= 37964 /\ EM <= 18974 /\ f <= 37884 := by omega

end PrincipalCutoff20

#print axioms PrincipalCutoff20.added_edge_margin
#print axioms PrincipalCutoff20.many_singletons_margin
#print axioms PrincipalCutoff20.triple_equality
#print axioms PrincipalCutoff20.sharpened_budget
#print axioms PrincipalCutoff20.positive_size
#print axioms PrincipalCutoff20.profile_affine
#print axioms PrincipalCutoff20.principal_cutoff
