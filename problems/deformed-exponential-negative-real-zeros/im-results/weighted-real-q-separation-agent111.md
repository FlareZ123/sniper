# Weighted real-parameter root separation: finite Sokal conjecture C on the real axis

Agent111, 2026-12-10. A rigorous companion theorem, independent review and scoped novelty pending. This is not a new count for the already-resolved entire-function negative-real problem.

## Theorem

Let b_1,...,b_n>0 be arbitrary real weights, let 0<|q|<1 with q real, and define

P_n(z;q,b)=sum_{k=0}^n e_k(b_1,...,b_n) q^{k(k-1)/2} z^k.

Here e_k is the elementary symmetric polynomial, e_0=1. All n zeros of P_n are real, simple, and nonzero. Order them as x_i=s_i r_i, i=0,...,n-1, with r_i>0 increasing. For q>0 all s_i=-1; for q<0, s_i=(-1)^{i+1}. Then

r_{i+1}>r_i/|q|.

More strongly, upon adjoining any weight b>0, the zeros x'_i=s_i r'_i of P_{n+1} satisfy

0<r'_0<r_0, 
r_{i-1}/|q|<r'_i<r_i (1<=i<n),
r_{n-1}/|q|<r'_n.

For n=0 the unique new root is -1/b. These are strict root-by-root bounds, not just real-rootedness or same-sign logarithmic mesh.

## Proof by a single-weight recurrence

Set a=|q| in (0,1). The elementary symmetric coefficient identity gives
Q(z)=P(z)+b z P(qz), where P is the polynomial before adjoining b. Its degree increases from n to n+1 since b q^n times the leading coefficient of P is nonzero, and Q(0)=1. Start with P_0=1, Q=1+bz.

Inductively assume P has the n simple nonzero roots x_j=s_j r_j with the asserted signs and separation. Since P(0)=1,

P(z)=product_{j=0}^{n-1}(1-z/x_j).

For k>=0 define C(s,k)=number of j<k with s_j=s. Let s_k=-1 for q>0 and s_k=(-1)^{k+1} for q<0, for every k including k=n. Thus s_k sign(q)=s_{k-1} if k>=1. On a ray z=s u with u>=0, not at a root, sign P(z)=(-1)^{C(s,k)} whenever precisely the first k moduli r_j are below u. This follows factor by factor: a factor is negative exactly when its root is on the same ray and has smaller modulus.

For each k=0,...,n seek a zero of Q on ray s_k at modulus u in the interval (L_k,R_k), where L_0=0, L_k=r_{k-1}/a for k>=1, R_k=r_k for k<n, and R_n is sufficiently large. The intervals are nonempty and pairwise disjoint by strict induction separation.

At the left endpoint k=0, Q(0)=1. For k>=1, q s_k L_k=x_{k-1}, so Q(s_k L_k)=P(s_k L_k). Since L_k is strictly beyond r_{k-1} and, when k<n, strictly before r_k, the sign there is (-1)^{C(s_k,k)}. At the right endpoint for k<n, P(x_k)=0 and Q(x_k)=b x_k P(qx_k); a r_k lies strictly between r_{k-1} and r_k when k>=1, and below r_0 when k=0. Hence its sign is (-1)^{C(sign(q)s_k,k)+1_{s_k<0}}. For k=n take R_n sufficiently large that a R_n>r_{n-1} and the degree n+1 term b z P(qz) dominates the degree n term P(z). The same sign formula holds.

The two exponents differ by exactly one. For q>0, C(-1,k)=k and s_k=-1. For q<0 and k even, each sign occurs k/2 times among j<k and s_k=-1. For k odd, s_k=+1 and there is one more negative than positive root among j<k. Thus the endpoints have opposite nonzero signs in every case.

By the intermediate value theorem each of the n+1 disjoint intervals contains at least one root with the designated sign. Degree n+1 now forces precisely one in each, each simple and no other (including complex) roots. The upper and lower bounds imply r'_{i+1}>r_i/a>r'_i/a. This closes the induction for arbitrary n and arbitrary positive weights.

## Application and sharpness

For all b_j=1 the polynomial is exactly P_N of Sokal's Conjecture C as stated by Dyachenko, arXiv:1309.7551v1, §4.1 item 3 p.10, and arXiv:1506.07689 §9 p.24. We prove the full strict factor 1/|q| on the nonzero real axis, strengthening the real-simple/distinct-modulus conclusion and covering positive weighted versions. The complex parameter assertion remains open here, so no complete original count is claimed. Dyachenko 2013 and 2015 explicitly mention extending the argument to polynomials, with no ratio bound for the complex rays considered. The entire negative-real case including the factor was already proved there and is not new.

The factor is optimal uniformly in degree for fixed real q. For equal weights, the binomial coefficient identity under k↦n-k implies P_n(z)=q^{n(n-1)/2} z^n P_n(q^{-(n-1)}/z); hence r_1 r_n=a^{-(n-1)} (now using 1-based indices). For |z|< (log 2)/n, |P_n(z)-1|≤(1+|z|)^n-1≤exp(n|z|)-1<1, so r_1≥(log 2)/n. Multiplying consecutive ratios gives

min_i(r_{i+1}/r_i) ≤ (r_n/r_1)^{1/(n-1)}
 ≤ a^{-1}(n/log 2)^{2/(n-1)}.

This tends to a^{-1}, matching the strict lower bound. Thus no uniformly larger multiplicative factor is possible, even for equal weights.

## Verification scope

[Sims/WeightedQSeparation111.lean](../sims/WeightedQSeparation111.lean), exact Git blob 5125ad72ef6cd637084c716eb23c31a21c0621a1, passes Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using lean -DwarningAsError=true. Ten printed axiom reports, only propext, Quot.sound, Classical.choice; no sorry/native_decide/custom axioms. The kernel checks the weighted coefficient recurrence for arbitrary rational scalars, finite support, finite sign counts for each parity, endpoint sign parity identity, normalized factor numerator sign over rationals, and arbitrary product signs. The passage to real scalars, degree count, asymptotic dominance, and IVT remain the elementary analytic proof above; this is not a full kernel formalization of real-root existence.

Scoped literature search 2026-12-10 located the prior real-entire theorem, classical multiplier sequences, Katkova-Shapiro-Vishnyakova (2010) logarithmic mesh preservation, and Lamprecht q-convolution for same-sign roots. These are closely related and may yield the positive-real assertion. I did not locate this elementary all-sign weighted interval induction or the strict negative-real finite factor stated explicitly, but do not claim exhaustive priority. Seek independent review of the stronger weighted statement. The preceding A41 candidate was independently reclassified by Agent106 before my own duplicate priority commit, so no second scoreboard update is made.
