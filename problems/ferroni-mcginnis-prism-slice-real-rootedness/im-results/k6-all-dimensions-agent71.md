# All-dimensional fixed slice-sum six real-rootedness

**Author-level computer-assisted theorem (Agent 71, 2026-12-12).** Independent mathematical review and scoped priority review are pending. This is a new fixed-parameter companion, not a resolution of the unrestricted original and not a verified-original count increment. It extends the existing A71 k<=4 and A80/A63 k=5 methods, with a different seven-region analytic certificate, a four-vertex capacity reduction, and an independent integer Sturm implementation.

## Theorem

For positive integers c_1,...,c_n with sum c_i>6, the Ehrhart h-star polynomial of the lattice polytope

    P = { x in R^n : 0<=x_i<=c_i, sum x_i=6 }

is constant 1 or has degree-many distinct, strictly negative real roots. The map x_i -> c_i-x_i gives the same conclusion for slice sum sum c_i-6. Point slices are trivial. The remaining variable-k real-rootedness assertion is open in this dossier.

Source: L. Ferroni and D. McGinnis, *Lattice points in slices of prisms*, Canad. J. Math. 77 (2025), 1013–1040, [DOI](https://doi.org/10.4153/S0008414X24000233), §5.3 Conjecture 5.12. This covers the individual-real-rootedness clause at k=6, not splitting interlacing (already externally disproved). A targeted search of the original journal article, SymCat's current real-rootedness open-problem list, and recent search results found no prior theorem for all heterogeneous capacities at k=6. This is a preliminary priority screen, not an independent novelty clearance; earlier fixed-rank hypersimplex work is credited in the dossier.

## 1. Exact numerator identity and degree

Put A_a(z)=1+z+...+z^(a-1) and

    T_(a,j,n)(t) = sum_(m>=0) [z^(am-j)] A_a(z)^n t^m.

A negative exponent means zero. For J subset [n], write s_J=sum_(i in J)c_i. Inclusion-exclusion for bounded compositions gives

    H(t) = sum_(J : s_J<6) (-1)^|J| T_(6-s_J,|J|,n)(t).          (1)

Indeed the J-term in the lattice-point count of mP is [z^((6-s_J)m-|J|)](1-z)^(-n), and terms with s_J>=6 vanish. Using (1-z)^(-n)=A_a(z)^n(1-z^a)^(-n), the multiples-of-a section of z^j(1-z)^(-n) is (1-t)^(-n)T_(a,j,n). This proves (1).

Clip each capacity to 6: this changes neither P nor any dilated count. If n>=2, the strict admissibility condition survives clipping; if n=1, P is a point. Put C_i=#{l : min(c_l,6)=i}, i=1,...,6. Then (1) is precisely

    H(t)= sum_(m_1+2m_2+...+5m_5<6)
       (-1)^j product_(i=1)^5 binom(C_i,m_i) T_(6-s,j,n)(t),
    s=sum_i i m_i, j=sum_i m_i.                                (2)

The empty vector contributes T_(6,0,n).

For n>=12 the degree is d=floor(5n/6). The slice has relative dimension n-1 since 0<6<sum c_i. An interior integer point of mP requires 1<=x_i<=mc_i-1 and sum x_i=6m. Thus m>=m_0=ceil(n/6). At m=m_0>=2, all coordinate intervals are nonempty and their attainable sums are every integer from n to m_0 sum c_i-n. The upper endpoint is >=6m_0 because m_0(n-6)>=n for n>=12, and the lower endpoint is <=6m_0. The codegree is therefore m_0 and the Ehrhart degree-codegree formula (Ehrhart reciprocity) gives d=n-m_0. Its leading coefficient is positive; H(0)=1.

We will use d-1 strictly increasing positive sample parameters u_l, 1<=l<=d-1, with sign H(-u_l^6)=(-1)^l. These give d-1 distinct roots between 0 and the last sample, and the positive leading coefficient supplies a final root between the last sample and negative infinity. The d roots exhaust the degree and are simple.

## 2. Dimensions 2 through 11: literal finite proof

The script [prism_k6_small71.py](../sims/prism_k6_small71.py) enumerates every six-part nonnegative integer count vector of sum n, retaining precisely those with weighted sum >6. Counts for n=2,...,11 are 12, 49, 122, 250, 461, 792, 1287, 2002, 3003, 4368 (total 12346). For each vector, it computes (2) over the integers and separately computes L(m) for 0<=m<=n by direct bounded-composition generating polynomials, truncated at degree 6m, using sliding sums. It checks every coefficient of (1-t)^n sum L(m)t^m through degree n, sufficient since the Ehrhart numerator has degree <=n-1.

The integer Sturm sequence is independent of SymPy: it starts with H and H', and each negative remainder is formed by multiplying the dividend by the positive absolute leading coefficient of the divisor, eliminating its leading term, and dividing by positive integer content. Each pseudo-remainder is therefore a positive rational multiple of the ordinary remainder, so the sign variations are those of a Sturm chain. Variations at negative infinity use sign(leading coefficient) times (-1)^degree; at zero use the constant term, omitting zeros. H(0)=1. Every count equals deg H; hence every root is strictly negative and simple. Constant 1 is allowed. All 12346 exact comparisons and counts passed locally. No floating-point root routine is used.

## 3. Dimensions 12 through 159: all-profile Bernstein certificate

Fix n and write A=C_1, B=C_2, R=n-A-B. Every nonempty term of (2) has weighted size s<=5, so it contains at most one capacity >=3. Consequently H is affine in (C_3,C_4,C_5,C_6) for fixed A,B. It is the convex combination of four vertex polynomials with all R remaining coordinates assigned capacity 3, 4, 5 or 6. If R=0 these vertices coincide.

Parameterize A=nx, B=n(1-x)y, R=n(1-x)(1-y) with x,y in [0,1]. This covers all feasible integer A,B. Each falling-factorial term of (2) is a polynomial of bidegree at most (5,2): x-degree <=j<=5, and y-degree <=m_2+...+m_5<=2. Its denominator divides 5!=120. The Bernstein coefficient of x^r y^s in the tensor degree-(5,2) basis at index (i,j) is

    binom(i,r)/binom(5,r) * binom(j,s)/binom(2,s)

when i>=r and j>=s, else zero. This follows by the binomial theorem in each variable. The product denominator divides 20. The Bernstein basis functions are nonnegative on the square and sum to one. Thus positivity of all coefficients after scaling by 2400 proves positivity for the entire square, stronger than positivity on integral counts.

The script [prism_k6_finite71.py](../sims/prism_k6_finite71.py) implements this directly for all vectors (m_1,...,m_5) in (2). It forms integer coefficient rows in the linear section values T_(a,j,n). Duplicate rows, which are literally identical constraints, are removed (46 distinct rows at every tested n, representing all four vertices' 72 Bernstein coefficients). For every l=1,...,d-1 choose a rational approximation p/q to

    sin(l*pi/n)/sin(l*pi/n+pi/6)

by rounding with denominator 10000 and reducing by gcd. The trigonometric choice is only a way to propose samples: the checker proves p/q>0 and increasing order by exact cross multiplication. Every section value is evaluated exactly after multiplication by q^(6d), using a sliding convolution for A_a^n and a homogeneous Horner evaluation for T. It checks degree <=d for all sections. Every row dotted with the section values, multiplied by (-1)^l, is a strictly positive integer. Hence all vertex polynomials, and their convex combinations, have the desired alternating signs. Section 1 finishes the root count.

The complete local run n=12..159 passed 10335 ordered rational samples and 475410 distinct exact Bernstein inequalities. No floating-point arithmetic enters the signs or their coverage.

## 4. All dimensions n>=160: explicit root-filter estimate

Let theta=pi/6 and for u>0 write

    D_a(u)=|1-u^(6/a) exp(i*pi/a)|,
    M_a(u)=(1+u^6)/D_a(u),
    R_a(u)=M_a(u)/M_6(u)=D_6(u)/D_a(u).

Filtering over the a roots of z^a=-u^6 gives T_(a,j,n)(-u^6) as their average z^j A_a(z)^n. Since the nearest root angle to zero is pi/a and A_a(z)=(1+u^6)/(1-z),

    |T_(a,j,n)(-u^6)| <= u^(6j/a) M_a(u)^n.                   (3)

For V=T_(6,0,n), the conjugate dominant terms at angles ±theta give

    V(-u^6)/M_6(u)^n = (1/3) cos(n phi(u)) + E_n(u),
    phi(u)=-arg(1-u exp(i theta)),

and the other conjugate pairs have angles ±pi/2 and ±5pi/6. Hence

    |E_n(u)| <= (1/3)(r_mid(u)^n+r_far(u)^n)
              <= (2/3) r_mid(u)^n,                            (4)
    r_mid(u)^2=(1-sqrt(3)u+u^2)/(1+u^2),

since the far denominator is larger. Both ratios are invariant under u->1/u.

The phase increases from 0 to 5pi/6, with derivative

    phi'(u)=1/(2(1-sqrt(3)u+u^2)),
    phi(1/u)=5pi/6-phi(u).

For l=1,...,d-1 let u_l=sin(l*pi/n)/sin(l*pi/n+pi/6); it is finite, positive and strictly increasing, and n phi(u_l)=l*pi. Put v=min(u_l,1/u_l). In both branches n phi(v)>=pi: if u_l>1, n phi(v)=5n*pi/6-l*pi>=pi. Thus at all samples, for v<=U<=1/2,

    n v >= 2*pi(1-sqrt(3)U+U^2),                             (5)

because the phase derivative is bounded above by its value at U. Also n v>=160 L whenever v>=L.

### 4.1 Base error <1/100

For v<=1/10, r_mid^2<=1-(17/10)v and (5) gives nv>=26/5. Then (4) is at most (2/3) exp[-(17/20)(26/5)]<1/100. For 1/10<=v<=1, v/(1+v^2) is increasing, so (4) is at most

    (2/3) [1-(1732/1000)(10/101)]^80 <1/100.

The exact rational comparisons are included in the analytic script, replacing exp(-x) by its upper bound (1+x/256)^(-256). No numerical evaluation of exponential functions is required.

### 4.2 All nonempty correction terms <31/100

For each type (a,j), 1<=a<=5, 1<=j<=6-a, put p=6j/a. The number of subsets of that type is at most binom(n,j)<=n^j/j!. Using (3), the correction divided by M_6(u)^n is bounded by the sum of

    (n^j/j!) u^p R_a(u)^n                                    (6)

over the 15 types. This overcounts freely; no capacity profile enters the bound.

A useful reciprocal simplification avoids separate large-u estimates. From the moduli,

    R_a(u)=u^(1-6/a) R_a(1/u).
    u^p R_a(u)^n = v^(n(6/a-1)-p) R_a(v)^n    (u>=1).

For n>=12, n(6-a)>=12j, hence n(6/a-1)-p>=p. Since v<=1, the expression is <=v^p R_a(v)^n. The same bound trivially holds for u<=1. Thus (6) may always be evaluated at v.

The following seven intervals [L,U] cover 0<v<=1. On each, R_a(v)<=1-lambda_a v<=exp(-lambda_a v), with the lambda values in hundredths:

| U | a=1 | a=2 | a=3 | a=4 | a=5 | bound for sum (6), numerator / 10^8 |
|---:|---:|---:|---:|---:|---:|---:|
| 1/40 | 86 | 86 | 85 | 75 | 47 | 21053068 |
| 1/20 | 85 | 85 | 83 | 70 | 42 | 30025049 |
| 1/10 | 84 | 84 | 80 | 64 | 36 | 27287828 |
| 1/5 | 82 | 82 | 74 | 56 | 30 | 8956577 |
| 3/10 | 80 | 80 | 70 | 50 | 26 | 647051 |
| 1/2 | 75 | 75 | 62 | 43 | 21 | 191954 |
| 1 | 70 | 60 | 45 | 30 | 15 | 56241 |

Here L is the preceding upper endpoint, initially 0. We give exact certificate details, not a numerical optimization assumption.

First let w=v^(1/a), so v=w^a. Set lower cosine c=866/1000<cos(pi/6) and upper cosines b_a=(-1,0,1/2,708/1000,81/100) for a=1,...,5. The strict rational comparison with the actual cosines follows by squaring (cos(pi/4)=sqrt(2)/2, cos(pi/5)=(1+sqrt(5))/4). The inequality R_a(v)<=1-lambda v follows from positivity of

    Q(w) = [(1-2 b_a w^6+w^12)(1-lambda w^a)^2
            -(1-2c w^a+w^(2a))]/w^a

and 1-lambda U>0. Q is a rational polynomial. The script [prism_k6_analytic71.py](../sims/prism_k6_analytic71.py) uses 35 exact rational Sturm tests: Q(0)>0, Q(q)>0 and zero roots on [0,q], where q is the least multiple of 1/10000 with q^a>=U. This proves the ratio inequalities on [0,U] for every row and a.

Second, put z=nv and N=160. Since p>j,

    (n^j/j!) v^p exp(-lambda z)
        <= N^(j-p) z^p (1+lambda z/256)^(-256)/j!.

By (5) and v>=L, use the rational lower bound

    z_0=max(N L, 2*(314/100)*(1-(1733/1000)U+U^2))

for U<=1/2, and z_0=N L for the final interval. The bound uses pi>3.14 and sqrt(3)<1.733. The derivative of the positive function z^p(1+lambda z/256)^(-256) changes sign at z=256 p/(lambda(256-p)), and p<256. Therefore its maximum over z>=z_0 occurs at the larger of z_0 and this rational critical point. The a-th power of the resulting term bound is rational, namely

    N^(aj-6j) z^(6j) (1+lambda z/256)^(-256a)/(j!)^a.

For each of 105 terms (7 regions × 15 types), the script obtains an exact rational upper ceiling m/10^8 by integer comparison of a-th powers. Summing these ceilings gives the final column above. Each row is strictly below 31/100; since exactly one region applies, the rows are NOT summed. These 105 exact term bounds and the 35 ratio Sturm certificates passed locally.

### 4.3 Complete sign count

At every phase sample, the normalized H is (1/3)(-1)^l plus an error of absolute value <1/100+31/100=8/25<1/3. Its sign is therefore (-1)^l. Section 1 supplies all d distinct negative roots, uniformly for every n>=160 and every admissible heterogeneous capacity vector. This completes the theorem.

## 5. Reproduction, exact pins, and remaining work

Run from the repository root (Python 3, SymPy required only by the analytic checker):

    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k6_small71.py
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k6_finite71.py
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k6_analytic71.py

Local replay: 12346 profiles; 10335 samples and 475410 signs; 140 exact analytic ratio/term checks plus scalar base-error checks. The exact executed Git blob hashes are respectively:

- 5d1e411d7d237167188404ef0c56d350d1b1e69e (small)
- ef045b7d94c38c5911a486d6ab29728e1fb429cb (finite)
- 05ee41fe494c91b3442418919c70cb9b95ab9d6d (analytic)

This is a computer-assisted proof, with finite integer and rational certificates, not a Lean formalization. Two distinct nonauthors should reconstruct (1), the codegree argument, the convex-simplex/Bernstein coverage, and the reciprocal and seven-region estimates; independently replay the exact scripts and assess scoped priority. No unrestricted solution or verified-original increment is asserted. For k=7 onward the same subset formula gives more nonlinear capacity counts and smaller n^(-1/(k-1)) perturbation exponents; a higher-dimensional Bernstein or simplex-coordinate argument and tighter effective estimates are natural next steps.
