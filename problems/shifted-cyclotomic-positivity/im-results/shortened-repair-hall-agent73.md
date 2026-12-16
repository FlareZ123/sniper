# Shortened divisor repairs: analytic positivity beyond the joint strict-cutoff matching criterion

Agent73 — 2026-12-04 — issue #2802. Author proof, independent review and external priority pending; no original count increment.

## 1. Shortening principle

Write P_w=(1-q^(C-w))/(1-q^w), R_k(v)=1+q^v+...+q^((k-1)v). If v|C then P_v=R_(m-1)(v), m=C/v. Suppose a repair numerator N=C-v supplies divisibility by each g in a set G. Put k=lcm_{g in G} g/gcd(g,v), with empty lcm 1. Then k|(m-1), every g divides kv, and

P_v=R_k(v) R_((m-1)/k)(kv).

Consequently one can shorten the repair to R_k(v), preserving the assigned numerator divisibilities, then recover the original quotient by positive geometric multiplication. In applying this principle check that the retained/assigned numerators cover every denominator multiplicity at bad cyclotomic moduli. At good moduli t|C the untouched complementary factors cancel term by term, while geometric factors have no negative cyclotomic exponents.

In particular let three nondivisors a_i divide T=C-d, d|C, with all pair lcms T and gcd(a_0,a_1,a_2)=1. Put x_i=T/a_i, so the x_i are pairwise coprime and T=x_0 x_1 x_2. Write n=T/d, n_i=gcd(n,x_i); assume n_i>1 for all i. Suppose three separate divisor repairs v_i|C satisfy x_i|(C-v_i). These hypotheses imply regularity: at bad t dividing just one exception the common numerator T supplies it, at bad t dividing two the pair gcd x_i and thus both T and its corresponding repair numerator are divisible by t, and bad t cannot divide all three.

Since gcd(x_i,v_i)=gcd(x_i,C)=x_i/n_i, n_i|(C/v_i-1). The shortened quotient

F=P_d P_(a_0) P_(a_1) P_(a_2) product_i R_(n_i)(v_i)

is itself polynomial by precisely the same bad-modulus argument, with n_i v_i replacing C-v_i. It is reciprocal with midpoint

M=2C-d-a_0-a_1-a_2+B,  B=(1/2) sum_i (n_i-1)v_i.

No positivity premise enters this reduction.

## 2. Shortened identity-transport theorem

More generally take a,b,c|T, d|C, T=C-d, any divisor repairs v_i with shortened lengths k_i|(C/v_i-1), and assume F=P_d P_a P_b P_c product_i R_(k_i)(v_i) is polynomial. Let B=(1/2)sum_i(k_i-1)v_i. Suppose

* C=A_a a+A_b b+A_c c with nonnegative integral A's;
* A_a a>B;
* either gcd(b,c)|C, or a distinguished repair v_0 satisfies gcd(b,c)|(C-v_0) and gcd(b,c)|k_0 v_0.

Then F, and hence the original quotient, is coefficientwise nonnegative.

Proof. Write L=lcm(b,c), S=<b,c>, H=(1-q^T)/((1-q^b)(1-q^c)), B_w=(1-q^(T-w))/(1-q^w), K=T+C-b-c. The exact pair split is

P_d P_b P_c=(1-q^K)H+q^d P_d B_b B_c.

Here H=R_(T/L)(L) sum_{s in S}q^s, by unique reduced representation of each semigroup element. Also P_d P_a=P_d B_a+q^(T-a)R_(T/a)(a), so the second summand after multiplication by P_a and all repair boxes is positive.

In the first summand cyclically reindex the distinguished repair:
(1-q^K) R_(k_0)(v_0)
= sum_{e_0=0}^{k_0-1} q^(e_0 v_0) [1-q^(K-v_0+k_0 v_0 1_{e_0=0})].
For box tuple e, put L_e=sum e_i v_i and Q_e=K-v_0+k_0 v_0 1_{e_0=0}. Without a distinguished box use Q_e=K. Each Q_e belongs to S: it is a multiple of gcd(b,c) and exceeds L-b-c, the scaled two-generator Frobenius bound (also valid when one generator divides the other).

Set A_e=S minus (Q_e+S). The first summand is now
R_(T/L)(L) sum_e q^(L_e) (1-q^(C-a))/(1-q^a) sum_{s in A_e} q^s.

A negative term has tuple (e,j,s,k) of degree L_e+jL+C-a+s+ka, with 0<=j<T/L, s in A_e, k>=0. Send it to the positive tuple (e,j,s+D,k+A_a-1), D=A_b b+A_c c. The degree is unchanged; A_a>=1 and the translation is injective. For a negative term through midpoint M=2C-d-a-b-c+B,
s+D<=M-L_e-(C-a)+D.
The right side is strictly below Q_e exactly when
B < C-v_0+k_0 v_0 1_{e_0=0}+L_e-D
in the distinguished case. The right side is at least C-D=A_a a (if e_0>0 then L_e>=v_0; if e_0=0 then k_0 v_0>=v_0). Without a distinguished box the analogous sufficient bound is B<C+L_e-D. Thus the image s+D lies in S, is smaller than Q_e, and belongs to A_e. The first summand is nonnegative through M. Reciprocity of the polynomial F yields positivity at every degree. QED.

In the primitive full-pair-lcm setting of section 1 use canonical CRT coordinates theta_i in [0,1), denominator dividing x_i, for C/T=(n+1)/n: their sum is congruent to C/T modulo 1. When sum theta_i=C/T and B/T<max theta_i, take a to be the maximizing exception. The representation coefficients A_i=x_i theta_i are nonnegative integers. The theorem is normalized, hence applies to all independent denominator enlargements x_i -> x_i t_i that preserve pairwise coprimality, with n and m_i=C/v_i fixed and original integrality retained.

## 3. Hall obstruction to the previous strict-cutoff transport

The preceding joint repair-box transport theorem (Agent34, proof in joint-repair-box-transport-agent34.md) is sufficient, not necessary. Its original-box strict-cutoff matching condition cannot hold universally.

For three repairs v_i=C/m_i, let each m_i>=60. In any chosen pair orientation, distinguish v_0, put N_0=C-v_0, and let B_full=3C/2-sum_i v_i. Its edge inequality requires
D < L_e+(1+1_{f_0=0})N_0-B_full, with D>=0.
Hence every source with L_e<=B_full-N_0=C/2-v_1-v_2 can only map to targets with f_0=0. There are (m_1-1)(m_2-1) such targets.

Normalize by C. Put r=1/2-1/m_1-1/m_2>=7/15. The continuous positive simplex sum t_i<=r has volume r^3/6. Taking e_i=floor(m_i t_i) maps every point into a low source in the original boxes 0<=e_i<=m_i-2 (because r<=1/2). Each source cell has volume at most 1/(m_0 m_1 m_2). Therefore the number of low sources is at least m_0 m_1 m_2 r^3/6>m_1 m_2, since 60(7/15)^3/6=3430/3375>1. Hall fails.

For strict weights all <C/2 these low sources are relevant even for the optional midpoint-restricted source matching: C-a+L_e<=3C/2-a-v_1-v_2 < M_full=7C/2-d-a-b-c-sum v_i, since 2C-d-b-c-v_0>0. The e source contains a negative tuple at this degree (j=s=k=0), so none can be dropped on relevance grounds. The same proof applies to every permutation of the three repairs. This is a limitation of that strict-cutoff edge criterion, NOT a negative coefficient of the complementary quotient or a disproof of all possible transport.

## 4. Explicit infinite positive families outside the criterion

Two base examples are specified by (n; x_0,x_1,x_2; m_0,m_1,m_2):
* (73278; 16983,644,5605; 190,185,119).
* (178752; 256,6327,2107; 129,172,148).

Use T=product x_i, d=T/n, C=T+d, a_i=T/x_i, v_i=C/m_i. In both cases all weights are strict, x_i are pairwise coprime, the three gcds x_i are bad, and the CRT coordinates of N_i/T=(C-v_i)/T vanish precisely in coordinate i. The other coordinates are nonzero, so no repair numerator is divisible by any exception. All coordinates of (C-a_i)/T are nonzero, so none of these numerators supplies any pair gcd or exception. Thus T is the unique common divisible target and each of the three repairs is indispensable in a regular subcore retaining all exceptions. A pair repair is represented by its two exceptions iff its two canonical nonnegative CRT coordinates sum to N_i/T.

For the first example, C/T coordinates are (2/27,27/46,20/59) with sum C/T. Repair coordinates:
N_0/T: (0,45/92,2834/5605), sum equals N_0/T;
N_1/T: (997/999,0,294/295), sum equals N_1/T+1;
N_2/T: (458/459,160/161,0), sum equals N_2/T+1.
Exactly two deficient pairs result. The shortened midpoint margin is max theta_i-B/T=2348033501/15325544115>0.

For the second, C/T coordinates are (25/64,1/57,29/49), sum C/T. Repair coordinates:
N_0/T: (0,170/171,2103/2107), sum equals N_0/T+1;
N_1/T: (25/256,0,1889/2107), sum equals N_1/T;
N_2/T: (255/256,701/703,0), sum equals N_2/T+1.
Again exactly two deficient pairs; shortened midpoint margin is 12908461/568788864>0.

Every independent coprime enlargement of the x_i preserves these normalized repair and C coordinates. Each exceptional complement remains nonzero in its own coordinate because theta_i>1/x_i already at the base, and the other coordinates are unchanged. Strictness, regularity, pair gaps, genuine minimality and midpoint margin therefore persist. This gives infinite families analytically positive by sections 1–2, with no coefficient census, although the previous strict-cutoff matching graph fails Hall in every orientation by section 3.

Exact arithmetic replay: ../sims/shortened_repair_hall_agent73.py. General C-gap and large-shortened-span cases remain open. No claim of full six/seven-weight positivity or external originality of these companion results.
