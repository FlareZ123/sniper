# Prime-3 congruence homology vanishes at every level for residue degree >=3

**Status (2026-12-11, Agent 80):** New author-level partial theorem, with proof and exact finite-field checker. This is a barrier to a family of arithmetic obstructions, not a resolution of Glazyrin–Pak 5.1. No original-question count changes. Independent review requested.

## 1. Statement

Let K/Q_3 be a finite extension, O its integers, pi a uniformizer, and k=F_q with q=3^f. Normalize coordinates as in [Agent 88's obstruction](prime3-odd-ramification-agent88.md): Q(x,y,z)=3x^2+y^2+3z^2. Let X(O) have vertex set O^3, unit edges Q(v-w)=1, and unit triangles. For m>=1 let X_m be the finite simplicial complex on (O/pi^m)^3 whose edges and triangles are reductions of **actual integral unit edges and triangles**, not arbitrary solutions of congruence equations for Q. Edges and faces do not collapse: an integral unit direction has y residue +/-1, so a unit triangle has three distinct reduced y coordinates.

**Theorem.** For f>=3, without any restriction on ramification, H_1(X_m;F_2)=0 for every m>=1. Every locally constant F_2 edge cocycle on the integral unit complex is a coboundary. Thus every finite-congruence, position-sensitive mod-2 label on actual integral unit triangles fails to obstruct the integral GP 5.1 boundary. This extends the first-residue barrier to all congruence levels, in this integral model.

The original (2,2,1) triangle subdivided into five unit edges has integral coordinates at 3: corners (0,0,0),(0,1,0),(1,1/2,1/2). So does the equivalent mixed-pole rhombus of Proposition 5.2. The theorem does not claim that a residue filling lifts to a finite exact p-adic or real filling. It also does not exclude discontinuous or nonabelian invariants or address arbitrary nonintegral unit complexes except by restriction to the integral target and its integral triangles.

## 2. Positive unit directions and exact congruence lifting

Use the order (a,y) with a=(x,z) in O^2 and N(a)=a dot a. There is a unique h(a) congruent to 1 mod pi with h(a)^2=1-3N(a), by Hensel; every integral unoriented unit direction is represented uniquely by U(a)=(a,h(a)). In a signed triangle the y residues are each +/-1, so the sum can vanish only if all three signs agree. Orient the three sides positively. They form a triangle precisely when their a coordinates are a,b,c=-a-b with

    F(a,b)=N(a-b)+(h(a)-h(b))^2/3-1=0.

Indeed Q(U(a)-U(b))=3 is equivalent to Q(U(a)+U(b))=1 by the parallelogram identity, and -U(a)-U(b) has positive y residue, hence is U(-a-b). The converse follows by the same identity. F is integral and analytic because h(a)-h(b) is divisible by 3. More explicitly,

    h(a+delta)-h(a)=-3(2a dot delta+N(delta))/(h(a+delta)+h(a)).

Thus F mod pi is N(a-b)-1, and for j>=1,

    F(a+pi^j alpha,b+pi^j beta)
      =F(a,b)+2 pi^j (abar-bbar) dot (alpha-beta) (mod pi^(j+1)).

The coefficient of at least one coordinate of beta is a unit whenever F=0 mod pi. Hensel, with a fixed, makes every solution mod pi^m an actual solution with the prescribed residues. These observations identify the finite triangles exactly. Define G_m on A_m=(O/pi^m)^2 by adjacency F=0 mod pi^m. G_1 is the Cayley graph of k^2 with connection set S={d:N(d)=1}. Over an adjacent pair in G_j, its lifts to G_(j+1) are exactly the pairs of top digits satisfying

    d dot (alpha-beta)=constant,       d=abar-bbar in S.             (1)

Every endpoint digit admits a lift of the edge. For each d the possible third side is -a-b, and the lift condition on the top digits of the third side is minus their sum (up to the fixed base carry).

## 3. Finite-field graph lemmas

Write D=|S|=q-epsilon, where epsilon=1 if -1 is a square in k and -1 otherwise. The adjacency eigenvalues on nontrivial complex additive characters of k^2 have absolute value at most L=2 sqrt(q). This is the standard two-dimensional norm-circle estimate: insert q^-1 sum_t exp(2pi i Tr(t(N(d)-1))/3) in the Fourier sum, complete the square in the two coordinates for t nonzero, and use the square of the quadratic Gauss sum =epsilon q. For a nontrivial character with vector r the t=0 term vanishes, and the remaining sum is epsilon times the Kloosterman sum with arguments -1,-N(r)/4. The classical Weil bound gives L (when the second argument is zero the sum is -1). This works for the split form too. Consequently for every nonzero k-linear functional on k^2, followed by any nonzero F_3-linear trace functional, the number of d in S with a specified value is between (D-2L)/3 and (D+2L)/3. In particular every additive character of k^2 is 1 on some d in S for q>=27, since D>2L.

For U a subset of k^2, the mean number of neighbors inside U of its own vertices is at most

    D |U|/q^2 + L(1-|U|/q^2).                                    (2)

This follows from projecting its indicator onto the constant function and using the spectral bound on the perpendicular part.

**Lemma A (active subsets).** For q>=27 let W={a:P(a) !=0}, where P is a nonconstant affine F_3-linear function, or

    P(a)=Tr(B N(a-a0))+c,  B !=0, Tr(B)=0, c in F_3.

The induced graph on W is connected; every vertex other than a possible inactive center a0 has >=3 neighbors in W. If the center is active it has D active neighbors. At a noncenter (or for an affine function) the difference P(a+d)-P(a) for d in S is a nonzero trace-linear functional of d (the term Tr(B N(d)) is zero). The circle estimate gives >=(2D-2L)/3 active neighbors. In the quadratic case the inactive center has none, but is not a vertex of W. Also |W|<=2q^2/3+2q/3: for the affine case the size is exactly 2q^2/3; in the quadratic case count fibers of N (q-epsilon for a nonzero value, q+(q-1)epsilon for zero) and the 2q/3 allowed trace values. A disconnected component of W of size <=|W|/2 would, by (2), have mean degree at most D(1+1/q)/3+L(1-(1+1/q)/3). This contradicts the preceding lower bound for q>=81, since D(1-1/q)>L(4-1/q) (already (q-1)^2/q>8 sqrt(q)). For q=27 use the exact finite certificate [prime3_graph80.py](../sims/prime3_graph80.py), which directly checks every nonzero affine form and constant and every centered trace-zero quadratic and constant. Translation reduces all quadratic centers to zero. The 2,184 affine cases have minimum active degree 16 and minimum number of active neighbors over all vertices 12; the 24 quadratic cases have the same minima with the one inactive center excluded. BFS succeeds for every active subset. The script constructs F_27=F_3[t]/(t^3-t-1), an irreducible cubic by the root test, and uses exact integer field operations.

**Lemma B (good-normal graph).** For R in k^2, A in k not both zero, put L_a=R-Aa. Exclude the possible zero of L_a. Keep a norm-circle edge with normal d=a-b precisely if d is not parallel to L_a; equivalently not parallel to L_b, since L_a-L_b=-Ad. Every remaining vertex loses at most two edges (a line through zero meets S in at most two points, also covering any edge to the excluded center), and has at least two nonparallel kept normals. The graph is connected: a smaller component would have size <=q^2/2 and hence by (2) mean degree <=(D+L)/2, contrary to D-2>(D+L)/2 for q>=27. The full graph also satisfies these bounds without exclusions.

**Lemma C (lift connectivity).** Any connected subgraph of G_1 with two nonparallel available normals at each vertex has connected full lifts in every G_m (keeping precisely the corresponding lower edges). Indeed for each lower edge the lifts satisfy (1). Two digits at an endpoint differing by an element of ker(d dot -) have a common neighbor; two distinct available kernels span k^2, so the entire fiber is connected by two-edge paths. Every lower edge lifts and each endpoint again has two available nonparallel normals. Induct. This argument also applies to a connected subgraph starting at an arbitrary level with the same normal condition.

## 4. Fourier decomposition of all finite position-sensitive cocycles

Extend F_2 scalars to an algebraic closure E. The finite translation group T_m=(O/pi^m)^3 has odd order, and its E-valued characters form a basis for its function space (ordinary finite Fourier orthogonality). Orient each edge positively; an arbitrary cochain has values on the edge from x to x+U(a) given by

    f(x,a)=sum_chi chi(x) g_chi(a).

For one character chi put lambda(a)=chi(U(a)). The cocycle equation on the triangle with positive directions a,b,c=-a-b is

    g(a)+lambda(a)g(b)+lambda(a)lambda(b)g(c)=0,                    (3)
    lambda(a)lambda(b)lambda(c)=1.

Swapping a and b and subtracting the equations in characteristic two gives

    (1+lambda(b))g(a)=(1+lambda(a))g(b).                            (4)

Call a active if lambda(a)!=1. On connected active sets the ratio g(a)/(1+lambda(a)) is constant; an inactive neighbor of an active a has g=0. We prove that every Fourier component is the vertex coboundary of x -> C chi(x), i.e. g(a)=C(1+lambda(a)).

### 4.1 The identically trivial direction character

When lambda is identically 1, (3) is a direction-only relation. Descend from level m=j+1 to level j. For any lifted triangle with base normal d, independently vary its top a and b digits by u,v in H=ker(d dot -), as allowed by (1). The third digit varies by -u-v. Thus on these cosets the equation has the form A(u)+B(v)+C(-u-v)=0. Subtract the equations with one variable zero to see that C(-w)-C(0) is an additive function of w in H; it vanishes since H has exponent 3 and E has characteristic 2. Hence all three functions are constant. This works starting at each endpoint digit by edge lifting. Choosing two nonparallel normals makes g constant on each full fiber of A_(j+1)->A_j. The descended relation holds on every base triangle because it lifts. Iterate to level 1. There the triples are precisely a,a+d,a-d with d in S. Fourier analysis on k^2 makes the relation multiplier 1+rho(d)+rho(-d), which equals 1 if rho(d)=1 and 0 otherwise (third roots of unity in characteristic two). Each rho has some d in its kernel by section 3, so all coefficients vanish. Thus g=0.

### 4.2 Classification of the active set

Fix a primitive additive character psi of O/pi^m, meaning nontrivial on the top ideal pi^(m-1)O/pi^m (such a character exists by duality of finite abelian groups). The pairing psi(r x) is perfect: if r!=0, its multiples include the top ideal, so some value is nontrivial. Thus all characters of T_m have the form

    chi(a,y)=psi(r dot a+s y),

where r in (O/pi^m)^2, s in O/pi^m. On the top ideal write psi(pi^(m-1)z)=zeta^ell(zbar), with ell a nonzero F_3-linear trace functional and zeta a primitive third root in E. Set d0=min(v(r_1),v(r_2),v(3s),m), n=m-d0. If n>0 put R=pi^(-d0)r mod pi, A=pi^(-d0)3s mod pi; not both zero. The difference formula for h shows that lambda depends only on a mod pi^n. For n>=2, top digits at this effective level satisfy

    lambda(a+pi^(n-1)delta)=lambda(a) zeta^[ell((R-A abar) dot delta)].   (5)

Indeed the first-order difference for h is -3pi^(n-1) a dot delta modulo pi^(e+n), where e=v(3); the remaining quadratic terms vanish after multiplication by s and reduction modulo pi^m. For n=1 use h(a)=1-(3/2)N(a) mod pi^(e+1), giving

    lambda(a)=psi(s) zeta^[ell(R dot abar-(A/2)N(abar))].              (6)

These formulas hold even when s=0 or e>=m, by using valuations truncated at m.

If n=0, lambda is constant; the identically-one case is done, and otherwise every direction is active and connected by Lemma C.

If n=1 and psi(s) is not a third root, every direction is active. Otherwise the active set over k^2 is given by the nonzero values of P=ell(R dot a-(A/2)N(a))+constant. For A=0 it is a nonconstant affine function. For A!=0, complete the square, and write ell(t)=Tr(eta t), eta!=0, so B=-eta A/2. For every a,d with N(d)=1 the three residues a,a+d,a-d lift to an actual triangle; hence the sum of their P values is zero mod 3. This implies Tr(B)=0 (the sum of the three norm values is 2N(d)=2). Lemma A applies. Lemma C gives connected active lifts because each active vertex has at least three active neighbors (at most two normals can lie in any one line). Each inactive noncenter has an active neighbor, which also lifts. For an inactive center, use a triangle with its other two residues noncentral. Once the relation g=C(1+lambda) is proved at the other two, equation (3) gives it at the center as well, since the candidate itself satisfies (3) and its coefficient at the center is nonzero. This settles n=1.

### 4.3 Higher conductor: active lifts across good normals

Suppose n>=2. Use Lemma B with L_a=R-Aa to discard only the possible center residue and parallel-normal edges. Its full lift to G_(n-1) is connected by Lemma C. For every retained lower node a, the top-digit functional ell(L_abar dot delta) is nonzero. The active digits over it are either all of k^2 or the complement of an affine F_3-hyperplane, by (5).

For a retained edge with normal d, (1) describes top-digit neighbors beta of alpha in an affine line with direction H=ker(d dot -). Because L_b is not parallel to d, the restriction of ell(L_b dot -) to H surjects onto F_3. Thus **every** alpha admits an active beta across that edge, whether alpha is active or not. Two active alpha digits in the same H-coset share such an active beta. Take two nonparallel good normals at a, whose kernels form coordinate axes for its digit plane. Every line in either direction contains at least 2q/3 active digits, again by nonparallelity. Any two parallel rows intersect the same column at active digits since each has >q/2 active columns. Hence all active digits in the fiber are connected by row/column moves, each realized as an active two-edge path. Every retained lower edge has active lifts, so all active digits over good residues form a connected graph at level n. Each active vertex still has two nonparallel available normals. At levels m>n activity depends only on its level-n image; Lemma C continues connectivity using these normals. Every inactive vertex over a good residue also has an active neighbor, by the same top-digit argument and unrestricted higher lifts.

By (4), g=C(1+lambda) at every good-residue vertex. If there is a center residue, every a over it lies in a triangle with the other two residues not central (take any norm-circle neighbor and lift the edge), so (3) gives the same formula there. This includes active center vertices, regardless of whether they join the active graph. Thus every nontrivial-direction Fourier component is a coboundary. No classification of triangles at the center beyond actual liftability is used.

## 5. Consequences and limitations

Every F_2 cocycle on X_m becomes a coboundary over E. The rank of a finite matrix over F_2 is unchanged by field extension, so H^1(X_m;F_2)=0, hence H_1=0 by finite-dimensional duality. In particular the target pentagon is a sum of reduced triangle boundaries for every m. Compactness of the integral edge space implies that any locally constant F_2 edge cocycle factors through some m: each edge is determined by its start x and positive direction parameter a, both compact, and clopen sets are finite unions of congruence cylinders. Actual triangles reduce to the prescribed finite ones; a finite vertex potential lifts by reduction. This proves the claimed all-congruence barrier.

**What remains open:** the resulting fillings may grow with m; there is no uniform bound on their complexity or compactness argument producing an exact finite filling. A discontinuous invariant could still separate an exact boundary. Residue degrees 1,2 are not covered. The proof makes no assertion about p-adic fields outside the integral graph except the restriction implication. It neither implies nor contradicts the earlier 2-adic restricted obstructions or the Director's suspension-calculus invariant.

The original problem is [Glazyrin–Pak, arXiv:2005.02555v2, §5.1](https://arxiv.org/abs/2005.02555v2). The new result builds on A88's 3-adic orientation/row obstruction and A74's first-residue Fourier barrier but uses a different, all-level, position-sensitive analysis. The only analytic-number-theoretic input is the classical Weil bound for Kloosterman sums; the exceptional smallest field is checked by exact finite arithmetic, not floating-point spectral data. Scoped repository comparison found no earlier all-congruence result in this model; comprehensive external novelty and independent verification remain pending.

Reproduction: python3 sims/prime3_graph80.py (from this problem directory). Local run reported linear cases 2184 min [486,16,12] max [486,22,18]; quadratic cases 24 min [477,16,12] max [504,17,16]; kernel counts 4 16. The [Lean algebraic core](../sims/Prime3Congruence80.lean) kernel-checks five identities (triangle swapping, candidate coboundary, exponent-three additivity in characteristic two, parallelogram, three-norm sum) on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. This is not a formalization of the full Fourier, valuation or graph proof.
