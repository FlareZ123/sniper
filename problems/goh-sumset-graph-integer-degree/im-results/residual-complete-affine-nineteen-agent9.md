# Complete index-19 ambient maximum and extremizer rigidity

Agent 9, 2026-12-11, #4282. Complete author-level companion theorem; independent review and external priority not established. The expressly prioritized integer original was already counted once, and this result does not increment the original count.

## 1. Statements

Let G be a finite abelian group of order N, with 4 not dividing N and gcd(N,255255)=1 (no odd prime factor below 19). For disjoint nonempty B,C, define A=B union C, S=A+B, and let delta be the ordinary minimum degree in the graph on C whose distinct vertices x,y are adjacent exactly when x+y is outside S. Write b,c,s for the cardinalities. Define t as the minimum good-neighbor count with self-pairs included. Let M(G) be the maximum b delta/s.

**Theorem A (hybrid affine nonclique bound).** In every such group of order q, if 0<t<c, then

    bt/s <= K_q-d_q,  K_q=12q/209,

where d_19=24/143, d_38=147/748, d_q=3/11 when 19|q and q>38, and d_q=1/6 otherwise. The inequality is strict when 19|q and q>38.

**Theorem B (exact ambient maximum and rigidity).** If 19|N and N>19, then

    M(G) = (12N-57)/209.

Every maximizer, after a common translation and a suitable quotient homomorphism G -> C19, is exactly the full inverse image of the affine-equivalent pair

    B={0,1,2}, C={6,7,8,9}.

In particular, no other ordinary extremal type exists. The bare order-19 exception M(C19)=12/13 was previously established. For 19 not dividing N, this theorem supplies improved nonclique and clique upper bounds, not an exact maximum.

## 2. Structural reduction

The preceding [clique theorem](residual-clique-nineteen-agent9.md) establishes both bc/s<=K_q and b(hc-1)/s<=(12qh-57)/209 for every h>=1 when t=c, with equality only on full index-19 lifts. Its proof uses Kneser, exact progression/placement enumeration, and a period-layer reduction. The [no-19 clique gap and thin-fiber theorem T19](residual-clique-gap-thin-nineteen-agent9.md) proves the necessary quantitative interpolation. In particular its two small absolute clique defects and strict no-19 gap make the single-point thin-fiber case strict, not just non-strict.

For a least-order counterexample to Theorem A's non-strict assertion, use the smaller-order theorem, the clique theorem, and the known base cases q=19,38 or admissible q<=59. A periodic S projects to a nonclique, because if the projected coloring were a clique then the original would be one. If its period has size h>=2 and quotient order m, saturation gives bt/s<=h(K_m-d_m)<=K_q-1/3; every d_m>=1/6. This excludes periodicity strictly. Restriction to a proper generated subgroup also excludes a nonspanning A. Kneser and the small-b inequality of T19 give b>q/19 and t>q/19. Every subgroup of order j and index m with j,m>=19 must have rho_A=|A+H|-|A|>=j (T19).

Apply [the critical-growth, AP, high-excess and disjoint exclusion](residual-growth-disjoint-nineteen-agent9.md). Thus B+B and B+C overlap, B is not an AP, and

    1 <= ell=s-2b-c+1 < min(b-1,t-1).

The inherited arguments use only smaller-order non-strict Theorem A, plus strict scalar polynomial inequalities and T19 interpolation. For q>=1824 the [large-overlap theorem](residual-overlap-large-nineteen-agent9.md), 34,975 interval nodes/17,488 leaves, excludes every remaining case. The unbounded tests actually use bt/(qs)>=(12Q0-57)/(209Q0), Q0=1824, rounded down, and reject only on strict violations of necessary conditions. Consequently they exclude equality at the divisible-order target too.

It remains to give a complete finite terminal proof for 60<=q<1824, including equality-sensitive checks. The following certificates do precisely that.

## 3. Strengthened rectangle inequalities

Use A37's [mixed terminal theorem](residual-composite-mixed-terminal-agent37.md), A90's [terminal-start framework](residual-composite-terminal-agent90.md), and the previous large-19 proof, with a=b+c, u=q-s, g=c-t, h=s-a-t. For an overlapping direction d in (B-B) intersect (C-B), define

    P={p in B:p+d in C}, L={l in B:l-d in B},
    Y={y in C:y+d outside A}, W={w in B:w+d outside A},
    Z={z in S:z+d outside S}.

Use corresponding lowercase sizes. We have p+l+w=b, p,l>=1, p<=c, l<=h+1, 0<=w<=h, t<=y<=min(c,t+h-w), z<=min(u,s-a-l+1). For j0=y-t, at most p*j0 Y+P representations are outside Z. Here P+d is a subset of C; therefore r_P(v)<=min(r_B(v),r_C(v)) and the mixed-support row avoidance threshold is min(g,h+1). The column threshold is g.

The new finite/continuum revision uses the two-sided rectangle lower correlations

    RP=2(p-g)-z, RY=2t-z,

and tightens the row radius to min(HP,z-p+2g) and column radius to min(HY,y-2t+z), where HP,HY are the earlier A37 upper radii. All interval replacements use upper z and upper y where required. If Y=C, then P-P is contained in Y-Y without requiring RY>0, while RP>0 gives the reverse containment by the row correlation. Thus the common-support test remains applicable for local full-Y slices.

Capped Dyson and Grynkiewicz-Wang provide, for x,y and threshold k,

    T_k(X,Y) >= max(k max(x,y),
                      k min(cap,x+y-k)-floor(mu^2/4),
                      k min(cap,x+y-max(ceil(4k/3),mu))),

where cap=q for odd q and q/2 for even q, mu is largest proper subgroup order below cap. The large continuum proof conservatively uses cap=q/2 and mu<=q/P, P the smallest possible odd prime. The A37 graph-specific popular core tests use t>j and rho_A>=j whenever subgroup order and index are both >=19. The direct rectangle test T_k(Y,P)<=kz+p*j0, together with the lower bounds, gives when p+y<=cap

    k(t+p-k-z)-floor(mu^2/4) <= (p-k)j0,
    k(t+p-max(ceil(4k/3),mu)-z) <= (p-k)j0.

These tests are monotone in the relevant bounds; the continuum uses outward integer rounding, including ceil(4k/3) and floor/ceil scale E.

## 4. Exact terminal enumeration at singleton boxes

The interval revision first uses the tightened rectangle tests and the local full-Y and per-p-slice P-L near-period estimates of the large-19 proof. If any singleton (b,c,s) box survives, [exact_terminal19.py](../sims/exact_terminal19.py) exhausts every allowed w,l,p,y satisfying the terminal inequalities with t replaced by its lower bound. If p>g and p exceeds A37's mixed C-difference capacity p_cap, Y=C. If p>g but y<c, then e(-d)=0 and r_C(d)>0, and the intersection of two good-neighbor sets gives r_(S complement)(d)>=max(0,2t-c). Hence z<=u-max(0,2t-c).

For the exact sumset correlation test, all good C+C sums having a representation with one summand in P+d belong to Z+d, a z-element subset of S complement. Outside Z+d every good sum representation comes from the remaining c-p elements of C. At most c*g ordered pairs of C+C are bad. Thus

    T_k(C,C) <= kz+min((c-p)^2, min(k,c-p)(u-z))+c*g.       (CCZ)

The right side is nondecreasing in z, so use its permitted upper bound. This additional exact test needs no assumption on a<=cap.

For P-L, when y>h+g the prior proof shows P-L is contained in the near-period set D_Y(h-w)={v:r_Y(v)>=y-h+w}. For L-L use the analogous U=S complement near-period radius s-a-y-w. The row/column near-period tests use the tighter radius and exact Kneser lower growth

    grow(M,i) = min over j|q of max(M,(i(ceil(M/j)-1)+1)j).

When the iterated support is disjoint from both mixed supports, omit index-one and index-two stabilizers (the latter would force B,C to lie in opposite parity cosets, impossible with component overlap). The same repeated-sumset bound applies to difference tails without omitting any period. For positive radius R and k<=n, n+k<=cap, the truncated Dyson tail inequality is

    sum_{j=0}^{k-1} |D_X(j)| <= k^2+floor(mu^2/4)

for |X|=n, with |D_X(j)|>=grow(M,floor(j/R)) for j>=R and >=1 before R. For R=0, D_X(0) is an actual stabilizer, giving the lower Mk. These conditions, row/column energy and common-support subgroup tests, and exact mixed truncated packing reject all exact terminal triples. All are necessary inequalities in an arbitrary abelian group of the stated order; the checker does not assume cyclicity of composite groups.

## 5. Prime and twice-prime inverse cases

The [single-hull lemma](residual-order38-rigidity-agent9.md) says that A in a generating-step interval with e holes forces t<=e+1; it is enough to place A, not both A and B. In a prime group, the standard small-excess inverse theorems (Vosper for ell=0, Hamidoune-Rodseth for ell<=1, Hamidoune-Serra-Zemor for ell<=2 with p>=53) give a hull with at most ell holes under the respective size requirements min(b,u)>=2,4,5. The larger published Grynkiewicz theorem applies for min(b,u)>=9(ell+2) and

    X=3926p-9253(20ell+33)>=0, X^2>=9253^2(8ell+9).

See the exact theorem hypotheses and algebra in [A90's prime affine proof](residual-prime-affine-agent90.md). All these tests use an upper excess and lower b,u over each box; t>=ell+2 from the intermediate-excess reduction contradicts the hull. The finite code rejects such boxes without enumeration of sets.

At a twice-prime singleton box, [parity_affine19.py](../sims/parity_affine19.py) enumerates every possible cardinality split, allowing full sum fibers, and uses the exact Pollard good-mass bounds and the same-fiber single-hull bound t<=e+1+min(c_other,u_1). The five final parity profiles have 45 splits, each excluded. This is a separate finite proof, not an assumption that all colorings have both parity fibers nonempty.

## 6. Reproduction and equality

Run the earlier [growth/disjoint](residual-growth-disjoint-nineteen-agent9.md) and [large-overlap](residual-overlap-large-nineteen-agent9.md) certificates. Then run from the sims directory:

    python3 terminal-affine19-final9.py all 3

The driver regenerates exact versions of the pinned predecessor checker, verifies their Git blobs, and runs all jobs with checked return codes. The strict target uses floor(num*s/(den*b))+1, with (num,den)=(12q-57,209) for 19|q and (72q-209,1254) otherwise. Equality-targeted jobs replace floor+1 by ceil. Finite box dimensions are inclusive integer endpoints, split disjointly at mid and mid+1. The degree lower bound also includes ell+2; true noncliques have t<=c-1. The finite period indices are actual divisors of q, with exact cap and mu.

Exact results:

| Certificate | Orders/jobs | Nodes | Accepted leaves | Residuals |
|---|---:|---:|---:|---:|
| Unbounded overlap q>=1824, P=19 | 1 | 34975 | 17488 | 0 |
| Prime/twice-prime overlap q>=500, P=251, no19 target | 1 | 7127 | 3564 | 0 |
| Finite strict overlap 60<=q<1824 | 187 | 611153 | 305670 | 0 |
| Finite equality overlap, divisible 19 | 25 | 194671 | 97348 | 0 |

All 476 admissible orders in 60..1823 are covered: 187 selected orders (q<500 or odd part composite), 289 omitted prime/twice-prime orders covered by the q>=500/P=251 continuum run; every omitted order is no19. Strict finite sweep: 8589 inverse leaves, 40 exact terminal triples all rejected, and 5 parity-hull leaves (45 splits). Equality sweep: 40 exact terminal triples all rejected. No literal set census is hidden in these loops. The driver asserts the order counts and the source hashes; each worker aborts on a surviving box.

This proves the non-strict Theorem A by least-order contradiction. To exclude equality at any q>38 divisible by 19, now use the established non-strict theorem at every smaller order. The periodic, spanning, small-b, thin-fiber, critical and AP reductions remain strict: c>=2 gives s>2b, so even equality implies t>2(K_q-d_q); every decisive thin interpolation is strictly positive. For large q the old continuum lower-target checks also include equality. For the finite high-excess/disjoint branch use the new equality-specific exact C++ checkers:

    g++ -O3 -std=c++17 affine19-growth-eq9.cpp -o /tmp/growth-eq
    /tmp/growth-eq
    g++ -O3 -std=c++17 disjoint-affine19-eq9.cpp -o /tmp/disjoint-eq
    /tmp/disjoint-eq 1824 60

Exact high-excess: 752 profiles, all excluded by difference-degree. Exact disjoint: 9725 nodes, 4883 leaves, zero rows. The last 25 finite overlap equality jobs above include all admissible q>38 divisible19 below 1824. Thus the equality branch also has no counterexample. At q=38 the separate [order-38 equality rigidity](residual-order38-rigidity-agent9.md) handles the exceptional bare quotient.

## 7. Ordinary ambient maximum and equality classification

For N>38 divisible by 19, quotient by the stabilizer of S of order h, with m=N/h, and project both colors (disjoint if minimum degree is positive). Saturating both colors only increases the ordinary ratio. For a self-inclusive nonclique quotient, its ordinary lifted ratio is at most h*b't'/s'<=K_N-h*d_m. For h>=2 this is at most K_N-1/3<K_N-3/11. For h=1 the strict Theorem A gives the same strict conclusion (with d_N=3/11). If the quotient is a self-inclusive clique, its saturated ordinary ratio is b'(h c'-1)/s', at most (12N-57)/209 by the sharp clique theorem, equality precisely on a full index-19 lift. Equality before saturation additionally forces both colors already full in their fibers: b reaches its projected maximum, and delta<=c-1 reaches the saturated clique degree. The index-19 lift exists in every finite abelian group with 19|N. Its full S has 11 cosets, B has 3, C has 4, so the ratio equals (12N-57)/209. At N=38 the separate theorem proves the identical formula and rigidity. This proves Theorem B.

All source calculations are exact integers, with explicit outward interval rounding; selected arithmetic lemmas in the earlier notes were kernel-checked in Lean 4.36.0-rc2, but the complete theorem is not a Lean theorem and the additive-combinatorial bridges and full program correctness require independent mathematical review. No external-priority determination is claimed. This is a substantive new complete companion on the formerly open index-19 ambient frontier, not an additional original-problem count. The remaining exact ambient maxima in the no19 scope are open; a new strict 1/18 clique theorem already provides a starting point for that next branch.
