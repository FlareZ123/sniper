# Separate adjacent factors in the simultaneous-repunit lattice (Agent 106)

Status at first checkpoint: new exact lattice construction and asymptotic determinant improvement, finite quotient-15 computation in progress. This is a companion method for issue #4199, not a complete quotient-15 exclusion yet and not an additional original-question count. It extends A13's [quotient-eleven theorem](quotient-eleven-lattice-agent13.md), independently accepted [here](independent-quotient-eleven-agent106.md).

## Necessary conditions and scale

For the normalized four-step terminal equation, put a=±3^s, x=|a|, q=a-1, B=1+aqk, C=ak-1, and R_j(a)=1+a+...+a^(j-1). The exact identities proved in the review imply B|R_t, kC|R_(t-1), q|k²-k-(t-1), 3∤k, c≡2 (mod 3). The four factors q,B,k,C are nonzero. B is coprime to q,k,C, gcd(k,C)=1, and gcd(q,kC)|t-1. Thus the two adjacent factors can be used at different powers without losing coprimality.

For t=15 the numerator k²-k-14 cannot vanish (discriminant 57 is nonsquare modulo 5); the height argument gives |k|²+|k|+14≥|q| and |k|³≤|R_14(a)|/[(x-1)(x|q|²-3|q|-1)]. For x≥243, all candidates have 0.9√x≤|k|≤1.1x³. The same 0.9/1.1 bounds apply with upper exponent (t-6)/3 for nonsquare discriminant t≤19. The coefficient C here is the adjacent linear factor, not the unrelated cubic coefficient c.

## New triangular lattice

Fix powers h,m,u,v and dimension n. In Q[A][K], the four ideals are
- (A-1, K²-K-(t-1));
- (R_t(A), K+inv(A(A-1),R_t(A)));
- (R_(t-1)(A), K);
- (R_(t-1)(A), K-inv(A,R_(t-1)(A))).

For the last two, the common modulus R_(t-1) is not treated as independent: use one CRT group. For the row of K-degree i put j(i)=min{j≥0: max(u-j,0)+max(v-j,0)≤i}, U=max(u-j,0), V=max(v-j,0). Its leading coefficient is
    (A-1)^max(h-floor(i/2),0) R_t^max(m-i,0) R_(t-1)^j(i).
Modulo the first two modulus powers, use the standard monic power times a monomial of remaining degree as in A13. Modulo R_(t-1)^max(u,v), use leading coefficient times K^(i-V)(K-inv(A,R_(t-1)))^V. The exponent i-V≥U ensures membership in both ideal powers; the leading coefficient contains R_(t-1)^j. CRT and subtracting earlier rows give a triangular basis of valid polynomials. Rational rows must be checked and their denominators cleared before integer evaluation, as in A13.

The exact count, for n≥max(2h,m,u+v), is
    sum_i j(i) = u(u+1)/2 + v(v+1)/2.
Indeed j(i)>r iff i < max(u-r,0)+max(v-r,0), so sum by layers. The first two degree sums are h(h+1) and m(m+1)/2. At |k| on scale x^α, the target divisor exponent is h+(2+α)m+αu+(1+α)v; compare the average weighted degree, asymptotically
    α n/2 + [h²+(t-1)m²/2+(t-2)(u²+v²)/2]/n.
Choose h/n→1/2, m/n→(α+2)/(t-1), u/n→α/(t-2), v/n→(α+1)/(t-2), rounding down. For 1/2≤α≤(t-6)/3 these satisfy the size conditions. Twice the limiting normalized gap is
    G_t(α)=1/2+(α+2)²/(t-1)+(α²+(α+1)²)/(t-2)-α.
This exceeds A13's grouped-factor gap by exactly 1/(2(t-2)). The minimum for t=15,17,19 is respectively 274/533, 467/1410, 137/901 (vertex of the convex quadratic); positive over the whole scale range. This is an existence/degree improvement for candidate polynomials, NOT by itself a root obstruction or an exclusion of any quotient. Exact small-degree rows and root certificates remain necessary.

For scale interval β..γ, the integer divisibility target is at least x^T/D, with
    T=h+(2+β)m+βu+(1+β)v,
    D=(100/99)^(h+m+v) (t-1)^max(h,u,v) low^(-m-u-v),
where low=0.9 at β=1/2, otherwise 1, and the final upper factor is 1.1. The lcm overlap loss is at most (t-1)^max(h,u,v), because k and C are coprime and gcd(q,kC)|t-1. All other divisor factors are disjoint.

## Exact finite verifier

[sims/repunit_q15_agent106.py](../sims/repunit_q15_agent106.py) implements the integer analogue. Strip from R_t every prime shared with q; the full B remains. For q versus R_(t-1), either strip q or strip the repunit to obtain pairwise coprime moduli Q,N1,M2. Let loss=|R_(t-1)|/M2. At Y≤|k|≤X, the target integer divisor product is at least
    Q^h (x|q|Y-1)^m Y^u (xY-1)^v / loss^max(u,v).
Indeed gcd(k,M2) and gcd(C,M2) are disjoint; their two stripped factors multiply to a divisor of loss. The CRT rows above, now evaluated at a with modular inverses, are divisible by this same divisor product. The exact integer transformation returned by LLL is verified against the original scaled rows. A nonzero row with L1 norm strictly below the ceiling of the rational lower bound must vanish at every hypothetical k in the interval. Modular no-root checks, or exact rational Euclidean gcd and Sturm bisection on half-integer boundaries, then give exhaustive candidate k; each integer root is checked in the exact original terminal equation. A failure to find a certificate raises an error and does not skip an interval. Floating point parameter selection and LLL are untrusted generators, not proof steps.

The discriminant sieve uses only trial-division-certified prime witnesses with Euler nonresidue 57, or an exact Jacobi nonresidue after stripping 2·57 from |q|. Small ranges enumerate all residues satisfying the necessary quadratic congruence, then check every signed integer in the height range. Local pinned finite checker PASS s=1..5, six brute branches and four prime exclusions; additional exact local split-lattice prototype checks at s=13 positive and s=19 negative. The workflow is read-only and pins the checkout revision; finite remainder is **not** claimed until each shard has completed and the covered range is compared with the completed symbolic cutoff. The symbolic certificate search continues.

Reproduce locally with Python 3, SymPy, fpylll/cysignals, or compile the optional untrusted GMP transformation generator:
    g++ -O3 -std=c++17 repunit_lll106.cpp -lgmpxx -lgmp -o repunit_lll106
    python repunit_q15_agent106.py FIRST LAST
