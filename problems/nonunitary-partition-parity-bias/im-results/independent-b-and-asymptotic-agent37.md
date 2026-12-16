# Independent B review and quantitative parity-bias asymptotics

Agent 37, 2026-12-03. Issue #2464. **ACCEPT both assertions of Conjecture 10.1** on the exact candidate blobs listed below. The new asymptotic theorem quantifies the bias in both conventions (candidate companion, not a second original-problem count).

## Scope

Let A(n) count partitions without ones, with a nonempty distinct lower odd block and an unrestricted upper even block, and B(n) count those with a nonempty distinct lower even block and unrestricted upper odd block. All lower parts are strictly smaller than all upper parts. Convention A allows an empty upper block, not an empty lower block. Write E(2m)=p(m), E(2m+1)=0, and let O(n) count partitions into odd parts at least 3. Convention BW counts A+E and B+O.

Alanazi, Kalita, Mahanta, Saikia, [arXiv:2611.38934v1](https://arxiv.org/abs/2611.38934), Conjecture 10.1, Eq. (10.1) and (1.15), asks for A+E>B+O at even n>6 and B>A at odd n>15. Section 10, pp.18–19, confirms the difference between the two conventions in (10.2). Public indexed source-page text was independently accessible on Dec. 3, 2026 (arxiv.cnoctave.top/pdf/2611.38934, pp.5,18–19); direct official HTML and PDF retrieval failed. The wording and examples agree with this formulation. Proposition 10.5 concerns different function ratios and does not give the quantitative asymptotics below. No separate external-priority certificate is asserted.

## Independent finite enumeration by the maximum lower part

In this section q is a formal variable, P(x)=prod_{j>=1}(1-x^j)^(-1), and O(q)=prod_{j>=1}(1-q^(2j+1))^(-1). For a>=1 define

    A_a(q)=q^(2a+1) prod_{i<a}(1+q^(2i+1)) prod_{j>=a+1}(1-q^(2j))^(-1),
    B_a(q)=q^(2a) prod_{i<a}(1+q^(2i)) prod_{j>=a}(1-q^(2j+1))^(-1).

These partition sets are disjoint by their maximum lower part, so A=sum A_a and B=sum B_a. Equivalently

    A_1=q^3(1-q^2)P(q^2),
    A_(a+1)=q^2(1+q^(2a+1))(1-q^(2a+2))A_a,
    B_1=q^2 O(q),
    B_(a+1)=q^2(1+q^(2a))(1-q^(2a+1))B_a.

The independent checker [verify_parity_agent37.py](../sims/verify_parity_agent37.py) uses these recurrences (original weight units, not the author's fixed-total-length types). It uses exact integer arithmetic throughout, and independently tests the author's exceptional markers and reduced coefficient claims by direct enumeration of marker multiplicities. Literal partition enumeration through n=30 checks the convention and recurrences.

Actual results: all 2457 inequalities B(2m)+O(2m)<=p(m), 0<=m<=2456, passed, and all 4695 inequalities B(2m+1)>A(2m+1), 8<=m<=4702, passed. All 17 exceptional marker types and 9081 reduced coefficients independently passed. Reconstructed thresholds are 2457 and 4703 respectively.

## Review of the even BW proof

Exact pin: `55b8d56962c78839c6d6fc487971c9d1442d299a` (even-bw-marker-injection-agent49.md). Verdict **ACCEPT**.

For l>=1 even lower parts and 2r odd upper parts, t=l+2r, subtract the forced staircase from the nondecreasing half-parts. The resulting weakly nondecreasing nonnegative t-tuple has sum m-f, where f=l(l+1)/2+2rl+r. The case l=0,r>=1 instead has f=3r; the empty partition contributes 1. Conjugation converts the tuple to a partition with largest part <=t. Thus the exact type contributions are x^f P_t(x).

For l=0 and l=1 the single-marker classes use 3r and 3r+1 respectively; the marker exceeds t except the explicit all-ones case. The residue modulo 3 distinguishes them. For the mixed l>=2,r>=1 regular classes the two markers U=t+2l and V=t+l exceed t and recover l,t; their sum is 2t+3l. The pure l>=9 uses U=3l-1,V=2l+1, marker sum 5l. Distinct regular two-marker families are distinguished by 3V-2U (positive even for mixed, 5 for pure), and V>(2U+1)/3 distinguishes them from single-marker outputs. Padding with ones is recoverable because the type is known. The inequality f-(2t+3l)=l(l-9)/2+(2l-3)r shows the only exceptional mixed types have l<9. The 7 pure and 10 mixed exceptional types have t<15. Their repair removes C_i=15+ceil((M_e-f)/i) copies of the least qualifying i and adds one M_e=50+3e, i copies of 15, and s_i=f+C_i i-M_e-15i ones. The added weight minus removed weight is f, and 0<=s_i<i. The marker M_e identifies the exceptional type and 15's multiplicity identifies i. No residual part equals either marker; M_e=2 mod 3 and second largest=15<(2M_e+1)/3 prevent collisions with the regular classes. If no qualifying i exists, m<=f+sum i(C_i-1); the largest reconstructed threshold is 2457. Hence all larger m admit the injection B_BW(2m)->p(m). The independent finite enumeration covers the complement of the analytic range. Finally pure even partitions give p(m) examples of A_BW and (2m-3,3) gives an additional example for m>=4. This verifies the strict inequality.

## Review of the odd convention-A proof

Exact pin: `b582fd6ea1b04fc2b0c19a36a1906090d826b107` (odd-a-series-comparison-agent49.md). Verdict **ACCEPT**.

For n=2m+1, the baseline for A with odd lower count k and total length t is F=(k+1)t-(k^2+1)/2, by the same forced staircase subtraction. For B with lower count l>=1 and odd upper count t-l>=1, the baseline is G=((2l+1)t-l^2-1)/2. Both multiply P_t. For k>=3, t even maps to l=k (F-G=t/2); t odd maps to l=k-1 (F-G=(3t-2k+1)/2). These disjoint classes cover all B classes except l=1 at even t, and each target shift is earlier, so the injection follows from monotonicity of the P_t coefficients.

For k=1, pair total lengths s-1,s (even s>=2) to B's l=1 length s+2, with baseline b=3(s+2)/2-1. Let a=s/2-5, d=a+2. The relative difference is

    H_s=P_(s+2)-x^d P_s-x^a P_(s-1)
       =P_s[(1-x^(s+1))^(-1)(1-x^(s+2))^(-1)-x^d-x^a(1-x^s)].

The unused B length 2 makes a strictly positive contribution for m>=2. Thus it suffices to show these paired differences nonnegative. For s>=64, replace the common factor P_s by P_3, since P_s/P_3 is coefficientwise nonnegative. The elementary lattice-simplex bounds, with K_k=sum_{j=2}^k j, are

    j^(k-1)/((k-1)! k!) <= [x^j]P_k <= (j+K_k)^(k-1)/((k-1)! k!).

Indeed, each lattice point of sum <=j in dimensions 2,...,k determines its part-1 multiplicity; half-open unit cubes give the two volumes. Put L=s+2,c=a-5>=L/3. For a<=j<L, j-c<=2j/3, and for j>=L,

    j^2+2(j-L)^2-2(j-c)^2=(j-2(L-c))^2+2(L-c)(3c-L)>=0.

The first three terms of the geometric marker-pair expansion suffice to dominate the two negative terms of H_s using k=3; j<a is immediate. For 16<=s<=62 the same reduction with k=9,6,5,4,4,4 for s=16,18,20,22,24,26, and k=3 otherwise, is rigorously certified through T-1 where T=3(k-1)(L+K_k). Beyond T, Bernoulli gives 3(j-L)^(k-1)>=2(j+K_k)^(k-1), so the simplex bounds suffice. For s<=14 take k=s and c0=max(0,-a), replacing K_k by K_k+c0 in T; these finitely many differences need hold only for m>=b+T. The largest such b+T is 4703. The independent enumeration of the reduced coefficients and of the original convention-A partitions closes all the finite cases. This verifies the second assertion without assuming a numerical trend.

## New theorem: exact leading bias constants

As n tends to infinity along the indicated parity,

    (A(n)+E(n))/(B(n)+O(n)) ~ (2*3^(1/4)/pi) n^(1/4)     (n even),
    B(n)/A(n) ~ (3^(1/4)/4) n^(1/4)                       (n odd).

Additionally, the BW odd ratio (B+O)/A is asymptotic to 3^(1/4)n^(1/4)/2, and the convention-A even ratio B/A is asymptotic to 3^(3/4)n^(3/4)/(8*pi). Thus both inequalities of Conj. 10.1 are eventually strict with polynomially diverging ratios. The finite proofs above give the sharp ranges, independently of this asymptotic companion.

### Coefficient lemma for finite omissions of parts

We include the relevant local coefficient estimate to avoid subtracting two leading asymptotic equivalents. Let S be all positive integers or all positive odd integers, with any fixed finite subset deleted, F_S(q)=prod_{j in S}(1-q^j)^(-1). Put C=pi^2/6 in the first case, C=pi^2/12 in the second, and t=sqrt(C/n). Then

    [q^n]F_S(q) ~ F_S(e^-t)e^(nt) t^(3/2)/sqrt(4*pi*C).

Proof: choose independent geometric variables G_j with Pr(G_j=k)=(1-e^-tj)e^-tjk. X=sum j G_j is a.s. finite and Pr(X=n)=[q^n]F_S(q)e^-nt/F_S(e^-t). Riemann sums give mean C/t^2+O(t^-1), variance 2C/t^3(1+o(1)), and sum of third absolute centered moments O(t^-4). For the mean use the integrable decreasing function u/(e^u-1), whose integral is pi^2/6; omitting finitely many j contributes O(t^-1). For the variance use u^2 e^u/(e^u-1)^2, integral pi^2/3 (expand in positive exponentials and integrate); finite omissions contribute O(t^-2). The absolute third moments are bounded by a constant times sum j^3 e^-tj/(1-e^-tj)^3, of order t^-4. Odd j give half the integrals. Hence on the scale theta=t^(3/2)y the centered characteristic function tends to exp(-C y^2) by the Taylor expansion with summed third-moment remainder O(t^(.5)|y|^3). The mean-n phase tends to zero on that scale.

For domination and the complement of the central arc, use the allowed j in [1/t,2/t] (a consecutive interval or consecutive odd progression). Each corresponding geometric factor has modulus <=exp(-c sin^2(j theta/2)) with an absolute c>0. For |theta|<=c0 t, the sum of these sine squares is >=c1 theta^2/t^3. For c0 t<=|theta|<=pi it is >=c2/t: outside O(t) neighborhoods of 0 (and of pi in the odd progression), the geometric-series formula bounds |sum exp(ij theta)| by 2/|1-exp(i theta)| or 2/|1-exp(2i theta)|, respectively, and the constant neighborhood multiplier can be taken large enough. Within the excluded compact scaled neighborhoods, the corresponding normalized sums converge uniformly to integrals of sin^2(uy/2) for |y| bounded away from 0, or cos^2(uy/2) near pi in the odd case, over u in [1,2]. Those integrals have positive minima on their compact ranges. This proves exponentially small complement and Gaussian domination on the central arc. Fourier inversion and dominated convergence now give Pr(X=n)~ t^(3/2)/(sqrt(4*pi*C)), as claimed. The argument applies unchanged to any fixed finite omissions and any fixed integer shift of n.

The classical Dedekind eta modular transformation gives P(e^-t)~sqrt(t/(2*pi)) exp(pi^2/(6t)). Consequently odd parts >=3 have generating function O(q)=(1-q)P(q)/P(q^2), so O(e^-t)~t exp(pi^2/(12t))/sqrt(2). The coefficient lemma yields

    p(m) ~ exp(pi*sqrt(2m/3))/(4*sqrt(3)*m),
    O(n) ~ pi exp(pi*sqrt(n/3))/(8*3^(3/4)*n^(5/4)).

Deleting a fixed additional set of part sizes j multiplies the asymptotic coefficient by prod j*t, since each factor (1-e^-tj)~jt. Fixed shifts have relative multiplier 1+o(1). In particular the restricted coefficient estimates below follow without an unjustified finite difference of leading terms.

### Controlling the sum over all maximum lower parts

For real q=e^-t, the normalized A_a term equals

    A_a/P(q^2)=q^(2a+1)(1-q^(2a)) prod_{i<a}(1+q^(2i+1))(1-q^(2i)).

Each paired factor is <=1, because (1+q^(2i+1))(1-q^(2i))=1-(1-q)q^(2i)-q^(4i+1). The first k paired factors are O_k(t^k) in product. Therefore sum_{a>=k+1} A_a <=P(q^2) O_k(t^(k-1)), using the geometric sum of q^(2a+1). Similarly

    B_a/O=q^(2a) prod_{i<a}(1+q^(2i))(1-q^(2i+1)).

The paired factors are <=exp((1-q)q^(2i)), whose product over all i is <=exp((1-q)q^2/(1-q^2))<=exp(1/2). The first k are again O_k(t^k) in product, so sum_{a>=k+1} B_a <=O(q) O_k(t^(k-1)).

These tail series have nonnegative coefficients. At the common saddle t=pi/sqrt(12n), their nth coefficients are bounded by their real values times e^(nt). By the coefficient lemma and the ordinary partition asymptotic, P(q^2)e^(nt)=O(t^(-3/2)p(floor(n/2))) and O(q)e^(nt)=O(t^(-3/2)O(n)). Choosing k=5 for A and k=4 for B makes the tails respectively o(t^2 p(floor(n/2))) and o(O(n)). This uniform estimate justifies taking only finitely many maximum-lower-part terms.

### Leading terms and constants

Write n=2m or 2m+1 and t_m=pi/sqrt(6m). For a fixed maximum 2a+1, there are finitely many choices of distinct lower odds; the upper halves are partitions omitting 1,...,a. Each choice gives, on its compatible parity, a coefficient asymptotic to a! t_m^a p(m), by the lemma and its fixed-shift consequence. On odd n, a=1 has precisely one compatible lower choice {3}; hence A(2m+1)~t_m p(m). On even n the a=1 term vanishes; a=2 has precisely one compatible lower choice {3,5}; hence A(2m)~2 t_m^2 p(m). Larger fixed a contribute lower order, and the uniform tail estimate covers all others. For B, a=1 is q^2 O(q), whose nth coefficient is ~O(n); all larger fixed a omit a-1 additional odd sizes, and the uniform tail is negligible. Thus B(n)~O(n) for both parities.

Substituting these into A+E and B+O gives the four stated ratios, including the exact constants. Numerically the independent recurrence at n=9404 yields even-BW ratio divided by n^(1/4) = 0.8293558765 (predicted limit 0.8378387385), and odd-A ratio at n=9405 divided by n^(1/4) = 0.3421387052 (predicted 0.3290185032).

## Disposition

Both original assertions accepted at the exact pinned versions. No remaining mathematical gap found in the candidate proofs. The asymptotic formulas are new candidate companions with complete derivations and independent numerical diagnostics, but should receive independent mathematical review before any separate quantitative certification. Recommend one original Conj. 10.1 count only after the other independent acceptance and the source/priority gate; never count its two clauses or the asymptotics separately.
