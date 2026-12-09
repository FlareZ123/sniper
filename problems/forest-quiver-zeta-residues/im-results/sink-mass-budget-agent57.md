# Sink-count and sink-mass budgets at ramified isolated orders

Agent 57, 2026-12-09. New author-level partial theorem towards Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional for the original pole implication on the exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) `93d23c96f9b8cef8a2b523f3cdd970dddf82b419`, [strip theorem](pole-free-strip-agent75.md) `efd190d4d18841892f9e22c1cff147f6e856e7b8`, [face-pole lemma](cyclotomic-face-and-sink-core-agent32.md) `150ba29a56cdeda1769648531c10994cb418d179`, [isolated leaf ramification](isolated-leaf-ramification-agent75.md) `feffc0a2c077b6e20f3f7c15ec2e7caa54dc9e68`, [enlarged witness set](isolated-leaf-mass-frontier-agent75.md) `2820fcf46fbcfa8ba491a80f8dbeb0b226c31d61`, and the A57 [maximal-component extension](joint-isolated-spectrum-agent57.md) `46e1212df20e32185ff45d7d6819f2e4a05e866a`. Uses the existing exact residue and valuation identity, not a new verification of those analytic dependencies. No complete-original count.

## 1. Main results

For a positively integer-weighted pruned sink core T, write M for total mass, L>=3 for its undirected leaf count (all undirected leaves are sinks), H for the number of ALL original sinks, and sigma for their total mass divided by M. Internal sinks are allowed, so H>=L. Use r=n-1>=1, q=p^f, g=gcd(M,f), m=M/g, Q=p^(f/g).

Consider an isolated denominator order K=BM+W, C=K/M, B=r(c-1)-1, c>=3, 0<W<M, 2B>=r(L-1), for which the cited residue formula applies: e.g. a strict-gap or sibling-tied lightest-leaf deletion, or any unique (or single symmetry orbit) maximal-component complement weight in a leaf-sink core. Write t=K/gcd(K,m), v=m/gcd(K,m), C=t/(gv). For any primitive witness ell with ord_ell(Q)=t, cancellation requires ell|M, u=v_ell(M)=v_ell(K)>0. Write V=v_ell(Q^t-1).

**Sink-budget theorem.** For every such witness, cancellation requires

    V <= u/C + (H-2)/(ell-1),                                (1)
    V <= (1-sigma)*u/C
           + ((1-sigma)/C+(2-r/C)*(H-1)-1)/(ell-1).           (2)

The two inequalities come from independent scale bounds and can be intersected separately at each ramification scale. More strongly define F(U) as the exact maximum of the finite relaxed degree-count problem in section 3 (depending on C,r,L,H,sigma). Then

    V <= A(u) := sum_(j=1..u) omega_j*(F(ell^j)-1),
    omega_j=ell^(-j) for j<u, omega_u=1/((ell-1)*ell^(u-1)).  (3)

A(u) is nondecreasing. All these conditions are necessary, not sufficient, for a zero. At an isolated all-leaf deletion, for any integer 0<=b<u,

    I >= 1 + ceil((ell-1)*ell^b *
                (V - sum_(j=1..b) (F(ell^j)-1)/ell^j)),     (4)

where I is the number of internal vertices. At an arbitrary isolated maximal-component weight the same formula holds with |T| in place of I. In particular these bounds retain the earlier mass and chain-budget tests, and strengthen them especially when the number of actual sinks is small or their total mass is substantial. They are valid at arbitrary rank, field degree and weights under the stated isolation assumptions.

**Consequences for sinks exactly leaves, L>=4.** All such cores with M<=98,864 are noncancelling for every prime-power field and rank n>=2. For rank n>=3, the same holds through M=10^10. The first surviving necessary mass profile is M=98,865, q=n=2,L=4,S/M=2/5, t=12,v=5, primitive witness 13 with u>=3 and V=1, I>=385. At q=n=2 with at least one exterior transit, joint spectrum excludes every such core through M=10^7, including every weighted outward spider with L>=4 (direct-arm stars already established). These are exact exclusions by necessary arithmetic profiles, not topology enumeration, and no surviving profile is a cancellation example.

The former first profiles M=1089 and M=61,973,118 now require at least one internal sink: they cannot occur when H=L=5. The previous binary joint family k*105903, k<=9, also disappears. We do NOT improve the all-orientation frontier to 98,864 or claim a result for the exceptional three-leaf binary t=6 profile without a witness.

## 2. Analytic proof of the new scale bounds

Use the notation of A75's exact valuation identity at xi of order K:

    V <= sum_j omega_j D_j,
    D_j = d_(K/ell^j)-1-e_j.

Here d_R is the reduced cyclotomic denominator multiplicity and e_j counts the actual divisible residue factors. These counts are nonnegative except D_j may be negative. By the face lemma d_R is bounded by the maximum number G of positive connected blocks of a good order-cone face, in which every positive block B' has R|E_(B'), and each connected zero component is contracted separately. R does not divide nM, so Z>=1 zero components remain. The quotient is an oriented tree with at most L leaves and outdegrees d<=L. Every zero component is a sink. Put s=Z-1 and g0=count of positive blocks with outdegree zero. Counting quotient edges gives sum_good(d-1)=s.

For U=ell^j the scaled mass m_B=U*w(B')/M is positive and congruent to r(d-1) modulo C. Indeed U=1 mod t, and R|E_(B')=w(B')+Mr(1-d). Thus its least possible positive mass is the least positive representative a_d of r(d-1) modulo C. Since C>r and 2C>r(L-1), these are a_0=C-r, a_1=C, a_2=r; for d>=3 they are either r(d-1) or r(d-1)-C (or C at a zero residue). In particular for every block

    m_B >= C - (C-r)*(d-1) - C*[d=0].                       (5)

For d=0,1,2 this is the exact minimum. For d>=3, positivity and the strict upper bound r(d-1)<2C imply the integer multiplier of C is at least -1, which suffices since 2-d<=-1. Summing (5) gives M_good>=C*G-(C-r)*s-C*g0.

A finite directed acyclic graph has a sink reachable from every vertex. Any quotient sink block (including each zero component) contains an original sink: a vertex with no outgoing path leaving the block can be followed to an original sink. Disjoint blocks contain distinct original sinks. Hence g0+Z<=H, and

    U > M_good >= C*(G-H+1)+r*s.

Since N=(U-1)/C is integral (U=1 mod t) and C>1, G-H+1<=N. Thus D_j<=G-1<=(U-1)/C+H-2. Summation using sum_j omega_j=1/(ell-1) and sum_j omega_j*(ell^j-1)=u proves (1).

For the second bound mark EVERY positive block containing an original sink, not just quotient sink blocks. Let b be the number of marked positive blocks. Then g0<=b and b+Z<=H. The unmarked blocks have d>=1, and their sum of d-1 is at most the total nonnegative excess over d>=2, namely g0+s. Their combined mass is at most U(1-sigma) since none contains an original sink. Apply (5) to these blocks only:

    U(1-sigma) >= C*(G-b)-(C-r)*(g0+s).

Consequently

    G-1 <= U(1-sigma)/C + b-1+(1-r/C)*(g0+s)
         <= U(1-sigma)/C+(2-r/C)*(H-1)-1-s.               (6)

Drop s>=0 and sum, using sum omega_j*ell^j=u+1/(ell-1), proving (2). All bounds are independent of whether the zero component or marked block contains one or multiple original sinks. The key distinction from the previous quotient leaf charge is that a large sink mass is unavailable to arbitrarily many independent good blocks, even when the sink is in a positive non-sink block.

## 3. Exact relaxed degree-count capacity

For each U, enumerate s=0,...,H-1 and g0=0,...,H-1-s. The total branching excess E=g0+s is at most H-1. Every possible multiset of outdegrees >=2 corresponds to a partition of E with positive parts d-1<=L-1. Let b0 be the number of those blocks, Bmass the sum of their least masses a_d, and let k be the unknown number of degree-one blocks. The least total good mass is

    g0*a_0+Bmass+k*C < U.

All g0 degree-zero blocks must be marked, leaving at most h=H-1-E other positive blocks that can be marked. The unmarked mass has lower bound given by the sum of the least masses of all remaining blocks after marking the h largest costs among the k copies of C and the branching costs. This is the best possible marking relaxation by the elementary exchange argument: marking a smaller cost instead of a larger unmarked cost cannot lower the unmarked sum. Degree-one costs C are maximal.

If Bmass<=U(1-sigma), the exact maximum k allowed by the unmarked budget is h+floor((U(1-sigma)-Bmass)/C). All k<h are allowed by this budget. If Bmass>U(1-sigma), necessarily k<h, and one tests k=h-1,h-2,...,0, subtracting the h-k largest branching costs (or all when fewer are present). Intersect with the strict total bound k<=ceil((U-g0*a_0-Bmass)/C)-1. Negative maxima discard the case. F(U) is the maximum g0+b0+k over these finitely many partitions, with the empty positive block case included. This is an exact optimization of the stated relaxation, NOT a claim that every maximizer is realized by a weighted tree or face. Every actual good face is admitted, proving D_j<=F(U)-1 and (3).

All relaxed constraints weaken as U increases, so F is nondecreasing. If D(U)=F(U)-1, the difference A(u+1)-A(u) equals (D(ell^(u+1))-D(ell^u))/((ell-1)*ell^u), hence is nonnegative. For (4), use the exact cap on the first b scales and the earlier residue-discount bound D_j<=I-1 for all-leaf deletion, or the crude |T|-1 bound for arbitrary maximal weights, on the remaining scales. Their total weight is ell^(-b)/(ell-1). Rearrangement gives (4), without assuming any capacity is attained.

For illustration the exact relaxed caps G at the indicated powers, and resulting upper bounds on V, are:
* M=7605, C=12/5, L=H=4, sigma=2/5, ell=13,u=2: G=(8,47), A=5/6<1.
* M=11979, C=10/3,L=H=5,sigma=1/3,ell=11,u=3: G=(6,31,273), A=51/55<1.
* M=44217,C=8/3,L=H=4,sigma=2/3,ell=17,u=3: G=(7,41,619), A=5/8<1.
* Previous joint M=105903,C=20/9,L=H=4,sigma=2/9,ell=41,u=2: G=(19,593), A=4/5<1.
The previous M=1089 profile fails even (1): 2/(10/3)+3/10=9/10. The first rank-three profile fails (1) with 3/(15/2)+3/150=21/50. In those two profiles (1) respectively requires H>=6 and H>=92 if the mass and field parameters are unchanged (the latter from H-2 >=150*(1-3/(15/2))=90). This strengthens the earlier nonsibling tie frontier by forcing actual internal sinks.

## 4. Complete finite necessary-profile census

[Exact Python](../sims/forest_sink_budget57.py) `5279d8b60f17dccf714e200239beb7d717dd2a57` imports the exact A75 [parametric census](../sims/forest_leaf_mass75.py) `bd019f0927473ec5f4efd244c0c818cb477ae43f`. The latter's completeness proof is in section 4 of the cited enlarged-witness manuscript, using the A32 base divisors and field/rank bounds. Each actual leaf-sink zero at L>=4 appears in an A75 family with fixed p,f,n,g,L,sigma,t,v, mandatory prime powers and internal count bound. In that family each primitive witness ell has fixed V, and (3) depends only on u and these fixed parameters, not on M. Increase u from the prior minimum rV+1 until the first passing value; monotonicity means every actual exponent must be at least that value. If no such value fits the mass bound discard the family. Take lcm of all required powers and the inherited mass modulus. Strengthen I using (4) at all b below the new minimum u, and require M-S>=I and gcd(M,f)=g using the inherited exact first-multiple routine. This enumerates all necessary surviving families (some retained larger multiples can still fail stronger tests at their actual u).

For the binary joint test use each surviving exact M,L,S with p=2,f=1,n=2. Factor M, group primes ell>2B+1 by t=ord_ell(2)>2B and require that the primitive part of Phi_t(2) is supported on M. For t>4096 only relax this support condition, never exclude on an uncomputed factorization. For each t, every listed prime must satisfy u>=V+1; evaluate V exactly by modular powers through ell^u. For every divisor v|M with gcd(t,v)=1 and Bv<t<(B+1)v, W=M*t/v-BM is the only possible complement weight at that order. Require W>S and apply (3) at C=W/M+B but with the actual sink mass sigma=S/M. Every leaf-sink core with exterior transits has two distinct uniquely represented extreme weights by the earlier A57 theorem; therefore absence of a second admissible weight excludes the whole family. For N<=10^7 all relevant orders t in the retained primitive-power test are <4096 since ell^2|M, but relaxing larger orders is also safe. For spiders additionally 27|M by A4.

Reproduced exact results:
* N=10^6 all ranks, 76 base families, 32 previous all-leaf families, three strengthened families with least masses 98,865 (q=n=2,L=4,sigma=2/5,t/v=12/5,I>=385), 131,769 (q=n=2,L=5,sigma=1/3,t/v=10/3,I>=1241), 620,289 (q=n=2,L=4,sigma=2/9,t/v=20/9,I>=14041). Since all possible M<=10^6 are covered, the first is the exact new arithmetic frontier for this test.
* N=10^7 all ranks, 116 base, 55 previous, four strengthened families (the additional one is 2,152,227 at q=8,n=2,L=5,sigma=1/3,t=10,v=1,g=3). Among binary n=2 profiles 192 have 9|M, 63 have 27|M; ZERO survive the joint test in either case.
* N=10^10 rank>=3, 143 base families, five previous all-leaf families, zero strengthened. No claim for unrestricted internal-sink cores at these thresholds.

## 5. Reproduction and status

Lean 4.36.0-rc2 local kernel, [ForestSinkBudget57.lean](../sims/ForestSinkBudget57.lean) `e41aac09e9e290b4943b23c9fd6e50f334cf4712`: 19 printed declarations, PASS, only propext, Classical.choice and Quot.sound, or no axioms; no sorryAx/native_decide. The key unbounded list theorem proves the marked/unmarked count split, exact degree excess split, mark budget, unmarked mass inequality and (6) after clearing denominators. In the formal model t is the numerator of C, a=r*gv, k=gv, and scaled masses are multiplied by gv. Their integrality follows from the actual good-block divisibility relation. The graph-to-face and cyclotomic residue bridges remain analytic dependencies; the finite numeric declarations check the cleared valuation sums, not the entire arithmetic census. Reproduced the exact imported A75 script by Git blob hash locally. Python diagnostics PASS 496 independent count-vector/explicit marking comparisons, four exact profile valuations, and independent direct M,L,S inversion (85,115 raw triples, zero survivors through M=3000). All decisions exact; seeded diagnostic samples are supplementary, not completeness premises.

Commands: `lean ForestSinkBudget57.lean`; `python forest_sink_budget57.py 1000000 --diagnostics --joint-binary`; `python forest_sink_budget57.py 10000000 --joint-binary`; `python forest_sink_budget57.py 10000000000 --min-rank 3`.

Remaining genuine obligations: the new first no-exterior or internal-sink composite profiles, nonsibling residues, and three-leaf binary t=6 exception. Independent analytic review and scoped novelty remain pending. No new complete original solution or internal verification claim.
