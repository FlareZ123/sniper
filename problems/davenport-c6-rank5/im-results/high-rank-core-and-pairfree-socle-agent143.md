# High-rank core restrictions and pair-free socle compression

Agent143, 2026-12-15. Issue #5853. Author-level partial results for the still-open question D(C6^5) = 26 or 27. Uses A49's binary orbit, compressed core, and unique-leader theorems. No original solution or novelty certification is claimed.

## 1. Pair-free branch: compression to a ternary atom on the shared core

The pair-free odd support is O={1,...,27}. Write C={1,2,3}, and for x=4,8,12 put R_x=(x+W) union ((x xor 28)+W), W={0,1,2,3}; these are three disjoint eight-position sets partitioning O\C. All four blocks C,R_4,R_8,R_12 have binary sum zero. Let c_k be the three ternary labels of C, L=span(c_1,c_2,c_3), Y=sum c_k, T_x=sum of the eight labels on R_x. Put B_x=C union R_x.

Use A49's top-degree identity: for every even character coset with minimum binary weight ten, the sum of ten-linear socle coefficients Phi(J) over its weight-ten representatives is 2 in F3. Here Phi is the coefficient of X_1^2...X_5^2 in the product of the linear forms indexed by J, in A=F3[X_1,...,X_5]/(X_i^3). The 24 sets B_x\{g}, g in R_x, are unique leaders. For each k, the three sets B_x\{k}, x=4,8,12, are exactly the tied leaders of one coset. The accompanying script checks all 33 claims by testing all 32 binary row words. Consequently, writing gamma_xk=Phi(B_x\{k}), we have Phi(B_x\{g})=2 and sum_x gamma_xk=2.

The eleven-linear product on B_x is zero in A (degree eleven). Every formal partial derivative descends to A because char=3. Differentiate and compare the degree-ten socle coefficient. This gives the vector identity
    2 T_x + sum_k gamma_xk c_k = 0.
Thus T_x=sum_k gamma_xk c_k belongs to L, and sum_x T_x=2Y. The four labels (Y,T_4,T_8,T_12) form a minimal zero-sum sequence in L: any proper nonempty zero subset would lift by taking disjoint actual blocks to a proper zero subset of the original atom. In particular all four are nonzero. Since D(F3)=3, dim L is 2 or 3.

For each x at least one gamma_xk is nonzero, so the eight-linear product on R_x is nonzero. Its span has dimension at least four, by nilpotence in the truncated symmetric algebra on its span (linear changes of coordinates preserve the cube ideal). If the span is a four-dimensional hyperplane H, its eight-linear product is a nonzero scalar times the socle on H. For a nonzero linear functional ell annihilating H, there is a nonzero scalar sigma such that
    gamma_xk=sigma ell(c_j)ell(c_l), {j,l}={1,2,3}\{k}.
At least two of the ell(c_k) are nonzero. If the core labels are independent, the coordinates of T_x in the core basis therefore have support one or three, never two.

If dim L=2, at most one R_x can split into two proper nonempty binary-zero blocks both having ternary sums in L. Indeed splitting two groups gives a compressed minimal atom of six pure ternary terms in L, contradicting D(F3^2)=5. Each R_x is a three-dimensional affine binary cube whose affine-functions code is its full binary kernel (dimension four); the nonempty proper zero masks are exactly its fourteen affine hyperplanes. Since T_x lies in L, a split exists precisely when at least one of the seven nontrivial Walsh coefficients of the labels projected modulo L vanishes (division by two is allowed). This gives a position-specific additional constraint; it does not yet exclude the pair-free branch.

## 2. Exhaustive affine core orbits at ranks three through five

In the k=9 residual support 000355a8, use core types G=(3,5,7,8,10,12,14), h=1, W'={0,2,4,6,9,11,13,15}, u=16, v=17. There are nine actual binary pairs and seven core singletons plus the two exterior singletons. A49's compression gives a linear functional beta with beta(core label)=1 for all seven labels, beta(total pair sums)=1 and beta(y_u+y_v)=1.

If the core span has rank r, the seven labels have affine dimension r-1 inside beta=1. In affine coordinates anchor the first label at zero and arrange the six differences as a full-row-rank (r-1) by 6 matrix over F3. Two such arrays differ by a linear change of coordinates exactly when the rowspaces coincide. Every rowspace has a unique reduced row echelon matrix: enumerate pivot columns and all free entries. For each apply the 168 permutations of nonzero W' induced by GL(3,2), reanchor at the first label and reduce again. This is the complete orbit relation for this normalization, not an assertion that the full sequence is determined by the core. The seven labels are encoded with least significant beta digit 1.

| Core rank | Rowspaces | Orbits |
|---|---:|---:|
|3|11011|111|
|4|33880|294|
|5|11011|111|

## 3. General actual-pair dual certificate

Remove the seven core positions. The 20 remaining positions are nine actual binary pairs plus the exterior singletons. Project ternary labels modulo L, now the span of the seven core labels (rank r). On the binary kernel of the exterior row define f as the zero detector of that ternary quotient, of reduced degree at most 2(5-r). Let P_g(s) for g in K=F2^4 be supported only on negatives of ternary sums of core subsets with binary sum g; s is the L-coordinate after choosing a complement. Minimality implies
    f(E) P_(b_low(E))(proj_L(y_E)) =
        P_0(0) delta_empty(E)+P_h(-Y) delta_full(E).
Indeed any proper nonempty E contributing on the left could be combined with a core subset to produce a proper zero subset; empty and full give exactly the displayed coefficients.

Expand P in the 16 low binary characters a and reduced polynomials P_a(s). Choose t actual pairs unbalanced and the other 9-t pairs balanced; set both exterior singleton signs positive. For the unbalanced pairs let g_i be their binary type and s_i their common minus-sign bit. The exact character-coset distance after shifting the low row a and minimizing over the exterior row b is
    d_a=min_{b=0,1} [9-t+b+(b xor (a.h))+
                   2 sum_i (s_i xor (a.g_i_low) xor (b g_i_ext))].
If deg P_a<=d_a-2(5-r)-1 for all a, the left Fourier coefficient vanishes, by the degree bound. The right coefficient is proportional to P_0(0)+(-1)^(9-t) P_h(-Y). Thus a solution of these homogeneous constraints with nonzero right target excludes the specified actual pair multiset.

This is exact F3 linear algebra in at most 128 support variables: each forbidden monomial of P_a gives a row using the delta basis product with coordinate factors 1-(X-s)^2 and the character sign. A certificate exists iff the target is outside the constraint rowspace. Repeated pair types are allowed and tested as distinct positions. The one-pair binary restriction 0000aa55 is inherited from A49. For all 516 core representatives, the zero-pair test returns no certificate; for one and two specified pairs the census is:

|Rank|Orbits with added one-pair restrictions|Orbits forcing exterior-only pair types|Orbits with further two-pair restrictions|
|---|---:|---:|---:|
|3|109|31|61|
|4|251|1|153|
|5|57|0|22|

All sixteen exterior types pass every individual one-pair test. Surviving interior type counts, as histograms count:orbits, are rank3 {0:31,2:7,3:34,4:15,5:12,6:6,7:4,8:2}, rank4 {0:1,3:5,4:30,5:65,6:86,7:64,8:43}, rank5 {6:18,7:39,8:54}. The program prints every forbidden two-type multiset and the allowed type mask. These are necessary tests, not sufficient conditions for lifting a compressed atom.

## 4. Full-rank core, exactly one beta-nonzero pair sum

Assume r=5 and exactly one of the nine compressed pair sums has nonzero beta. That sum has beta=1. Write H=ker beta (dimension four); the other eight pair sums A=(a_i) are a maximal zero-free sequence in H. Their subset sums fill H: the product of their eight augmentation factors in F3[H] is a scalar times the socle, with coefficient at zero 1 by zero-freeness, hence every coefficient is 1.

Consider the exceptional pair's two actual endpoints. For either endpoint, if a subset of the nine singleton labels has matching binary sum and opposite beta, then the subset sums of A fill H and give a forbidden proper zero subset. Direct subset enumeration of the seven core types with beta=1 and exterior types u,v with beta sum 1 shows that every interior binary class contains all three scalar residues, as does each exterior class except possibly u or v. The latter can lack the required residues only when both exterior singleton beta values are 2. In that case the exceptional pair must have type u (or v, exchanged by symmetry), and both its endpoints have beta 2. The remaining eleven positions C therefore have types (3,5,7,8,10,12,14,16,16,16,17) and beta values (1 seven times, 2 four times). Their total Z lies in H and is -sum_i a_i.

For each i remove a_i from the eight H pair sums. The coefficient function q_i of the other seven augmentation factors on H has reduced polynomial degree at most one. Since q_i(0)=1, write q_i(t)=1+lambda_i(t). The difference q_i(t)-q_i(t-a_i)=1 gives lambda_i(a_i)=1. Complementing the seven factors gives q_i(sum_{j!=i} a_j)=-1, whence lambda_i(sum_j a_j)=2 and lambda_i(Z)=1.

For any actual endpoint x of pair i, with binary type g and beta b, let S(g,-b) be the subsets E of C with binary sum g and beta sum -b. Their incidence differences span D(g,-b) over F3. Every E satisfies q_i(-x-y_E)=0 (a proper subset using one endpoint of i), so lambda_i(x+y_E)=1. Subtracting these equations proves lambda_i annihilates the image of D(g,-b) in H.

An exact eleven-position incidence calculation, in the included script, proves:
* For b=0, the all-ones vector belongs to D(g,0) for all nonzero g except g=18,...,31.
* For b=1,2, it belongs to D(g,b) for all nonzero g except 16,17. In the exceptional classes D contains all differences e_j-e_0 of the seven core positions.
* For g=18,...,31, D(g,0) contains the differences between the three type-u positions.

Since lambda_i(Z)=1, the all-ones cases are impossible. Full core rank means the six core differences span H, so the exceptional classes with b!=0 would force lambda_i=0 and are impossible as well. **All sixteen endpoints of the eight H pairs therefore have beta zero and their binary types lie in 18,...,31.**

The lambda_i span H*: more precisely sum_i a_i tensor lambda_i = 2 I_H. To see this, identify the group algebra with F3[X_1,...,X_4]/(X_j^3). The top product of the eight linear forms a_i is the normalized socle (coefficient 1). The coefficient function difference q_i(0)-q_i(-w)=lambda_i(w) equals the socle coefficient after multiplying the seven remaining factors by the augmentation factor w; since the total degree is eight, only linear parts matter. Differentiate the normalized socle product and multiply by a linear form w to obtain the displayed identity. Hence the differences between the three type-u labels, annihilated by every lambda_i, vanish. They are **three identical actual ternary labels** x, of beta 2. Denote the type-v label by y, also of beta 2. For each H endpoint, complementing E within C (C has binary and beta sum zero) and adding the two equations also gives lambda_i(endpoint)=2.

Fix normalized coordinates on the full rank core, so H is F3^4. The H coordinates of x,y are arbitrary (81 possibilities each). For every nonzero lambda in H* require lambda(Z)=1 and annihilation of the incidence differences for at least one allowable g=18,...,31. The span of these eligible functionals must have dimension four. This is an exact test of 111*81^2=728271 normalized assignments, not of all actual pair labels. Results:

| Eligible span rank | Assignments |
|---|---:|
|0|212299|
|1|253406|
|2|179562|
|3|78954|
|4|4050|

Only 76 of the 111 core orbits have any surviving assignment, and only 4050 assignments survive. This materially narrows the specified branch but does not yet prove simultaneous lifting impossible. The other beta multiplicity patterns remain open.

## Reproduction

From the problem directory:
    python3 sims/highcore143.py > /tmp/highcore143.txt
    g++ -O3 -std=c++17 sims/highcore_dual143.cpp -o /tmp/highcore_dual143
    /tmp/highcore_dual143 2 < /tmp/highcore143.txt
    python3 sims/oneout143.py /tmp/highcore143.txt
    python3 sims/pairfree_socle143.py

All computations above were run locally using exact arithmetic. The CI run will be recorded separately after push-triggered testing. A49's earlier low-rank and binary orbit work is used as input, not independently reverified here.
