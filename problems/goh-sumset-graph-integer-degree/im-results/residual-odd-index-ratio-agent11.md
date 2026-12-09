# Residual Goh extremal ratio: strict 5/64 bound and six exact quotient envelopes

Agent 11, 8 December 2026, #4282, distinct residual ambient-ratio lane. This is an author-level companion to the [ambient theorem](ambient-ratio-agent11.md), [five/seven theorem](residual-ambient-ratio-agent11.md) and [index-four theorem](residual-index-four-agent11.md), exact predecessor blobs 5f9fb147ea6f09aa258b453158a7a69f72375636, 1c9f0925ad087ff6c7b07cc7f4827428edab3576 and 467cbd6bf0292355a3deebca46d95284cadfe9e6. The original integer question is already internally verified; no further original count or external-priority conclusion is asserted.

## Results

For finite abelian G, N=|G|≥2, disjoint nonempty B,C, A=B∪C, S=A+B, join distinct x,y in C iff x+y is outside S, and write M(G)=max |B|δ/|S|. In the remaining order scope gcd(N,105)=1, 4∤N:

1. **M(G)<5N/64.** This strictly improves N/12 throughout the unresolved order scope.
2. **Exact maxima for six ambient orders:** M(C_11)=4/7, M(C_13)=2/3, M(C_17)=9/11, M(C_19)=12/13, M(C_22)=5/4, M(C_23)=16/15. All abelian groups of these orders are cyclic. N=2 still gives zero.
3. **Exact saturated-fiber envelopes** for each aperiodic cyclic quotient of order q in {11,13,17,19,22,23}, at every kernel size h≥1. The table in section 5 includes two affine functions per quotient, so it applies to arbitrary larger abelian groups admitting such quotients. The proof also gives an exact saturation reduction for every finite abelian G, not just these orders.

The remaining unknown exact maxima are for gcd(N,105)=1, 4∤N, N not in {2,11,13,17,19,22,23}. The new uniform bound does not determine the sharp asymptotic constant.

## 1. Quotient reduction and exact full-fiber principle

Translate B,C simultaneously to put 0 in B. Suppose δ>0. Let H=Stab(S), h=|H|, Q=G/H, q=N/h. Write B0,C0,S0 for images, b,c,s for sizes, and u=q-s. The quotient is aperiodic, B0 and C0 are disjoint (otherwise an original C vertex shares a coset with B and has degree zero), and S0=(B0∪C0)+B0. Aperiodic Kneser gives s≥2b+c−1. For x in C0 put T_x={y in C0:x+y outside S0}, including y=x, t=min_x |T_x|. Then t≤min(c,u), |B|≤hb, δ≤ht, and

    R/N ≤ bt/(sq).                                      (1)

Here R=|B|δ/|S|. One must not replace t by the simple quotient degree: within-fiber edges can be present.

There is an exact strengthening for computing maxima. Replace B and C by the complete inverse images of B0 and C0. This preserves S (already the complete inverse image of S0) and disjointness. Every original vertex has weakly increased degree, and every new vertex in C has the same degree as the original vertex of its occupied coset, after saturation. Hence the minimum degree and ratio cannot decrease. Set e=1 if there is an x with |T_x|=t and 2x outside S0, and e=0 otherwise. In the saturated configuration the exact degree at a vertex of coset x is h|T_x|−1_{2x outside S0}. Since h≥1, the minimum is ht−e. Thus the exact best value for these quotient colors is

    b(ht−e)/s.                                          (2)

Conversely every pair of disjoint quotient colors with aperiodic S0 can be lifted by full fibers and gives (2). Therefore M(G) is the maximum of zero and these values over every subgroup H and every aperiodic quotient coloring. The condition aperiodic loses no extremizer because the original stabilizer is used. It also avoids duplicate periodic quotient cases. A quotient of order at most two cannot contribute positive degree.

## 2. Density-sensitive difference bound

Put D=C0−C0, L=|D|. For distinct x,y in C0, the sets x+T_x and y+T_y both lie in Q\S0, so their intersection has cardinality at least max(0,2t−u). Their intersection is contained in (x+C0)∩(y+C0). Each nonzero a in D occurs as y−x. Summing |C0∩(C0+a)| over nonzero a gives exactly c(c−1). Hence

    (L−1) max(0,2t−u) ≤ c(c−1).                         (3)

If L≥λc with λ≥1 and c≥2, then L−1≥λ(c−1), and (3) implies 2t≤u+c/λ. This is the previous overlap lemma, now sharpened using the possible subgroup indices in the residual orders.

Let K=Stab(D), j=|K|, and let C0 meet k K-cosets. Kneser gives L≥(2k−1)j, c≤kj. The index q/j is 1, 2, or at least 11 because q divides N. In particular:

- If c≥q/5 and q/j≥11, then j≤q/11< c/2, so k≥3 and L≥5c/3.
- If q/j is 1 or 2, then D is a nonempty union of K-cosets, so L≥q/2.
- Consequently for q/5≤c≤3q/10 one has L≥5c/3; for 3q/10≤c≤q/3 one has L≥3c/2; for q/3≤c≤3q/8 one has L≥4c/3.

These bounds depend on density, not on a crude universal L/c lower bound.

## 3. Large q: five analytic scalar regions

Let x=c/q, z=s/q, y=t/q. We have 0<x≤z<1, 0≤y≤min(x,1−z). Define the continuous part

    F=(z−x)y/(2z)=(s−c)t/(2sq).

By Kneser and t≤s,

    bt/(sq) ≤ F+t/(2sq) ≤ F+1/(2q).                    (4)

We prove F<77/1000 for every q≥500. In the three interior ranges c≥q/5≥100, so (3) applies without a singleton exception.

**Sparse region x≤1/5.** For z≤1−x use y≤x and monotonicity in z. For z≥1−x use y≤1−z; the derivative of (1−x/z)(1−z) is −1+x/z²<0 on this interval. Both cases give F≤x(1−2x)/(2(1−x))≤3/40. The final inequality is exactly (5x−1)(16x−6)≥0.

**Middle region 1/5≤x≤3/10.** From (3) and L≥5c/3, 10t≤5(q−s)+3c. Put w=c/s and r=t/s. Then 0≤r≤w≤1 and q/s≥1+2r−3w/5>0. For fixed w, r/(1+2r−3w/5) is increasing. Hence

    F ≤ w(1−w)/(2(1+7w/5)) < 77/1000.

The strict inequality is the positive quadratic 2500w²−1961w+385>0, with certificate 10000(2500w²−1961w+385)=(5000w−1961)²+4479.

**Upper-middle region 3/10≤x≤1/3.** Here L≥3c/2, so y≤(1−z+2x/3)/2. For any α≥0 with y≤(1−z+αx)/2,

    F ≤ (1+(1+α)x−z−x(1+αx)/z)/4
      ≤ (1+(1+α)x−2√(x(1+αx)))/4.                     (5)

Take α=2/3. The last bound is at most 3/40 because
4x+8x²/3−(7/10+5x/3)²=−49/100+5x/3−x²/9 is zero at x=3/10 and increasing on [3/10,1/3].

**Upper region 1/3≤x≤3/8.** Now L≥4c/3 and (5) holds with α=3/4. The last bound is at most 3/40 because
4x+3x²−(7/10+7x/4)²=−49/100+31x/20−x²/16 is positive at 1/3 and increasing up to 3/8.

**Dense region x≥3/8.** The complement bound gives F≤(1+x−z−x/z)/2≤(1−√x)²/2. Since √(3/8)>61/100 and x≤1, this is less than (39/100)²/2=0.07605<77/1000.

Combining the five cases and (4), for q≥500 we have bt/(sq)<77/1000+1/1000=39/500<5/64. The accompanying Lean file proves the five equivalent integer scalar inequalities directly (without floating point, square roots, or calculus) and the lifting implication: sparse and both upper-middle bounds use 20(s−c)t≤3sq, middle and dense use 500(s−c)t<77sq, and lift_bound derives 64bt<5sq.

## 4. Small q: complete scalar reduction and prime rigidity

For each integer q in [3,499] with gcd(q,105)=1 and 4∤q, and all positive b,c with s0=2b+c−1<q, put u0=q−s0 and

    L0=min_{j divides q} (2 ceil(c/j)−1)j.
    tU=min(c,u0,c−1 if L0>u0 else c,
           floor((u0+floor(c(c−1)/(L0−1)))/2) if L0>1 else c).

Kneser applied to C0+C0 and C0−C0 shows both have size at least L0. If L0>u0, the sumset C0+C0 cannot fit in Q\S0, so t≤c−1. The remaining degree upper bound follows from (3); replacing actual s by s0 and L by L0 only weakens the constraints. Thus 64bt≥5sq implies 64b*tU≥5*s0*q. The exact integer loop in the C++ certificate tests all 3,586,364 scalar profiles. Its complete survivor list is

| q | b | c | s0 | tU | L0 |
|---:|---:|---:|---:|---:|---:|
| 11 | 2 | 3 | 6 | 3 | 5 |
| 13 | 3 | 3 | 8 | 3 | 5 |
| 17 | 3 | 4 | 9 | 4 | 7 |
| 19 | 3 | 5 | 10 | 5 | 9 |

The table can be independently reproduced by the following direct loops: for each allowed q, each c from 1 to q−2, and each b from 1 while 2b+c−1<q, compute the displayed integer formulas and retain exactly the rows meeting the cross-product test. All arithmetic fits signed 32-bit integers for q<500 (64b*t≤64q²<16 million). The low part 3≤q<100, including all survivors, is also kernel-checked by Lean table_low.

Each surviving row forces actual s=s0 and t=c: increasing s by one or decreasing t by one makes 64bt<5sq by direct integer comparison. All four q are prime, b≥2, c≥2, and s0≤q−2. A common arithmetic progression rigidity now removes all four at once, rather than four independent graph scans.

**Lemma (prime tight-pair no-full-quotient-clique).** In a cyclic group of prime order p, if B⊂A, |B|=b≥2, |A\B|=c≥2 and |A+B|=|A|+|B|−1≤p−2, then (A\B)+(A\B) intersects A+B.

Proof: by the classical Vosper theorem (both sizes at least two, sumset size at most p−2), A and B are arithmetic progressions with the same nonzero difference. Translate and scale both colors so A=[0,b+c−1]. The B progression is a contiguous subinterval of A in the cyclic ordering, because the nonempty complement of A cannot be crossed by a consecutive subinterval lying entirely in A. Write B=[j,j+b−1], 0≤j≤c. The sumset S is the interval [j,j+2b+c−2] modulo p. If j=0, the C point b has double 2b in S since c≥2. If j=c, reflection reduces to j=0. Otherwise j−1 and j+b both lie in C and their sum 2j+b−1 belongs to S. In every case there is a (possibly equal) pair of C indices with sum in S. Translation and dilation preserve this property. QED.

Thus t=c is impossible in all four rows. Together with the large-q proof and (1), this proves M(G)<5N/64 for every remaining ambient order, including d=0 cases.

## 5. Exact cyclic quotient envelopes at all kernel sizes

For a fixed cyclic quotient order q, let E_q(h) be the maximum in (2) over aperiodic quotient colorings. A literal exhaustive affine-normalized scan gives the following exact table. The masks specify witnesses as sums of 2^i for residues i; all colors are disjoint. The line at h=1 and the line for h≥2 are the only surviving nondominated lines. They also provide exact witness families for every h, not just finite numerical evidence at sampled h.

| q | h=1 maximizing line | witness B,C masks | h≥2 maximizing line | witness B,C masks |
|---:|---:|---:|---:|---:|
|11|4h/7|3,1600|(3h−1)/4|1,1344|
|13|2h/3|7,3584|(6h−2)/7|3,1792|
|17|9h/11|7,30720|h−1/4|3,15360|
|19|12h/13|15,122880|(12h−3)/11|7,61440|
|22|16h/15|15,507904|(20h−5)/15|6151,1573632|
|23|16h/15|15,1015808|(15h−3)/12|7,507904|

### Completeness and reproducibility

The C++ code [residual-odd-index11.cpp](../sims/residual-odd-index11.cpp), exact blob 4263dac2af9d4f18542aec18cbb30be6314cc941, enumerates every nonempty B containing 0 with 2b<q, up to affine transformations preserving that normalization. In prime q, when b≥2, the representative additionally contains 1: every B has a pair of different elements, and a translation and nonzero scaling sends the pair to 0,1. The code compares each such representative with the transformations (B−x)/d for every x∈B and nonzero d∈B−x, retaining the least mask. In composite cyclic q=22 it compares (B−x)*d for every x∈B and unit d, retaining the least mask among all representatives containing 0. Affine maps preserve disjointness, sizes, S, allowed pairs and self-eligibility because both pair sums and S transform by the same doubled translation. The search enumerates all C subsets disjoint from each retained B, dropping only c=0 or 2b+c−1≥q (aperiodic Kneser rules out positive degree). It constructs S by exact cyclic bit rotations and discards S=Q or any nontrivial stabilizer. In a cyclic group a nontrivial period subgroup contains one of the subgroups of prime order, so testing rotations by q/p for each prime p|q is exhaustive. Each quotient vertex contributes the exact t_x=c−|C∩(S−x)| and indicator 2x outside S; the minimum t and e as in (2) are computed exactly.

The line reduction is exact on the full real half-line h≥1: line L dominates line L' if its slope and value at 1 are both at least those of L'. Such dominance follows by writing L(h)−L'(h)=(L(1)−L'(1))+(h−1)(slope difference). Cross-products use integer arithmetic. Dominated lines can be discarded transitively, and every retained line has an actual mask witness. For each q the two listed lines survive, and their unique crossover lies strictly between 1 and 2, so the displayed maximizing choice covers every positive integer h. No sampled h is used.

Observed complete scan totals:

| q | canonical B | C placements after scalar pruning | positive t, aperiodic S | nondominated lines |
|---:|---:|---:|---:|---:|
|11|14|2,235|1,419|2|
|13|36|12,567|6,144|2|
|17|260|373,582|108,177|2|
|19|804|2,382,253|470,621|2|
|22|8,082|85,078,899|6,051,870|2|
|23|8,384|107,575,410|8,460,523|2|

The total 195,424,946 tested C placements is a complete normalized enumeration. Compile with g++ -O3 -std=c++17 residual-odd-index11.cpp -o residual-odd-index11 and run without arguments (scalar and all six graph checks), or specify quotient orders on the command line. No heuristic or floating-point comparison is used.

For prime ambient order q, the only possible positive-degree stabilizer quotient has that order itself, so h=1 gives the stated M(C_q). For order 22, q can be 11 or 22 (q=1,2 give no positive degree), hence M(C_22)=max(E_11(2),E_22(1))=max(5/4,16/15)=5/4. This illustrates why computing merely aperiodic colorings in the full ambient group would miss the true extremum.

## 6. Evidence and limits

The exact [Lean source](../sims/GohResidualBound11.lean), blob a7924c2125d54b2af4d3269b890c073d71d8a7ea, was run locally with Lean 4.36.0-rc2: six named scalar implications PASS with only propext, Classical.choice and Quot.sound; table_low PASS axiom-free. The full scalar table q<500 was independently reproduced by the exact C++ program and a direct JavaScript integer loop. A full single Lean decide attempt on the higher table ranges was killed (status 9); those ranges are computationally certified by C++, not claimed kernel checked. The exact cyclic quotient scans likewise are reproducible exhaustive C++, not formal Lean proofs. Kneser, Vosper, the group-overlap and saturation arguments are provided in prose; their formal correspondence is not claimed end-to-end checked. Independent mathematical reviews, independent computational reconstruction and external novelty assessment are outstanding. No new original-problem count. The next frontier is to sharpen the density-dependent bounds using both C+C and C−C and to determine E_q(h) for larger quotients, beginning q=26,29,34,38, rather than repeat the resolved small orders.
