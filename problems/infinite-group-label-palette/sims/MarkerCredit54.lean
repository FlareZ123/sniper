import Std.Tactic

namespace MarkerCredit54

-- A quota is realizable by an exclusive local pool and a shared reserve.
theorem quota_split (a b c e f : Nat)
    (h : (a-c)+(b-e) ≤ f) :
    ∃ ac bc af bf : Nat,
      ac ≤ c ∧ bc ≤ e ∧ af+bf ≤ f ∧
      ac+af=a ∧ bc+bf=b := by
  refine ⟨min a c, min b e, a-c, b-e, ?_, ?_, h, ?_, ?_⟩
  · exact Nat.min_le_right ..
  · exact Nat.min_le_right ..
  · omega
  · omega

-- A full direct skeleton contributes one fixed marker of each nonbulk color.
theorem four_credit (n L : Nat) (h : 4*n ≤ L) :
    min (4*min n 3+1) 13 ≤ L+1 := by omega

-- Enlarged exact-degree domain is forced by the disjoint resource condition.
theorem low_degree_domain (nf ng cf cg ef eg f d : Nat)
    (h : (4*nf+1-(cf+ef))+(4*ng+1-(cg+eg)) ≤ f)
    (hd : cf+cg+ef+eg+f ≤ d) :
    4*(nf+ng)+2 ≤ d := by omega

-- Half-affine large quotas fit the single large reserve.
theorem half_quota (d k : Nat) (hd : 32 ≤ d)
    (hk : k≤5) (he : d%2=0 → 1≤k) :
    13 ≤ (d-3)/2 ∧
    1 ≤ d/2-1-k ∧ d/2-1-k ≤ (d-3)/2 := by omega

-- A pure L2 + direct hub has a large enough directional pool.
-- Extra independent flexible incidences can all join the larger pool.
theorem larger_pool (lf lg delta f d : Nat)
    (hdelta : delta ≤ 4) (hd : d=lf+lg+delta+f) :
    (d-3)/2 ≤ max lf lg+f := by omega

-- Two rows of distinct boundary colors can be paired exactly by an
-- explicit off-diagonal 3x3 nonnegative integer transportation matrix.
-- No max-flow or search is needed for an individual L3 bundle.
theorem distinct_pair_matrix (p0 p1 p2 q0 q1 q2 t : Nat)
    (hp : p0+p1+p2=t) (hq : q0+q1+q2=t)
    (h0 : p0+q0≤t) (h1 : p1+q1≤t) (h2 : p2+q2≤t) :
    ∃ x01 x02 x10 x12 x20 x21 : Nat,
      x01+x02=p0 ∧ x10+x12=p1 ∧ x20+x21=p2 ∧
      x10+x20=q0 ∧ x01+x21=q1 ∧ x02+x12=q2 := by
  let x := max (p0-q2) (q1-p2)
  let y := t-q2-p2-x
  refine ⟨x,p0-x,y,p1-y,q0-y,p2-(q0-y),?_,?_,?_,?_,?_,?_⟩ <;>
    dsimp [x,y] <;> omega

theorem distinct_pair_necessity (p0 p1 p2 q0 q1 q2 t x01 x02 x10 x12 x20 x21 : Nat)
    (hp : p0+p1+p2=t)
    (a : x01+x02=p0) (b : x10+x12=p1) (c : x20+x21=p2)
    (d : x10+x20=q0) (e : x01+x21=q1) (f : x02+x12=q2) :
    p0+q0≤t ∧ p1+q1≤t ∧ p2+q2≤t := by omega

-- Two reserve ports absorb missing direct credits and unowned decorations.
theorem compensated_pool (cf cg f d u delta : Nat)
    (hd : d=cf+cg+f+u+delta) (hdelta : delta≤4)
    (hf : u+2≤f) : (d-3)/2+1 ≤ max cf cg+f := by omega

theorem compensated_deficits (a b cf cg f d u delta : Nat)
    (ha : a≤(d-3)/2) (hb : b≤cg+1)
    (hmax : cg≤cf) (hd : d=cf+cg+f+u+delta)
    (hdelta : delta≤4) (hf : u+2≤f) :
    (a-cf)+(b-cg)≤f := by omega

-- Full direct credits remove both small deficits; no extra two-port reserve.
theorem compensated_full (a cf cg f d u delta : Nat)
    (ha : a≤(d-3)/2) (hmax : cg≤cf)
    (hd : d=cf+cg+f+u+delta) (hdelta : delta≤4)
    (hf : u≤f) : a≤cf+1+f := by omega

#print axioms compensated_pool
#print axioms compensated_deficits
#print axioms compensated_full
#print axioms quota_split
#print axioms four_credit
#print axioms low_degree_domain
#print axioms half_quota
#print axioms larger_pool
#print axioms distinct_pair_matrix
#print axioms distinct_pair_necessity
end MarkerCredit54
