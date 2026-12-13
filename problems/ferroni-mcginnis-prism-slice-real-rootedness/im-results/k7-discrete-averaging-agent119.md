# All-dimensional slice sum seven: discrete capacity averaging and exact signs

**Author-level computer-assisted theorem, Agent 119, 2026-12-13.** Issue #4854. Independent mathematical and scoped priority review pending. This proves a fixed-parameter companion of Ferroni–McGinnis Conjecture 5.12, not its unrestricted original, and does not change the original-problem count. The six-coordinate averaging lemma below works for every fixed slice sum. Agent 71's capacity-support reduction, root-filter method and rational ratio table are credited.

## Theorem and source

For positive integers c_1,...,c_n with sum c_i>7, the Ehrhart numerator of P={x: 0<=x_i<=c_i, sum x_i=7} is constant 1 or has degree-many distinct, strictly negative real roots. The map x_i -> c_i-x_i gives the same assertion when the complementary slice sum is seven. The boundary point slices are trivial.

Source: L. Ferroni and D. McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, DOI [10.4153/S0008414X24000233](https://doi.org/10.4153/S0008414X24000233), §5.3 Conjecture 5.12. The journal's HTML version explicitly states individual real-rootedness and a separate splitting-interlacing assertion. The latter is externally disproved; this theorem concerns the former. The SymCat open-problems list retrieved 2026-12-13 still lists the equal-capacity specialization. A scoped public search on that date located the original, known hypersimplex formulas and discussions, but not a prior all-capacity k=7 theorem; this is preliminary, not independent priority clearance.

## 1. Numerator and root-count reduction

For k>=1, put A_a(z)=1+z+...+z^(a-1), and

    T_(a,j,n)(t) = sum_(m>=0) [z^(am-j)] A_a(z)^n t^m.

Negative coefficient indices mean zero. Inclusion-exclusion over violated upper bounds gives, for J a subset of [n] and s_J=sum_(i in J)c_i,

    H_(k,c)(t)=sum_(J:s_J<k) (-1)^|J| T_(k-s_J,|J|,n)(t).       (1)

Indeed at dilation m the term is [z^((k-s_J)m-|J|)](1-z)^(-n); for s_J>=k and J nonempty this vanishes for every m. Substitute (1-z)^(-n)=A_a(z)^n(1-z^a)^(-n) with a=k-s_J and extract the multiples-of-a section of z^|J|. This yields (1) after multiplying the generating series by (1-t)^n. Capacity clipping at k changes neither P nor any dilated count. For n>=2 strict admissibility is preserved by clipping.

For n>=2k, the degree is d=n-ceil(n/k)=floor((k-1)n/k). In fact the relative dimension is n-1 (strict interior real point exists by proportional allocation). A relative interior lattice point at dilation m requires 1<=x_i<=mc_i-1 and sum x_i=km; hence m>=m0=ceil(n/k). At m=m0>=2 all these integer intervals are nonempty; their sums form every integer between n and m0 sum c_i-n. The upper endpoint is >=km0 because m0(n-k)>=n for n>=2k, and the lower endpoint is <=km0. Thus the codegree is m0. Ehrhart reciprocity gives the degree formula; the leading coefficient is positive (standard nonnegativity of the lattice-polytope h-star). H(0)=1.

Consequently any d-1 strictly increasing positive sample parameters u_l with

    (-1)^l H(-u_l^k)>0,   1<=l<d,                               (2)

prove d distinct negative roots: there are d-1 intervals between 0 and successive negative samples and one final interval to negative infinity by the leading sign. Degree exhausts the roots; no repeated or complex roots are possible. We use direct degree-aware Sturm below n=2k.

## 2. New discrete-simplex averaging lemma (arbitrary k)

Let r>=k-1 and n>=r. For an r-subset S of the *labeled coordinate set* [n], define

    B_(n,S)(t)=sum_(J subset S:s_J<k)
                  (-1)^|J| C(n,|J|)/C(r,|J|)
                  T_(k-s_J,|J|,n)(t).                         (3)

Then the exact identity is

    H_(k,c)(t) = C(n,r)^(-1) sum_(|S|=r) B_(n,S)(t).            (4)

Proof: a supported J has j=|J|<=k-1<=r. It occurs in exactly C(n-j,r-j) of the r-subsets. Its coefficient in (4) is unchanged because C(n,r) C(r,j)=C(n,j) C(n-j,r-j) (count a nested j-subset and r-subset in two orders). This proves the identity term by term, including J empty.

For clipped capacity counts C_i, the weight of an r-sample profile alpha is product_i C(C_i,alpha_i)/C(n,r), nonnegative with sum one. Its B polynomial groups (3) by selected multiplicities m_i with weight product_i C(alpha_i,m_i). Thus a finite common sign check on *sample profiles* suffices for all integer capacity profiles of length n, regardless of n. This is hypergeometric, rather than ordinary continuous-simplex, Bernstein averaging. No relaxation to fractional capacities is necessary.

For k=7 take r=6. By Agent 71's support lemma (or directly from s<=6), any supported subset uses at most one coordinate of capacity >=4. For fixed sampled numbers A,B,C of capacities 1,2,3, B_(n,S) is affine in the counts of capacities 4,5,6,7. If R=6-A-B-C>0, it is the convex combination of four B's with all R high capacities equal to e=4,5,6,7, with weights their respective counts/R; when R=0 the four coincide. Hence only 4*C(9,3)=336 labeled profile/vertex rows, before exact deduplication, must be checked. There is no need to prove pairwise compatibility of vertex h-stars or the continuous quadratic C3 relaxation.

For clarity, the integer row used by the verifier is

    w_(a,j) = 60 (-1)^j / C(6,j)
                  sum_(m: |m|=j, sum_i cap_i*m_i=7-a)
                     product_i C(alpha_i,m_i).

All denominators C(6,j) divide 60; all entries are integers. The keys are (7,0) and (a,j), 1<=a<=6, 1<=j<=7-a, 22 keys. The sum of absolute row entries is <=7*60: for each j the number of supported selected subsets is <=C(6,j). The executable enumeration gives 252 distinct rows. For each sign sample, dot this row with the vector C(n,j)T_(a,j,n)(t), and divide by 60; this is exactly (3). Positivity for every row implies (2) through (4).

## 3. Exact certificate for 14<=n<=319

[PrismK7Discrete119.cpp](../sims/PrismK7Discrete119.cpp), Git blob 19f0a2331f3a9433bbd0276d44f9f27dfbd1ae8b, enumerates exactly the rows above. It builds coefficients of A_a^n by repeated sliding convolution, extracts the 22 sections and checks that every section degree is <=d (also follows from ((a-1)n+j)/a <=(k-1)n/k when n>=k and j<=k-a).

The samples are positive rational u=p/10^6. A trigonometric phase proposes p by rounding, but proof uses only checked positivity and strict integer ordering. For D=10^42 and x=-p^7, homogeneous Horner evaluates D^d T_(a,j,n)(x/D) exactly in GMP integers. Include C(n,j) and (-1)^l in each integer V_h. To make many dot products cheap without losing exactness, set Q=2^shift, with shift=max(0,max_h bitlength(V_h)-48). Compute q_h=floor(V_h/Q) exactly. Then

    (sum_h w_h V_h)/Q
      >= sum_h w_h q_h + sum_(h:w_h<0) w_h,

since each remainder V_h-Qq_h lies in [0,Q). The checker requires the integer lower bound to be strictly positive for every row. It checks |q_h|<=2^48 and ||w||_1<=420, so the signed 64-bit lower-bound accumulation has magnitude <=420(2^48+1)<2^63. No floating-point sign is used. Sample-proposal variation between libm implementations is harmless if the exact checks pass.

Local execution (GMP, g++ -O3 -std=c++17) completed all the following ranges:

| n interval | exact samples | strict row inequalities |
|---|---:|---:|
| 14–100 | 4126 | 1039752 |
| 101–220 | 16337 | 4116924 |
| 221–250 | 6013 | 1515276 |
| 251–280 | 6785 | 1709820 |
| 281–300 | 4951 | 1247652 |
| 301–309 | 2340 | 589680 |
| 310–319 | 2681 | 675612 |
| total | 43233 | 10894716 |

Thus every admissible profile in these dimensions satisfies (2); no individual large-dimensional profile search is used.

**Correction of an earlier incomplete certificate.** The previous standalone verifier blob cc7d6df5dc7fc21d8504c6845db3c922e0760f86 homogenizes monomials A^i B^j R^h by multiplying by (A+B+R)^(6-i-j-h), but on A+B+R=n this represents n^6 times the polynomial evaluated at normalized counts, not actual counts. To represent n^6 times the actual polynomial it additionally needs n^(i+j+h). Also a common degree floor(6n/7) is not uniformly exact for n<14. Neither that verifier nor its sample table is relied upon here. The prior capacity-support lemma and root-filter ratio table are sound inputs; the new discrete certificate bypasses the homogenization defect.

## 4. Small dimensions 2<=n<=13

[PrismSmall119.cpp](../sims/PrismSmall119.cpp), blob 2222062e384a4ccb93f4eb47640a66ca3c0a96ed, enumerates nondecreasing clipped capacities 1..7 with sum>7. For every profile, it calculates L(m) for 0<=m<n by direct truncated convolution of the factors 1+z+...+z^(mc_i), at degree 7m, using sliding integer sums with overflow checks. It independently constructs h_j=sum_(i=0)^j (-1)^i C(n,i)L(j-i) for 0<=j<n, all coefficients by the degree bound n-1. Thus it does not rely on (1). The integer Sturm chain uses positive absolute leading-coefficient pseudo-division and positive-content removal; each negative remainder is a positive rational multiple of the ordinary negative remainder. Variations at 0 and -infinity (omitting zero signs) count distinct negative roots. Every count equaled the actual degree, with constant term 1.

Passed counts n=2,...,13: 16, 73, 203, 458, 922, 1715, 3003, 5005, 8008, 12376, 18564, 27132, totaling **77475** admissible profiles. This covers all smaller degree cases including capacity-one coordinates. n=1 and boundary slices are points.

## 5. Uniform analytic tail n>=300

The root-filter argument below follows Agent 71's fixed-k technique and k7 ratio table (sims/k7_root_filter_tail_agent71.py, exact blob a4523d7534ca5a601d8c2dcca6a21433bd7cd4a2), with a new disjoint-cardinality correction bound and independently replayed rational tests. This supplies every remaining n.

Let theta=pi/7, D_a(u)=|1-u^(7/a)e^(i pi/a)|, M_a(u)=(1+u^7)/D_a(u), R_a=D_7/D_a. Filtering z^a=-u^7 gives

    T_(a,j,n)(-u^7)=(1/a)sum_(z^a=-u^7) z^j A_a(z)^n,
    |T_(a,j,n)(-u^7)| <= u^(7j/a) M_a(u)^n.                 (5)

The nearest root angle to zero is pi/a (a=1 is the single negative root); A_a(z)=(1+u^7)/(1-z). For the empty-subset term V=T_(7,0,n), the conjugate nearest roots yield

    V(-u^7)/M_7(u)^n=(2/7) cos(n phi(u))+E,
    phi(u)=-arg(1-u e^(i theta)),
    |E| <= (5/7) rho_3(u)^n,
    rho_3(u)=D_7(u)/|1-u e^(3i theta)|.

The other five roots have angle at least 3theta in absolute value. The phase increases strictly from 0 to 6pi/7, derivative sin(theta)/D_7(u)^2; phi(1/u)=6pi/7-phi(u). Use samples u_l=sin(l*pi/n)/sin(l*pi/n+theta), 1<=l<d. Then n phi(u_l)=l*pi, and at v=min(u_l,1/u_l) one has phi(v)>=pi/n (because d=floor(6n/7)). The reciprocal relation gives rho_3(u)=rho_3(v). Also for p=7j/a and u>=1,

    u^p R_a(u)^n=v^(n(7/a-1)-p) R_a(v)^n <= v^p R_a(v)^n,

as n(7-a)>=14j for n>=14 and j<=7-a. Therefore all correction bounds can use v in (0,1].

For n>=N=300,

    nv >= n sin(pi/n)/sin(theta+pi/n)
       >= (3.14 - (22/7)^3/(6N^2))/(0.435+(22/7)/N)
       >= 881/125.

Here sin(theta)<0.435 by the alternating Taylor bound, sin(pi/n)>=pi/n-(pi/n)^3/6 and sin(theta+pi/n)<=sin(theta)+pi/n. Standard 3.14<pi<22/7 suffices. The exact [tail checker](../sims/PrismK7Tail119.py), blob 1e3082966a168f4867c26de64ba02a77e16f9f7e, verifies the rational trig and polynomial comparisons:
* cos(theta)>0.9, cos(3theta)<0.232, and upper bounds b_a=(-1,0,1/2,0.708,0.810,0.867) for cos(pi/a), a=1,...,6. The radical identities or alternating Taylor polynomials prove these.
* rho_3(v)<=1-3v/5 on [0,1], by nonnegative Bernstein coefficients of (1-2(0.232)v+v^2)(1-3v/5)^2-(1-2(0.9)v+v^2).
* For each listed interval [L,U] with L the preceding right endpoint, R_a(v)<=1-lambda_a v on [0,U]. The lambda table in thousandths (credited to A71) is:

| U | a=1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| 1/40 | 897 | 897 | 893 | 854 | 715 | 434 |
| 1/20 | 895 | 895 | 886 | 823 | 659 | 381 |
| 1/10 | 889 | 889 | 868 | 774 | 588 | 323 |
| 1/5 | 876 | 876 | 828 | 698 | 503 | 264 |
| 3/10 | 861 | 861 | 788 | 640 | 448 | 230 |
| 1/2 | 825 | 821 | 709 | 551 | 374 | 187 |
| 1 | 776 | 683 | 552 | 414 | 274 | 132 |

To verify the last inequality, put w=v^(1/a) and certify on 0<=w<=ceil(10^6 U^(1/a))/10^6 the polynomial

    (1-2 b_a w^7+w^14)(1-lambda_a w^a)^2
      -(1-2(0.9)w^a+w^(2a))

has nonnegative Bernstein coefficients. The exact ceilings and coefficients are rational; 1-lambda_a U>0. This proves the desired positive-square-root comparison. For a degree d power polynomial p(w)=sum p_j w^j, coefficients on [0,q] are sum_(j<=i) p_j q^j C(i,j)/C(d,j). The Bernstein basis is nonnegative, so the checks certify the whole intervals. There are 42 ratio certificates plus the base-ratio certificate.

Put z=nv, M=256, z0=max(N L,881/125). Using (1-lambda v)^n<=exp(-lambda z)<=(1+lambda z/M)^(-M), for a supported type (s,j), a=7-s and p=7j/a, we have

    C(n,j) v^p R_a(v)^n
      <= N^(j-p) z^p (1+lambda_a z/M)^(-M)/j!.

The derivative shows the maximum for z>=z0 is at z*=max(z0,Mp/(lambda_a(M-p))). Its a-th power is the rational

    N^(aj-7j) (z*)^(7j) / ((j!)^a (1+lambda_a z*/M)^(Ma)).

Take its a-th root with a conservative exact upward ceiling to 10^-8. **New saving:** for each cardinality j the supported subsets with different s are disjoint, and their total count is <=C(n,j). Thus bound the normalized correction for that j by the *maximum* over s=j,...,6 of the displayed estimates, rather than summing those estimates. Sum over j=1,...,6. The seven interval upper bounds are respectively 0.18873891, 0.24759320, 0.07671114, 0.00840552, 0.00006679, 0.00000619, 0.00000075 (exact denominators 10^8). The base error is at most (5/7)(1+(3/5)(881/125)/256)^(-256)<0.010773. The rational checker verifies their maximum plus the base error is <2/7. This uses all 147 term ceilings and no floating-point proof comparison.

At each phase sample, therefore, H/M_7^n has sign (-1)^l by the leading contribution (2/7)(-1)^l. Section 1 completes the proof for every n>=300. Sections 3 and 4 cover the remainder, and the overlap 300–319 provides redundancy.

## 6. Reproduction and verification boundary

From the repository root, enter problems/ferroni-mcginnis-prism-slice-real-rootedness/sims and run:

    g++ -O3 -std=c++17 PrismSmall119.cpp -lgmpxx -lgmp -o prism-small
    ./prism-small 7 2 13
    g++ -O3 -std=c++17 PrismK7Discrete119.cpp -lgmpxx -lgmp -o prism7
    ./prism7 14 319
    python3 PrismK7Tail119.py

The second executable can be chunked exactly as in Section 3. Source hashes above match the locally executed source byte for byte. This is a computer-assisted proof, not a fully Lean-formalized theorem. Independent reviewers should reconstruct the averaging, degree and analytic argument, check exact finite certificates and assess scoped priority. The general averaging lemma allows higher fixed k certificates; variable k remains unresolved.
