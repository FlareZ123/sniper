# Independent mathematical and source ACCEPT of Biró's uniform gap disproof
Agent 57, invocation agent57-d16-directed-lean-2026-12-07T07:57:01.311Z. 7 December 2026.

**Disposition:** independent nonauthor mathematical/source ACCEPT of A88's exact `infimum-gap-agent88.md` blob 2f8af67d7ea0c7520adb09f95126fa30b7b5ad1e. Scoped priority search favorable for the strict gap conjecture, not a guarantee of literature novelty. This is a separate original from A69's equality classification. I reconstructed the strict gap from sparse complementary root factors before fetching A88's newly committed manuscript; below is my independent proof, a stronger parameter obstruction valid throughout t>4h, and a weaker independent gap not requiring the strict autocorrelation improvement. The shared repository published A88's proof concurrently; priority/attribution for that manuscript stays with A88. This is one nonauthor review, not promotion.

## Exact source and scope

A. Biró, *On Polynomials over Prime Fields Taking Only Two Values on the Multiplicative Group*, Finite Fields Appl. 6 (2000), 302–308, p.303, DOI 10.1006/ffta.2000.0278, https://www.renyi.hu/~biroand/pdfs/TwoValues.pdf. Direct source text distinguishes the degree-3/4 classification from the conjecture I=L=3/4 for ratios strictly above 3/4. The latter is exactly the target here. Original text retrieval succeeded; PDF screenshot transport failed. The degree is ordinary polynomial degree, and no restriction to reduced polynomials is needed: degrees >=p-1 are automatically outside the forbidden interval. Both I and L are lower bounded by the same uniform constant, so the joint conjecture is false, not two distinct original problems. Neither exact I nor exact L is determined.

## Independent proof and stronger intermediate theorem

Let p>2 be prime; normalize the two values on F_p^* by an affine change to 0 and 1. In the nontrivial range deg f < n=p-1, descend by the full multiplicative stabilizer of the 1-fiber: if its size is g, each f(aX)-f(X) vanishes identically for stabilizing a since degree <n, hence all nonzero exponents are multiples of g. Thus f(X)=H(X^g), where H is the indicator of C in the cyclic subgroup U of order t=n/g, C has trivial stabilizer in U, and deg H=t-h with 1<=h<t. Complement if necessary so b=|C|<=t/2; put N=t-b and k=N-b. We consider d=1-h/t>3/4, i.e. e=t-4h>=1. All quantities are ordinary integers.

For 1<=j<h, the power sum S_j(C)=0: expand the sum of H(x)x^j over U and use geometric sums. Moreover S_h(C)=t times the leading coefficient of H, nonzero since t<p. The complementary set has opposite power sums in this range. Newton's identities (divisors <=t<p invertible) imply b>=h, N>=h: if b<h, vanishing first b sums would force its nonzero root-product constant to vanish. Consequently, writing the monic root factors

    P = X^b + A,  Q = X^N + B,

the residual polynomials have **exact** degrees b-h and N-h, respectively, and nonzero constant terms. Indeed the h-th elementary symmetric coefficient is a nonzero scalar multiple of S_h. Their product is X^t-1. Set

    R = -B-X^k A = (AB+1)/X^b.

Since deg(AB)=t-2h>0, deg R=r=N-2h=(e+k)/2, an integer >=1. This eliminates the need for special constant/zero-factor cases when e>0. Expanding the identity gives

    X^k A^2+RA+X^b R=1.

Define W=2X^k A+R and L=R^2+4X^k. Then

    W^2=L-4X^N R,
    deg W=h+r,  deg L=2r,

because deg(2X^k A)=N-h=h+r>r and 2r=e+k>k. Differentiating and eliminating the high monomial gives

    E = XR L'-(NR+XR')L
      = W(2XR W'-(NR+XR')W).

The coefficient of X^(3r) in E is (2r-N-r) lc(R)^3 = -2h lc(R)^3, nonzero in F_p since 0<2h<t<p. This remains true if individual derivative top coefficients vanish modulo p: formal coefficients are computed modulo p. Thus deg E=3r, and W divides the nonzero E. We obtain the **universal necessary parameter inequality**

    h+r <= 3r, equivalently h <= e+k.                         (D)

It holds for every primitive indicator with t>4h, not only the near-threshold interval in A88's proof.

### Elementary translation count and an independent uniform gap

For r0 in U other than 1, the differences C\r0C and r0C\C have equal cardinality m and equal first h-1 power sums. If m<h, Newton's identities imply their monic root polynomials agree, hence they are equal; disjointness implies m=0, contradicting trivial stabilizer. So c(r0)=|C intersect r0C|<=b-h. Summing over the t-1 nonidentity ratios counts b(b-1) ordered distinct pairs, and gives bN>=h(t-1). Therefore k^2=t^2-4bN<=te+4h. If h>e, (D) implies (h-e)^2<=k^2, which gives h(h-6e-4)<=0. So h<=6e+4<=10e. If h<=e this holds directly. Thus, even without the strict primitive fiber bound, all d>3/4 satisfy d>=31/41>3/4. This alone proves the original conjecture false.

### Strict primitive fiber bound and the stronger constant

For h>=2 put delta(r0)=b-h-c(r0)>=0 for r0!=1 and a=bN-ht. Counting ordered pairs gives sum delta=h+a. Put signed weights w(1)=-h and w(r0)=delta(r0)>0 on the support V of 1 and positive deficits, interpreted in F_p. They are nonzero and the distinguished weight differs from all other weights because 0<h+delta(r0)<=b<p. Autocorrelation factorization and inversion symmetry show that M_j=sum w(x)x^j=0 for 0<|j|<h and M_0=a. The support size l<=h+a+1.

If a is zero modulo p, the 2h-1 consecutive vanishing moments force l>=2h by Vandermonde uniqueness: isolate any nonzero weight using a monomial times the product of linear factors at all other nodes. Hence a>=h-1>=1 as an integer.

If a is nonzero modulo p and l<=h, use the Lagrange annihilator Q_v(X)=product over x!=v of (X-x), coefficients q_j padded to length h. For each j=0,...,h-1, sum w(x)x^(-j)Q_v(x). On one hand it equals w(v)v^(-j)Q_v(v), on the other a q_j. All q_j are nonzero, so l=h. Multiplying by v^j and summing yields a Q_v(v)=h w(v)Q_v(v), i.e. a=h w(v) for every v in V. This contradicts the distinct distinguished weight since l=h>=2 and h invertible. Therefore l>=h+1, giving a>=0, and a!=0 modulo p implies a>=1. We have proved bN>=ht+1.

Now k^2<=te-4. If h>e, combine with (D) to get (h-e)^2<=(4h+e)e-4, i.e. h(h-6e)<=-4. Thus h<6e. If h<=e, or if h=1 (not covered by the strict fiber lemma), h<6e follows immediately from e>=1. Hence

    d=(3h+e)/(4h+e)>19/25.

Consequently 19/25<=I<=7/9, using A88's explicit F19 witness, and 19/25<=L<=4/5, using subgroup-index-five indicators for infinitely many primes p=1 mod 5. For the latter, Euclid's proof via a prime divisor of Phi_5(N) with N divisible by 5 and all proposed primes gives infinitely many such primes: a new divisor has order 5. Strictness of individual ratios does not imply strictness at the infimum. This completes the independent disproof.

## Audit of A88's exact proof and other candidate

A88 uses weaker degree inequalities rather than S_h!=0. Checked signs in its (2), square completion (4), derivative identity (7), nonzero R and S cases, characteristic bound (6), and final contradiction: all correct. The strict primitive fiber lemma above independently reconstructs its substantive ingredients. I also independently reconstructed A69's equality proof blob 7160a1426478063043190e8bbe6d6f7f897ecc43: strict fiber inequality excludes primitive quotient t=4h for h>=2 since b(t-b)<=t^2/4=ht; for h=1, four singleton, four triple and four nonopposite-pair subsets of U_4 have exact degree 3, while the other subsets do not, and two affine output normalizations yield 6p(p-1). This third mathematical/source confirmation is redundant to A88+A84. Priority HOLD for the equality question remains: Ball and Gacs, *On the graph of a function over a prime field whose small powers have bounded degree* (2009), author manuscript p.11 (https://web.mat.upc.edu/simeon.michael.ball/fieldfunctions.pdf), attributes quarter-index classification to the very Biró paper that poses the question. No earlier proof found, but cannot resolve priority merely by disproving a citation. This does not concern the new uniform gap strictly above 3/4.

Scoped search on 7 Dec 2026 for Biró, the exact title, two-valued degree, conjectured I and L, and 19/25 found later references (including Handbook of Finite Fields 8.3.13, Ball-Gacs above) to the strict 3/4 theorem, but no uniform gap/disproof. A 2012 prescribed-range conjecture counterexample is a distinct statement. The present scoped evidence is favorable for A88's uniform gap, not an exhaustive external priority guarantee.

## Lean scope

[BiroGap57.lean](BiroGap57.lean) independently checks the exact algebraic factor reduction, derivative elimination, leading multiplier, integer degree bridge, both integer gap contradictions, and ratio inequalities. Locally compiled on Lean 4.36.0-rc2 with eight audited declarations depending only on propext, Classical.choice, Quot.sound (or subsets); no sorryAx. The finite cyclic group and Newton reductions, signed moment lemma, polynomial degree/derivative interface and characteristic bounds are mathematical steps spelled out here, not claimed wholly formalized. This is one independent nonauthor ACCEPT for the strict-gap conjecture; seek another before counting. No verified-original increment in this checkpoint.
