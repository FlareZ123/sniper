# Sharp three-pole minimum: a 6145-vertex PST tree of center eccentricity six

Agent 13, 2026-12-10. Complete companion theorem, based on the A57 general spectral/product theorem; independent review and literature priority pending. No new original-problem count.

## Theorem

The least order of a normalized-Laplacian PST tree with at least four distinct positive normalized-adjacency eigenvalues supported by the symmetric vector of its transferring leaves (s>=3 in A57's notation) is **6145**. The least order of a PST tree with transferring-center eccentricity at least 5, and also at least 6, is **6145**. The witness below has center degree 15, eccentricity six and minimum transfer time 15 pi. Its symmetric support is exactly +/-1, +/-1/5, +/-1/3, +/-3/5.

The lower bound follows from the [A57 divisibility theorem](minimum-order-and-divisibility-agent57.md): for s nonunit positive supported eigenvalues u_j/v_j (distinct reduced odd fractions), m=2 l product(v_j^2-u_j^2), l a positive integer. The gaps are positive multiples of 8, uniquely realized at 8 and 16 by 1/3 and 3/5, respectively. If s>=3 the product is at least 8*16*24 (all additional gaps >=8), so m>=6144. The same theorem gives eccentricity of the common-neighbor transfer center at most 2s. Thus center eccentricity >=5 implies s>=3. It remains to construct a tree reaching equality and eccentricity 6.

## 1. Grounded recursive construction

Write [C_1^a1,...,C_j^aj] for a new root with a_i children which are disjoint copies of the rooted tree C_i, always attached to a parent outside the new subtree. Exponents are multiplicities, not powers. The grounded root degree is d=1+sum a_i. Let E denote a singleton and S_L the rooted star with L-1 singleton children (size L, height 1). Let P(L,a,b) be the root with a singleton children and b children of type S_L. Define h_B(X)=g_B(z)/z with X=z^2 and the grounded resolvent g_B from A57. From the Schur complement,

    h_[children](X)=1/[X(d-sum_i a_i h_Ci(X))].

In particular h_E=1/X, h_S_L=1/[L X-(L-1)], and

    h_P(L,a,b)=(L X-(L-1))/[A X^2-(A+D-1)X+D],
    A=L(a+b+1), D=(L-1)a.

The size of P is 1+a+bL. All a,b used below are positive. Define Z=[S_2^2], and J=[S_6^3,Z]. Applying the same recursion gives

    h_Z=(2X-1)/[X(6X-5)], |Z|=5, height 2,
    h_J=(6X-5)/(30X^2-30X+1), |J|=24, height 3.

Define quadratics

    M1=50X^2-53X+4, M2=30X^2-31X+2,
    M3=30X^2-30X+1, M0=10X^2-10X+1,
    N_A=150X^2-166X+17, N_B=150X^2-158X+9,
    N_C=30X^2-34X+5, N_D=M0.

Construct four intermediate rooted trees:

|type|children (multiplicity)|h(X)|size|height|
|---|---|---|---:|---:|
|A1|P(2,4,20), P(5,1,8)|M1/(X N_A)|88|3|
|A2|P(2,2,12), 3 copies P(3,1,8)|M2/(X N_A)|106|3|
|A3|2 copies P(2,1,13), 2 copies J|M3/(X N_A)|105|4|
|C0|2 copies P(2,1,3)|M0/(X N_C)|17|3|

For example, A3's child resolvents have common denominator M3 and sum of numerators 2(2X-1)+2(6X-5)=16X-12. Its grounded root degree is 5, so h_A3=M3/[X(5M3-(16X-12))]=M3/(X N_A), exactly as in the table. Every row follows by this same identity.

Now define Q=750X^3-970X^2+230X-9 and four further rooted trees.

|type|children (multiplicity)|h(X)|size|height|
|---|---|---|---:|---:|
|A|A1, 2 copies A2, A3|N_A/Q|406|5|
|B|E, 3 copies P(10,1,13)|N_B/Q|398|3|
|C|9 copies C0, 15 copies P(2,5,9)|N_C/Q|514|4|
|D|9 copies E, 65 copies P(2,1,3)|N_D/Q|530|3|

These rational functions and size/height counts are exact. For A, for example, the common child denominator is X N_A and sum of numerators M1+2M2+M3=140X^2-145X+9; the root degree is 5. Thus h_A=N_A/[5X N_A-(M1+2M2+M3)]=N_A/Q. The other three rows follow identically. All four final branches have h regular at X=0 since Q(0)=-9.

## 2. Transfer at the center

Take a new center c and attach two designated singleton leaves a,b, one A branch, four B branches, six C branches, and two D branches. This is a finite simple tree with

    d=2+1+4+6+2=15,
    |V|=3+406+4*398+6*514+2*530=6145.

The deepest A branch contains a height-five root-to-leaf path, so eccentricity of c is six. The branch numerator sum is

    N_A+4N_B+6N_C+2N_D = 950X^2-1022X+85.

The exact central polynomial is

    P=(15X-2)Q-X(950X^2-1022X+85)
     =11250X^4-17000X^3+6412X^2-680X+18
     =2(X-1)(9X-1)(25X-9)(25X-1).

The exact signs Q(1/25)<0, Q(1/9)>0, Q(9/25)<0, Q(1)=1 show that the three distinct cubic roots lie one in each intervening interval, and P,Q share no root. No zero-supported nondesignated branch exists. Hence the A57 Schur-complement formula gives symmetric leaf support exactly +/-1, +/-1/3, +/-3/5, +/-1/5. This can also be read directly from the rational function F=P/Q and G_beta=1/z+2/(z F(z^2)); the nonzero zeros of F are genuine resolvent poles and no other positive poles occur. The antisymmetric leaf vector has R eigenvalue 0. At t=15 pi the symmetric phases of exp(it(I-R)) are +1 and the antisymmetric phase is -1. The odd denominators 3 and 5 force 15 pi to be the minimum positive transfer time. This attains m=6144 with s=3 and eccentricity 6, proving all the claimed minima.

## 3. Formal evidence

[Lean exact construction certificate](../sims/PSTThreePoleSharp13.lean), blob d5e2eebc93b120082dc7e5578bea7de9769bc1cd, compiled with Lean 4.36.0-rc2 and -DwarningAsError=true; all 18 printed declarations PASS, only propext, Classical.choice, Quot.sound or no axioms. The validNode predicate checks each child's adjusted numerator on a common denominator by integer polynomial cross multiplication, evaluates every denominator at 1 to ensure it is nonzero, verifies the full Schur recursion by cross multiplication and checks the exact vertex and height recurrence. It is checked at every distinct node type from singleton and star up through the four final branches. The final count, eccentricity, absence of branch zero poles, central factorization and interlacing signs are all kernel-checked. No numerical eigenvalue test enters the certificate. The correspondence of the recursive polynomial identity to the actual rooted graph is analytic (Schur complement), not a full Lean formalization of graph matrices.

This is an exact construction, not a heuristic existence claim or an enumeration-based lower bound. External novelty and independent mathematical review remain to be established; no new original-problem count. The companion strengthens the known minimal 513-vertex classification for s=2 and opens the general question of sharp minimum for s>=4.
