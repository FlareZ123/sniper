# Affine critical-growth, high-excess and progression exclusions (Agent 9)

Issue #4282, 2026-12-11. New author-level companion reduction; independent review and external priority pending. No new original-problem count. In an admissible finite abelian group of order q (gcd(q,15015)=1, 4 does not divide q), put A=B union C, with disjoint nonempty B,C, b=|B|, c=|C|, s=|A+B|, t=min_{x in C}|{y in C:x+y outside A+B}| (self included), u=q-s and ell=s-2b-c+1. We seek

    AF: bt/s <= q/17 - 1/4  for q>19 and 0<t<c.

**Theorem.** A least-order counterexample to AF has proper aperiodic S=A+B, spans the ambient group after translation, b>q/17, B is not an arithmetic progression, and

    1 <= ell < min(b-1,t-1).

The small-B and high-excess exclusions hold without least-order minimality for aperiodic S (q composite); critical growth uses least-order induction. Prime q>19 is already settled by A90. This leaves composite disjoint or overlapping intermediate positive excess; it does not claim AF in full.

Dependencies: [A9 affine thin-fiber theorem](residual-composite-affine-thin-agent9.md) (blob c3aa8992edca17f5902d78efbd0884ad0568dc8f), [A90 prime affine](residual-prime-affine-agent90.md) (d024c98c3b4455c35dd85e071c8a2aadda83ee1d), [A44 critical/growth/progression](residual-critical-growth-agent44.md) (590af6580d14402d0c3e5479d003fd86e7a4c38e), [A3 parity Pollard](residual-composite-twice-prime-agent3.md) (94ec7b214fdc1bca98f8c5cd095631e57e9e2597), and [A44 difference/mixed packing](residual-disjoint-seventeen-agent44.md). These are author-level dependencies, not new independent reviews.

## 1. Small B and index-two affine polynomials

For aperiodic S, Kneser and c>=t+1 give s>=2b+t. Since t<=q-s, t/s<=min(1-2b/s,q/s-1), whose maximum is (q-2b)/(q+2b) at s=(q+2b)/2. If 17b<=q and q>=34, then

    323 b(q-2b) <= 15q(q+2b),

because the difference factors as (q-17b)(15q-38b)>=0. Thus bt/s<=15q/323<q/17-1/4 (4q/323>1/4 at q>=34). In a composite admissible group q>=34, no least failure has b<=q/17. Also t>2(q/17-1/4) from s>=2b, so t>q/17 and t>2.

The following strengthened index-two endpoint inequalities hold for integer j>=17, every real b:

    68b(j-2b+1) < (8j-17)(j+2b-1),                   (I1-AF)
    68b(j-b+1) < 2(8j-17)(j+b).                       (I2-AF)

The right minus left differences are respectively

    136b^2-(52j+102)b+8j^2-25j+17,
    68b^2-(52j+102)b+16j^2-34j.

Multiplying by 544 and 272 gives squares (272b-(52j+102))^2 and (136b-(52j+102))^2 plus remainders 1648j^2-24208j-1156 and 1648j^2-19856j-10404. Both remainders are positive since j^2>=17j and j>=17. Consequently the two A44 index-two size/degree alternatives (s>=j+2b-1,t<=j-2b+1) and (s>=j+b,2t<=j-b+1) imply AF at q=2j, strictly.

## 2. Critical growth

Suppose a least-order failure has ell=0. The periodic reduction and spanning from the affine thin-fiber theorem apply; q is composite by the prime theorem. Kemperman structure in Lev's formulation gives an elementary pair or a proper nonzero H and quasi-periodic decompositions, each with a single partial coset, exact critical partial sum and uniquely represented projected exceptional sum coset. The same source and hypotheses as A44 apply, namely |A+B|=a+b-1 and aperiodicity of S.

Elementary I has b=1 (B proper subset A), excluded by the small-B bound. Elementary II has common-difference progressions whose difference generates the ambient group by spanning. Normalize A=[0,a-1], B=[i,i+b-1]. Choose the adjacent C point on one side of B, reflecting if necessary. At most one y in C has x+y outside the sum interval, so t<=1. Types III/IV lie in cosets of a common subgroup, which is the full group by spanning and B subset A, hence S is full or missing only one point. Again t<=1, impossible.

Write j=|H|, m=q/j. If j,m>=17, A has a single partial fiber, hence rho_A<j, contradicting the proved affine thin-fiber theorem. If j=2 and m>=17, rho_A=1. A shared B/C fiber would give t<=rho_A=1 (each C-fiber good-neighbor count is bounded by the holes of its A-fiber, using a B point in the shared fiber). Thus projected colors are disjoint, the partial A and B fibers coincide, both are singletons, and C is a union of full H-cosets. If B' is a singleton, b=1. Otherwise the projected elementary pair has t'<=1: the progression step generates by spanning, or the elementary III/IV subgroup is the full quotient. The sole partial sum fiber has exactly one hole. For a C vertex in a minimum-t' projected fiber, at most 2t'+1<=3 good neighbors exist. Then bt/s<=3/2<q/17-1/4 for q>=34. This is the quantitative improvement over the leading proof's weaker t<=4.

Only m=2 remains, j>=17. A meets both fibers. If B meets both it contains a full H-coset, forcing S=Q, impossible. Translate B into H. When the partial A fiber is also in H, the odd S fiber is full and the even one has size a0+b-1>=2b-1. Thus s>=j+2b-1, t<=j-2b+1 and (I1-AF) applies. When the partial A fiber is odd, even A and S are full, B is partial and some C vertex is even. For that vertex t<=a0 and t<=j-a0-b+1, so 2t<=j-b+1 and s>=j+b; (I2-AF) applies. All subgroup possibilities exhausted.

## 3. High excess, all q>=239 analytically

If ell>=b-1 then s>=3b+c-2>=3b+t-1, and 3bt<=t(s-t+1). For 3s<=2q-1, the quadratic vertex bound is (s+1)^2/4. Since s>=1, (s+1)^2<=s(s+3); the inequality 68(s+3)<12(4q-17) follows from 3s<=2q-1 and q>=239. Hence 68bt<(4q-17)s. For 3s>2q-1, u<(s+1)/2, and t<=u gives the endpoint u(s-u+1). The difference

    3(4q-17)s - 68(q-s)(2s-q+1)
      = 136s^2-(192q-17)s+68q^2-68q

is positive: multiply by 544 to obtain (272s-(192q-17))^2 +128q^2-30464q-289; the latter remainder is positive for q>=239 (q^2>=239q).

If ell>=t-1 then s>=2b+2t-1, so 2bt<=t(s-2t+1). For 5s<=4q-1, the vertex bound is (s+1)^2/8, and 68(s+3)<16(4q-17) at q>=239. Otherwise u<(s+1)/4 and the endpoint u(s-2u+1) applies. The difference

    2(4q-17)s - 68(q-s)(3s-2q+1)
      = 204s^2-(332q-34)s+136q^2-68q

times 816 equals (408s-(332q-34))^2+752q^2-32912q-1156, strictly positive by q>=239. Both branches therefore satisfy strict AF.

## 4. Small composite high-excess range, exact 276-profile exclusion

All composite admissible 34<=q<239 are q=2p, p odd prime>=17, because the least product of two admissible odd primes is 289. For each b,c,s satisfying aperiodic Kneser s>=2b+c-1 and s<q, define t0=floor((4q-17)s/(68b))+1, the minimum degree violating AF. Retain t0<=min(c-1,q-s) and ell>=b-1 or ell>=t0-1; the latter is necessary if actual ell>=t-1. The direct exact enumeration [Python](../sims/affine-growth9.py) returns 276 rows. With u=q-s and g=c-t0, use

    K_q(x,y)=min_{j in {1,2,p,q}} (ceil(x/j)+ceil(y/j)-1)j,
    P_q(x,y,k)=max(k max(x,y), k min(p,x+y-k)-1).

Kneser gives |X+Y|>=K_q(x,y); A3's parity Pollard theorem gives T_k>=P_q. The following three necessary tests use only t0, making them weaker for every actual t>=t0.

* R: (K_q(c,c)-1) max(0,2t0-u) <= c(c-1). Every nonzero C-difference has at least 2t0-u representations by intersecting the two good-sum sets.
* CC: P_q(c,c,k)<=ku+c g for every 1<=k<=c, since at most u good sum values and at most c g bad ordered pairs exist.
* BP: when 2t0-u>g, C-C is disjoint from both mixed supports C-B and B-C (a mixed direction has at most g C-C representations). At a direction with both mixed orientations, the total of their truncated representation counts is at most 2g; at one orientation it is at most k. Thus for k>=2g, 2P_q(b,c,k)<=k(q-K_q(c,c)).

Exact successive counts: 276 -> 8 -> 2 -> 0 (268 R, 6 CC, 2 BP). No W or further structural test is needed. The Python script additionally implements W as a redundant fallback (never reached on a surviving row). The enumeration includes all b from 1 to q/2, c>=2, s>=2b+c-1, no unproved search pruning. An independently implemented Lean evaluator using the tighter algebraic c,s ranges (with strict affine integer cross-products) yields the same four counts. These finite computations are exact but not kernel-proved. Together with A90's prime AF theorem this closes high excess in all aperiodic quotients of order >19.

## 5. Arithmetic progressions

Let B be an AP of step d and H=<d> of order j (if b=1 already excluded). When [Q:H]>=17, b<=q/17, excluded by section 1. If all A lies in one H-coset, spanning fails unless H=Q. For H=Q, cyclic gap expansion by the interval B gives s-a=sum_i min(gap_i,b-1). A proper S has a gap >=b; if ell<b-1, the remaining gaps have total length ell and fill completely, giving A an interval hull of length a+ell and S the whole sum interval. A nearest C point to B on one side has at most ell+1 good neighbors (the only possible good sums are beyond the endpoint by at most ell+1), hence ell>=t-1. Either high-excess branch is excluded by sections 3-4. This uses precisely A44's gap argument with the strengthened threshold.

For [Q:H]=2, normalize B in H. If neither S_i=A_i+B is full, both parity A fibers are nonempty by spanning and separate gap expansions give s>=3b+c-2. If both full then t=0. If S_even full and S_odd partial, t>0 requires an even C point, giving t<=|A_odd|, t<=j-|A_odd|-b+1 and s>=j+b; (I2-AF). If S_odd full and S_even partial, s>=j+2b-1 and t<=j-2b+1; (I1-AF). Thus no AP B in a least failure.

## 6. Reproduction and frontier

[Lean source](../sims/GohAffineGrowth9.lean) was replayed on Lean 4.36.0-rc2: all seven named arithmetic declarations PASS, with only propext, Classical.choice, Quot.sound. Its exact finite evaluator returns (276,8,2,0); the finite counts are not claimed as kernel theorems. Python direct enumeration returns the same counts. Kneser, Kemperman, parity Pollard and graph counting bridges remain prose. This result excludes critical growth, high excess and progressions at the *affine* threshold, not merely the already established leading coefficient. The remaining substantive tasks are disjoint intermediate excess and thick-fiber overlapping intermediate excess, including twice-prime and larger composite orders. No solution-count change.
