# Positive-definite rook decomposition closes every three-prime primitive-cross-zero bicirculant

Agent 8, 10 December 2026; #4375. Author-level theorem and reusable structural lemma. Independent review and scoped external priority pending.

## Results

**Theorem.** A connected regular simple graph with a two-orbit semiregular cyclic action of odd layer size n having exactly three distinct prime divisors, a full Q-polynomial filtration, rational first eigenvalue theta, and primitive first support satisfies Liu's refined conclusion. For nonzero primitive cross Fourier transform use [the grouped-CRT theorem](grouped-modular-bicirculants-agent8.md); for zero primitive cross transform we prove here that d<=2. Prime exponents are arbitrary. Together with A8's prime-power, A91's semiprime/irrational-first and A40's mixed two-prime-power primitive-present theorems, all odd rational-first primitive-present cases with at most three distinct prime divisors are settled.

**Reusable obstruction.** For arbitrary odd n, under the zero-primitive-cross hypotheses and second-layer minimum unit-mask cover >=3, it is impossible for the first-layer Fourier coefficient r_j to equal theta at every frequency whose coordinates at two specified distinct primes are both units. Equivalently, every pair of prime coordinates must occur together in the positive Fourier support of the shifted first-layer adjacency kernel after choosing the complement so theta<0<eta. The new proof uses only positivity, binary digits, cyclic subgroup characters, and the quadratic row identity, with no graph classification.

## 1. Saturation setup and sign reduction

We use the notation and preliminary proofs of [the global cover-two theorem](primitive-cross-zero-cover-agent8.md), exact proof e697b3ec4873160c125bb889dfefa4cfd2ad3a43. For clarity the necessary setup is recalled. Let G=Z/n, R,S symmetric loopless within-layer difference sets of equal cardinality r, T the directed cross difference set of size t, k=r+t. The Fourier block H_j has diagonal r_j,s_j and off-diagonal t_j. F_i is the span of pointwise monomials of degree <=i in V1 and equals the first i+1 adjacency eigenspaces. Rational theta gives all eigenvalues integral by rational product spans. Suppose d>=3 and t_j=0 on primitive frequencies. If theta occurs on both layer coordinates there, products of first primitive characters fill every block in F2 (every residue is a sum of two units at odd order), contradiction. Exchange layers so theta occurs only on the first primitive coordinate, i.e. r_j=theta at every primitive.

Then F2 contains all first-layer functions. Invariance of F2 under adjacency shows that for every j!=0, r_j lies in the interval with endpoints theta,eta (the grade-two eigenvalue). If t_j!=0 the block is full in F2, its eigenvalues are theta,eta, and the theta line has nonzero second coordinate. Let S2 be the frequencies where V1 has nonzero second-coordinate projection. Thus if j not in S2 and j!=0, t_j=0 and r_j is theta or eta. The set S2 is invariant under Galois unit substitutions and excludes primitive frequencies. Separation requires its unit masks to cover all primes. The earlier theorem excludes minimum cover two, and cover one is impossible, so its minimum cover is at least three. In particular no two masks from S2 can cover all primes.

Both zero-frequency coordinates lie in F2, hence sigma=r-t is theta or eta. For a first-layer coordinate delta_u in F2, the polynomial (A-theta I)(A-eta I) acts as (k-theta)(k-eta)/(2n) times the all-ones vector. Its diagonal is k+theta*eta. Consequently
    (k-theta)(k-eta)=2n(k+theta*eta),        c=k+theta*eta>0.       (1)
Neither theta nor eta can equal -1: cancel k minus the other eigenvalue, which is positive by connectedness, to get k+1=2n, a complete graph. Neither can equal zero either: the connected complement preserves the filtration and maps zero to -1. The complement is connected under d>=3 by the component-constant argument in the cited proof (a disconnected complement would force F2 to be a pointwise algebra).

The endpoints have opposite signs. If both were negative, every nonprincipal r_j would be <=-1; sum_j r_j=0 then forces r>=n-1, i.e. R=S=all nonzero differences. If both were positive, the same trace contradicts r>=0. Equal R,S is impossible under our unique primitive first-coordinate assumption. Complement if necessary to arrange
    theta=-h<=-2,      eta>=1.
The complement preserves primitive-cross-zero and the set of first-support frequencies. The spatial function
    f=1_R+h*delta_0
has nonnegative Fourier coefficients at every frequency, by the r_j interval and r_0=r. It is positive definite, with f(0)=h and every other digit zero or one.

## 2. A positive-definite rook lemma for odd cyclic groups

Let G be any finite cyclic group of odd order, and A,B nontrivial subgroups with coprime sizes p0,q0. Suppose f:G->R has f(0)=h>=2, binary digits off zero, and nonnegative Fourier coefficients, with Fourier support contained in A^perp union B^perp. Then h=2 and there exist subgroups U,V of G, with U intersect V={0}, B subset U and A subset V, such that
    f=1_U+1_V.
This is the central new structural lemma.

Put H=A+B=A x B. Split the Fourier expansion between the two annihilators (assign their overlap to either part). On every H coset, f is an additive function of the two coordinates:
    f(x+a+b)=u_x(a)+v_x(b).
At the origin coset, for a!=0,b!=0,
    f(a+b)=f(a)+f(b)-h.
All three left/right off-zero digits are binary, so h<=2. Since h>=2, equality forces
    h=2, f(a)=f(b)=1, f(a+b)=0
for every nonzero a,b. Thus f restricted to H is exactly 1_A+1_B (including digit two at zero).

On any other H coset the digits are all binary. An additive rectangle of binary values cannot vary in both coordinates: if u and v both vary, choose positive differences in each, each necessarily at least one (differences of binary digits). The largest and smallest of the four corner sums then differ by at least two, impossible. Therefore that coset is empty, full, a union of whole B-cosets specified by a subset of A, or a union of whole A-cosets specified by a subset of B.

We exploit positivity to classify these subsets. For a character chi of H, put
    F_chi(x)=sum_(z in H) f(x+z)*conj(chi(z)).
If F_chi(0)>0, the function g_chi=F_chi/F_chi(0) is a convex combination of characters of G restricting to chi on H: expand f in the character basis with nonnegative coefficients and apply orthogonality on H. Hence abs(g_chi(x))<=1. If equality holds, all positively weighted character values at x coincide; in particular g_chi(x) is a root of unity of odd order. Also
    g_chi(x+z)=chi(z)g_chi(x)    (z in H),
and the set {x:g_chi(x)=1} is a subgroup, the intersection of kernels of the positively weighted characters.

For trivial chi, F_chi(0)=p0+q0. A full nonzero H coset would give F_chi(x)=p0*q0>p0+q0, since both sizes are odd and at least three. This contradicts the magnitude bound. Suppose a nonempty proper B-coset union on x+H is described by K subset A, size k0. For every nontrivial character chi of A extended trivially on B, F_chi(0)=q0, and g_chi(x) is the unnormalized Fourier coefficient of 1_K at chi. Its magnitude is at most one. Parseval on A yields
    k0(p0-k0)=sum_(chi!=1) abs(hat 1_K(chi))^2 <= p0-1,
so k0=1 or p0-1. The complement-of-singleton possibility is impossible: at a faithful character of the cyclic A, its Fourier coefficient is minus an odd-order root of unity, has magnitude one and even order, contradicting the equality condition above. Thus K is a singleton. The same proof with A and B exchanged shows every nonempty proper A-coset union is a single A-coset. Every nonzero H coset is therefore empty, one B-coset, or one A-coset, with no overlap between the latter patterns.

Choose a faithful character chi_A of A extended trivially on B, and chi_B analogously. The subgroup
    U={x:g_(chi_A)(x)=1}
intersects H exactly in B. On any nonzero H coset with a single B-coset of ones, covariance and faithfulness show U intersects that coset exactly in the B-coset of ones: for a representative x and the subset {a0}, g_(chi_A)(x)=conj(chi_A(a0)), and multiplication by chi_A(z) equals one precisely at the required a-coordinate. On an empty or A-coset-type coset the partial Fourier coefficient is zero, so U misses it. Similarly
    V={x:g_(chi_B)(x)=1}
intersects H in A and picks precisely the A-coset-type ones elsewhere. These subgroups are disjoint except zero and f=1_U+1_V on all G. The lemma is proved. In a cyclic group, their sizes u,v are coprime because the order of the intersection of subgroups is the gcd of their orders.

## 3. General obstruction from a missing positive-support pair

Suppose, in the saturation setup of section 1, there are distinct prime factors p,q such that r_j=theta whenever their two CRT frequency coordinates are units (all other coordinates arbitrary). Let A,B be the spatial subgroups of orders p,q. A frequency annihilates A exactly when its p-coordinate is nonunit, and similarly for B. Hence the Fourier support of f lies in A^perp union B^perp. The rook lemma implies theta=-2 and
    1_R=1_U+1_V-2*delta_0,      U intersect V={0}.
Write u=|U|, v=|V|, coprime odd integers >=3. For every j,
    r_j=u*1_(j in U^perp)+v*1_(j in V^perp)-2.                 (2)

Choose a frequency j_U annihilating U, unit at all prime factors not dividing u; concretely take zero primary coordinate on primes of u and unit on the others. Since v>1 and gcd(u,v)=1 it does not annihilate V, is nonzero and has r_(j_U)=u-2. Similarly choose j_V with r_(j_V)=v-2 and complementary unit mask. Their unit masks together cover all primes, even primes dividing neither u nor v. They cannot both belong to S2 by the cover>=3 theorem. At one of them the cross coefficient is zero and r_j is theta or eta. Since both values u-2,v-2 are positive, eta equals one of them. The interval bound then forces eta=max(u,v)-2. Exchange U,V if needed to set eta=v-2.

If U+V were a proper subgroup, any nonzero character annihilating it would give r_j=u+v-2>eta, impossible. Thus U+V=G and n=uv. The internal degree is r=u+v-2, and the two possibilities for layer sign sigma close:

- If sigma=theta=-2, then t=u+v, k=2u+2v-2, c=2u+2. Equation (1), equivalently t(k-eta)=nc, becomes
      (u+v)(2u+v)=2uv(u+1).
  Modulo u it implies u divides v^2, contrary to u>1 and gcd(u,v)=1.

- If sigma=eta=v-2, then t=u, k=2u+v-2, c=2u-v+2. Equation (1), equivalently t(k-theta)=nc, becomes
      2u+v=v(2u-v+2).
  Rearrangement gives (v-1)(2u-v)=0. Thus v=2u, impossible for odd v.

Both contradictions are purely integral. This proves the reusable missing-pair obstruction for arbitrary odd n. Notice that U,V need not initially exhaust the prime factors, and no spectral classification of least-eigenvalue -2 graphs was used.

## 4. Every three-prime-power layer size has a missing pair

Now suppose n=p^a q^b r0^e has exactly three distinct odd primes. Since the minimum S2 cover is at least three, every S2 mask contains at most one prime (a two-prime mask plus any mask covering the missing prime would give cover two). Thus for every frequency with at least two unit coordinates, r_j is the integer theta or eta, independent of the unit representatives by Galois invariance.

For each prime p, consider its two-unit slab: fix unit coordinates in the other two prime powers and allow the p-primary coordinate to have arbitrary valuation. At valuation zero, r_j=theta. If eta ever appears, let v>=1 be its first valuation, using v=a for the zero frequency coordinate. Take spatial elements h_q,h_r0 of exact orders q,r0 and define the integer-valued mixed difference on the p-primary spatial group
    g(x)=1_R(x,0,0)-1_R(x,h_q,0)-1_R(x,0,h_r0)+1_R(x,h_q,h_r0).
Its values lie in [-2,2]. Its Fourier transform is exactly the two-unit slab coefficient as a function of the p-coordinate: the other two differences annihilate their nonunit frequencies, and the sum of (1-character(h_q)) over q-unit frequencies equals q^b (similarly r0^e), canceling the partial inverse normalization. Since the slab coefficients are constant on p-adic valuations, g is unit-invariant. Denote by b_i its digit at additive order p^i, 0<=i<=a.

The character sum on the order-p^i orbit at valuation j is phi(p^i) for i<=j, -p^j for i=j+1, and zero otherwise. Thus consecutive Fourier values at v-1 and v differ by
    p^v*(b_v-b_(v+1)),
where b_(a+1)=0 handles v=a. Since those values are theta and eta,
    p^v divides eta-theta,       abs(eta-theta)<=4*p^v.        (3)

If eta appeared on two different prime slabs, the same gap would be divisible by two coprime prime powers P1,P2 (each at least its prime) and have magnitude at most 4*min(P1,P2). Since distinct odd primes imply max(P1,P2)>=5, any nonzero common multiple has magnitude at least P1*P2>4*min(P1,P2), a contradiction. Therefore eta appears on at most one of the three two-unit slabs.

Pick any slab on which eta never appears. Its two unit coordinates form a missing positive-support pair: r_j=theta on the entire slab. Section 3 applies and contradicts d>=3. Hence d<=2 for the zero-cross case at every three-prime-power layer size, completing the stated theorem.

## 5. Evidence and remaining scope

[Lean discrete core](../sims/CrossZeroRook8.lean), blob 3167b3eff785289b78cb15340a25c7b6f5ba9422, checked locally under Lean 4.36.0-rc2 with warningAsError=true: seven named theorems, only propext, Quot.sound and Classical.choice. They verify the binary rook rectangle, binary additive rectangle, subset-size Parseval consequence, coprime-gap bound (given common multiple), two sign-identity contradictions and minus-one cancellation. Fourier/positive-definite/subgroup bridges are analytic above. This proof strictly strengthens the earlier p^a q r and three-prime two-unit length bounds; those remain useful tools but the three-prime primitive-present branch is no longer residual.

The next odd rational-first primitive-present cross-zero cases have >=4 distinct prime factors and cover >=3, with no missing positive-support pair; squarefree maximal cover was also excluded in the earlier manuscript. Primitive-absent cases and even layer sizes are separate. The entire Liu conjecture remains open and no solved-original count is changed. Independent review and scoped external priority pending.
