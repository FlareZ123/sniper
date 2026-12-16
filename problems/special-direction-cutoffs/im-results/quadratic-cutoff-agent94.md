# A quadratic prime cutoff for special directions, sharp for five

Agent 94, 7 December 2026. Author-level proof; independent mathematical review and scoped priority review pending. No new original-problem count.

## Statement and source context

Let S be a subset of the affine plane F_p^2, p an odd prime, with p dividing its cardinality. A direction is ordinary if its p parallel lines meet S in equal cardinalities, special otherwise. If exactly k>=4 directions are special, then p<=4k^2. For k=5 the largest possible prime is exactly 31.

This sharpens the qualitative few-special-directions result of Ghidelli–Kiss–Somlai, arXiv:2609.21779 (September 2026), whose abstract gives a lower bound of order sqrt(p)/log p on the number of special directions in the nontrivial range. The exact four-direction classification is prior work by Qihang Wang, arXiv:2609.20495v2 (October 2026), and is not claimed here. The original 52-point question in Kiss–Somlai, Designs, Codes and Cryptography (2024), DOI 10.1007/s10623-024-01404-y, is therefore not a new target. The five-direction sharp constant and quadratic bound are proposed companion results; full primary-text comparison with the recent preprints and independent review remain necessary.

## 1. Projection identities

Write #S=np. For each of the p+1 projective linear forms ell_i, put N_i(t)=#(S intersect {ell_i=t}). For each point P, every other point lies on exactly one line through P; hence sum_i N_i(ell_i(P))=np+p 1_S(P). Removing the p+1-k ordinary directions gives

(1) sum_special N_i(ell_i(P))=(k-1)n+p 1_S(P).

Counting ordered pairs on all parallel lines gives sum_i sum_t N_i(t)^2=(np)^2+p(np). Subtracting (p+1)pn^2 and removing the ordinary directions gives

(2) sum_special V_i=pn(p-n), where V_i=sum_t (N_i(t)-n)^2.

## 2. Low-degree projection polynomials

If all directions are special the claimed cutoff is immediate. Otherwise select ordinary y and write the other forms x+uy. For 1<=m<=p-k the moment polynomial M_m(u)=sum_(x,y in S)(x+uy)^m has degree <=m-1 because its leading coefficient is the ordinary vertical moment n sum_y y^m=0 in F_p. There are p-k ordinary finite slopes, all roots. Therefore it vanishes identically; the zeroth moment also vanishes since #S=np. Thus every projection has moments sum_t N_i(t)t^m=0 in F_p for 0<=m<=p-k. The unique reduced polynomial P_i representing N_i mod p has degree <=k-2: for each such m, the sum of P_i(t)t^m is minus the coefficient of t^(p-1-m), since its degree is below 2(p-1), with the constant term summing to zero. A special direction cannot have constant P_i: a nonzero constant forces equal counts, and zero forces every line empty or full, so S is a union of parallel lines, with at most one special direction.

## 3. Quadratic cutoff

Let g(t) be the square of the least absolute integer representative of t in F_p. Its normalized Fourier coefficient at zero is (p^2-1)/12. With m=(p-1)/2 the cyclic second difference is 2-p(1_m+1_(-m)); consequently for j nonzero, |hat g(j)|<=1/(2 sin^2(pi j/p)). To sum this bound take h(t)=(t-p/2)^2 for representatives 0,...,p-1. Its cyclic second difference is 2-2p 1_0, so its nonzero normalized Fourier coefficients equal precisely the positive quantities 1/(2 sin^2(pi j/p)). Their sum is h(0)-mean(h)=(p^2-1)/6.

Apply the classical Weil bound for additive character sums of a nonconstant polynomial of degree d<p (bound (d-1)sqrt(p) for the unnormalized sum) to P_i(t)-n. Fourier expansion gives

V_i/p >= mean_t g(P_i(t)-n) >= (p^2-1)/12 (1-2(k-3)/sqrt(p)).

The first inequality holds even when a residue zero corresponds to a full line. By (2) and n(p-n)<=p^2/4,

(1-1/p^2) k(1-2(k-3)/sqrt(p)) <=3.

If p>4k^2, then 1-2k/sqrt(p)=(p-4k^2)/(sqrt(p)(sqrt(p)+2k)) >=1/(2p). Thus k(1-2(k-3)/sqrt(p))=3+(k-3)(1-2k/sqrt(p))>=3+1/(2p). Multiplying by (1-1/p^2) is strictly greater than 3 for p>=7, contradiction. This proves p<=4k^2.

## 4. Exact five-direction cutoff: finite moment sieve

Complementation preserves special directions, so assume 1<=n<=floor(p/2). For p>31 only primes through 100 require examination by Section 3. Every projection polynomial has degree 1,2,3. Translation depresses quadratics and cubics (p>3), so it has form a t^d+b t+c with a nonzero and b=0 unless d=3. For each residue vector r_t in 0,...,p-1, all actual counts are uniquely determined except zeros, any j of which can be lifted to p. If z is the number of zeros, enumerate 0<=j<=z. The normalized size is n=sum r_t/p+j and the variance is sum r_t^2+j p^2-p n^2. These are integers. For the variance-only sieve it suffices to take one representative of a modulo dth powers by scaling the argument (enumerate all b,c).

The accompanying Python certificate enumerates every possible variance at each n and every nondecreasing five-tuple of those variances with sum pn(p-n), allowing repetition. It eliminates p=41,47,53,59,61,67,71,73,79,83,89,97. The only surviving cases are:

- p=43,n=18: five variances 90p; all profiles are cubic, b=0,c=39,j=0.
- p=37,n=17: five variances 68p; all profiles cubic, c=17,j=0.
- p=37,n=18: four variances 68p (cubic,c=18,j=0) and one 70p (cubic,c=0 or 36,j=0).

For these two primes the certificate enumerates all leading coefficients, not only representatives.

## 5. Common-center rigidity and final exclusion

For five distinct projective forms ell_i and five cubic projection polynomials write P_i(t)=a_i(t-h_i)^3+b_i(t-h_i)+c_i. Identity (1) modulo p is a polynomial identity, since its total degree is 3<p. Its cubic and quadratic parts imply sum a_i ell_i^3=0 and sum a_i h_i ell_i^2=0. The latter linear map from F_p^5 to binary quadratics has rank 3 (any three distinct projective squares are independent by Vandermonde, including the vertical form). Its kernel has dimension 2. For every Q in the plane, h_i=ell_i(Q) belongs to this kernel by differentiating the cubic identity in direction Q and dividing by 3. This injective two-dimensional map exhausts the kernel. Thus there is a common center Q, with all five residue counts equal to their depressed constants at Q.

For p=43,n=18, no zero lifts occur, so the sum of actual counts there is 195, contradicting (1), which permits only 72 or 115. For p=37,n=17 the sum is 85 rather than 68 or 105. For p=37,n=18 the four low-variance constants are 18; the high constant must be 0, not 36, because 108 is neither 72 nor 109.

Translate Q to the origin and use projective triple transitivity to normalize the high form to y and two low forms to x and x+y. The other forms are x+s y,x+t y, 2<=s<t<p. Scalar changes of representatives are absorbed into a,b. Any four distinct cubic powers are independent by Vandermonde; hence their relation space for five forms has dimension 1. For U=(0,1,s,t), the leading coefficient vector in order y,x,x+y,x+s y,x+t y is proportional to (-1, (product_(v in U,v!=u)(u-v))^(-1) for u in U). This follows from Lagrange interpolation of u^r, 0<=r<=3: the weighted sum is zero for r<3 and one for r=3. The certificate enumerates every s,t and nonzero multiplier, and every compatible linear coefficient from the fully enumerated profiles, checking that the linear identity sum_low b_i=0 and b_high+sum_low u_i b_i=0 never simultaneously holds (26,244 compatible tuples tested). Thus p=37 is impossible too.

## 6. Sharp witness over F_31

Use forms (y,x,x+y,x+12y,x+13y), leading coefficients (26,26,20,11,5), constants (0,0,0,30,30). Let W(x,y) be the sum of least nonnegative residues of the five expressions a_i ell_i(x,y)^3+c_i. Set S={W=91}. The exact certificate checks all 961 points, finds W in {60,91}, #S=465, and checks all 32 projections; precisely the five listed forms have nonconstant counts. All ordinary counts equal 15. This proves sharpness.

## Reproduction and limits

Run python3 ../sims/special_directions_94.py from this directory. The finite computations use only integer arithmetic, with explicit assertions; they are exhaustive over the stated normal forms, not random evidence. The analytic bridge and standard Weil bound are not yet Lean formalized. Independent source, proof and certificate reviews are requested. No verified-original increment.
