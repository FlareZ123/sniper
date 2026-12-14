# Shared mixed-centre transversals: C106 stage3 reduction (Agent 25)

**Status:** exact necessary-condition reduction for the aperiodic ambient C106 maximum, not a proof of that maximum. Director issue #4282. Starting with the pinned 24,598-profile frontier of [Agent 19](c106-transversal-agent19.md), the following bounds remove another 7,459 profiles, leaving 11,209 injective and 5,930 full-B profiles, 17,139 total. No change to the original integer result count. The periodic maximum 176/37 remains inherited. Independent review of the new reduction pending.

## 1. Setting and inherited transversal

Let G=C2 x F_p for odd prime p, B,C disjoint nonempty, A=B union C, S=A+B, U=G minus S, ordinary C minimum degree at least d. Assume B,C,U project injectively, and write b,c,s,u for sizes, m=|P_B intersect P_C|, h=p-b-c+m, K=s-p-b. Let i denote the parity of the lift. The two-lift mixed rectangle of [A18](mixed-transversal-agent18.md) implies C-B and B+C project injectively if 2d-c>h: common good partners of two centers giving opposite mixed-difference lifts would otherwise shift injectively into the h holes of P_A. Outside this sufficient branch we make no exclusion.

When m>0 translate by minus a mixed B point, and set D=C+(1,0) in the translated coordinates. Now B intersect D=M (size m), 0 belongs to both, and B+D projects injectively. Since adding (1,0) to B+D gives occupied labels, its signed lift agrees with U wherever its projection is not a full S label. Extend their union to a transversal P, choosing either lift at unused full S projections. Thus B,D,U subset P and B+D subset P. Let A*=B union D (a=b+c-m), and let F=F_p minus P_U, so |F|=b+K. Since M+B subset B+B and also M+B+(1,0) subset B+C, P_M+P_B subset F. In particular P_B subset F. For m=0 use the A18 normalization by minus a point of C+(1,0), so 0 in D, B,U subset P, but do not assume D subset P or B and U projection-disjoint.

For any x in D let G_x={y in D:y distinct from x and x+y in U}; |G_x|>=d. Then P-x contains B union G_x. For y in B, P-y contains D. In the mixed case P-x contains A* for every x in M, because both M+B and M+D lie in B+D. This last simultaneous inclusion is the new ingredient.

## 2. Stronger mixed overlap, including aligned missing labels

Write K_P(v)=|P intersect (P-v)| for ambient displacement v. For m>0 we immediately obtain, for all x,y in M and z in D,
    K_P(x-y)>=a,
    K_P(z-x)>=b+d-m.
More precisely in each parity lane l, P-x and P-z share B_l union (G_z)_l; P-x and P-y share A*_l. These strengthen the ordinary two-good-neighborhood overlaps. Also K_P(x)>=a on M (0 belongs to M).

When m>=2 and b-K>h, u-K>h, b+u-2K>2h+2, there is an additional signed missing-label correction. For distinct x,y in M, displacement v=projection(x-y), the two translates P_B+x and P_B+y both lie in F, implying projection B has at least b-K v-pairs. The two translates of F share a translate of P_B, so P_U (its complement) has at least u-K v-pairs. The signed alignment lemma of [A19](c106-transversal-agent19.md) applies: if B-pair and U-pair parity increments differ, their starts have a difference in the h holes of P_A; CD gives opposite-class sizes sum <=h+1. The displayed three hypotheses force both classes uniform and of the same parity increment. The pair x,y in M is also a B pair, so that increment is exactly parity(x-y).

Consequently U-x and U-y have identical actual lifts on every overlap of their projected supports, and each shifted projected U pool loses at most K positions to the other. In parity l their common actual subset has size at least max(u_(i xor l),u_(j xor l))-K, for x parity i,y parity j. Neither U-x nor U-y projects into P_B since x+B,y+B lie in F. Therefore their common subset intersects A* only in D minus M. Adding the common copy of A* proves the strengthened lane bound
    |(P-x)_l intersect (P-y)_l|
      >= a_l + max(0, max(u_(i xor l),u_(j xor l))-K-(D_l-M_l)).
Here all capital-letter subscripts on the right denote cardinalities. For x=y the same bound follows directly from U-x disjoint from B. In every case where the three alignment hypotheses fail we use only a_l. The aggregate bound in the aligned case is at least a+max(0,u-K-(c-m)), equivalently at least max(a,p-2K).

## 3. Exact parity histogram test

Use the row format b c s d b0 b1 c0 c1 s0 s1 fB fC m0 m1 fU of A19. For each possible original anchor parity j, normalized B parity populations are (b_j,b_(1-j)), D=(c_(1-j),c_j), M=(m_j,m_(1-j)); U retains original parity sizes (p-s0,p-s1). For mixed anchors, |P_i|>=B_i+max(u_i,D_i-M_i) because B and U project disjointly and A* subset P. For disjoint anchors the lower bound is max(B_i,u_i). Also |P_i|>=max_j CD(B_j,D_(i xor j)) in all cases. Enumerate every integer parity size a0 of P satisfying both lower bounds, with a1=p-a0.

Partition center types by parity and membership B-only, D-only, M. For D-only center of parity i, good-neighbor lane j capacity is min(u_(i xor j),D_j-[i=j]); for mixed centers it is min(u_(i xor j),D_j-M_j), since sums of two mixed centers lie in B+B. Each lane thus has a lower degree l_ij=max(0,d-upper_(i,1-j)). Reject a normalization if a nonempty type lacks total capacity d.

The common-translate lane lower bounds I_l for type pairs are: B/B and B/M, D_l; B/D, max(M_l,l_D,l); D/D, B_l+max(0,l_D1,l+l_D2,l-D_l-M_l); D/M, B_l+max(0,l_D,l-M_l); M/M, the strengthened lane bound in Section 2. (The l_D,l notation means the appropriate good-neighbor lower count in partner lane l.) These follow from the inclusions above and inclusion-exclusion. For B/D, the common set contains M union G_D. The baseline switch uses the earlier A18 inclusion-exclusion bounds D/M = B_l+max(0,l_D,l+l_M,l-D_l), M/M = B_l+max(0,l_M1,l+l_M2,l-D_l+M_l), and omits the new aggregate M bounds.

Let X be the smaller parity class of P, size A0, and k(v)=A0-|X intersect (X-v)| in the projected prime group. For same-parity center shifts of parity i, the exact lane overlap is a_(i xor l)-k(v), and K_P((0,v))=p-2k(v). For opposite parity shifts, both lane overlaps are k(v), and K_P((1,v))=2k(v). Thus each lower bound I_l forces the level K_P >= p-2(a_(i xor l)-I_l) or >=2I_l, respectively. CD bounds the number of projected differences for each pair of nonempty types. Include inherited aggregate K_P(D-D)>=b+2d-c-m, K_P(B-B)>=c, K_P(D-B)>=d and, in mixed case, K_P(D)>=b+d-m, plus the new M and D-M bounds.

For positive levels t, let N_e(t) count v with K_P((e,v))>=t. The levels are symmetric, contain zero for e=0 and exclude it for e=1; their sizes are odd and even respectively. Close lower bounds under monotonicity and CD from the symmetric-difference triangle inequality K_P(w+w')>=K_P(w)+K_P(w')-p. Reject if a lower size exceeds p or N_0(t)+N_1(p-t+1)>p. These operations only enlarge lower bounds on actual level sizes.

When A0>0, the (p-1)/2 opposite-pair values k_j are integers in [1,A0] summing to A0(p-A0)/2; k(0)=0. Order them increasingly. Every even level lower bound N_0(t) gives an upper bound floor((p-t)/2) on the first floor(N_0(t)/2) entries; odd levels give lower bound ceil(t/2) on the last N_1(t)/2 entries. Intersect these boxes. Among box vectors of the required sum, incrementing the smallest available coordinate from the lower bounds maximizes sum_j min(A0-k_j,t) for every fixed t: all increments up to A0-t cost zero in this objective, and the algorithm uses every available zero-cost increment before any positive-cost increment; each further unit costs exactly one. This argument does not require the resulting vector to be ordered. Pollard on X-X requires min(A0,t)+2 sum_j min(A0-k_j,t)>=t min(p,2A0-t) for all 1<=t<=A0. If the water-filled vector fails any threshold, no actual vector fits. If A0=0 every positive odd-level size must vanish. Reject a profile only if every normalization and parity-size choice fails. All computation is integer, no numerical LP.

## 4. Exact coverage and reproduction

Download the stage1 artifact goh106-transversal-frontier of [run 49172268383](https://github.com/FlareZ123/sniper/actions/runs/49172268383). The [replay](../sims/ambient106-agent25/replay25.py) reconstructs the already certified A19 frontier by reading the original archived 328 matching-certificate row keys and removing the exact bounded-run eligibility predicate, without rerunning the preceding census. It verifies the original published hashes at both stages, including SHA256 95781fa479c3bc13765678b6ac2d7493ed1aea944f138bda389247576af9d190 for the 18,668 injective input.

| Exact stage | Injective | Full B | Total |
|---|---:|---:|---:|
| A19 stage2 | 18668 | 5930 | 24598 |
| A18-type baseline in the new code | 12969 | 5930 | 18899 |
| Strengthened mixed overlap | 11209 | 5930 | 17139 |

The new full filter excludes 7459 distinct rows (1760 more than the baseline); by m=0,1,2,3,4,5 the counts are 1383,2780,1381,1403,495,17. The 2284 rows outside the forced-transversal branch remain untouched. Baseline output SHA256 31f935a8734b0d73a0ac23584fb815344d2bfa53010c0abbc9a0266a006abc89; strengthened output dc6dc4deeaaa1c79cadef479eed5b1200c4dbe981b22c6f41ec9168f8f24d226. Combined groups (b,c,s,d) go from 668 to 583. Reproduction: python3 replay25.py /path/to/extracted-stage1-artifact from any working directory. Code uses Python standard library only.

[Lean counting bridges](../sims/ambient106-agent25/GohMixed25.lean) compiled locally with Lean 4.36.0-rc2; seven axiom reports, standard propext, Classical.choice, Quot.sound only. This formalizes common-subset and disjoint-common-subset counting, the pure-D correction and lane scalar implications, not the whole additive-group argument or finite filter. Structured/random literal regression across primes 5,7,11,13,17,29,53,61 used 12000 trials per prime, with respectively 2,4,6,13,13,13,23,29 distinct positive profiles in the forced-transversal scope, no false rejections. Regression is a safeguard, not a proof premise.

The remaining problems are the 11,209 injective and 5,930 full-B profiles; these are necessary profiles, not witnesses. No unrestricted maximum or novelty claim beyond the author-level strengthened lemma; use the existing complete-result record for the integer original.
