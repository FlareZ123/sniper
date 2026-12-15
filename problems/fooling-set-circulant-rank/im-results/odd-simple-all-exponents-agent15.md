# Exact rational circulant rank for every odd three-prime order with a simple factor

Agent15, 15 December 2026. **Complete author-level analytic companion**, pending independent mathematical and external-priority review. This theorem closes the intermediate simple-prime gap between the previous mixed-totient and largest-simple results. It makes no new original-question count.

## Theorem

Let p,q,r be pairwise distinct odd primes and a,b>=1. Put E=p^a and F=q^b. Then

    R_Q(r E F) = min(r E+F-1, E+r F-1, E F+r-1).

Here R_Q is the minimum rank of a normalized rational circulant fooling-set matrix. The signed-integer CRT construction achieves every two-factor split bound (choose a delta function on one factor minus a 0/1 skew selector on the other). Thus the theorem includes every odd cyclic order with exactly three distinct prime divisors and at least one exponent one, without any restriction on the other exponents or on prime sizes.

Dependencies: Agent36's [single-repeated result](repeated-prime-three-agent36.md), blob 3f6eff3984d9041b5c9492a7b70b1e3cb2afe175, and [structural allocation lemma](small-odd-prime-repeated-agent36.md), blob af470b269e98104cf768fbe5310bab3dd929884e; Agent15's [mixed-totient argument](odd-simple-small-product-agent15.md), blob 61a2009aaa0d5e9950f48246f8705327fa1dd9ef, and [largest-simple argument](odd-largest-simple-agent15.md), blob dd024819a8a5d68c0386b88c12f6542b82d94370. We explicitly justify applying their support-counting inequalities to a formal multiplicity parameter, rather than pretending that a function on one cyclic group is also defined on another.

## 1. Fourier setup and formal reweighting

The normalized rational fooling function f on C_r x C_E x C_F satisfies f(g)f(-g)=delta_0(g). Its Fourier support is a union of complete exact-conductor blocks by cyclotomic Galois invariance. Write S_0, S_1 for the sets of pairs (d,e), d|E,e|F, active at respectively trivial and nontrivial r frequency. Put

    N = sum_(d,e in S_0) phi(d) phi(e),
    M = sum_(d,e in S_1) phi(d) phi(e),
    W(t) = N+(t-1)M.

Then rank_Q(f)=W(r). W(t) for a formal integer t>=3 is only a weighted count of the actual support, not a rank on C_t. The full Fourier support of f(g)f(-g) implies that every target frequency is covered by a sum of two support frequencies. Unequal orders in any prime-power coordinate force the maximum order of the sum; equal orders permit any order up to that common order. In the actual r coordinate, a nontrivial target needs at least one nontrivial source, and a trivial target can be covered by two trivial or two nontrivial sources. All these necessary support implications persist unchanged in W(t). So do subgroup restrictions on the E,F coordinates, because they do not change r strata. In any projected fibre, count distinct base frequencies with weights 1 and t-1 for their two possible r strata; this preserves every support inclusion and every nonnegative surplus from the original argument.

The structural allocation lemma (Agent36, section 2) is also invariant in this sense. For an actual restriction on C_r x C_U x C_V without U-V interaction:

* Every positive conductor of each axis has at least one stratum, and the joint mean has at least one.
* If every positive conductor of both axes has its nontrivial r stratum, the reweighted allocation is at least (t-1)(U-1)+(t-1)(V-1)+1.
* If any U conductor is pure-only (its trivial stratum present, nontrivial absent), every positive V conductor has both strata. If all U conductors are pure-only, both mean strata are present. Otherwise an additional nontrivial stratum on U beyond its one-copy baseline contributes at least (t-2)phi(d)>=t-1, and the mean gives one more. The reweighted allocation is therefore (U-1)+t(V-1)+t. Exchange U,V for the other possibility.

The proof of these structural statements uses the actual r, and is not being reinterpreted for a fictitious group. The resulting three allocation types (u,v,c)=(1,t,t),(t,1,t),(t-1,t-1,1) and the pure-only trigger are valid for every t>=3. In particular lifting an actual subgroup restriction in E from E/H gives u(E-H) high weight, v(F-1) low weight and c extras; any maximal interaction at (H,e), e>1, adds at least (phi(H)-1)phi(e) above the one-per-fibre baseline. Extras are distinct projected modes, so this payment does not count them again.

## 2. First endpoint: W(5) >= min(5E+F-1,E+5F-1)

We may take a,b>=2 (the remaining cases are the known single-repeated/squarefree results). For this endpoint only order the underlying primes p<q and put A=phi(E), B=phi(F), T=min(5E+F-1,E+5F-1). The bound 5<=(p-1)(q-1)-1 holds even if the actual simple prime is 5, p=5, q=5, or t is not coprime to E,F; t is not a group order. We use the elementary inequalities from sections 2–5 of the mixed-totient argument with its scalar r replaced by t=5:

    AB >= 5E+F;
    A(q-1)+B(p-1)+4 min(A,B) >= T;
    (q-2)A >= 5E/q;
    (phi(C)-1)B >= 5C-1  (C>=p a power of p);
    4(E-H)+4(F-1)+1 >= T  (H<=E/p);
    T-5(E-H)-F <= min(5H-1,5F/p-1),  3B >= 5F/p.

The penultimate inequality and deficit cap hold also with axes exchanged. All these are purely arithmetic inequalities; no assumption on actual r is used. We restate the support argument to exclude any hidden change of group. An interaction means d,e>1 in either S_0 or S_1. Let H,K be the largest E,F conductors of interactions, or 1 if none. If there are no interactions, the preceding reweighted allocation suffices. If both top conductors occur in interactions, either a joint top block pays AB, or choose distinct top blocks with basic weights A(q-1), B(p-1). To cover a target with both top conductors and nontrivial r frequency, some E-top or F-top block has nontrivial r stratum. It either contributes at least 4 min(A,B) as a third block, or contributes this as surplus over one of the chosen basic weights (other-axis totient >=2, and 3*2>=4). Thus the first two inequalities suffice.

If E-top but no F-top interaction exists, take the actual F-cut at K<F. The reweighted (1,5,5) allocation is paid by K-1; the (4,4,1) allocation suffices without surplus. For (5,1,5) on (F/K,E), the deficit after 5(F-K)+E is <=5E/q-1, paid by the E-top interaction's excess >=(q-2)A.

Otherwise H<E with an interaction (so H>=p). On the E-cut, the easy (1,5,5) branch is paid by H-1 and (4,4,1) suffices. In the remaining (5,1,5) branch retain high weight 5(E-H) and a low baseline F, counting at least one mode above every F frequency including zero. The deficit is <=min(5H-1,5F/p-1). For a low original block (d,e) of r weight w=1 or 4, its surplus over that baseline is at least (w phi(d)-1)phi(e), additive across distinct selected blocks even with overlapping projections.

If some F-top block has nontrivial r stratum it pays at least 3B, enough. If not, let C<=H be the maximum E conductor of F-top blocks (at least one such block exists by cover). If C=1, no F-top interaction exists, so take the F-cut at K<F: its highest F/K conductor is pure-only on r, forcing (1,5,5) on (F/K,E). Its ordinary K-1 surplus pays the bound. If C>=p, the chosen F-top block pays >=5C-1. For each power d with C<d<=H, the target (d,nontrivial r,F) must be covered by a trivial-r F-top block with E conductor <=C and a nontrivial-r block with E conductor exactly d. The latter is low and pays >=4 phi(d)-1. Also select an H-maximal interaction; its surplus is >=(q-1)(phi(H)-1). If it is the H-cover block itself, its larger F multiplicity k>=q-1 pays both, since (k-1)(4 phi(H)-1)>=(q-1)(phi(H)-1). For H=p^j,C=p^i the total is >=5C-1+4(H-C)-(j-i)+(q-1)(phi(H)-1) >=5H-1, using (q-1)(phi(H)-1)>=H+j for H>=3 (q>=5, phi(H)>=2H/3, j<=H/3). This exhausts the support alternatives and proves the first endpoint.

## 3. Second endpoint: t=F-2, with E<F

From now on interchange E,F as necessary to have E<F, not necessarily p<q. Write g=F-E>=2 (both odd and coprime). We seek W(t)>=tE+F-1 for t=F-2, except for one controlled two-unit deficit when M<E. Necessarily S_1 is nonempty.

Use the weighted cross-cover lemma from the largest-simple proof: if two sets U,V of conductor levels in a prime-power order L=s^c cross-cover every target level, their total totient weight is >=L+1. In fact if their largest common conductor is J=s^j>1, every conductor above J belongs to their union, while J is counted twice. Thus the bound improves over L+1 by (s-2)s^(j-1)-1. If one set also contains the trivial conductor, add one more. This elementary argument applies to the actual Fourier support, regardless of formal multiplicity.

### 3.1. S_1 supported on the smaller axis E only

In this case M is the weight of the E conductor set U of S_1. For each positive F conductor e, a target with F conductor e and nontrivial r stratum must use one S_1 block on E and one S_0 block in row e. Their E conductor sets cross-cover all E targets. Each such row costs at least E+1-M in S_0 weight, hence altogether >=(F-1)(E+1-M).

Let J be the largest E conductor among S_0 blocks with positive F conductor (take J=1 if there is no interaction). Restrict E to J*C_E. All S_0 interactions collapse and S_1 is supported on E only. The restricted function is additive across C_r x C_(E/J) and C_F, both nontrivial odd coprime groups. The normalized additive rigidity lemma (delta minus skew selector, with nonzero mean) implies every base frequency on the first factor is active, including the mean. At trivial r and trivial F, lift all high E frequencies from the restriction, of cost E-J, and at least one low block for the mean. This gives

    W(t) >= (t-1)M + (F-1)(E+1-M) + E-J+1,
    W(F-2)-((F-2)E+F-1) >= 2(E-M)-(J-1).          (1)

Here M<E is assumed (if M>=E the first endpoint will suffice). If J=1 we are done. Otherwise J=pL with L>=1. If U lacks J then E-M>=phi(J)=(p-1)L and 2 phi(J)>=J-1. If U contains J, choose a positive F row e with E conductor J in S_0. Its largest common conductor with U is J by maximality. The improved cross-cover weight in that row contributes at least (q-1)((p-2)L-1) above the previous bound. If U contains the trivial conductor it instead contributes at least (q-1)(p-2)L>=pL-1. If U lacks it then E-M>=1 and

    2+(q-1)((p-2)L-1) >= pL-1,

since at L=1 the difference is (p-3)(q-2)>=0, and the slope is (q-1)(p-2)-p>=0 for distinct odd primes. Thus (1) is nonnegative after the extra row payment.

### 3.2. S_1 supported on the larger axis F only

The one-axis estimate of the largest-simple proof, with E,F swapped and simple-prime weight formal, is

    W(t) >= (t-1)M+(E-1)(F+1-M)+F-J+1,

where J is the largest F conductor in S_1. For t>=E+2 it is >=EF+t-1: the difference is (t-E)(M-1)-(J-1)>=0, using M>=phi(J) and 2(phi(J)-1)>=J-1 for J>1, and the J=1 case directly. Since t<=F, EF+t-1>=tE+F-1. The only other endpoint is F=E+2, t=E, where the displayed bound is >=EF-2 and exceeds tE+F-1 by at least E-3. If S_1 consists only of the trivial pair either one-axis case applies.

### 3.3. S_1 has positive projections on both axes

Let H,K be the largest E,F conductors represented in S_1 and A,B the sums of positive projection weights on E,F (excluding conductor 1). Thus A>=phi(H), B>=phi(K), A<=H-1, B<=K-1. Define P=KA+HB-HK. We have the strengthened bound

    P >= A+B+1.                                          (2)

Indeed up to swapping H,K (and A,B), the underlying prime of K is >=5, so H>=3,K>=5, A>=2H/3, B>=4K/5. Then 15(P-A-B)>=7HK-10H-12K=7(H-3)(K-5)+25(H-3)+9(K-5)+15>=15.

The rectangular count of the largest-simple proof is independent of the simple-prime multiplicity: every high/high S_0 block (d>H,e>K) is forced by cover of a nontrivial r target; each high E row has low-F weight >=K-B by cross-cover, each high F column has low-E weight >=H-A. These are disjoint regions. A positive-positive block of S_1 has product weight >=the sum of its two positive totients plus one, since the primes are distinct odd. So M>=A+B+eps, where eps=1 if S_1 contains (1,1) or a positive-positive block, eps=0 otherwise. In the latter case S_1 is just a union of positive pure-axis blocks and M=A+B. We obtain

    W(t) >= (E-H)(F-K)+(E-H)(K-B)+(F-K)(H-A)+(t-1)(A+B+eps)
          = EF+P+(t-1-F)A+(t-1-E)B+(t-1)eps.

At t=F-2 the gap from tE+F-1 is therefore >=

    (F-3)(eps-1)+P+2(E-1-A)-A+(g-3)B.                  (3)

If eps=1, (2), A<=E-1 and g>=2 prove nonnegativity. Otherwise (3) equals

    P-A-B+E-1-2A+(g-2)(B-1).

If H<E, A<=H-1<=E/3-1, which suffices by (2). It remains to take H=E. Write C=E-1-A>=0; since A>=phi(E), C+1<=E/p<=E/3. The lower bound (3) now simplifies to

    (F-3)(B-1)-(E-1)-K+(3-K)C.                           (4)

If K>=5, then B-2>=2K/5: for q>=5 use B>=4K/5, and for q=3 use K>=9 and B>=2K/3. Since F>=E+2, (4) is at least

    (E-1)(B-2)-K(1+C)
       >= 2K(E-1)/5 - KE/3 >=0  (E>=9).

If K=3, necessarily q=3 and B=2; expression (4) is exactly g-5. We have an additional low/low S_0 block not counted by the rectangle: restrict x to 0 in C_E, and z to 3*C_F. Every S_1 block becomes constant in the base variable since all are positive pure-axis and the largest F conductor is 3. The restricted function is additive across C_r and C_(F/3). The second factor is nontrivial since F>E>=9. Its nonzero joint mean forces a trivial-r original block with F conductor <=3, i.e. in the uncounted low/low rectangle (H=E,K=3). Thus (4) improves by at least one, to g-4. If g>=4 this suffices. If g=2 we have a deficit of at most two at the endpoint, and the actual simple prime r<F must satisfy r<=F-4=t-2: it cannot equal the composite E=F-2. This is precisely the gap for which the strict M<E hypothesis supplies the missing two units.

## 4. Finish by affine interpolation

The cases a=1 or b=1, and r=3, are covered by the cited Agent36 results. Thus a,b>=2, r>=5. Take E<F by interchange. If r>F, the largest-simple theorem gives EF+r-1, the minimum split. If r<F then r<=F-2, and the minimum split is rE+F-1 (r=F is impossible). The deficit function

    D(t)=W(t)-(tE+F-1)

is affine with slope M-E. If M>=E, D(r)>=D(5)>=0 by section 2. If M<E, D(r)>=D(F-2) by section 3. That endpoint is nonnegative except possibly the K=3, H=E, eps=0, F-E=2 case, where D(F-2)>=-2 and r<=F-4. Then D(r)=D(F-2)+(F-2-r)(E-M)>=-2+2=0 since E-M is a positive integer. No other cases remain. This proves the matching lower bound for all actual primes and exponents.

## 5. Formal core and novelty scope

The local module AllOddSimple15.lean establishes the three affine interpolation inequalities; strengthened overlap inequality; both one-axis payment alternatives; endpoint rectangle, pure and mixed identities; proper and top endpoint bounds including the K=3 deficit. Nineteen named declarations were checked by Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, followed by leanchecker, with standard axiom reports only. This complements the earlier largest-simple and mixed-totient modules. The Fourier reduction, support classification, weighted projection bridge and use of prior structural lemmas remain analytic, not fully Lean-formalized.

This resolves the full odd three-prime simple-factor rational problem, including the previously uncovered intermediate regime. It supersedes the size restrictions of the two prior theorems and all fixed-exponent versions in this regime. It does not settle the odd three-prime all-repeated unequal-exponent problem or arbitrary real circulant rank, and does not increase the count of original solved questions. Independent review, including external priority, remains necessary.
