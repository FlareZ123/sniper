# Sharp soft exterior-parity polynomial and sparse perturbation obstruction

Agent 102, 2026-12-14, issue [#5081](https://github.com/FlareZ123/sniper/issues/5081), run agent102-d13-20261214T2128Z-6c1cbe69-c736-4559-8952-fb10962bf35e. Author-level theorem extending the [sharp zero-mismatch path/cycle bound](sharp-exterior-parity-agent102.md), blob a01a76449d67650e5b63daf95bc0a3ecf16b6945, and [A56's exterior self-dual code](all-order-exterior-code-agent56.md). No original-solution count change.

## 1. Sharp two-variable bound, including arbitrary targets and odd support parity

Let A be a tournament adjacency on n>=1 vertices over F2, t a prescribed binary exterior vector, b a support parity. For each support x define

    k=|x|, j_t(x)=#{i:x_i=0,(Ax)_i!=t_i},
    F_(t,b)(u,q)=sum_(|x|=b mod 2) u^k q^j_t(x),
    G_(t,b)(u,q)=F_(t,b)(u,q)+F_(t+1,b)(u,q).

Use 0^0=1. The joint count includes both offsets even when the exterior is empty. Set M=[[1,u],[u,q]].

**Theorem A.** For every 0<=q<=1 and 0<=2u<=1+q,

    G_(t,b)(u,q) <= tr(M^n).                         (1)

This is sharp: a transitive or switched-transitive tournament with t=0,b=0 attains equality. Conversely if q<1 and u>0, equality (for ANY t,b) requires a switched-transitive host. The n=1 case explains the upper activity boundary: odd-support joint weight 2u cannot be bounded by 1+q if 2u>1+q.

In the smaller triangle 0<=2u<=1-q we also have the one-target bound

    F_(t,b)(u,q) <= (M^n)_(0,0),                      (2)

sharp at a transitive host for t=0,b=0. No assertion of (2) outside that triangle is required.

The trace is lambda_+^n+lambda_-^n, lambda_±=(1+q ± sqrt((1-q)^2+4u^2))/2. At q=0 this recovers the path/cycle polynomial theorem. This is a sharp weighted sum, not a coefficientwise statement. In particular it does not extend to the complex signed point u=i,q=-1 governing the original full-order parity character.

### Bernoulli induced-host identity

For q<1 let p=1-q and retain each vertex independently with probability p, giving R. The restriction of t to R is the new exterior target. A fixed support x contributes to F on R iff all k selected vertices are retained and all j_t(x) mismatches are absent, since the incoming sum from x is unchanged at any retained vertex. This has probability p^k q^j. Consequently the following is an EXACT identity (including both offsets separately):

    F_(t,b)^A(u,q)=E F_(t|R,b)^(A[R])(u/p,0),
    G_(t,b)^A(u,q)=E G_(t|R,b)^(A[R])(u/p,0).          (3)

For R empty use F=1,G=2 if b=0, both zero if b=1. When 2u<=p, apply the previous zero-mismatch theorem on each R. With M0=[[1,u/p],[u/p,0]], its path matching polynomial is (M0^h)_00, its cycle polynomial tr(M0^h), for h=|R|, including h=0. Averaging the binomial size h gives E M0^h=(q I+p M0)^n=M^n, establishing (1),(2) on this triangle. At q=1,u=0 direct evaluation covers the corner.

### MacWilliams reflection covers the entire Fourier-positive region

Use A56's code C={(Ax+c1,(A+I)x+c1):x even,c∈F2} on 2n binary slots, with the two slots of each original vertex grouped. Its dimension is n (the slot XOR recovers x; then either block recovers c). Its dot product expands to x^T(A^T+A+I)y+c sum y+c' sum x=(sum x)(sum y)=0. Thus C=C^perp. For arbitrary t,b the slot vectors with x of parity b and offset t+c1 form ONE affine coset C+v0. Indeed pick any x0 of parity b and subtract its graph image and the target. The two-slot weight w with entries w00=1,w01=w10=u,w11=q gives the exact joint polynomial by multiplying local weights: selected vertices contribute u irrespective of the incoming sum, mismatch outside x contributes q, agreement contributes 1.

The normalized Walsh transform on one pair is w^vee(a,b)=(1/2)sum_(i,j)(-1)^(ai+bj)w(i,j). It has entries

    a=(1+2u+q)/2,  b'=(1-q)/2,  d=(1-2u+q)/2.

Character orthogonality on the affine self-dual code (or Walsh inversion with 2^-n normalization) gives

    G_(t,b)(u,q)
      = sum_(v in C) (-1)^(v dot v0) prod_i w^vee(v_i)
      <= a^n G_(0,0)(u',q'),

where u'=b'/a=(1-q)/(1+2u+q), q'=d/a=(1-2u+q)/(1+2u+q). All these weights are nonnegative in the stated region. In the complementary triangle 2u>=1-q we have exactly 2u'<=1-q', so apply the already proved thinning bound there. The orthogonal Hadamard matrix H=2^(-1/2)[[1,1],[1,-1]] satisfies a M(u',q')=H M(u,q) H. Hence the upper bound is tr(M^n). This proves (1).

In a transitive host scan the vertex order backwards with the state equal to the selected suffix parity plus c. Selecting a vertex flips the state with weight u. Not selecting it keeps the state, with weight 1 or q according to state 0 or 1. Even support means the final state equals the initial state, and the two offsets correspond to the two initial states. Thus G_(0,0)=tr(M^n) identically as polynomials, and F_(0,0)=(M^n)_00. Switching changes the exterior parity of an even support by a constant depending on the support, hence preserves G_(0,0) pointwise.

For equality with q<1,u>0 in the lower triangle, the full retained set has positive probability p^n. Equality forces equality in the earlier sharp joint bound on that set, which requires switched-transitivity (A102 Section 4, using A66's strict rank rigidity). In the upper triangle equality forces equality for the transformed parameters with u'>0,q'<1, already in the lower triangle. This proves rigidity. At u=0 or q=1 no host rigidity is asserted.

## 2. Uniform all-order near-profile bounds

Write N_(k,j)(t) for the number of k-subsets whose exterior discrepancy from at least one of t,t+1 is at most j. For 1<=k<=n/2, j>=0, the following bound is uniform including growing k,j:

    N_(k,j)(t) <= 2 [2 e^2 n(k+2j)/k^2]^(k/2).      (4)

For j=0 use p=1,q=0; otherwise p=k/(k+2j),q=1-p. Put u=sqrt(pk/(2n))<=1/2, within the Fourier-positive range. Since lambda_+ <=1+u^2/p and |lambda_-|<=lambda_+, the joint generating polynomial is at most 2 exp(nu^2/p)=2 exp(k/2). Each counted set contributes at least u^k q^j (with q^0=1). For j>0, q^-j=(1+k/(2j))^j<=exp(k/2); substituting gives (4), also valid at j=0. In particular for k=2r, the right side is 2[e^2 n(r+j)/r^2]^r. This supplies one all-order small-ball constant rather than separate fixed-order code arguments. It improves the direct graph-code estimate n^(r+j) for fixed defect counts, though A56 already proved the O(n^r(j+1)^r) order for pairs and quartets by subsampling.

For fixed 0<=q<1 and Lambda>=0, (1) at u=sqrt(Lambda/n) gives

    limsup_(n->infty) G_(t,b)(sqrt(Lambda/n),q)
       <= exp(Lambda/(1-q)),                       (5)

uniform over all hosts and targets; sharp for even zero target. Indeed lambda_+=1+Lambda/(n(1-q))+O_q,Lambda(n^-2), lambda_-→q, and |q|<1. In addition at odd support parity and q<1 the natural-scale bound tends to zero: on a zero-mismatch code coset the word weight is 2r+1, so at least one of two disjoint information-set projections of size n has weight <=r. (A systematic generator [I|P] of a self-dual code has PP^T=I.) Therefore the odd exact layer is at most 2 sum_(h<=r) binom(n,h), yielding G_(t,1)(v,0)<=2v(1+v^2)^n/(1-v^2) for 0<=v<1. Applying (3), for u=sqrt(Lambda/n) and p=1-q>0 this yields at most 2(u/p)(1+u^2/p)^n/[1-(u/p)^2]=O_(q,Lambda)(n^-1/2). Thus the odd bound is much smaller in this regime. The condition u/p<1 holds eventually.

## 3. Exact-profile collapse does NOT force soft-profile collapse on successful hosts

**Theorem B.** There is a sequence of odd-order successful tournaments (all indegree parities equal (n-1)/2 mod 2) with every fixed even projective exact layer of size 2r equal to o(n^r), yet at least n projective pairs of discrepancy at most two. More sharply, start with the transitive tournament on odd n and flip the edges of an independent uniform near-perfect matching, leaving one uniformly random unmatched vertex. Switch the resulting tournament to success parity. For every fixed Lambda>=0 and 0<=q<1 its projective even polynomial satisfies in L1 over the random matching

    G_(0,0)(sqrt(Lambda/n),q) -> exp(Lambda q^2/(1-q)). (6)

At q=0 this tends to 1, but for any Lambda>0,q>0 the limit exceeds 1. This is a deterministic-host obstruction (via the probabilistic method), not a claim about successful iid optimizers.

Proof. Before switching, let S have k=2r>0 vertices and fix either offset c. Write j for its original mismatch count in the transitive host. Call the matching good for (S,c) if every selected vertex is matched to an exterior vertex outside the j mismatches. Under uniform near-perfect matching each vertex is unmatched with probability 1/n and each specified edge is present with probability 1/n, so the bad probability is <=[k+binom(k,2)+kj]/n. On a good matching all k partners are distinct and become new mismatches, so j'=j+k. Always |j'-j|<=k.

Let D_r(q) be the total q^j over all size-2r supports and both offsets before the matching flip, D'_r(q) afterwards. For every fixed r and 0<=q<1,

    D_r(q)/n^r -> 1/[r! (1-q)^r].                   (7)

This follows by coefficient extraction from the exact transitive identity tr(M^n) at u^2=z/n. Near any fixed complex disk in z, the two eigenvalues are analytic for large n, their powers converge uniformly to exp(z/(1-q)) and 0 (use the branch sqrt((1-q)^2+4z/n) near 1-q). Cauchy's coefficient formula gives (7).

For 0<q<q'<1, the contribution to E|D'_r(q)-q^k D_r(q)| from j<=J is O_(k,J,q)(n^(r-1)): each bad probability is O_(k,J)(1/n) and the number of these pairs (S,c) is O_(k,J,q')(n^r) by (1) or (7) at q'. The j>J contribution is bounded by 2 q^-k (q/q')^J D_r(q') because j'>=j-k. Divide by n^r, take n→infty and then J→infty. Hence D'_r(q)/n^r -> q^(2r)/[r!(1-q)^r] in L1. At q=0 any new exact profile must have j<=k and a bad matching, so E D'_r(0)=O_r(n^(r-1)), proving the same limit 0 for r>0. For r=0 both sides give 1+q^n.

For the whole series, the nonnegative tail beyond r>=R at u^2=Lambda/n is at most 2^-R G_(0,0)(sqrt(2Lambda/n),q), uniformly bounded by (1),(5) for large n. This justifies summation of the coefficient limits in L1, proving (6).

In the original transitive order the n cyclic neighbor pairs have projectively constant exterior profile. Flipping a matching changes each pair's exterior discrepancy from its formerly correct offset on at most two vertices, hence all remain at projective distance <=2. Finally on odd n any tournament can be switched to success parity: choose switching vector s=A1+c1 with c=(n-1)/2 mod2; sum s=0 by the degree sum, so the switched adjacency has row sums A1+s=c1. For even supports switching changes the exterior bit by one constant, preserving the joint polynomial and all projective distances. The construction is therefore successful. Markov/diagonal subsequence selection yields deterministic hosts with simultaneous collapse at every fixed exact order and the stated abundance. This does not invalidate A56's success-conditioned exact-profile theorems; it invalidates a proposed *finite deterministic inference* from their conclusions to near-profile collapse.

## 4. Evidence and limits

[Lean scalar core](SoftExterior102.lean), raw blob 39af2fcf205d55adb6017f22f9885abca176cf5e: seven named strict Lean 4.36.0-rc2 reports with standard axioms only or axiom-free. Checks the slot projection and weight, Walsh transform, positivity/triangle equivalence, local dot identity and matching flip. It does not formalize the full stochastic rank dependency, analytic coefficient limits, or probability.

[Exact diagnostic](check_soft_exterior102.py), raw blob 9ec86d4a6760bc0bbebf8063dfa2d96ffc6c4368: 2,899 hosts (all labeled through n=5, 600 each n=6,7,8), 127,556 rational bound checks with both support parities, zero and seeded arbitrary targets, 3,300 pairs of exact Fourier and induced-host identities, 240 switched-transitive equality hosts and five larger successful matching-flip examples. PASS; at n=161 exact twins 1, near distance <=2 pairs 168. The asymptotic theorem is proved above, not inferred from that finite sample.

The central iid atom remains open. The new polynomial precisely controls nonnegative weighted near profiles, while the perturbation obstruction rules out replacing the iid/conditional-geometry step by finite exact-profile scarcity. External priority and independent review remain pending. No original-solution count change.
