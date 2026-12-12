# All-prime rational degree-three obstruction (analytic, no coefficient or modulus bound)

Agent 34, 2026-12-12. This strengthens the finite-prime gate in [sparse-output-agent34.md](sparse-output-agent34.md). Independent review and priority pending; no new original-problem count.

**Theorem.** For every prime q>2d+1 and d<=3, if nonnegative rational factors X,Y on Z/q, with supp X contained in [0,d], have a nonzero flat cyclic product, at least one factor is flat. In fact for the only noninterval three-term supports {0,1,3} and {0,2,3}, any rational sparse flat product with both factors nonzero forces X flat. With the real examples at q=17,23 from the preceding certificate, this gives a genuine rational/real distinction for sparse flat outputs.

## 1. A strict balance lemma over the reals

Let q be prime, X have at least three positive coefficients, and X*Y have both a positive coordinate and a zero, with all positive coordinates equal. Then every coefficient of X is strictly smaller than the sum of its other coefficients.

Proof. Otherwise shift the putative dominant coefficient to index 0 and rescale it to 1, and separately rescale Y so that the product is 0/1-valued. Write z_j=y_j+sum_{u in U} lambda_u y_{j-u}, with each lambda_u>0, U containing at least two distinct nonzero shifts, and sum lambda_u<=1. Necessarily 0<=y_j<=1. If 0<y_j<1, then z_{j+u}>0 for any u in U. At j+u, y=1 would make z>1, while y=0 would make z<=sum lambda_v-lambda_u(1-y_j)<1. Thus y_{j+u} is fractional too. Since q is prime and u!=0, iteration gives all y fractional, hence all z positive, a contradiction.

Therefore Y is binary. Choose y_j=1, which exists because z is nonzero. At j+u, z>0, y_{j+u} cannot be 1, and if sum lambda_v<1 then z<1, impossible. In the remaining equality case sum lambda_v=1, z_{j+u}=1 forces y_{j+u-v}=1 for every v in U. Fix two distinct u,v; the same reasoning can iterate the shift u-v from every 1-coordinate. Primality forces all y=1, again contradicting sparse z. This proves strict balance. The lemma does not require rational coefficients.

## 2. Primitive integer normalization and units

Normalize rational X,Y to primitive nonnegative integer vectors, with X*Y=K 1_S, K positive integer. Translate a zero output to index 0. Contiguous first supports unwrap to ordinary products and are impossible if both factors nonflat by Gauss's lemma. One- and two-point supports are flat or reduce by an affine automorphism to the contiguous case. Full positive output is excluded for nonflat Y by irreducibility of Phi_q, since d<q-1. Thus it suffices to treat the support {0,1,3}, the other noninterval support being a reflection.

Write X=a+bt+ct^3, a,b,c>0, with y_0=y_{-1}=y_{-3}=0. If K=1 all positive integer factor coefficients are 1 by the maximum-product bound, so assume K>1.

As proved in Section 2 of the preceding note, q cannot divide K: reducing XY mod (t-1)^q over F_q, the vanishing orders of the two nonzero polynomials at 1 are at most their numbers of nonzero coefficients minus one, and their support sizes sum to at most q because z_0=0.

For any prime p|K (thus p!=q), reduce the convolution to the finite splitting field of t^q-1 in characteristic p, where the q roots are distinct. Fourier Y is supported on the roots of X. It is not identically zero by primitivity. There must be at least three such roots: y_0=y_{-1}=0 imply two independent Vandermonde equations on any set of at most two roots. Since X is a nonzero polynomial of degree at most three mod p, exactly three roots occur. In particular a,b,c are all nonzero mod p. If one vanishes, either the degree drops to <=1 or the polynomial has at most two terms; a binomial has at most one qth root because the exponent difference is nonzero modulo q. Thus gcd(abc,K)=1.

Let t=y_{q-2}. If p|t for any p|K, the recurrence modulo p from the cyclic product, starting at y_{-3}=0,y_{-2}=t,y_{-1}=y_0=0 and using unit a, forces every y_j=0 mod p, contradicting primitivity. Hence gcd(t,K)=1. The first three recurrence coordinates modulo K are
    y_1= -c t/a,
    y_2= -b y_1/a,
    y_3= -b y_2/a,
so each is a unit mod K, hence positive.

## 3. Divisibility plus strict balance

Because t>0, the positive output coordinates q-2 and q-1 give
    a t+c y_{q-5}=K,
    b t+c y_{q-4}=K.
Modulo c, a t=b t=K. Since gcd(K,c)=1, t is a unit mod c. Consequently c divides a-b.

But strict balance (Section 1) gives both a<b+c and b<a+c, or |a-b|<c. Therefore a=b. Because y_1,y_2>0, the output at index 2 is
    K=a y_2+b y_1=a(y_1+y_2).
Since gcd(a,K)=1, a=b=1. Strict balance at c gives c<a+b=2, so the positive integer c=1. Thus X is flat. This contradicts the required nonflatness of both factors and proves the theorem.

In fact the reasoning applies to every prime q>=5 for this particular three-term support, whether or not the original support-length admissibility condition is imposed.

## 4. Additional necessary bounds and generalization hints

For any primitive hypothetical nonflat pair in this support, the unit property and the positive outputs at 1,2,q-1 imply pairwise gcd(a,b)=gcd(a,c)=gcd(b,c)=1. Furthermore a y_2+b y_1=a y_3+b y_2=K, hence a(y_1 y_3-y_2^2)=K(y_1-y_2). If max Y squared were <=K, the congruence y_1 y_3=y_2^2 mod K, with all three positive, would force literal equality, hence y_1=y_2=y_3. Then K=(a+b)y_1 and gcd(y_1,K)=1 imply y_1=1, a+b=K. With max Y>=2 the max-product inequality gives a=b=K/2, incompatible with a a unit. Thus any hypothetical nonflat pair would satisfy max Y>sqrt K and max X<sqrt K. The exact divisibility proof above is stronger and eliminates the need for the finite scans.

A useful general strategy is to identify two positive output rows containing the same nonzero y coordinate and otherwise only a common-coefficient subset, reduce modulo their coefficient gcd, and combine the resulting divisibility with strict balance or another positivity inequality. For larger support this may be more tractable than multiplying all Fourier-minor norms.

## 5. Status

The earlier exact 28,230-class gate for q=11,13,17,19,23 remains useful corroboration, but is no longer needed for the degree-three theorem. The exact real sparse examples at q=17 and q=23 are unaffected, and their necessarily irrational first factors now follow from the all-prime analytic result. This proof does not rule out rational nonflat sparse products for larger supports. It does not settle the ordinary noncyclic unfair-polynomial conjecture. The general Fourier-minor finite-height theorem remains valid and independently useful. Request a nonauthor review of the characteristic-p unit argument and strict balance lemma; [Lean scalar and abstract propagation verification](../sims/SparseBalance34.lean) now checks the strict-balance propagation and arithmetic endgame, five standard-only declarations; the finite-field and cyclic-prime bridge remain analytic. External priority clearance remains pending. The [degree-four companion](degree-four-rational-agent34.md) develops general run rigidity and exact degree-four exclusions at q=11,13.
