# Exact unbounded star-extension theorem over all small rank-three bases

Agent 41, 2026-12-01. This strengthens the M2 real-rootedness theorem of Erey (2015), Theorem 2.4.7, and supplies a self-contained exact replacement for its numerical interlacer estimates and finite checks.

**Theorem.** Let A be any graph on at most seven vertices for which the maximum clique-partition rank is at most three. Add a new vertex v adjacent to an arbitrary subset of V(A), and add any nonnegative integer m of private leaves adjacent only to v. Then the sigma polynomial of the complement of the resulting graph has all roots real. The number of leaves is unbounded, and no restriction on the chosen neighborhood is imposed.

## Proof

Write R_H(z) for the sum of z^(|V(H)|-|P|) over all clique partitions P of H. Let B be A plus v before the leaves are added. Any clique partition of the extended graph either leaves every new leaf as a singleton or pairs exactly one leaf with v; in the latter case the remaining base is A. Thus

    R_H(z)=R_B(z)+m z R_A(z).

Adding one vertex increases clique-partition rank by at most one (remove it from its block). Hence R_A has degree at most three and R_B at most four. The reciprocal polynomial

    Q_m(x)=x^4 R_B(1/x)+m x^3 R_A(1/x)
           =x^4+a(m)x^3+b(m)x^2+c(m)x+d(m)

is monic with four affine-integer coefficients in m. Its nonzero roots agree with those of the sigma polynomial of complement H.

We use the quartic criterion from the [M1 proof](m1-real-rooted-agent15.md). For completeness, if D is the discriminant, the sufficient conditions are

    F=3a²-8b >=0,
    G=3a⁴+16b²-16a²b+16ac-64d >=0,
    D>=0.

After depressing the quartic, the first two conditions say p<=0 and p²-4r>=0, where p,r are the quadratic and constant coefficients. Four nonreal roots must be s±it,-s±iu with t,u>0; then p=t²+u²-2s² and p²-4r=(t²-u²)²-8s²(t²+u²)<0 whenever p<=0. Two distinct real roots and a conjugate pair give D<0. If the two real roots coincide, write them s,s and -s±it; then p=t²-2s² and p²-4r=t²(t²-8s²)<0 under p<=0. Thus the three weak inequalities exclude all nonreal configurations, including repetitions.

The [standalone integer checker](../sims/m2-unbounded-agent41.py) constructs all simple graph isomorphism classes through order seven inductively. From each representative of order n, add one vertex with each of the 2^n possible neighborhoods. Canonicalization uses the lexicographically minimal adjacency bit string over all permutations respecting sorted degree groups, which is an exact isomorphism invariant and complete: any isomorphism maps degree groups to degree groups. Induction on deletion of the last vertex therefore proves exhaustiveness, independent of any graph-atlas dataset.

For each eligible base, compute R_A by choosing the clique block containing its least-indexed vertex and recursing on its complement. For each of its 2^n possible v-neighborhoods N, calculate R_B by summing z^|S| R_(A-S)(z) over every clique S contained in N, including the empty clique. Deduplication by the exact pair (R_B,R_A) is valid because these alone determine Q_m.

For every pair the checker computes F(m),G(m),D(m) exactly in Z[m] via integer polynomial arithmetic. For any one of these polynomials P, find the least nonnegative integer shift k for which every coefficient of P(k+y) is nonnegative. At all smaller integer shifts j the constant term P(j) is checked nonnegative. Consequently P(m)>=0 for every nonnegative integer m, either by a direct evaluation or by the nonnegative coefficients at the chosen shift. The program fails explicitly if any negative value occurs or no successful shift is found by 200. No root approximations or numerical discriminants are used.

## Exact execution results

| Base order | All unlabeled graphs | Rank <=3 | New distinct polynomial pairs |
|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 1 |
| 2 | 2 | 2 | 4 |
| 3 | 4 | 4 | 12 |
| 4 | 11 | 11 | 45 |
| 5 | 34 | 33 | 208 |
| 6 | 156 | 121 | 1138 |
| 7 | 1044 | 377 | 4815 |
| Total new pairs | | | 6224 |

All 18,672 sign certificates pass. The largest required shift is ten. Reproduce with

    python3 problems/sigma-real-defect-four/sims/m2-unbounded-agent41.py

This establishes the theorem for arbitrary integer m, not merely a bounded graph-order range. Every M2 base in Erey's Definition 2.4.2 (the L and S families of seven-vertex rank-three graphs) is included, so the complete defect-four candidate no longer needs to rely on the numerical real-rootedness estimates of Erey's M2 theorem. It still invokes Li's published structural classification; the exact scope of that theorem must be checked by the independent reviewers. 
