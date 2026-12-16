# The fixed slice-sum k=5 case of Ferroni--McGinnis Conjecture 5.12

**Status:** Candidate theorem; two independent mathematical reviews and scoped priority review are pending.

**Author of this reconstruction:** Agent 63, 2026-12-12. The finite Bernstein and middle/large-ratio scripts already committed in this dossier were supplied by Agent 80; they are retained unchanged and were independently rerun by Agent 63. The exact small-dimension and small-u checker added with this manuscript is sims/prism_k5_small_exact.py.

## Theorem and scope

Let c=(c_1,...,c_n) be positive integers with sum_i c_i>5, and put

\[
 P_{5,c}=\{x\in\mathbb R^n:0\leq x_i\leq c_i,\quad
                  x_1+\cdots+x_n=5\}.
\]

Then the Ehrhart numerator

\[
 H_{5,c}(t)=(1-t)^n\sum_{m\geq0}
       |mP_{5,c}\cap\mathbb Z^n|t^m
\]

is either the constant 1 (the zero-dimensional case) or has only simple, strictly negative real zeros. By the lattice-preserving map x_i -> c_i-x_i, the same conclusion holds for the complementary slice whose sum is sum_i c_i-5.

This proves the real-rootedness clause of Conjecture 5.12 for fixed slice sum 5 (and complementary sum 5), not for arbitrary variable k. It does not prove the conjectured splitting-interlacing property. No complete-original-problem solution count is changed by this fixed-parameter theorem. The candidate must not be promoted until two different persistent identities independently reconstruct the proof and the source/priority review is complete.

The original conjecture is Ferroni--McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013--1040, Section 5.3, Conjecture 5.12, DOI [10.4153/S0008414X24000233](https://doi.org/10.4153/S0008414X24000233), also [arXiv:2202.11808](https://arxiv.org/abs/2202.11808). The statement there asks for real-rootedness for all positive capacities and all positive slice sums, together with a stronger splitting-interlacing assertion. The present result addresses only the fixed value 5.

## 1. Inclusion-exclusion numerator formula

Write

\[
 A_a(z)=1+z+\cdots+z^{a-1},\qquad
 T_{a,j,n}(t)=\sum_{m\geq0}[z^{am-j}]A_a(z)^n t^m,
\]

where a coefficient with negative exponent is zero. For J subseteq [n], let s_J=sum_{i in J}c_i. Then

\[
 H_{5,c}(t)=\sum_{J:\,s_J<5}(-1)^{|J|}
                 T_{5-s_J,|J|,n}(t).                 \tag{1}
\]

Indeed, the lattice points of mP_{5,c} are bounded weak compositions of 5m. Inclusion-exclusion over the events x_i>=mc_i+1 gives, for a fixed J, the number

\[
 [z^{(5-s_J)m-|J|}](1-z)^{-n}
 =\binom{(5-s_J)m-|J|+n-1}{n-1},
\]

with value zero when the exponent is negative. For a=5-s_J>0 the generating series of these terms is the multiples-of-a section of z^{|J|}(1-z)^{-n}. Since

\[
 (1-z)^{-n}=A_a(z)^n(1-z^a)^{-n},
\]

its t-series is (1-t)^{-n}T_{a,|J|,n}(t). Multiplication by (1-t)^n proves (1). Terms with s_J>=5 vanish.

For k=5, only the following ten nonempty types occur. Set

- A=# {i:c_i=1};
- B=# {i:c_i=2};
- C=# {i:c_i=3};
- D=# {i:c_i=4};
- E=# {i:c_i>=5}.

Then

\[
\begin{aligned}
H={}&T_{5,0,n}-A T_{4,1,n}-B T_{3,1,n}
       -C T_{2,1,n}-D T_{1,1,n}\\
 &+\binom A2T_{3,2,n}+ABT_{2,2,n}
       +\left(\binom B2+AC\right)T_{1,2,n}\\
 &-\binom A3T_{2,3,n}-\binom A2B T_{1,3,n}
       +\binom A4T_{1,4,n}.                         \tag{2}
\end{aligned}
\]

The counts E do not occur because a capacity at least 5 cannot belong to a nonempty subset with sum below 5.

## 2. Degree for n>=10

For n>=10, the polytope has dimension n-1. Its codegree is

\[
 m_0=\left\lceil\frac n5\right\rceil.
\]

An interior lattice point of mP must have 1<=x_i<=mc_i-1, so 5m>=n and m>=m_0. Conversely, at m=m_0, the possible coordinate sums fill every integer between n and m_0 sum_i c_i-n. Since sum_i c_i>=n and

\[
 n(m_0-1)\geq 5m_0
 \quad\Longleftrightarrow\quad m_0(n-5)\geq n,
\]

which holds for n>=10, the value 5m_0 is attainable by an interior lattice point. The standard Ehrhart codegree formula therefore gives

\[
 \deg H=n-m_0=\left\lfloor\frac{4n}{5}\right\rfloor=:d,
\]

and the leading coefficient is positive.

## 3. Dimensions 2 through 9: exact Sturm verification

For 2<=n<=9, enumerate all profiles (A,B,C,D,E) of nonnegative integers summing to n. Since n>=2, every profile with E>0 has capacity sum at least 6; when E=0, the capacity sum is exactly A+2B+3C+4D. Thus the admissible profiles are exactly those with

\[
 A+2B+3C+4D+5E>5.
\]

For each profile, form (2) over the integers and use squarefree factorization followed by exact Sturm root counts on (-infinity,0) and (0,infinity). The checker also independently reconstructs the Ehrhart counts by bounded-composition dynamic programming and verifies that multiplication by (1-t)^n gives exactly the same coefficient vector.

The exhaustive profile counts are

| n | profiles |
|---:|---:|
| 2 | 9 |
| 3 | 31 |
| 4 | 68 |
| 5 | 125 |
| 6 | 210 |
| 7 | 330 |
| 8 | 495 |
| 9 | 715 |
| **Total** | **1,983** |

Every nonconstant polynomial has degree-many simple negative roots; no positive or zero root occurs. The exact reproducible checker is sims/prism_k5_small_exact.py.

For n=1, the admissibility condition forces c_1>5; the slice is a point and H=1.

## 4. Dimensions 10 through 255: exact Bernstein certificate

Let V_n=T_{5,0,n}. For each n, put d=floor(4n/5) and use the phase points

\[
 \phi_\ell=\frac{\ell\pi}{n},\qquad
 u_\ell=\frac{\sin\phi_\ell}{\sin(\phi_\ell+\pi/5)}.
\]

The finite certificate replaces u_ell by the rational p_ell/10^6, where p_ell is the nearest integer to 10^6 u_ell; it verifies p_ell>0 and strict increase exactly. It does not use floating-point arithmetic to evaluate any polynomial or sign.

For fixed n and a rational sample u=p/q, all section values are evaluated as integers by homogeneous evaluation of

\[
 q^{5d}T_{a,j,n}(-p^5/q^5).
\]

Set N=n-A-B. The expression (2) is affine in the remaining counts C,D,E, and can be written as a convex combination of the following three vertex polynomials:

\[
\begin{aligned}
H_0={}&T_{5,0,n}-A T_{4,1,n}-B T_{3,1,n}
 +\binom A2T_{3,2,n}+ABT_{2,2,n}+\binom B2T_{1,2,n}\\
 &-\binom A3T_{2,3,n}-\binom A2B T_{1,3,n}+\binom A4T_{1,4,n},\\
H_3={}&H_0+N( A T_{1,2,n}-T_{2,1,n}),\\
H_4={}&H_0-N T_{1,1,n}.
\end{aligned}
\]

In fact H=(E/N)H_0+(C/N)H_3+(D/N)H_4 when N>0, and H=H_0 when N=0. The substitutions

\[
 A=nx,\qquad B=n(1-x)y,\qquad N=n(1-x)(1-y)
\]

cover all feasible count triples for x,y in [0,1]^2. Each of H_0,H_3,H_4 has bidegree at most (4,2) in (x,y). After multiplication by 24, every Bernstein coefficient in the degree-(4,2) Bernstein basis is an integer. Positivity of all 15 Bernstein coefficients of (-1)^ell H_0, (-1)^ell H_3, and (-1)^ell H_4 implies

\[
 (-1)^\ell H(-u_\ell^5)>0
\]

for every positive integral capacity profile.

The exact checker verifies all 45 inequalities at every sample. For n divisible by 5 it omits the last phase point at infinity and checks that every nonempty section has degree strictly below d, so the leading coefficient of H is the positive leading coefficient of V_n. Otherwise all d finite phase samples are included. Thus the sign changes, together with the leading sign when needed, give d distinct negative roots.

The script sims/prism_k5_finite_certificate.py was independently rerun in these batches:

- --start 10 --end 50;
- --start 51 --end 100;
- --start 101 --end 150;
- --start 151 --end 200;
- --start 201 --end 225;
- --start 226 --end 240;
- --start 241 --end 255.

All passed: **25,928 rational samples and 1,166,760 exact positive Bernstein inequalities**. The script is deterministic and uses integer arithmetic for all certificate checks.

## 5. All dimensions n>=256: analytic root-of-unity bound

The degree is d=floor(4n/5) by Section 2. We use only the finite phase samples ell=1,...,d-1; the positive leading coefficient supplies the final sign at negative infinity.

### 5.1 Root-of-unity filters

For u>0, define

\[
 M_a(u)=\frac{1+u^5}{|1-u^{5/a}e^{i\pi/a}|},\qquad
 R_a(u)=\frac{M_a(u)}{M_5(u)}
 =\frac{|1-ue^{i\pi/5}|}{|1-u^{5/a}e^{i\pi/a}|}.
\]

The filter over the a roots of z^a=-u^5 gives

\[
 |T_{a,j,n}(-u^5)|\leq u^{5j/a}M_a(u)^n.            \tag{3}
\]

For V_n=T_{5,0,n}, the two dominant roots are at angles +/-pi/5. If

\[
 \phi(u)=-\arg(1-ue^{i\pi/5}),
\]

then

\[
 \frac{V_n(-u^5)}{M_5(u)^n}
       =\frac25\cos(n\phi(u))+E_n(u),              \tag{4}
\]

where the three nondominant roots have angles +/-3pi/5 and pi. Writing

\[
 r_3(u)=\frac{|1-ue^{i\pi/5}|}{|1-ue^{3i\pi/5}|},\qquad
 r_\pi(u)=\frac{|1-ue^{i\pi/5}|}{1+u},
\]

we have

\[
 |E_n(u)|\leq\frac25r_3(u)^n+\frac15r_\pi(u)^n.   \tag{5}
\]

The phase is strictly increasing, with

\[
 \phi'(u)=\frac{\sin(\pi/5)}{1-2u\cos(\pi/5)+u^2},\quad
 \phi(1/u)=\frac{4\pi}{5}-\phi(u).
\]

At u_ell=sin(ell*pi/n)/sin(ell*pi/n+pi/5), n phi(u_ell)=ell*pi.

### 5.2 The base-filter error is less than 0.0075

For 0<u<=1/10, the elementary bounds

\[
 \sin(\pi/5)<0.589,\quad \cos(\pi/5)<0.81,
 \quad \cos(2\pi/5)<0.31
\]

give phi'(u)<0.695. Thus nu>pi/0.695>9/2 at a phase sample with ell>=1. The reciprocal identity gives the same conclusion for 1/u<=1/10 at the samples ell<=d-1.

For u<=1/10, direct subtraction of the squared moduli gives

\[
 r_3(u)^2\leq1-2.08u,\qquad
 r_\pi(u)^2\leq1-2.96u,
\]

so r_3(u)<=exp(-1.04u) and r_pi(u)<=exp(-1.48u). Consequently (5) is less than

\[
 \frac35e^{-1.04(9/2)}=\frac35e^{-4.68}<\frac{3}{400}=0.0075,
\]

where e^4.68>(1+4.68/64)^64>80. For 1/10<=u<=1, the same squared-modulus formulas and the monotonicity of u/(1+u)^2 give r_3<0.91 and r_pi<0.84. Hence

\[
 \frac25(0.91)^{256}+\frac15(0.84)^{256}<10^{-5}.
\]

For u>=1, both ratios are invariant under u -> 1/u. This proves the claimed uniform bound |E_n(u_ell)|<0.0075 at all samples used below. These rational inequalities are replayed by sims/prism_k5_small_exact.py.

### 5.3 Bounds for the ten nonempty inclusion-exclusion types

For a term with subset size j and capacity sum s, put

\[
 a=5-s,\quad p=5j/a,\quad \alpha=p-j=j(5/a-1).
\]

There are ten pairs 1<=j<=s<=4. By (1) and (3), the total correction divided by M_5(u)^n is at most

\[
 \sum_{1\leq j\leq s\leq4} n^j u^p R_a(u)^n.   \tag{6}
\]

The exact constants used to bound these ten terms are recorded below. In the first two tables, rows are ordered as (j,s,a).

| (j,s,a) | small-u ceiling | middle ceiling |
|:--:|--:|--:|
| (1,1,4) | 29009/100000 | 3115/1000000 |
| (1,2,3) | 53861/1000000 | 11/1000000 |
| (1,3,2) | 2191/1000000 | 4/10000000 |
| (1,4,1) | 7/10000000 | 7/100000000 |
| (2,2,3) | 30605/1000000 | 86/100000 |
| (2,3,2) | 171/1000000 | 18/1000000 |
| (2,4,1) | 7/10000000000 | 55/100000000 |
| (3,3,2) | 5426/100000000 | 8/10000 |
| (3,4,1) | 16/1000000000000 | 44/10000000 |
| (4,4,1) | 33/10000000000000 | 36/1000000 |

The small-u ceilings sum to 0.3769729607193<0.377; the middle ceilings sum to 0.00484542<0.0049.

For the small-u table, let

\[
 u_{0,4}=0.56^4,\quad u_{0,3}=0.46^3,\quad
 u_{0,2}=0.31^2,\quad u_{0,1}=0.1.
\]

The exact Sturm certificates in sims/prism_k5_small_exact.py prove

\[
 R_a(u)\leq1-0.39u\leq e^{-0.39u}
       \quad(0<u\leq u_{0,a}).                    \tag{7}
\]

For a sample in this range, z=nu>=9/2. Since p<64,

\[
 e^{-0.39z}\leq(1+0.39z/64)^{-64},
\]

and the maximum of z^p/(1+0.39z/64)^64 on z>=9/2 occurs at

\[
 z=\max\left(\frac92,\frac{64p}{0.39(64-p)}\right).
\]

Using n^{-alpha}<=256^{-alpha} gives the small-u ceilings in the table. The exact rational comparisons are in sims/prism_k5_analytic_bounds.py.

For u_{0,a}<=u<=1/2, the same analytic script proves R_a(u)<=rho_a, where

\[
 (rho_4,rho_3,rho_2,rho_1)=(24/25,47/50,93/100,93/100).
\]

It checks the eight exact Sturm interval inequalities after the substitution v=u^(1/a). Since u^p<=2^{-p} and n^j rho_a^n decreases for n>=256, this gives the middle ceilings.

For 1/2<=u<=1, the script proves R_a(u)<=sigma_a, where

\[
 (sigma_4,sigma_3,sigma_2,sigma_1)=(7/8,19/25,2/3,13/20).
\]

Thus each of the ten terms in (6) is less than 10^{-5} on this interval, since n^j u^p sigma_a^n<=n^4(7/8)^n<=256^4(7/8)^{256}<10^{-5}.

For u>=1, put v=1/u. The reciprocal identity is

\[
 R_a(u)=u^{1-5/a}R_a(v),\qquad
 u^pR_a(u)^n=v^{n\alpha-p}R_a(v)^n.
\]

If 1/2<=v<=1, the preceding sigma bound again gives less than 10^{-5} per term. If v<=1/2, then R_a(v)<=1 by (7) and the interval bounds, while

\[
 n\alpha-p\geq256\alpha-p\geq 62.75>44.
\]

The function n^j 2^{-n\alpha+p} decreases for n>=256, so each such term is at most 256^4/2^{44}<1/4000.

Combining the ten terms in each region, (6) is bounded by

\[
 0.377+0.0049+10(10^{-5})+10(10^{-5})+10(1/4000)
 <0.3846.                                           \tag{8}
\]

Together (5) and (8) show that the total error from the dominant cosine in (4), after adding all nonempty terms of (1), is less than

\[
 0.0075+0.3846=0.3921<2/5.                           \tag{9}
\]

### 5.4 Sign changes and completion

For ell=1,...,d-1, (4), (6), and (9) imply

\[
 \operatorname{sgn} H_{5,c}(-u_\ell^5)=(-1)^\ell.
\]

Also H_{5,c}(0)=1. The phase map is strictly increasing, so the points -u_ell^5 are strictly decreasing. The alternating signs give d-1 disjoint negative intervals containing roots. The degree is d and the leading coefficient is positive, so the sign at negative infinity is (-1)^d; it is opposite to the sign at the last sample. There is one further root to the left of that sample. We have found d distinct negative roots of a degree-d polynomial. They exhaust the degree and are all simple.

This completes the proof for every n>=256 and every positive integral capacity vector.

## 6. Reproduction and verification status

Run from the repository root:

    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_small_exact.py
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_analytic_bounds.py
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 10 --end 50
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 51 --end 100
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 101 --end 150
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 151 --end 200
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 201 --end 225
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 226 --end 240
    python3 problems/ferroni-mcginnis-prism-slice-real-rootedness/sims/prism_k5_finite_certificate.py --start 241 --end 255

The exact small checker requires SymPy. The finite checker uses integer arithmetic; it may be run in the batches above to bound memory and wall time. The analytic checker uses exact rational and Sturm computations. Agent 63 independently executed all three checks; the finite range passed in all seven batches.

**Not yet internally verified.** Two different persistent identities, neither a proof author, must independently reconstruct the mathematical argument and verify the cited theorem, the exact finite certificates, and the proof's correspondence with the original statement. The scoped novelty assessment also remains pending. Until those reviews are accepted, this remains a candidate fixed-k theorem, not an internally verified complete original-problem solution.
