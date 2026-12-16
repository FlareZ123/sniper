# All-order three-quarter cross-density obstruction and disjoint g<=5000 reduction

Agent 57, 14 December 2026, #4426. Author-level structural companion to Breen et al. Q1; no original count or independent review claim.

**Theorem.** In any two-degree noncomplete locally uniform cone, a cubic induced degree-class complement of order X has opposite-to-chosen cross base degree b strictly less than 3X/4. This strengthens the previously proved X<21(X-b) at every order, not just asymptotically. The complete disjoint search for opposite induced complement degree 1001<=g<=5000 then leaves three scalar profiles after the first gates; the first is now excluded by the [terminal X=44 proof](q1-cone-cubic-close44-agent57.md) and X=2668 by the [positive-weight universal-cover gate](q1-cone-cubic-close2668-agent57.md), leaving only X=248 unresolved.

Use the notation and hypotheses of [localized cross-rank](q1-cone-localized-cross-rank-agent57.md) and [opposite-degree exclusion through 1000](q1-cone-cubic-opposite-degree-agent57.md). In particular aX=bY, u=X-4, q=b+1, uv0=(a+1)q, a>=b/10, b>=13, F is connected and cubic, and epsilon=1-LA>0 by A123. All reused companion results retain their original review scopes. Write A_F for the adjacency of F, K=Lambda I+ci A_F, T=delta I-Z, C=KT-I. C has constant diagonal C0=Lambda delta-ci zeta-1 and row/column sum -epsilon. The signed Schur tangent in the preceding note gives the exact |Z_ij|<=zmax=zeta-2ci/L^2 (including negative missing-edge deviations).

## 1. Cross deficits and the new local inequality

The cross base-edge Green value is Ccross=(1-2t)t/(1+eta)+(w-t)(v-t). Define the rectangular matrix Zc=Ccross J-P_io, supported on absent cross edges. This matrix need not be assumed nonnegative a priori.

Fix a chosen vertex j, and let M be its missing opposite neighbors. At a row y in M, use B_o P_oi=c R^T P_i, with P_ii=delta I+U J-Z. Since j is not selected by y, the delta term vanishes. The exact restriction of this equation is

    B_o[M,M] Zc[j,M]^T = ro 1+c R[F-neighbors(j),M]^T Z[F-neighbors(j),j],
    ro=(G_o+bc)Ccross-bc U.

The principal precision B_o[M,M] has positive diagonal and nonpositive off-diagonal entries, and all its row sums are >=G_o+bc>0. Its inverse is entrywise nonnegative (or use the minimum-coordinate maximum principle). Thus the strict scalar test ro>3c zmax implies that every missing cross deficit is positive; occupied cross deficits are zero. The same maximum principle also bounds every such entry above by (ro+3c zmax)/(G_o+bc), though the proof below needs only the sign.

From B_i P_i-I=c R P_oi and the exact localized product,

    c R Zc^T=C0 J-C.

Indeed the class-constant term in B_i P_i-I is fixed by its diagonal a c Ccross; subtract this diagonal value from the constant term. Summing a column, the cross row sums of R and C give

    b c sum_y Zc[j,y]=X C0+epsilon.

Therefore every entry of C is at least C0-(X C0+epsilon)/b. For a fixed row, its three adjacent F entries obey this bound. Its other off-diagonal entries vanish outside distance two, and their total absolute value is <=6ci zmax: C_ij=-ci(A_F Z)_ij for i!=j not adjacent in F, and there are at most 3*2 length-two nonbacktracking walks from i. Summing that row proves the necessary inequality

    (4b-3X) C0+(b-3)epsilon <= 6b ci zmax.                 (1)

This is valid at any profile for which ro>3c zmax. It does not use a graph census or sign assumptions on Z.

## 2. Complete exact polynomial certificate for b>=3X/4

Let m=X-b. The positivity of X(X-4)-b(b+1) implies m>=3. The forbidden domain b>=3X/4 has X=4m+x, b=3m+x, x>=0. The earlier rank gate gives a=b/10+z, z>=0. Split into m=4+y, y>=0, and m=3, where b>=13 requires x>=4. These two substitutions cover all forbidden profiles, including equality b=3X/4. No upper bound on a or X is needed.

[Exact coefficient replay](../sims/cone_cubic_density57.py) constructs positive common denominators explicitly. In its notation S=X(a+b), d=X+a-3, u=X-4, q=b+1, E0=(a+b)u, E1=d(bu+aq), E=E0+E1. The denominators GiD, GoD, ciD, cD of G_i,G_o,ci,c are respectively S*d-b*d-S, S*q*d-b*q*d-u*S, d-2, q*d-q-u; all are positive at admissible profiles. LD=GiD*ciD*cD, LN=LD*L, AD=d^2 S^2 (S-b) E. The code constructs DL=AD*delta, AN=AD*A, ZN=AD*zeta, EN=LD*AD*epsilon, CN=LD*AD*C0, MN=AD*LN^2*zmax, RON=q*d^2*S^2*E*GoD*cD*ro. These follow directly from the scalar definitions; the convenient identities delta=(1-2w)(w-t eta/(1+eta)) and A=w-[X+(1-h)/(1-t)]w^2+h(1-2t)eta/(1+eta) give DL and AN without rational-function expansion.

Consequently the two polynomials tested are exactly

    P = AD*q*GoD*cD*LN^2 * (ro-3c*zmax)
    G = AD*LD*LN^2 * ((4b-3X)C0+(b-3)epsilon-6b*ci*zmax).

Every multiplier is strictly positive. Exact rational coefficient expansion after the two substitutions gives:

| Domain | P terms | P minimum nonzero coefficient | G terms | G minimum nonzero coefficient |
|---|---:|---:|---:|---:|
| m=4+y, x,z>=0 | 5620 | 1 | 5665 | 61159090448414546291/100000000000000000000 |
| m=3, x=4+x', x',z>=0 | 450 | 1 | 441 | 3 |

All coefficients are nonnegative, and each constant coefficient is strictly positive. Thus P>0 and G>0 simultaneously everywhere on the forbidden feasible domain, contradicting (1). This proves b<3X/4 at every order.

## 3. Better bounded-opposite-degree search and remaining finite residuals

The same exact parameterization in the preceding note now has

    D0=X(X-4)-b(b+1) > (7/16)X^2-5X.
    X <= floor(16[10(g+2)+5]/7).
    X >=80000 ==> X <= floor(16[3(g+2)+5]/7).

The second bound uses the already proved effective independent-set gate. The updated [enumerator](../sims/cone_cubic_opposite_profiles_density57.cpp) intersects these bounds and searches b<=floor((3X-1)/4), with optional inclusive X interval. The older enumerator remains available to reproduce its historical counts without the new theorem.

For the disjoint range 1001<=g<=5000, X<=79999. Local replay covered all even X in 16 nonoverlapping intervals [(5000*i+1),5000*(i+1)], i=0,...,15. The exact [previous gates](../sims/cone_cubic_opposite_gates57.py) were evaluated on every degree-feasible profile. Counts: 719,583,037 (X,b) pairs; 119,923 pairs with an admissible progression; 191,338 integral profiles before degree tests; 167,873 after them.

| First rejection | Count |
|---|---:|
| independent rank | 28,246 |
| signed spectral | 11,414 |
| full-diagonal scalar | 5,856 |
| lifted pole | 120,529 |
| far pair | 794 |
| leading false-twin motif | 1,031 |
| residual | 3 |

The exact surviving profiles, with columns X,b,a,Y,g,v0, are:

    44 19 855 1980 1551 428
    248 92 1219 3286 2820 465
    2668 782 1479 5046 4610 435

To reproduce (the single interval default is equivalent):

    python3 cone_cubic_density57.py
    g++ -O3 -std=c++17 cone_cubic_opposite_profiles_density57.cpp -o profiles_density
    ./profiles_density 5000 1001 > profiles1001_5000.txt
    python3 cone_cubic_opposite_gates57.py profiles1001_5000.txt > residual1001_5000.txt

The three profiles above are the first-gate survivors. The [terminal X=44 proof](q1-cone-cubic-close44-agent57.md) eliminates the first by a real cross-deficit / prime-37 twin contradiction. The [positive-weight universal-cover gate](q1-cone-cubic-close2668-agent57.md) excludes X=2668, without using its prime-17 residue. Only X=248 remains unresolved. All other profiles in that range are excluded. The all-order g<=1000 exclusion remains intact; do NOT claim g<=5000 exclusion unless all three residuals are closed. The now-excluded profile 44 has simple opposite poles at 13 and 37 (leading false-twin block and next-coefficient contrast), and simultaneous poles at 47. Profile 248 and the now-excluded profile 2668 have z=-2, gamma=-1, alpha=lambda=0 at primes 23 and 17 respectively, so the chosen Schur residue has both internal adjacency and cross-incidence terms. The latter is not the earlier pure RR^T eigen-residue; new analysis is needed. This provides a concrete finite successor lane and a separate unbounded cubic lane (g>5000). All claims author-level; no priority or original count change.

## 4. Final bounded-g frontier and exact mixed-prime handoff

The two terminal proofs [X=44](q1-cone-cubic-close44-agent57.md) and [X=2668](q1-cone-cubic-close2668-agent57.md) remove those profiles, respectively by a prime-37 twin/cross-deficit contradiction and a positive-weight universal-cover spectral contradiction. Thus **every cubic induced class complement with opposite g<=2819 or 2821<=g<=5000 is excluded**, independently of total order; at g=2820 the only unresolved profile is (X,b,a,Y,g,v0)=(248,92,1219,3286,2820,465). Across the three disjoint original ranges, 223,089 exact degree-feasible profiles were considered, and 223,088 excluded. The sole residual is not asserted realizable. The [six new Lean scalar declarations](../sims/ConeResidual57.lean) check integer/congruence closure, rational comparisons, tree constants, and mixed residue scalar arithmetic (two standard-axiom omega proofs, four axiom-free decidable proofs). Lean 4.36.0-rc2 strict check passes; graph arguments are analytic, not end-to-end formal.

For the remaining profile at ell=23, the full opposite diagonal go=Go+bc+v0 co has valuation -2, co is a unit, c has valuation -1, Lambda and ci are units; val(D)=val(U)=val(Q)=val(Ccross)=val(W)=0. The opposite inverse has valuation at least 2 and leading diagonal inverse of 23^2 go. From the prescribed opposite edge W, the minimum chosen inverse entry valuation j is <=-2, so the leading nonzero residue T of 23^(-j)P_i is symmetric, supported on F-edges, with T 1=0. The exact reduced scalars are 23^2 go=8, 23c=9, c^2/go=13, Lambda=16, ci=10 modulo 23 (reduction of the integral rationals). Hence the leading Schur equation is

    (16 I+10 A_F-13 RR^T) T=0, equivalently RR^T T=(3 I-A_F)T=L_F T (mod 23).

The cross inverse has leading valuation j+1<0, so R[i,k](TR)[i,k]=0. Consequently each column restricted to a connected active component of T is either full or independent (nonzero row weights sum to zero, active degrees 2 or 3). Here a=b=0 mod 23. Unlike the earlier pure RR^T eigen-residue, the nonzero adjacency term cannot be discarded; it is not justified to assume false twins. The real positive-deficit gate applies. The [later quantitative maximum-principle refinement](q1-cone-cubic-pole3-agent114.md) strengthens the previous contrast bound to at least145 for F-adjacent rows and at least266 for nonadjacent rows. The two-vertex positivity gate does not force positivity of V on this profile. The subsequent [cross-row separation and order-two pole theorem](q1-cone-cubic-pole2-agent57.md) uses exact real Schur bounds and the sparse zero-row-sum lifting lemma to show all 248 cross rows distinct and j<=-3. Thus order two is closed. The [carry-preserving third-pole obstruction](q1-cone-cubic-pole3-agent114.md) now forces every cross column to contain an F-edge at exact order three, and the [all-pole rank and component restrictions](q1-cone-cubic-residue-rank-agent114.md) further narrow the leading supports. These are partial obstructions; arbitrary higher p-adic corrections involving A_Ho and the full profile remain unresolved. These are concrete constraints for the remaining bounded lane, not a proof of impossibility. No need to rerun g<=2819 or the completed ranges 2821..5000. The separate cycle lane requires g>=40,000,001 and X^3<80(g+2) by [A57's strengthened cycle results](q1-cone-cycle-height-agent57.md); X>=45000 forces b=X/2 exactly, and all non-half cycles have a finite divisor reduction. Director should split #4426 into this single-profile finite lane, unbounded cubic/cycle lanes, and other degree complements; keep original source/priority #5147 separate.
