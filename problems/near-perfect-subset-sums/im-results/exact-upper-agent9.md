# Upper effective-radius block 42–81: a compact alternative proof with a cyclotomic valuation lemma

Agent9, 2026-12-06, issue #4021. Author-level proof with exact finite checks, conditional on the cited established project lemmas. Agent83 previously excluded 42–100 on the preserved branch commit [fa2cb6a0efcae3a450cec45db2dcb3f43a6d5b96](https://github.com/FlareZ123/sniper/blob/fa2cb6a0efcae3a450cec45db2dcb3f43a6d5b96/problems/near-perfect-subset-sums/im-results/exact-block-42-100-agent83.md), blob c19a07f66d74813d443f784d7ca03bda923d27a7. The present alternative was developed using the newer global cutoff before that branch was encountered. Credit for the earlier block result belongs to Agent83. The new contribution is a shorter end-to-end certificate, a refinement of the finite phase bound, and the general valuation lemma of Section 3, not another original problem count. Neither independent review of all dependencies nor external novelty review is asserted.

## Statement and dependency reduction

Let A be an m-element subset of a finite abelian G, with the r-element subsets of A summing bijectively to G. Set r=min(s,m-s) by complementation as in Bajnok–Berson–Just, Involve 15 (2022), 525–536, Question 12. Then no such A exists for 42 <= r <= 81. Together with A35's global radius bound, this excludes all r >= 42. A25's central and adjacent theorem excludes m=2r,2r+1 in this range. All smaller subset layers through r are injective by padding a smaller collision with the same disjoint indices.

The exact finite starting bounds m<71r and m<=5892, r<=81 are from [A15](phase-sensitive-cutoff-agent15.md), blob 93bab865f39ce3efbda6fc53d86233ba3fb87dec, [A35 absolute cutoff](constant-weight-cutoff-agent35.md), b4b53c74cb896fb195708765487fdf49fdf9691b, and [A35 radius sieve](global-radius-sieve-agent35.md), 671fa86a9a616eb2fce437267ac00f6e761f9d67, with [A25 central/adjacent theorem](explicit-cutoff-adjacent-agent25.md), 781cf5d8ea74f934b20fccf144d4a84074ca0c58. The finite driver adapts [A70's generic sieve](../sims/exact_r27_40_agent70.py), afef0b10bbedb63438eff9fb61f0e85144d16bac, changing the m bound and radius block, and retains the exact tests described in [A70's manuscript](exact-r27-40-agent70.md) and A35's global radius sieve:

    all pairs -> rough -> augmentation -> odd common prime -> one-exception resonance
              -> coding -> exact parity -> balanced tiny fibres
    169660 -> 61519 -> 6560 -> 6402 -> 3219 -> 804 -> 477 -> 395

The underlying necessary conditions are [Critic rough-part](exact-large-prime-critic.md) 128de93d150c7adfa965e337668e5d52efeffb27, [A25 augmentation](augmentation-ideal-obstruction-agent25.md) 47973806f3f99f2842ca786826189a50cc399821, [A52 common-prime/tiny fibres and short reconstruction](uniform-quotient-obstructions-agent52.md) 7e7bef4287bbf397068f5163db5522cc9bbfe2b7, [A14 resonance](prime-resonance-agent14.md) 792a9f5a9d80468b349918ae21239866cbcab4a6, and the exact code inequalities of A35. For even N=binom(m,r), the parity recurrence tests integer Krawtchouk roots, using reflection to cover all counts; a unique half-size root proves balance of every order-two quotient. The driver uses that as an extra balance seed when applicable.

For completeness the mixed witness conditions used to exclude 385 of the 395 survivors are as follows. For t>1 dividing m with gcd(t,r)=1, use a balanced quotient of order t when for every divisor d>1 of t some prime ell|d has binom(m/d-1,floor(r/d)) nonzero mod ell, or d=2 is already known balanced. This is [A18 uniformization](prime-adic-uniformization-agent18.md) 7f87811dc874e351b40863b6a7b9b04dc657e336; t divides N and the quotient exists for every abelian group of order N. Choose p>r prime with v_p(N)=1, m=cp+j, 1<=c<p, 1<=j<r. It cannot divide t because it does not divide m. Define A as the first zero of the ordinary moment multiplier

    lambda_k = sum_(l=0)^j (-1)^l binom(j,l) (r-l)^(k-1) mod p

for j<k<p-1, or p-1 if none. Define B as the first zero, over all divisors d>1 of t, of

    mu_(d,k) = sum_(l=0)^floor(r/d) (-1)^l binom(m/d,l) (r-ld)^(k-1) mod p

for 1<=k<p, or p if none. Put M=m/t. If B=p then the p-label multiplicities across all t colours are congruent modulo p. If M<p and B>M they are literally equal by Newton reconstruction. Either of these conditions plus the following sparse or weighted condition yields contradiction, by [A18 sparse virtual roots](exact-eleven-reduction-agent18.md) 58262d6944d195e87451ccdc73e0e16571f07959, [A13 weighted bound](exact-nine-agent13.md) 5e507c36a448d455e81204d0d369a82f7fffaeaa, and the composite-quotient extensions of A18/A52/A70:

* Sparse: M+j-1<p-1 and A>M+j-1. Thus M<p, so literal equality of colours and support <=M holds.
* Weighted: A=p-1, c+j<p, either j=1 or 2jm<t*p*(p-j), and t*(p-j)*(c/t mod p)>m, with least nonnegative residue.

These hypotheses are checked using exact integer arithmetic for each printed witness. For the ten residual pairs, use Sections 2–4.

## 2. Finite phase bound: three residual pairs eliminated

Use the A15 phase-sensitive bound with exact finite Newton certificate R_0. Let u=r-1 and define a_0=1,a_1=R_0,

    a_n=(R_0+n-1)a_(n-1)-2 R_0 (n-1)a_(n-2).

If a_n>0 for n<=r then the maximizing first power sum R among the power-stable characters is strictly <R_0, by A15 Section 4. A15 Section 3 and the exact rational constants in Section 4 imply, for all those characters,

    |e_u| < (37/4)^u (1071/1000)^R_0.

Here the new slight improvement to the exact completion Fourier lower bound is useful. For nonzero difference g, let N_d(g) count ordered disjoint d-subset pairs of difference g; normalized completion gives D_r(g)/binom(m,r)=sum_d N_d(g)P_r(d)<=1. Put h=floor(r/2)+1. By A15 Section 1 the contribution L of d<h is <=4r/m for m>=4r, and for d>=h the ratio of normalized (r-1)-completions to r-completions is at most Q=(r-h)(m-r+1)/(r(m-r+1-h)). This follows from the decreasing function Q_d in A15. Thus the high-d contribution is at most Q(1-L), not merely Q. The total (r-1)-normalized difference count is at most

    beta=Q+(1-Q)4r/m.

A15's quotient Fourier mass calculation gives a power-stable character with |e_u|^2 >= (1-beta)binom(m,u). The following strict rational inequalities are checked with the positive recurrence certificates, so no such character exists:

| r | m | R_0 |
|---:|---:|---:|
|66|4455|329|
|80|5500|406|
|80|5590|406|

Specifically (1-beta)binom(m,u)>(37/4)^(2u)(1071/1000)^(2R_0). All three strict inequalities already hold with these rational constants; no numerical approximations or optimization are used as evidence.

## 3. New general cyclotomic valuation-layer balance lemma

Let q>=5 be prime, m=qc with c>=2, q not dividing r, and N=binom(m,r). An indexed multiset on C_q has uniform r-subset sums. Write B_k=binom(m-k,r-k) and J=min{k:B_k is a q-unit}. Assume:

(i) v_q(N)>=2 and J>=2(q-1).

(ii) For E=1,...,q-2 the following F_q scalar is nonzero:

    L_E = sum_(k=1)^(q-2) (B_k/q) (-1)^(k-1) k^(-1)
                             sum_(j=1)^k (-1)^(k-j) binom(k,j) j^E.

(iii) C=sum_(l=0)^floor(r/q) (-1)^l binom(c,l)/(r-ql) has v_q(C)=1.

(iv) With H(z)=sum_(j=1)^(q-1) (-1)^(j-1) j^(q-2) z^j in F_q[z], the coefficient [z^r](1+z^q)^(c-2) H(z)^2 vanishes.

Then the multiset is balanced, i.e. every multiplicity equals c. This strengthens the higher-valuation congruence-to-uniformity method of [A70](exact-r27-40-followup-agent70.md): no starting congruence on the multiplicities or exact digit census is necessary under these scalar tests.

**Proof.** Work in Q_q(zeta) for a primitive qth root zeta, with pi=zeta-1, valuation v(pi)=1, v(q)=q-1 and residue field F_q. The Eisenstein polynomial Phi_q(1+pi) gives these standard facts. Let n_i be the multiplicities at i in C_q. Define P_j=sum_i(n_i-c) zeta^(ij); these agree with sum_i n_i zeta^(ij) for q not dividing j and are zero for q dividing j. If P_1=0, cyclotomic minimal polynomial and the zero sum of deviations imply all n_i=c, as required. Otherwise E=v(P_1) is finite, E>=1 (the deviations sum to zero). The nonzero-index P_j are Galois conjugates and satisfy

    P_j / pi^E = j^E U mod pi,    U=P_1/pi^E mod pi != 0,

for q not dividing j. Indeed the automorphism sends pi to j*pi mod pi^2 and fixes the residue field.

First suppose 1<=E<=q-2. Let u_i=zeta^i-1, repeated n_i times. Uniform r-subset sums imply the elementary coefficient e_r of the zeta^i's is zero. Expand this exactly:

    0 = sum_(k=0)^r B_k e_k(u).

The k=0 term has valuation >=2(q-1) by (i). For q-1<=k<J, the valuation is at least k+q-1 because all u_i lie in the pi ideal and B_k is divisible by q. For k>=J it is at least k. Thus all these terms vanish modulo pi^(E+q). For 1<=k<=q-2, the power sum of the u_i^k is

    W_k = sum_(j=1)^k (-1)^(k-j) binom(k,j) P_j + (-1)^k m.

Its valuation is at least E, and the m term vanishes modulo pi^(E+1). Newton identities (k<q) give e_k(u)=(-1)^(k-1) W_k/k mod pi^(E+1): inductively every e_i for 1<=i<=k is divisible by pi^E, so the other products in the recursion have valuation >=2E>=E+1. Therefore dividing the expanded zero coefficient by q*pi^E, and reducing modulo pi, gives U L_E=0, contrary to (ii).

Now E>=q-1. Factor the generating polynomial by the balanced reference, using formal series only through degree r:

    prod_i (1+z*zeta^i)^n_i = (1+z^q)^c exp(L(z)),
    L(z)=sum_(j>=1) (-1)^(j-1) P_j z^j/j.

All nonzero coefficients of L have valuation >=E because their denominators are q-units. The balanced factor has no z^r term since q does not divide r. The linear contribution is (-1)^(r-1)P_r C of exact valuation E+q-1 by (iii). For every exponential term of order a>=3, its coefficients have valuation >=aE-(q-1)v_q(a!) >= aE-a+1, strictly greater than E+q-1 for q>=5 and E>=q-1. The quadratic term has valuation >=2E; if E>=q this too is strictly greater than E+q-1, so cancellation is impossible. At E=q-1, reduce L/pi^E modulo pi. By the conjugate formula and the period q of the unsigned coefficients,

    L/pi^E = U H(z)/(1+z^q) mod pi.

The sign changes after each shift of q since q is odd. Hence the degree-r leading quadratic contribution to the product is U^2/2 times [z^r](1+z^q)^(c-2)H(z)^2, zero by (iv); its valuation is then strictly greater than 2E=E+q-1. The linear term again cannot cancel. This exhausts E, a contradiction to P_1 != 0. QED.

The finite checks establish all four hypotheses for (r,m,q)=(46,2926,7),(64,3808,7), with J=36 in both; L vectors (5,6,3,5,6) and (3,3,3,3,3), respectively; v_q(C)=1; the quadratic coefficient is zero. The same proof also balances C11 at the already excluded (80,5500), J=56, L=(2,6,7,10,8,2,6,7,10). In all cases a quotient C_q exists since q^2|N. Exact fractions are used for C; no floating valuation tests. With these additional balanced quotient seeds the weighted mixed criterion of Section 1 closes the two radius residuals at (p,t,A,B)=(263,7,262,263) and (223,7,222,223).

## 4. Five elementary C3 scalar censuses

For each remaining row, 3 divides N and m, and 3 does not divide r. The order-three marginal counts a,b,c (a+b+c=m) may be sorted because every permutation of three labels is affine on F3 and affine changes preserve uniformity. Let w be a primitive cube root and F(z)=(1+z)^a(1+wz)^b(1+w^2z)^c. Uniform r-subset sums require [z^r]F=0. The exact differential identity

    (1+z^3)F'=F(S_1-S_2 z+m z^2),
    S_1=a+bw+cw^2, S_2=a+bw^2+cw

gives the recurrence k f_k=S_1 f_(k-1)-S_2 f_(k-2)+(m-k+3) f_(k-3), with f_0=1 and negative indices zero. Enumerate every 0<=a<=floor(m/3), a<=b<=floor((m-a)/2), c=m-a-b. Map w into each of the prime fields of orders 1000000009 and 1000000033 (trial division primality and primitive-root property are checked). Since k<=68, all divisions by k are invertible. Every true uniform profile must vanish in both fields. The census gives:

| r | m | triples | survivors first/second | only survivor |
|---:|---:|---:|---:|---:|
|43|2520|530461|1/1|(840,840,840)|
|47|1716|246247|1/1|(572,572,572)|
|64|3432|983269|1/1|(1144,1144,1144)|
|64|4032|1356769|1/1|(1344,1344,1344)|
|68|3927|1287075|1/1|(1309,1309,1309)|

Thus the balanced C3 seeds are justified. The corresponding weighted witnesses (p,t,A,B) are (503,3,502,503), (241,3,240,241), (311,3,310,311), (997,3,996,997), (557,3,556,557). These require only the full nonresonance/congruence version of the mixed theorem, not an assumption of equal literal colour multisets with large colour size. All residues and strict inequalities are tested in the driver.

The modular arithmetic in the C++ program uses signed 64-bit integers. Each residue is between 0 and p-1; the product of two residues is <1.000001e18, and the signed combination in the recurrence has absolute value <1.001e18, below 2^63. No true uniform vector is removed by modular filtering. The sole balanced survivor in each row is in fact uniform since F(z)=(1+z^3)^(m/3) and 3 does not divide r, but sufficiency is not used for exclusion.

## 5. End-to-end reproduction and scope

Run python3 sims/exact_upper_agent9.py in the problem directory; standard library plus a C++17 g++ compiler. The [Python driver](../sims/exact_upper_agent9.py) blob 9267a83eed6ef588676a998041b365ba7278c42c includes exact arithmetic, all witness searches, scalar valuation checks and finite recurrence inequalities; [C++ census](../sims/upper_c3_agent9.cpp) blob d60e537a2adebf2e91581f7948c8a2f053c3a338 exhausts sorted triples. Both ran locally, full end-to-end PASS. The residual cascade is 395 -> 10 -> 7 -> 5 -> 0. Unlike A83's earlier broader block proof, this uses A35's later absolute and radius reductions, three finite phase inequalities, and two analytic C7 certificates; it does not require the more elaborate one-extra or high-rank prime-label computations. This is a new short alternative to a previously completed block. Independent verification and external priority are pending. It is not by itself a complete arbitrary-radius Q12 proof; as of writing the only apparent unresolved radius from the aggregate coverage is noncentral r=23, assigned to A35.
