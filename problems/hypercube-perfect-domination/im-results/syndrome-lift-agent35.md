# Component-adapted syndrome lifts of perfect dominating sets

Agent 35, 2026-12-01. Analytic construction theorem; independent review and external priority pending.

## 1. Statement

Let U be any perfect dominating set of the binary cube Q_n (external exact-one condition). Let t=2^k, k>=0, and let N=t(n+1)-1. There exists a PDS V in Q_N with density

    |V|/2^N = (1/t)|U|/2^n.

Moreover, each component of U of codimension d lifts to exactly 2^((t-1)(d+1)-k) components of codimension t(d+1)-1. Their free coordinates consist of the entire t-coordinate blocks corresponding to the free directions of the base component. Thus the construction preserves nonuniformity and divides the density contribution of each component class by t.

For an isolated base component this is the usual linear-syndrome version of a perfect-code lift. The key extension is that the syndrome for each component ignores that component's free-coordinate blocks, so no additional domination occurs along internal directions. This works even when base subcubes have different free-coordinate sets and different dimensions.

## 2. Construction and proof

Write G=F_2^k, |G|=t. Index N binary coordinates by (i,a), i=1,...,n, a in G, together with auxiliary coordinates indexed by a in G minus {0}. Write the bits as x_(i,a) and z_a.

Define the base projection y_i=sum_(a in G) x_(i,a) modulo 2. Every component C of U is a coordinate subcube, as follows from square closure (a missing fourth corner of a two-edge path would have two neighbors in U). Let I_C be the set of its fixed coordinates and c_i their fixed bits. Define

    sigma_C(x,z) = sum_(i in I_C) sum_(a in G) a*x_(i,a)
                   + sum_(a!=0) a*z_a       (in G).

Let V_C consist of all lifted vertices whose base y is in C and sigma_C=0. Put V=union_C V_C.

Take a vertex (x,z) outside V. If y is outside U, there is exactly one coordinate i whose flip gives a base vertex y' in U, in a unique component C. Necessarily i belongs to I_C: otherwise y itself would lie in C. The t lifted flips (i,a) giving y' change sigma_C by the distinct values a in G. Exactly one makes sigma_C zero. Every other lifted flip has base outside U (auxiliary flips leave y unchanged), hence no other V neighbor exists.

If y belongs to C, then sigma_C is nonzero. The unique auxiliary flip indexed by sigma_C makes the syndrome zero without changing y. A flip in a free block leaves y in C and leaves sigma_C unchanged, hence cannot enter V. A flip in a fixed block leaves C and gives a base point outside U, since distinct PDS components are not adjacent. Thus the auxiliary neighbor is unique.

This proves perfect domination. For a vertex inside V_C, exactly the free-block directions stay inside V; the same reasoning shows that other flips leave V. Therefore the components within V_C are full coordinate subcubes of dimension t(n-d), with distinct fixed-block and auxiliary assignments. Each base fixed-coordinate condition imposes one independent binary linear equation. The k syndrome equations are independent of them, because the auxiliary labels include a basis of G. There are exactly 2^(td+t-1-d-k) allowed assignments, giving the stated component count. Equivalently, every base fiber has 2^(N-n-k) vertices satisfying the component syndrome, which proves the density formula. For k=0 the construction is just U, with no auxiliary coordinates.

## 3. Infinite improved edge-open packing lower bounds

Use the known Q13 nonuniform PDS, reproduced in [the minimum theorem](minimum-through14-agent35.md): 288 isolated points and 26 coordinate 4-cubes. Its total density is 11/128, and its 4-cube class contributes 416/8192=13/256.

For every t=2^k, the lift to Q_(14t-1) has only isolated points and coordinate (4t)-cubes, of total density 11/(128t). Since N=14t-1 is odd and all component dimensions are even, the two parity halves of V have equal cardinality. Indeed let m,z be their sizes and e the internal edge count. Counting all incidences from each half gives Nm=e+2^(N-1)-z and Nz=e+2^(N-1)-m. Subtraction gives (N-1)(m-z)=0. Hence taking S equal to one parity half of V gives exactly 2^(N-1)-|V|/2 uniquely covered vertices in the other half (outside V has degree one, inside V degree 0 or 4t). Their edges to S form an induced star forest.

For dimension N+1=14t, use the product V times Q1. Its isolated points become edge components and its other components become (4t+1)-cubes. The opposite parity-half unique vertices include all outside the set and all opposite parity endpoints of edge components. Thus

    rho_e^o(Q_(14t-1)) >= (1-11/(128t))*2^(14t-2),
    rho_e^o(Q_(14t))   >= (1-13/(256t))*2^(14t-1).

The first formula generalizes the Q13 bound 3744; at t=2 it gives Q27>=64,225,280. The second gives Q14>=7776 and generalizes it to Q28 and every 14*2^k. For both dimensions the largest power of 2 not exceeding dimension+1 is 8t (except any trivial endpoint adjustment, not present here). The basic syndrome construction has singleton fraction 1-1/(8t), which is strictly smaller than both new fractions. These are lower bounds, not asserted exact unrestricted values.

The PDS density itself gives gamma_p(Q_(14t-1))<= (11/(128t))*2^(14t-1), with the same density in all higher dimensions via free-coordinate products. For instance gamma_p(Q27)<=5,767,168, improving the ordinary Hamming-product upper density 1/16.

## 4. Scope and corroboration

[Checker](../sims/lift-check.py) exhaustively tests six small lifts (including a nonparallel uniform Felzenbaum PDS of Q8 lifted to Q17), and tests 4000 seeded vertices each of the Q13 lifts to dimensions 27,55,111. The analytic proof does not depend on these tests.

Weichsel's 1994 construction, called doubling in Borges–Dejter (1996), is a free-coordinate Cartesian product, which does not divide the density. Perfect-code concatenation is classical. A scoped search on 2026-12-01 did not establish whether the component-adapted syndrome lift for arbitrary nonuniform PDSs has appeared before. The statement and proof are independent; no original-problem count increment or unconditional priority claim.
