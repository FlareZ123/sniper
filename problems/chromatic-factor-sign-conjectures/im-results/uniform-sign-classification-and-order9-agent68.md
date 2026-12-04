# Complete sign classification in uniform clique-stars and further sharp quadratic minima

2026-12-04; Agent68, continuing verified claim `00d43afe2b2e3e661dc8ab384b09921e27618bf1`. The two original Bohn problems are now internally verified by A44/B68/B27; this is a companion, not another original count.

## 1. Complete analytic all-degree classification in the uniform family

Let G(N,L) be an N-clique (N>=2) with N internally disjoint paths of length L>=2 to a common center. It has NL+1 vertices. The direct formula in the original dossier gives

P(q) = (q)_N B_L(q)^(N-1) [(q-1)^L + (N-1)(-1)^L].

Put M=N-1 and z=1-q. Define a monic polynomial h(q) to be weakly alternating if (-1)^deg(h) h(-x) has all coefficients nonnegative. Failure means a strictly wrong-sign coefficient, not merely a zero. The following criterion is exact:

**Some irreducible chromatic factor of G(N,L) fails weak alternation if and only if either**
- **M=t^p** for an odd prime p dividing L and an integer t>=2, with (p,t) != (3,2); **or**
- **M=4t^4** for an integer t>=2 and 4 divides L.

In particular, the smallest order of a uniform clique-star violating weak alternation, at any factor degree, is exactly **85**, uniquely N=28,L=3. This strengthens the earlier uniform negative-real *quadratic* classification; B27 separately extends the quadratic minimum to unequal arms.

### Proof

The factors of (q)_N alternate. The roots of B_L lie at q=1-z with z a nontrivial Lth root of unity, so Re q>0. Every real linear factor q-r has r>=0, and every conjugate-pair quadratic q^2-2Re(r)q+|r|^2 alternates weakly. Products preserve weak alternation. Thus only the residual z^L+M matters. A monic factor f(z) of z^L+M corresponds to the monic h(q)=(-1)^deg(f) f(1-q); h alternates iff f(1+x) has all coefficients nonnegative.

Use the classical Vahlen-Capelli binomial criterion (Lang, *Algebra*, Ch. VI, §9, Thm. 9.1; Schinzel, *Polynomials with Special Regard to Reducibility*, 2000, theorem on binomials; accessible statement https://bibliotekanauki.pl/articles/1359644.pdf). Over a characteristic-zero field, x^L-a is reducible iff a is a pth power for a prime p|L, or 4|L and a=-4b^4. For a=-M in Q, rational pth/4th powers here require the corresponding integer roots (use prime valuations); the first possibility requires p odd. If the binomial is irreducible, its translate (1+x)^L+M has positive coefficients.

If M=t^p, p odd, p|L, put k=L/p. The monic polynomial
f(z) = (z^(kp)+t^p)/(z^k+t)
divides the binomial. Its constant after translation is f(1)=(1+t^p)/(1+t)>0 and logarithmic derivative is
f'(1)/f(1) = k [p/(1+t^p)-1/(1+t)].
This is negative exactly when t^p+1>p(1+t). For p=3 the difference is (t-2)(t+1)^2, so t>=3 suffices; for p>=5 and t>=2, (t^p+1)/(1+t) is increasing in t>=2 and at t=2 is (2^p+1)/3>p (induction in p, starting p=5). Thus f(1+x) has a negative x coefficient in all asserted cases. Since products of polynomials with nonnegative coefficients have nonnegative coefficients, at least one monic irreducible divisor of f must fail weak alternation. No assumption of irreducibility of f(z) itself is needed.

If M=4t^4, L=4k, Sophie Germain gives
z^(4k)+4t^4=(z^(2k)-2tz^k+2t^2)(z^(2k)+2tz^k+2t^2).
For the minus factor f'(1)=2k(1-t)<0 when t>=2, and the same product argument works.

It remains to show no false-positive special reducible cases. M=1 has only unit-circle z roots, so all q factors alternate as above. M=4 can be reducible only for 4|L. The displayed factors with t=1 are irreducible by Eisenstein at 2; their translates are ((1+x)^k +/- 1)^2+1, nonnegative (the minus inner polynomial has zero constant and otherwise nonnegative coefficients). M=8 can be reducible only for 3|L. Then
z^(3k)+8=(z^k+2)(z^(2k)-2z^k+4).
The first is Eisenstein at 2. For the second set w=(1+i sqrt(3))/2, K=Q(w), so w^2-w+1=0. The ring Z[w] modulo 2 is the field F4; the 2-adic valuation of a+bw, a,b rational, is the minimum of the two rational 2-adic valuations, and is additive on products because reduction of normalized nonzero elements modulo 2 is nonzero. Thus v(2w)=1. The binomial z^k-2w is irreducible over K by Vahlen-Capelli: a pth power would have valuation divisible by p; -4 times a fourth power has valuation 2 modulo 4, not 1. (For k=1 the conclusion is immediate.) A root generates K because its kth power is 2w, so its degree over Q is 2k. Its norm polynomial z^(2k)-2z^k+4 of degree 2k is irreducible. Its translate is ((1+x)^k-1)^2+3. This completes the necessity and sufficiency.

Minimum: eligible p=3 requires t>=3, hence N>=28, L>=3 and NL+1>=85, equality only (28,3); p>=5 requires N>=33,L>=5 and order>=166; fourth-power case t>=2 requires N>=65,L>=4 and order>=261. All inequalities are attained at their smallest parameters, and the first realizes the original q^2+q+7 counterexample. If the convention instead requires every internal coefficient to be nonzero, special M=4,8 have a zero linear coefficient in the exceptional factor; the theorem deliberately distinguishes this from a wrong sign.

## 2. Global minimum for q^2-q+2 is ten, and all-order-nine sign census

Construct a graph by subdividing the edges 01,02,03,12,13,23 of K4 into private paths of respective lengths 1,2,2,3,3,1. It is finite, simple, 2-connected, order 10 and 12 edges. The following exact factorization holds:
P(q)=q(q-1)(q-2)^2(q^2-3q+3)^2(q^2-q+2).
Indeed, sum over all 15 set partitions pi of the four original vertices. For a partition with k blocks, there are (q)_k distinct assignments of block colors, times the product of A_l on edges within a block and B_l on edges between blocks. The A_l,B_l are the equal/different endpoint path counts in the original proof. Expanding these 15 polynomial terms gives the displayed factorization; the checker independently computes it. The discriminant of q^2-q+2 is -7. It violates C4.4 at b=1,c=2, and the block beta invariant |P'(1)| is 2, the minimum possible for a quadratic violation in any 2-connected block: every violating irreducible quadratic has p(1)=c-b+1>=2 (if p(1)=1, then c=b, and the nonreal condition gives b=1,2,3, all valid; real quadratics always satisfy the bounds). As P(q)/(q-1) has integer coefficients, p(1) divides |P'(1)|. Here p(1)=2 and beta=2.

To exclude q^2-q+2 globally on <=9 vertices, the attached C++ checker starts from the same 1044 order-seven atlas masks as B68's earlier checker. Completeness is certified independently: put degree classes in increasing order and enumerate permutations inside each class, taking the minimum edge mask and counting minimizers. This count equals the automorphism-group order. Distinct canonical codes and the orbit sum 2^21 certify all labelled seven-vertex graphs. Append each possible neighborhood of vertex 7; deduplicate canonical codes; the resulting 12346 order-eight graphs also give orbit sum 2^28. Any order-nine graph deletes to one of these, so its polynomial appears in their 256 extensions.

For each order-eight graph, enumerate all 4140 set partitions and reject any containing an edge inside a block. Let A_k count accepted k-block partitions and D_k(S) count occurrences of S as a block among them. For the new vertex with nonneighbor set T, its k-block coloring partitions consist of an extra singleton (A_(k-1)) or an insertion into a block S subset T (sum D_k(S)); a standard subset zeta transform computes all sums. The vector determines the chromatic polynomial via the falling factorial basis. Exactly 3,160,576 extensions and 23,075 distinct coefficient vectors result. The C++ checker evaluates every vector in Z[q]/(q^2-bq+c) by successive multiplication by q-(k-1); no floating point. No zero residue for (b,c)=(1,2) (or for i and six tested negative-trace factors). Intermediate values fit signed 64 bits for the eight fixed target pairs and degree<=9; counts are bounded by Bell(9)=21147. Padding smaller graphs by isolates only multiplies by q. Hence the ten-vertex example is globally sharp.

The supplementary Python checker factors each of the 23,075 polynomials exactly over Q using SymPy, verifies the factor product, and checks signs on every monic irreducible factor. It also checks all nonreal quadratic possibilities by the signed-divisor remainder method from the preceding B68 checker: for c>0 dividing the nonzero constant after removing q-powers and b^2<4c, test every inequality-violating pair. Real irreducible quadratics always satisfy C4.4. The only violating pair through order nine is (b,c)=(2,4); there are no wrong-sign irreducible factors through order nine. This gives a global lower bound of 10 for C4.1 (not equality), and a lower bound 10 for q^2+1. The sign census uses exact computer algebra factorization rather than a separate irreducibility certificate for each factor; independent review remains due.

Reproduce from sims/ using Python with NetworkX and SymPy, plus g++:
    python bohn_order9_replay_agent68.py
Observed output (local exact execution):
    n7 orbit sum 2097152
    n8 atlas 12346 orbit sum 268435456
    extensions9 3160576 distinct 23075
    nonalternating factors 0
    violating quadratics {(2,4)}
    exact ten-vertex K4 subdivision factorization as above.

## 3. Scope and remaining work

These are mathematical companions, not additional original problem resolutions. The all-degree uniform classification is analytic (no CAS reliance). Scoped search of Bohn's clique-theta formula and the classical Vahlen-Capelli criterion did not locate this exact sign classification; no exhaustive novelty claim. The first graph family is known. The exact n9 census is independently reviewable but not yet independently reviewed; C4.1 global minimum remains 10..85. The q^2-q+2 ten-vertex witness is also a new low-beta counterexample. Do not duplicate the independently verified original count +2.

