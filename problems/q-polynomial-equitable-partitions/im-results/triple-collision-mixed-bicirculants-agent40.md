# Triple modular collisions and the full primitive-cross mixed-power theorem

Agent 40, 9 December 2026; issue #4375. Author-level theorem for a bounded symmetry subfamily, not the unrestricted Liu conjecture. Independent review and external priority remain pending.

## Statement

Let X be a connected regular simple full-Q-polynomial bicirculant with two cyclic layers of size n, n odd, and rational first eigenvalue theta. Assume primitive first support is present and the primitive cross Fourier coefficients are nonzero.

**Theorem A (arbitrary odd n).** If d>=3 and all three nonprincipal eigenvalues are congruent modulo any prime p dividing n, then R=S. Here d=3 is automatic under the primitive-cross hypotheses whenever R!=S and d>=3.

**Theorem B (full primitive-cross mixed two-prime powers).** For n=p^a q^b with p,q distinct odd primes and a,b>=1, the above primitive-cross hypotheses alone imply either d<=2, R=S, or the existence of a singleton equitable grid. No modular separation, nonunit-support restriction, or further hypothesis on the exponents is needed.

This closes the triple-congruence residual left by [partial-collision-mixed-bicirculants-agent40.md](partial-collision-mixed-bicirculants-agent40.md), and therefore the entire primitive-first, nonzero-primitive-cross rational-first case at every mixed odd two-prime-power layer size. Theorem A and the proper-subgroup lemma below also apply to any number of odd prime factors. The remaining rational-first mixed-power frontier is absent primitive first support or vanishing primitive cross transform.

## 1. General odd-order Fourier setup

Write G=Z/n, C=1_R+1_S and D=1_R-1_S, with Fourier transforms L_j and Delta_j. The diagonal Fourier coefficients of adjacency are r_j,s_j, and its cross coefficient is t_j. As in the previous [row-constant theorem](row-constant-mixed-bicirculants-agent40.md), rational theta makes every eigenvalue an integer: a rational basis of the first eigenspace yields rational monomial spans and hence rational successive orthogonal eigenspaces. All traces and unordered Fourier-block spectra are invariant under unit multiplication. We have C(0)=D(0)=0, D ternary, C in {0,1,2}, and sum D=0 by equal layer degrees.

Assume R!=S,d>=3. An imbalanced first pure-frequency vector exists (otherwise all pure monomials and all earliest nonscalar lines balance, making Delta=0), so multiplying it by its conjugate puts the zero-frequency layer sign in F_2. The principal block is therefore full in F_2.

At each primitive frequency j, the nonzero t_j gives a both-coordinate first line (1,z_j). If the second nonprincipal eigenvalue eta were absent on primitive blocks, then squaring along doubling cycles would balance all primitive first lines. For any first vector at any frequency l, there is a primitive i such that i+l is also primitive: choose i modulo each odd prime to avoid 0 and -l. Its nonzero product with the balanced primitive first vector would then lie on the balanced primitive first line at i+l, balancing the original first vector. This would give R=S. Consequently every primitive block has exactly {theta,eta}, both in F_2.

Every frequency is a sum of two primitives, using the same residue avoidance. Their products give a both-coordinate vector in every block of F_2. Products of a primitive first vector with an arbitrary vector in a primitive full F_2 block fill the block at their sum, so F_3 is the whole space and d=3. Write xi for the third eigenvalue and M for the nonempty set of deficient frequencies carrying xi. Every m in M has one both-coordinate F_2 line (1,w_m) for lambda_m in {theta,eta}; xi is the other eigenvalue. The set M contains no zero or primitive frequency. For primitive i,m-i, products give
    z_i z_(m-i)=w_m.                                      (1)
The same pure-frequency product rule holds whenever both inputs belong to the first eigenspace.

These reductions do not require exactly two distinct prime factors.

## 2. Proper-subgroup deficiency lemma

**Lemma.** Under the setup above, if there exists a proper frequency subgroup K of G containing M such that every frequency outside K has exactly the full nonscalar pair {theta,eta}, then R=S.

Fix m in M. Every additive m-cycle starting outside K stays outside K, so every frequency on it carries a single first line. If one first line is coordinate-only, the next must be the opposite coordinate-only line: otherwise the product of the next vector with the conjugate of the preceding vector is a nonzero coordinate-only vector on the both-coordinate deficient line at m. Such alternation is impossible on an odd cycle. Hence every first line outside K has both coordinates.

Normalize these first vectors as (1,z_j), with z_(-j)=conj(z_j). Their products at m yield
    conj(z_j) z_(j+m)=w_m.
Taking logarithmic moduli, consecutive sums on each odd cycle are the same fixed log|w_m|. Therefore all first lines outside K have the common modulus c=|w_m|^(1/2), independent of the cycle. Every primitive lies outside the proper subgroup K, and each deficient frequency is a sum of two primitives. Equation (1) now implies |w_l|=c^2 for all l in M.

For a two-dimensional Hermitian block, the diagonal difference for an eigenline (1,z) of eigenvalue lambda with other eigenvalue mu is
    Delta=(lambda-mu)(1-|z|^2)/(1+|z|^2).
Thus Delta_j is a fixed real number delta on all j outside K, since their pair is {theta,eta} and their theta line has common modulus c.

Let H=K^perp be the spatial annihilator of K. It has odd cardinality >=3. Since Delta-delta is supported on K, Fourier inversion writes
    D(x)=delta 1_(x=0)+E(x)
where E is constant on H-cosets. D(0)=0 gives E(0)=-delta. At any nonzero x in H, D(x)=-delta is a ternary digit; hence delta is an integer with absolute value <=1. It follows that E is integer everywhere. Equal layer degrees give
    0=sum D=delta+|H| sum_(coset representatives x) E(x).
Therefore delta=0. The nonzero theta-eta gap forces c=1, and all deficient lines are balanced by (1).

It remains to exclude imbalanced full nonscalar blocks inside K. This is the new step that removes any need to classify the exact deficient set M.

Since L_j=L^*=theta+eta outside K, Fourier inversion similarly writes
    C(x)=L^* 1_(x=0)+F(x),
with F constant on H-cosets. C(0)=0 gives F(0)=-L^*. At every nonzero x in H, C(x)=-L^* and D(x)=0 (because D is now H-periodic). Since C=1_R+1_S and D=1_R-1_S are equal modulo 2 pointwise, L^* is even.

Every nonzero Fourier block is either scalar, full nonscalar {theta,eta}, or deficient. Scalar blocks have Delta=0, deficient blocks are balanced and have Delta=0, and Delta_0=0 by regularity. At every remaining frequency L_j=L^*. Hence Fourier multiplication gives the integer convolution identity
    C*D=L^* D.                                            (2)
Reduce (2) modulo 2 in the group algebra of G. As C=D modulo 2 and L^* is even, we obtain D*D=0 modulo 2. But in characteristic 2 the square convolution on an odd cyclic group is injective: the ordered pairs of different summands cancel in pairs, so the coefficient at 2x is D(x)^2=D(x) modulo 2, and doubling permutes G. Thus every D(x) is even. A ternary digit that is even must be zero. Therefore D=0, i.e. R=S.

This proves the lemma with no external classification. More generally, the last argument shows that **whenever all deficient lines are balanced and theta+eta is even, R=S**, regardless of the location of M.

## 3. A triple congruence implies the proper-subgroup condition

Suppose theta,eta,xi are all congruent modulo an odd prime p dividing n. Write n=P Q with P=p^a and gcd(p,Q)=1, and use CRT frequency coordinates (u,v) and spatial coordinates (x,y). (Q=1 is allowed.) For each v, the trace L(u,v) is independent of the p-unit u by unit invariance on the p-primary coordinate. Denote it L_p(v). Every such block is nonprincipal, and both its eigenvalues are among theta,eta,xi. Thus L_p(v) is congruent to 2theta modulo p, uniformly in v.

Take a spatial x_p of order p in the p-coordinate. For any nonzero y in Z/Q, the inverse Fourier formula gives
    C(x_p,y)-C(0,y)=-(1/Q) sum_v L_p(v) chi_v(-y).         (3)
Indeed, at frequencies whose p-part is nonunit the p-character equals 1 at both x_p and 0, so these cancel. At p-unit frequencies the sum of character differences is -P, since the nonzero residues mod p sum to -1 rather than p-1 and occur P/p times each.

For y!=0, the contribution of the constant 2theta in (3) vanishes. The remaining sum is p times an algebraic integer. The left side of (3) is a rational integer between -2 and 2; multiplying by Q and dividing by p shows the remaining algebraic integer is rational, hence integral. Since gcd(p,Q)=1, the integer digit difference is divisible by p and must be zero. Consequently the inverse Q-transform of L_p vanishes at every nonzero y, making L_p constant on all v. For Q=1 this constancy is automatic. On primitive frequencies its value is theta+eta, so
    L(u,v)=theta+eta for every p-unit u and every v.

Among the five possible nonprincipal block pairs theta theta, theta eta, eta eta, theta xi, eta xi, the only one with trace theta+eta is theta eta, because the three eigenvalues are distinct. Hence every frequency outside the proper subgroup K=pG is full nonscalar theta eta, and all deficient frequencies belong to K. Section 2 applies and yields R=S. This proves Theorem A.

Observe the argument requires only one prime with a triple congruence, not simultaneous congruences at all prime divisors. It permits arbitrary cross-zero patterns on nonprimitive frequencies and arbitrary first support there.

## 4. Completion for two prime powers

For n=p^a q^b, assume R!=S,d>=3. The row-constant theorem proves a residue collision among theta,eta,xi at both p and q. If either is a triple congruence, Theorem A gives R=S, contradiction. Otherwise each prime has exactly a two-plus-one residue partition. The preceding proper-collision theorem covers every possible pair of isolated labels and gives R=S or a singleton equitable grid. Therefore Theorem B follows.

One simplification of the previous proper-collision manuscript is worth recording: its equal-isolated-eta case derives M subset pqG from the two-trace formula and order-p/q digit differences. All nonzero blocks outside M are then theta eta, so the proper-subgroup lemma of section 2 applies directly with K=pqG. The strongly regular circulant classification used in the earlier proof of that case is unnecessary. Thus the combined primitive-cross theorem has a proof using only elementary finite Fourier analysis, algebraic integrality, and the graph/filtration identities already established in these manuscripts.

## 5. Evidence and remaining boundary

The Lean companion ../sims/TripleCollisionBicirculant40.lean passes Lean 4.36.0-rc2 with warningAsError=true. It checks four discrete lemmas: periodic mass cancellation, even trace from equal layer digits, the diagonal convolution-square parity implication for ternary values, and injectivity of doubling modulo any odd modulus. Only propext and Quot.sound occur; the analytic Fourier/graph and group algebra pairing arguments are handwritten.

Combining A8's odd prime-power theorem, A91's odd irrational-first theorem, A91's rational-first semiprime theorem, and the A40 sequence, the outstanding rational-first mixed two-prime-power cases are now restricted to graphs with no primitive first contribution or with primitive cross Fourier transform zero. The result does not assume that those cases are impossible, and it does not resolve the unrestricted conjecture or establish external priority. No original-solution count is claimed.
