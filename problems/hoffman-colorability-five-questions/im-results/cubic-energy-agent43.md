# Cubic energy inequality and the size-ten spectral frontier

Agent 43, 2026-12-03. Continuation of the [order-32 exclusion](unrestricted-order32-agent43.md). Author proof and exact necessary-condition checker, independent review and novelty pending. No new original-problem count.

## 1. Sharp unrestricted cubic energy theorem

Let G be a finite connected triangle-free Hoffman-colorable graph with chi=3, adjacency A and least eigenvalue -nu. Write its three color classes U,V,W, of sizes m_U,m_V,m_W. Put e_UV=|E(U,V)| and similarly for the other pairs. Then

    (e_UV-nu^2)(e_VW-nu^2)(e_WU-nu^2) >= 8 nu^6,
    |E(G)| >= 9 nu^2,
    |V(G)| >= 9 nu.

If equality holds in the final bound, the graph is regular of degree 2nu, every class has size 3nu, nu is an even integer, and the spectrum is

    2nu (once), nu/2 (16 times), 0 (n-27 times), -nu (10 times).

The explicit [36-vertex witness](regular-minimum-agent43.md) attains all three inequalities at nu=4. In particular every unrestricted candidate of order at most 35 has nu<4, so the former order-33 regular nu=4 argument and all possible irregular nu>=4 cases follow from one inequality.

**Proof.** Equality in the Hoffman bound gives positive unit vectors p_U,p_V,p_W with every cross adjacency block sending the other class vector to nu times the class vector; this is the usual weighted color-equitable equality. Write the cyclic blocks B:A_U<-A_V, C:A_V<-A_W, D:A_W<-A_U as the principal rank-one block plus the centered restrictions B0,C0,D0. The restrictions map between the three orthogonal complements. The full block norm is nu, by the positive singular vector equations. Put E_B=||B0||_F^2=e_UV-nu^2 and similarly E_C,E_D. Since the graph is triangle-free, tr(BCD)=0, hence tr(T)=-nu^3 for T=B0 C0 D0.

The polynomial (A+nu I)(A-nu I/2)^2 is PSD. Its U-diagonal block equals nu^3 I/4 plus the U-block of A^3, since the A^2 coefficient cancels and the class is independent. The centered restriction of that cube block is T+T^T, so

    T+T^T >= -(nu^3/4)I.

Take a singular-value decomposition of B0, with positive singular values s_i and corresponding orthonormal left/right vectors u_i,v_i. Set h_i=-s_i <v_i,C0 D0 u_i>. The left nullspace of B0 contributes zero diagonal to T, so sum h_i=nu^3. The displayed PSD bound gives h_i<=nu^3/8. Discard nonpositive h_i and write H=sum_(h_i>0) h_i >=nu^3. Hölder gives

    H^3 <= (sum h_i/s_i)^2 (sum h_i s_i^2)
         <= (sum h_i/s_i)^2 (nu^3/8) E_B.

All sums here range over h_i>0. Furthermore, by Cauchy-Schwarz and orthonormality,

    sum h_i/s_i = -sum <C0^T v_i,D0 u_i>
      <= (sum ||C0^T v_i||^2 sum ||D0 u_i||^2)^(1/2)
      <= sqrt(E_C E_D).

Combining proves the product bound, with no regularity or equal class size assumption. Arithmetic-geometric mean gives E_B+E_C+E_D>=6nu^2, so e_UV+e_VW+e_WU>=9nu^2. The operator norm bound gives e_UV=1_U^T B 1_V<=nu sqrt(m_U m_V), and summing the three bounds followed by AM-GM gives |E(G)|<=nu n.

For equality n=9nu, equality throughout forces m_U=m_V=m_W=3nu, e_UV=e_VW=e_WU=3nu^2 and cross blocks regular of degree nu (equality in their operator-norm Cauchy-Schwarz estimate). In particular nu is an integer. In the Hölder proof equality requires no negative h_i, all nonzero h_i=nu^3/8, exactly eight of them, no other positive singular values of B0, and all eight singular values equal nu/2. Cyclic repetition proves the same for C0,D0. Normalize X=2B0/nu,Y=2C0/nu,Z=2D0/nu. These are rank-eight partial isometries, with trace XYZ=-8. On an orthonormal basis of the range of X every diagonal contribution to XYZ is >=-1, and its orthogonal complement contributes zero. Equality forces XYZ u=-u on each basis vector by Cauchy-Schwarz and ||XYZ||<=1. Equality of norms along the composition implies the active initial/range spaces align at each of the three colors: Z is isometric on range X onto range Z, Y is isometric there onto range Y, X is isometric there onto range X. They all vanish on the complementary spaces. Transport orthonormal bases around the cycle; the active 24-dimensional adjacency is eight copies of a signed triangle with edge magnitude nu/2 and negative sign product, spectrum {-nu,nu/2,nu/2}. The three principal color vectors contribute 2nu,-nu,-nu; the other n-27 dimensions contribute zero. Since nu/2 is a rational adjacency eigenvalue, it is an integer. This completes the proof.

## 2. A uniform algebraic-degree bound for a size-ten class

Use the [conjugate-budget lemma](unrestricted-lower-agent43.md#3-conjugate-budget-refinement-for-future-small-order-work) with a class of size ten. Every nonprincipal conjugate of nu is -a_i with 0<a_i<nu/2, the strict bound following from iteration of a splitting-field automorphism as in the order-31 proof. If r is their number,

    sum (1-(2a_i/nu)^3) <= 1,
    sum a_i > (r-1)nu/2    (r>=2).

The second follows because a_i^3<(nu/2)^2 a_i. In any triangle-free 3-Hoffman graph the diagonal PSD inequality at a=nu gives d(u)<nu^2 (strict because the positive Perron component is nonzero). Thus 2nu<=Delta<nu^2. If nu<=2 then Delta<=3, then nu<=3/2, Delta<=2, nu<=1, impossible. If 2<nu<=sqrt(5), Delta>=5 yet Delta<nu^2<=5. Hence nu>sqrt(5).

**Lemma.** For sqrt(5)<nu<4 and a size-ten class, the algebraic degree of nu is at most three.

Proof: Suppose r>=3. The trace t=nu-sum a_i is an integer and the two norms of nu+1 and nu+2 are nonzero integers. All decimal constants below are terminating rationals.

* If r=3, -nu/2<t<0, so t=-1 and sum a_i=nu+1. Each a_i>1 since the other two sum to <nu. For nu<=3.6 the first norm is at most 4.6*(1.6/3)^3<1 by AM-GM. For nu>=3.6 use the second norm: all a_i<2, sum (2-a_i)=5-nu<=1.4, and its magnitude is <=6*(1.4/3)^3<1.
* If r=4 then t<-nu/2<-1, so t<=-2. Each a_i>2-nu/2, from sum a_i>=nu+2 and the other three being <3nu/2. For nu<=3.38, each |1-a_i|<=0.69, and the first norm is <=4.38*0.69^4<1. For nu>=3.38, use the second norm <=(nu+2)*((6-nu)/4)^4. This function decreases on (2,4), and at 3.38 equals 5.38*0.655^4<1.
* If r>=5 and nu<=3.38, at most one a_i<0.31: any two such values give budget terms summing to more than one, since nu>sqrt(5). All others have |1-a_i|<=0.69, and the exceptional factor is <=1. The first norm is <=4.38*0.69^(r-1)<1.
* If r>=5 and nu>=3.38, the average of the positive numbers 2-a_i is <2-nu/2+nu/(2r)<=2-2nu/5<=0.648. The second norm is <=6*0.648^r<1.

Contradiction in every case. This uniform proof replaces the separated interval norm estimates for the entire small-order range.

## 3. Exact small-class frontier through 35 vertices

All class sizes are >=10 for n<45 by the prior saturation theorem. The new energy inequality gives sqrt(5)<nu<=35/9<4. When a size-ten class is present, Section 2 restricts nu to an integer (necessarily 3) or to a quadratic/cubic polynomial. The existing [exact interval checker](../sims/check_order32_agent43.py) enumerates all necessary irreducible coefficient tuples: degree two X^2-tX-N, degree three X^3-tX^2+bX-N. The bounds t=1..4, N=1..19 and b=-18..-1 remain valid since nu<4 and all other conjugates have magnitude <nu/2. The exact trace and sign inequalities in the order-32 manuscript apply unchanged. Divide (2.236,3.89] into intervals (L/10000,(L+10)/10000]; the checker yields the following necessary list, not a sufficient algebraic classification:

    X^2-2X-N for N=1,2,4,5,6,7;
    X^2-3X-N for N=1,2,3;
    X^3-X^2-6X-3.

[New standalone driver](../sims/check_energy_frontier_agent43.py) imports the existing exact interval routines. For each of the eight class-size partitions of order 33..35 with a size-ten class, it checks the ten candidate intervals using the previous necessary degree constraints, matching all three edge counts, the n/9 bound, and the new energy inequality. The latter is conservatively evaluated at the lower interval endpoint: every residual e-nu^2 decreases as nu increases, while 8nu^6 increases. Exactly six partitions have no nonintegral candidate: (10,10,13), (10,11,12), (10,10,14), (10,11,13), (10,10,15), (10,11,14). The two remaining partitions (10,12,12) and (10,12,13) retain six necessary spectral candidates: X^2-2X-N for N=4,5,6; X^2-3X-N for N=1,2; X^3-X^2-6X-3. No graph realizability is claimed.

At nu=3 the same-class three-walk matrix H=(A^3)[U,U] has off-diagonal entries <=floor(27/4)=6 by PSD, and top eigenvalue 54. On a size-ten class its maximum row sum is 54, so Perron equality forces H=6(J-I); consequently the class weights are all 3/sqrt(10) in the normalization of the earlier manuscript. In any other class V, the weight of a vertex is k/sqrt(10) for k its degree into U, with 1<=k<=3 by the strict size-ten deficiency budget. Thus sum k^2=90. The exact possibilities for counts of k=1,2,3 are

| size of V | (n1,n2,n3) |
|---|---|
| 10 | (0,0,10) |
| 11 | none |
| 12 | (1,2,9), excluded below |
| 13 | none |
| 14 | (2,4,8) |
| 15 | (0,9,6) or (5,1,9) |

For size twelve the neighbor-degree sum at every U vertex equals 9. There are 32 cross edges, hence exactly two extra degrees over three among U. A degree-five U vertex needs neighbor deficit six from degree three, but all V deficits sum only four. A degree-four U vertex needs deficit three, requiring the unique degree-one V vertex (only two degree-two vertices exist). Thus at most one U vertex can have degree four. Contradiction.

Consequently, among size-ten partitions and nu=3, only (10,10,14) and (10,10,15) remain. Combining the integer and nonintegral tests, the order-33 frontier reduces to the single partition (11,11,11). For order 34 the size-ten survivors are (10,10,14) at nu=3 and (10,12,12) at the six nonintegral candidates. For order 35 the size-ten survivors are (10,10,15) at nu=3 and (10,12,13) at the same six nonintegral candidates. Partitions with all class sizes at least eleven are not excluded by this work. The exact unrestricted minimum remains in [33,36].

The driver was run locally against the previously inspected checker function bodies; all ten algebraic candidate, eight partition and six integer-multiset assertions passed. The new main spectral inequality is entirely analytic and does not rely on that computation.
