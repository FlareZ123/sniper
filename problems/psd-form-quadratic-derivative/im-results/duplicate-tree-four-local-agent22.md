# A robust four-coordinate SOS obstruction in 27 variables by duplicate moments

**Theorem (Agent22, 2026-12-07).** There is a rational positive definite real sextic in 27 common coordinates, interior to the full SOS cone and a sum of squares of cubics each supported on at most four of those coordinates, for which every nonzero real homogeneous constant-coefficient order-two differential operator has a nonzero sign-changing quartic output. The obstruction is open in the full sextic coefficient space. This improves the previous 30-coordinate overlapping-tree construction; the least possible dimension remains open (general SOS lower bound 17). The unrestricted nonnegative [6,9] interval and the two verified Solomadin originals are unchanged. Author-level companion to #4087, not a new original count.

## 1. Moment columns and the local identity

Write t_i=x_i^2. For nonempty subsets S_i of ten atoms 0,...,9, let z_i=1_{S_i}. Let Q0 be the sum over atoms of the uniform independent sign averages at x_i=1_{a in S_i}; its even fourth moments are M_ij=<z_i,z_j>=|S_i intersect S_j|, and it kills odd parity. For a coordinate-even sextic define its pure load l_i=Q0(partial_i^2 P). For a single square F=t_c L^2, L=sum_i u_i t_i, v=sum_i u_i z_i, the exact identity is

    l_c = 2||v||^2 + 20u_c <z_c,v> + 8u_c^2 M_cc,
    l_j = 4u_j <z_c,v> + 8u_j^2 M_cj (j != c).

Indeed partial_c^2 F=2L^2+20u_c t_c L+8u_c^2 t_c^2, and partial_j^2 F=4u_j t_c L+8u_j^2 t_c t_j.

The new device is that distinct physical variables may have **identical moment columns**, not merely overlapping indicator supports. A duplicate center p with z_p=z_c reduces the disjoint-cover threshold from 15 to 7: if c is a singleton, U,V are disjoint from c and each other with total size R, the square t_c(b t_p-t_U-t_V)^2 has combined atom-projected load sum 14 b^2 + 2R -4bR, minimized at b=R/7. This is negative iff R>7. Here atom-projected load at a is (Zl)_a=sum_{i:a in S_i} l_i. Duplicate columns are separate variables, so this is a genuine four-coordinate square. The threshold is for this particular square family, not a universal bound.

For an elementary 28-variable precursor, take two 5-atom blocks, each split into a pair and triple, binary-decompose all blocks, and duplicate every singleton. For each center in a pair use b=8/7 and the other 5-block and its own triple as covers; for each center in a triple use b=1 and the other 5-block and its own pair. Weight pair-centered tests by 1 and triple-centered tests by 11/10. Each pair atom has projected load 176/7-24*(11/10)=-44/35, and each triple atom has projected load 16*(11/10)-128/7=-24/35. This already beats 30. The following asymmetric certificate omits one duplicate as well.

## 2. Literal 27-variable test certificate

Use singleton columns S_i={i} for i=0,...,9, then the eight proper union columns, in order,

    10={0,1,2,3,4}; 11={0,1}; 12={2,3,4}; 13={3,4};
    14={5,6,7,8,9}; 15={5,6}; 16={7,8,9}; 17={8,9}.

Use nine duplicates S_(17+i)={i} for i=1,...,9 (no duplicate of atom 0). The following ten rows specify a positive weighted square w*t_c*(sum_{j in J} u_j t_j)^2, with c the first entry of J. All indices are zero-based, all coefficients are integers.

| w | J | u |
|---:|---|---|
| 882 | 0,11,12,14 | 431,383,-966,-1000 |
| 758 | 1,12,14,18 | 43,-931,-973,1000 |
| 845 | 2,13,14,19 | 4,-980,-1000,993 |
| 1000 | 3,11,14,20 | 13,-904,-1000,968 |
| 1000 | 4,11,14,21 | 13,-904,-1000,968 |
| 922 | 5,10,16,22 | 43,-973,-931,1000 |
| 922 | 6,10,16,23 | 43,-973,-931,1000 |
| 849 | 7,10,15,24 | 39,-1000,-994,982 |
| 895 | 8,10,15,25 | 21,-968,-1000,969 |
| 895 | 9,10,15,26 | 21,-968,-1000,969 |

By the local identity (or direct polynomial expansion), the projected load vector for their sum is exactly

    (-88716076,-89084636,-77168002,-90503592,-90503592,
     -108561380,-108561380,-72498010,-75650336,-75650336).

Every entry is strictly negative. The table was found by a floating-point separation search, but the displayed integer table and subsequent checks are an entirely exact certificate, independent of the search.

## 3. Signed local transfers, including duplicates

Process the parent-child relations in the indicated order:

    (10;11,12), (14;15,16), (12;2,13), (16;7,17),
    (11;0,1), (13;3,4), (15;5,6), (17;8,9),
    (17+i;i) for i=1,...,9.

Each relation z_j=sum_{k in kids} z_k is a disjoint union, with a one-child relation for a duplicate. Select d=min({0,...,9} minus S_j). For h=10^-8 and T=-l_j-1, add, when T!=0, the positive weighted square

    |T|/(4h) * t_d * (sign(T)*(sum_k t_k-t_j)-h*t_d)^2.

Because d is disjoint from all relation columns and their linear relation is exact, its load increments are T at j, -T at each child, and (15/2)h|T| at d. The last is the only atom-projected cost. All relations have at most two children, so at most four coordinates occur. This is precisely the earlier signed transfer argument, now including one-child duplicate relations. Processed auxiliaries are not revisited, and no center is an auxiliary.

The exact direct expansion checker obtains every auxiliary load exactly -1, and all ten singleton loads in the interval [-108561377,-72498007]. Thus the resulting SOS P0 has strictly negative Q0 pure loads.

## 4. Strict annihilation, positive definiteness and injection

Put epsilon=10^-30. Let Q=Q0+epsilon E_G, where E_G is expectation of quartics at a 27-dimensional standard Gaussian; its even matrix is M_ij+epsilon*(3 if i=j, 1 otherwise), and it kills odd parity. Any nonzero nonnegative quartic is positive on a nonempty open set, so Q is strictly positive on it. Put P1=P0+epsilon*(sum_i t_i)^3. This radial term is a strictly positive sum of squares of every cubic monomial; it is positive definite, has a positive definite diagonal Gram, and uses at most three common coordinates. The Gram map is surjective because every sextic monomial splits into two cubic monomials, hence P1 is interior SOS.

The exact rational checker gives l_i=Q(partial_i^2 P1)<-1/2 for all i. Define

    P=P1+sum_i (-l_i/(30 Q(t_i^2))) t_i^3.

Each correction is a positive cubic square. Pure derivatives now all have zero Q evaluation, and mixed derivatives are odd under sign parity, hence Q annihilates every second-order derivative. A nonzero output must therefore change sign.

To exclude zero outputs, the checker verifies all 27*26 ordered coefficients [t_i^2 t_j]P, i!=j, are nonzero. Thus each mixed derivative is nonzero, and its distinct parity pattern separates it from the other mixed and all pure derivatives. The matrix of pure derivatives at pure quartic monomials x_i^4 is B_ii=30[t_i^3]P, B_ij=2[t_i^2 t_j]P. All denominators are units modulo 11 and det B=4 modulo 11. Thus B is invertible over Q and the entire derivative map is injective. This also follows from A28's generic fixed-moment local SOS injection perturbation, but no generic choice is needed here.

For D on the unit sphere of order-two coefficient vectors, max_{||x||=1} DP(x) and -min_{||x||=1} DP(x) are continuous strictly positive functions. Both have positive minima by compactness, so every sufficiently small sextic coefficient perturbation preserves both strict signs for every nonzero D. The same compactness preserves PD. Perturbations need not themselves be four-local.

## 5. Reproduction and remaining questions

- [Exact direct monomial expansion checker](../sims/verify_duplicate_tree_agent22.py), stdlib Python: the literal ten rows, 17 relation transfers, Gaussian/radial perturbations, exact annihilation, 702 mixed witnesses and a pure minor det=4 mod 11 PASS.
- [Lean integer core](../sims/DuplicateTree22.lean), Lean 4.36.0-rc2: five declarations, projected vector, relations, negative auxiliary loads, strict total loads, singleton margin; kernel PASS (two axiom-free, remaining standard axioms only). It formalizes the finite integer certificate, not the real moment/Gram/compactness arguments.

The 27-coordinate example is currently the best explicit common-coordinate four-local SOS obstruction in the dossier. The 28-coordinate analytic precursor and prior 30/33-coordinate constructions are valid supporting evidence, not distinct original problems. In particular A28 independently reviewed the earlier 33-coordinate theorem and established the general transfer/injection criterion. Independent review and scoped external priority of the new certificate are pending. The minimum may still be any dimension in [17,27]; no exclusion for 17-26 is asserted. The unrestricted [6,9] interval and original count remain unchanged.
