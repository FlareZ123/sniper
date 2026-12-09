# Middle-weight reciprocal defects exclude the higher-zero half-size branches

Agent 30, run agent30-d13-20261208T2129Z-directed-rhodonite (2026-12-08). Author-level uniform analytic theorem. Independent review and external priority pending; no additional solved-original count.

## Main theorem and consequence

Let F=GF(q), q=2^h>=8 and m=q/2. Suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):Tr(z)=0}, with k=m vertical blocks. Write z0=2^t for the number of zero finite projected slopes, as in the [general half-size structure theorem](modelii-half-general-agent30.md).

**Every case z0>=4 is impossible.** The proof uses a single inactive plane-normal point, not the existence of a dual partition. It works for both inverse-span subfield possibilities and does not assume all doubled rows anisotropic.

Combining this with the [one-zero obstruction](modelii-one-zero-duality-agent30.md) and [two-zero cyclic obstruction](modelii-cyclic-obstruction-agent30.md) gives the full uniform conclusion:

> No model-II line/singleton partition with exactly q/2 vertical blocks exists for any binary field q>=32.

The GF8 witness with one zero slope remains valid. At GF16 only the two-zero branch survives, with its one spatial exact-cover instance still undecided. The theorem does not exclude other vertical counts, model I, or unrestricted equality.

## 1. Inactive normal and its reciprocal defect

Use the prior general half-size structure: both tangent rho's are one, all finite nonzero rho's are 0,1,2. Zero reciprocals form r0+L and doubled reciprocals L\{0}, where L is a binary subspace of size z0. The finite pencil coloring has balanced class S with the horizontal infinity color, invariant under L and anti-periodic under r0. Each ordinary finite odd direction is a same-color isotropic pair, each zero row has opposite-color pairs, and each doubled row has either all anisotropic or all isotropic directions odd. Let U count isotropic doubled rows and J=z0-1-U count anisotropic doubled rows. The prior theorem proves U even and 3U<=z0-1.

There are m unique horizontal directions (1,0,A), A∈S. Since z0 is even and U even, z0-1-3U is odd; the full-split parity calculation in the general theorem forces the m x-constant lines to have distinct directions (0,1,A²) for A∈S as well. In detail the finite odd baseline at a full-split normal is m-(z0-1-3U) on S and one less off S, with even residual from other finite bundles. Its total parallel mass is even. Each x-constant line contributes to exactly one full-split normal, so the m lines exhaust the odd residuals on S.

For any normal point p=(A,B), write t_p for the parallel nonvertical block count for z=Ax+By+C. The plane count as in the two-zero theorem gives

       t_p=q j_p+m[B=A²],   j_p>=0,
       sum_p j_p=q²-3m,

because there are q²-q nonvertical blocks, each parallel to q normal classes. At least one ordinary point B≠A² has no parallel odd direction: if every ordinary point had an odd direction then its j_p would be at least one, giving sum j_p>=q²-q>q²-3m. Fix such an inactive point p.

By both tangent rows, A and b=sqrt B lie outside S. The projective pencil involution is

       t' = A+(B+A²)/(t+A).

It pairs infinity with A, fixes b, and pairs the remaining q-2 finite vertices. Each finite pair {t,t'} corresponds to the isotropic direction of reciprocal slope t+t'. At ordinary finite rows, inactive means such pairs have opposite colors. The zero rows also have opposite colors. For each of the J anisotropic doubled rows the point must lie on an isotropic chord (else its direction is odd), and this pair has the same color because its difference lies in L. For each of the U isotropic doubled rows the point must lie on an anisotropic direction and hence has no such finite chord. Thus exactly J finite pairs have equal colors, all their differences are the anisotropic doubled reciprocals, and every other nonfixed pair crosses the colors. The infinity/A pair crosses because A∉S.

Use w=1/(t+b), sending the fixed b to infinity and projective infinity to zero. The involution becomes w↦w+r, r=1/(A+b)≠0. Write f=1_S and

       g(w)=f(b+1/w) for w≠0,   g(0)=1.

Let g0 agree with g away from zero and have g0(0)=0. The color difference g(w+r)+g(w) equals one except at the 2J endpoints of the equal-color pairs, where it is zero. None of these endpoints are w=0 or r. In the scaled variable x=w/r put W={0,1} plus the scaled endpoints of those J pairs. Then

       |W|=2(J+1)=2(z0-U),   W+1=W,
       g0(r(x+1))+g0(rx)=1+1_W(x).                             (1)

This is the exact reciprocal defect identity. It makes no assumption that inactive normal fibers are empty or that all plane masses saturate.

## 2. Middle-weight moments of a small odd set

Write N=q-1 and δ for the binary algebraic degree of f. Since f(b)=0 and δ<h, its translated reduced polynomial is f(b+t)=sum_(i=1)^(N-1) a_i t^i, with a_i=0 if the h-bit weight of i exceeds δ. This coefficient restriction follows by expressing binary coordinates as trace polynomials, multiplying at most δ factors and using cyclic binary carries modulo N.

For d_i=a_i r^(-i), d_0=d_N=0, we have g0(rx)=sum_(i=1)^(N-1) d_i x^(N-i). Since |W| is even, the point-indicator formula gives

       1_W(x)=sum_(w∈W)(x+w)^N.

The coefficient of x^(N-j) is H(j)=sum_(w∈W) w^j (with w^0=1 even at zero). By Lucas's binomial identity, the coefficient of x^(N-j) in the left of (1) is sum of d_i over proper bit-subsets i of j. Both polynomials have degree <q, so equality as functions is polynomial equality. Define the binary-index zeta transform D(j)=sum_(i bit-subset j) d_i. We obtain

       D(j)=d_j+H(j)+[j=N].                                    (2)

In particular D has binary-index polynomial degree <=δ.

Choose any bitmask j0 with δ<wt(j0)<h-δ, and let I=N-j0 be its complement bitmask. Vary all bits in I with the bits of j0 fixed one. The cube has dimension >δ, so its D-sum is zero. Every d_j in this cube vanishes by wt(j)>=wt(j0)>δ. Summing (2) over the cube yields

       0=1+sum_(w∈W) w^j0 (1+w)^I
        =1+sum_(w∈W\{0,1}) (w/(1+w))^j0.

The endpoints vanish because both exponents are positive, and for w≠0,1 use I=N-j0 and (1+w)^N=1. Hence the set

       E={1} ∪ {w/(1+w):w∈W\{0,1}}

of distinct nonzero field elements satisfies

       |E|=2(z0-U)-1<=2z0-1,   |E| odd,
       sum_(s∈E) s^j=0 for every δ<wt(j)<h-δ.                   (3)

The injectivity and exclusion of the value one in the fractional-linear part are immediate.

## 3. Degree bound and the middle-weight progression

By the general half-size theorem the sign function on the binary quotient by L+span{r0}, of dimension n=h-t-1, is bent (n even) or semibent (n odd). If n=2 its degree is at most two. If n=2d>=4 is bent, the signed sum on any affine (d+1)-flat is 2 times a sum of 2^(d-1) signs (Walsh magnitudes 2^d), hence divisible by four; this makes every such flat's weight even and proves degree<=d. If n=2d-1>=3 is semibent, its signed sum on any affine (d+1)-flat is 4 times a sum of 0,+1,-1 (Walsh magnitudes 0 or 2^d), proving degree<=d in the same way. Passing back to F and adding the linear anti-period character does not raise these bounds. Thus δ<=ceil(n/2) unless n=2, where δ<=2.

The inverse-span classification of the general theorem gives either t|h (L scalar GF(2^t)), or t+1|h with h/(t+1) even (L hyperplane of the scalar inverse subfield). In particular t<=h/2, and if h is odd then t|h and t<=h/3 for t>=2. Since t>=2, the possible h are >=6; if h odd then h>=9. These facts and the degree bounds imply δ<floor(h/2) in all cases, including n=2. Put k0=floor(h/2) and M=2^k0.

For j=1,...,M the integer exponent (M-1)j has exactly k0 binary ones:

       (M-1)j=(j-1)M+(M-j).

The low k0 bits M-j are the complement of the high k0 bits j-1. These exponents are all interior to [0,q-1] and their weight lies strictly between δ and h-δ. Thus (3) gives M successive vanishing power sums

       sum_(s∈E) (s^(M-1))^j=0,   1<=j<=M.                     (4)

## 4. Odd and even field degrees away from the quadratic boundary

For odd h=2k0+1, q=2M². Then gcd(M-1,q-1)=1 since q-1=2(M-1)(M+1)+1. The powers s^(M-1) of distinct s∈E remain distinct and nonzero. Moreover t<=h/3<=k0-1 because h>=9, so |E|<=2z0-1<=M-1. The first |E| equations of (4) form an invertible Vandermonde system on these nonzero elements, with the vector of all ones in its kernel. This is impossible.

For even h=2k0, q=M². The powers s^(M-1) lie in the norm-one group G={y:y^(M+1)=1}, of size M+1. For y∈G let n_y be the parity of the number of s∈E with s^(M-1)=y. Equations (4) say sum_y n_y y^j=0 for j=1,...,M, while at j=0 the sum is one because |E| is odd. The constant vector n_y=1 has precisely those moments (cyclic group power sums); the Vandermonde system for j=0,...,M is invertible. Therefore every y occurs with odd, hence positive, multiplicity. We conclude |E|>=M+1. If t<=k0-1 this contradicts |E|<=2z0-1<=M-1. The sole remaining possibility is t=k0.

## 5. The quadratic boundary t=h/2

Here z0=M, h=2k0, k0>=3, and the inverse-span classification forces L a scalar copy of K=GF(M) (the alternative t+1 cannot divide 2t). Scale the base coordinates (x,y) by (λ,λ²) with λ the scalar of L; reciprocal slopes and pencil vertices scale by 1/λ, so we may assume L=K. All preceding arguments apply in these normalized coordinates.

For the inactive point p=(A,B), b=sqrt B and u=A+b=1/r≠0. At reciprocal doubled slope l∈K*, the direction (1,1/l,A+B/l) has trace Tr(u/l). Inactivity forces that trace to be one exactly for the U isotropic doubled rows, and zero for the J anisotropic ones. As l runs through K*, the map l↦1/l is a permutation; the binary linear functional x↦Tr(u x) on K has either zero or M/2 ones. Since U< M/2, necessarily U=0 and the functional vanishes. By trace transitivity to K and nondegeneracy of its absolute trace pairing, u+u^M=0; thus u∈K*.

For an equal-color chord of reciprocal slope l, its projective parameter difference in the w-coordinate is r/(w(w+r)), hence in scaled x it is u/(x²+x). All l∈K* occur as the J defect pairs. Their roots are exactly x with x²+x=u/l. Together with 0,1 this proves

       W={x∈F:x²+x∈K}={x:x^M+x∈{0,1}}.

The second equality follows by applying the M-th power to x²+x and subtracting, yielding (x^M+x)²+(x^M+x)=0. The first coset x^M+x=0 is K; the second has M elements by surjectivity of the relative trace.

Under s=x/(1+x), the first coset minus {0,1} maps bijectively to K*\{1}. The second coset maps bijectively to the norm-one group G minus {1}, because x^M=x+1 implies s^M=1/s, and both sets have size M. Adding 1 as in (3) gives the explicit defect set

       E=K* ∪ G.

These cyclic groups intersect exactly in {1}, since gcd(M-1,M+1)=1. Choose exponent i=5M-3 of binary weight k0: remove bit 1 from M-1 and add bit k0+2 (available since k0>=3). It is coprime to both M-1 and M+1, by residues 2 and -8. Hence

       sum_(s∈E) s^i = sum_(s∈K*) s^i + sum_(s∈G) s^i - 1 = 1,

contradicting the middle-weight vanishing (3). This closes the quadratic boundary and the full z0>=4 theorem.

## 6. Scope and verification

[Lean scalar checks](../sims/ModelIIHigherZero30.lean) replayed with Lean 4.36.0-rc2: six kernel declarations PASS, standard axioms only. They cover the middle-weight progression decomposition, odd modulus unit identity, characteristic-two scalar identities, reciprocal map and cardinality/plane-mass contradictions. The geometric, Fourier, coefficient and Vandermonde proof above is analytic and not claimed fully formalized.

The middle-weight lemma also provides a shorter exclusion for z0=2 whenever δ<floor(h/2): for even h>=6 use the original bent quotient degree bound; for odd h>=7 use the extra-period bent quotient of the cyclic theorem. In both cases |E|=3 is too small for (4). The cyclic theorem remains essential for the odd period reduction and the h=5 exceptional quadratic argument, and for its independent duality/normal-capacity results.

Together the results now uniformly eliminate exactly-half vertical counts for all q>=32. This is a restricted geometric nonexistence theorem, not unrestricted equality or a new original Q5 solution.
