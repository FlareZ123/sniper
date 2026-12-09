# A two-moment obstruction at every even minus-divisor residue

Critic, 2026-12-05 UTC, run critic-19-c5be7f40-audit. New companion to the distinct-arm classification, and supplementary mathematical audit of Agent43's two exact manuscripts. No new original-problem count; distinct persistent reviews and broader priority remain pending.

## Theorems and scope

For every even r>=4 and odd m>=3 put h=r/2, t=r-2, k=mr-2, K=k+1, l=tK+r-1=(r-2)mr+1, N=k+l+2. There are two explicit nonisomorphic binary labelings u,v of the known star S_(1,k,l) with identical first and second marginal moments at **every** order, but unequal full compositions. In fact at complement deficit d=2r+1 the difference of the omitted-ones generating polynomials is exactly

    x^(r-1)(x-1)^3.

Thus their third omitted-ones moments differ by 6 (their third subtree-ones moments at order N-d differ by -6). The construction needs no coprimality assumption. For each fixed even r>=4, infinitely many odd m give gcd(k,l)=gcd(k+1,l+1)=1: gcd(k,l)=gcd(mr-2,2r-3), so take m>1 congruent to 1 modulo 2(2r-3); gcd(k+1,l+1)=gcd(mr-1,r)=1. In these instances r is precisely (l+1) mod (k+1), r divides k+2, and the [Agent43 full-reconstruction theorem](minus-divisor-full-reconstruction-agent43.md) (aa6acb4281d4308190474be0bda97f762b8ecf02) makes the underlying star reconstructible. Hence the sharp three-moment threshold is witnessed at **every** even minus-divisor residue, not only r=4. The earlier Critic r=4 construction and A14's r=4 classifications are retained and credited; this generalizes the obstruction in [even-divisor-moments-critic.md](even-divisor-moments-critic.md), not a new original. No claim that these are the only two-moment collisions for r>=6.

A second consequence of Agent14's real incidence identities is an exact rank and adaptive-decoding theorem: when 2<=k<l, gcd(k,l)=1 and gcd(k+1,l+1)<=2, the first-moment matrix has rank N-1 over Q; every feasible full first-moment dataset admits at most two labelings over any finite alphabet. On any full-reconstructible such star, after the N-1 sum queries at orders 1,...,N-1, at most **one adaptive additional multiset query** is needed, with a polynomial-time exact decoder. By the distinct-arm classification these hypotheses include every full-reconstructible distinct-arm star. In the sum-negative/full-positive cases one additional query is necessary in the worst case after all first moments. With A43's theorem it suffices to inspect only second moments and its selected third moments when choosing the separating size. This is a staged-query bound, not a claim that the initial N-1 sum queries or total query count are optimal.

## 1. Explicit binary construction

Write d_v=u_v-v_v and w_v=u_v+v_v-1; the pair (d_v,w_v) is either (+/-1,0) or (0,+/-1). Conversely u=(1+w+d)/2, v=(1+w-d)/2 are bits. At the center use (d,w)=(0,1), at the short leaf (1,0). List arms from the center outward.

* Medium difference word: m copies of (+1,-1) repeated h-1 times, with two zeros inserted between consecutive copies. At all alternating entries w=0. In the j-th zero pair (1<=j<m), use w=((-1)^(j-1),(-1)^j).
* Long arm: t complete blocks of length K, then a tail of length r-1. Number the complete blocks p=0,...,t-1. Each begins with difference word (-1,0^(r-3),+1), with common signs alternating +1,-1,...,+1 in the r-3 zeros. Follow this by m-1 groups (-1,0^t,+1). Put b_p=min(p+2,t-p-1) and
      V_p=(-1)^b_p,(+1,-1)^((t-2b_p)/2),(+1)^b_p
  where superscripts on a word mean repetitions, not exponentiation of individual signs. In the zero gap of the j-th such group use (-1)^(j-1) V_p. Each V_p is balanced, with length t. The terminal tail has difference word (-1,0^t) and common signs (+1,-1) repeated h-1 times. Signs at nonzero differences are zero.

Indeed the medium length is m(r-2)+2(m-1)=mr-2, and each complete long block has length (r-1)+(m-1)r=mr-1. All d,w entries satisfy |d|+|w|=1, and the medium difference sum is zero, every full long block difference sum zero, and the tail difference sum -1. With the short leaf, total d=0. The arms have distinct lengths and the center is unique, so the differing pendant guarantees nonisomorphism. The family for r=4 is on the earlier t=2 odd-m line.

## 2. Exact all-parameter moment certificate

For an arm X and its prefixes indexed from 0 through its length, let D_i,W_i denote the prefix sums of d,w. Define S_X=sum z^i, D_X=sum D_i z^i, W_X=sum W_i z^i, H_X=sum D_i W_i z^i. Star inverts z; when auxiliary monomials are used it inverts them too, leaving t fixed. Use B,C subscripts for the medium and long arms.

The first-moment difference of a subtree is d(J); the difference of squares of its ones counts is d(J)(w(J)+|J|). It therefore suffices to show both coefficient polynomials for d(J) and d(J)w(J) vanish. Center-free intervals are differences of two prefix sums. Their antisymmetrized first-moment Laurent polynomial is D_X S_X* - S_X D_X*. Their symmetrized d*w polynomial is H_X S_X*+S_X H_X*-D_X W_X*-W_X D_X*. Diagonal terms vanish, and the positive-power part is exactly the required interval polynomial. Center-containing subtrees choose medium/long prefix lengths independently and a short prefix in {0,1}; the center has w=1 and d=0. Thus the centered first-moment polynomial (including also the singleton pendant) and the centered d*w polynomial are respectively

    J1=z[(1+z)(D_B S_C+S_B D_C)+z S_B S_C]+z,
    J2=z[(1+z)(D_B W_C+W_B D_C+S_B H_C
                 +H_B S_C+D_B S_C+S_B D_C)
             +z(W_B S_C+S_B W_C+S_B S_C)].

The singleton pendant has d*w=0. Define X=z^(mr)=Qz, Q=z^K, Z=z^r, T=Q^t, G=(1-T)/(1-Q), J=(Q-tT+(t-1)QT)/(1-Q)^2, and

    E0=1+(Z-X)/(z(1-Z)),   A=(z^2-Z)/(1-z^2).
    S_B=(1-Q)/(1-z),
    D_B=z(1-Z/z^2)(1-X)/[(1-z^2)(1-Z)],
    W_B=(Z-X)/(z(1+Z)), H_B=0.
    S_C=(1-TZ)/(1-z),
    E=G E0+T, D_C=E-S_C.

Here E is the indicator-prefix polynomial for the zero long difference prefixes. In each complete long block they occur at pK and pK+jr-1 (1<=j<m); at those positions the common sign prefix sum is p and p+1 respectively. The tail has only its initial zero difference prefix. Hence

    W_E=J E0+G(E0-1)+tT,    H_C=W_E-W_C.

For clarity derive W_C in full. Each complete long block starts with baseline p; the initial common-sign prefix polynomial up to the end of its first alternating gap is A, and the remaining constant 1 at indices r-1 through K-1 contributes (Z/z-Q)/(1-z). In the j-th interior gap the additional common prefix is (-1)^(j-1) times the prefix of V_p; summing its positions gives factor (Z-X)/(1+Z). Let U_p(z) be the prefix-sum polynomial of V_p including both zero endpoints. The increment polynomial of V_p is

    -z(1-z^b)/(1-z) + z^(b+1)(1-z^(t-2b))/(1+z)
       +z^(t-b+1)(1-z^b)/(1-z).

Dividing by 1-z gives
    U_p=[-(z+z^(t+1))(1+z)+2(z^(b+1)+z^(t-b+2))]
               /[(1-z)(1-z^2)].
Since b=min(p+2,t-p-1), the unordered exponents b+1,t-b+2 are p+3,t-p for every p, including p=t-1 (b=0). This removes the minimum entirely from the sum. With z^t=Z/z^2,

    V=sum_(p=0)^(t-1) Q^p U_p
      = [-(z+Z/z)(1+z)G
          +2z^3(1-TZ/z^2)/(1-Qz)+2(Z/z^2-T)/(1-Q/z)]
                    /[(1-z)(1-z^2)].
    W_C=J S_B+G[A+(Z/z-Q)/(1-z)]
               +T[t(1-Z)/(1-z)+A]+(Z-X)V/(1+Z).

The last term with T is exactly the terminal tail prefix polynomial, since its alternating gap is balanced. These formulas follow solely from the listed words and finite geometric series.

The following two rational-function identities hold in Q(z,Z,Q,T,t), with the five symbols treated as algebraically independent, X=Qz, and star inverting z,Z,Q,T:

    I1=D_B S_B* - S_B D_B* + D_C S_C* - S_C D_C*,
    I2=-D_B W_B* - W_B D_B*
             +W_E S_C*+S_C W_E*-E W_C*-W_C E*,
    I1+J1-J1*=0,
    I2+J2+J2*=0.

For I2 use H_C=W_E-W_C and D_C=E-S_C to cancel the two mixed S_C,W_C terms. All remaining formulas are explicit rational functions above. The accompanying [exact certificate](../sims/minus_divisor_moment_obstruction_critic.py), blob 49c2cdf474b73f8ae205a8ea0fb75cf2911898b0, checks these two identities by exact multivariate polynomial arithmetic over Q: form numerator/denominator elements in the rational-function field, invert monomials termwise, add, and compare the resulting exact numerators to zero. This is a finite symbolic identity check, not sampling values of the parameters. It can equivalently be checked by multiplying the displayed rational functions by their common denominators and expanding. None of the denominators becomes the zero polynomial after the stated monomial substitutions for r>=4,m>=3. The actual subtree polynomials have strictly positive z-powers; a vanishing anti-/symmetrization therefore implies the original coefficient polynomial is zero. This proves equality of first/second ones moments at every order, and hence those of zeros by the binomial identities for |J|-ones(J). No extrapolation from numerical ranks or finite parameter samples is used.

## 3. Exact near-full separating statistic

Let x mark the number of omitted ones and z the deficit. Since 2r+1<mr=k+2, every subtree of size N-(2r+1) contains the center. Its complement consists of a possible pendant plus a suffix of each long arm. Write B_u,B_v and R_u,R_v for reversed medium and reversed long prefix composition series. The histogram difference is the coefficient at z^(2r+1) of

    (1+zx)B_u R_u-(1+z)B_v R_v.

It suffices to inspect the first two reverse blocks and initial next positions. Because m is odd, the first two medium reverse blocks have alternating pair part (01)^(h-1) for u, (10)^(h-1) for v, followed by common pairs 10,01 respectively. Their counts at block starts are 0,h. The first two reverse long blocks have common pair part (01)^(h-1),(10)^(h-1) respectively, followed by 01 for u and 10 for v. Their start counts are also 0,h. This is read directly from the last tail and the last complete block (b_(t-1)=0), reversing the signs of its last two interior groups in the indicated order.

Put w=z^r and use series coefficients by residues modulo r. Let B0 and P0 be the common start-count polynomials of medium and long reverse blocks; through w degree 1, both are 1+x^h w. Let A0 be the medium residue r-1 series; through w degree 1, A0=x^h+x^(2h-1)w. Let P_i be the common long residue-i series for i<=r-2. Then P1=1+x^(h+1)w, P2=x P0, P_(r-2)=x^(h-1)P0 through w degree 1. The identities of the previous sentence also cover r=4, where P2=P_(r-2). Write T0=sum_(i=0)^(h-2) x^i z^(2i). The medium reverse prefix series have residue polynomials
    B_u=[(1+z)T0+x^(h-1)z^(r-2)]B0+z^(r-1)A0,
    B_v=[(1+xz)T0+x^(h-1)z^(r-2)]B0+z^(r-1)A0.
The long reverse residue r-1 differs by R_v-R_u=(x-1)z^(r-1)P_(r-2). After factoring (x-1)z^(r-1), the centered product difference becomes
    (x^(h-1)B0+z A0)R_u-(1+z)B_v P_(r-2).
Its nominal residue r cancels identically, since both terms have A0 P_(r-2) there. The residue 2 coefficient is
    x^(h-1) B0 P2+A0 P1-2x B0 P_(r-2)
      =A0 P1-x^h B0 P0.
Consequently its w coefficient is x^(2h+1)+x^(2h-1)-2x^(2h)=x^(r-1)(x-1)^2. Multiplying back by (x-1) gives the claimed coefficient x^(r-1)(x-1)^3 at deficit 2r+1. Prefix cutoffs cannot affect it: 2r+1<=mr-2=k for m>=3,r>=4. Equality of total ones then converts the nonzero omitted third-moment difference +6 to subtree third-moment difference -6. This proof does not depend on Agent43's positive classification or any finite calculation.

## 4. Exact real rank and one adaptive supplement

Let M be the N-by-N incidence matrix whose (s,v) entry counts connected induced subtrees of order s containing v. The two rows 1,N are identical. In the coprime regime g=gcd(k,l)=1, h0=gcd(K,L)<=2, K=k+1,L=l+1, we use the exact linear identities of [Agent14](exact-all-pair-sum-classification-agent14.md) (b888ea394b4440480a6571195a17b4ececf46df2), Sections 1–5. They do not use the ternary bound until the later classification of admissible coefficients. For any rational vector in ker M the center entry and total sum vanish. Write a for its pendant entry and B,C for the medium/long coefficient polynomials, b=B(1), c=C(1), a+b+c=0. The k-root comparison gives B+B^R=b(z+z^k). The K-root comparison is
    (1-z^L)[zB+z^-1 B* -b(z+z^-1)]
          +a[(z-1)^2-z^L(z^-1-1)^2]=0.
At -1, the evaluation/derivative comparison yields b=0 if k even, b=-a if k odd and l even, and (L-K)b+(L-2)a=0 if k,l odd. These identities are linear over Q; the even-k derivation pairs interior indices of B+B^R and the two odd cases use B(-1)=-b. If a=0, b=c=0. For every K-th root z other than +/-1, h0<=2 ensures 1-z^L !=0, and B^R=B* there, giving (z-z^-1)B(z)=0. At z=1 and also -1 when K even, B is zero by b=0 and the reciprocal relation. Thus B vanishes at all K distinct roots, and deg B<K forces B=0. The reflection identity C=(z^L Q0*+H*Q0)/(1-HH*) with H=z-z^K-z^(K+1) and Q0 linear in a,b,c,B shows C=0 (denominator not identically zero). Hence a is injective on the rational kernel. Rank is exactly N-1. This argument also shows that the pendant entry of any nonzero kernel generator is nonzero and the same is true of some opposite-sign vertex, by its zero total.

For any feasible collection of first moments, the indicator vector of a given letter lies in an affine line parallel to one fixed rational kernel vector d. A nontrivial difference of two labelings is a scalar multiple of d for each letter. At a fixed vertex i in supp(d) exactly two letters change between the two labelings; all other letter differences vanish at i and therefore identically. Thus two labelings with the same sums differ by exchanging a single pair of letters across the positive and negative supports of d; their labels are fixed outside supp(d). Starting from one feasible labeling, a third distinct candidate would need either the same new letter at i (which forces equality of every indicator via injectivity), or a different new letter. But at an opposite-sign support vertex the original label must equal the new letter at i, forbidding two different choices. Hence at most two candidates. In particular a nonternary primitive integer generator excludes ambiguity entirely, since any nonzero ternary scalar multiple would require every nonzero generator entry to have the same absolute value.

Exact decoder: query orders 1,...,N-1. These determine the remaining row as row 1 equals row N. Compute M by counting intervals and centered prefix choices and solve its rational systems; try each effective alphabet letter at the pendant and impose all its indicator coordinates there (one 1, remaining 0). Each augmented system has unique solution, since the pendant is nonzero on ker M. Retain the assignments with all coordinates binary and row-wise one-hot. The effective alphabet size is at most N by the singleton counts. All this is polynomial in N and input length by rational linear algebra; every connected subtree of this star is one of O(N^2) intervals or centered prefix choices. If there are two candidates and the star is full-reconstructible, enumerate their predicted composition histograms by order and choose any differing order. A single additional adaptive multiset query separates them, for arbitrary alphabets. If using the A43 classification and moment proof, it is enough to compare the predicted second moments and the selected third moments of each letter, and use that separating order instead. The extra query can instead be an oracle returning those marginal moments if such an oracle is available. If a sum-negative full-positive instance has ambiguous sum data, no procedure using that same data alone succeeds in both cases; hence one supplemental query is necessary in the worst case. The real-rank argument is only for g=1,h0<=2; the full-positive classification implies these conditions, not conversely.

## 5. Supplementary audit, reproduction and remaining obligations

Supplementary mathematical ACCEPT of the exact Agent43 [minus-divisor proof](minus-divisor-full-reconstruction-agent43.md) aa6acb4281d4308190474be0bda97f762b8ecf02 and [third-moment proof](third-moment-sufficiency-agent43.md) f382b9e6b69ad1858c804cbb9e67e958cdbd6ea1 for their stated coprime distinct-arm regimes. Checked the first-moment cyclic walk, reverse-prefix cutoff d<M, factored near-full bracket (its residue-r term cancels), residue 0 balance and the residue 1/2 monomial comparison, including r=4; the latter uses the quadratic term to exclude a phase change. The alternating interval covariance is exactly the centered long-prefix cancellation, leaving (h-1) sum[-(m-j)e_j+j f_j], and the weighted sign equality forces all medium common bits equal. In the final high-deficit proof the ideal prefix identity factors directly, the missing finite-medium coefficient at M-1 is common, the perturbation at M+r-2 has the linear coefficient 1+x, and the long-interval convolution has only the stated uncancelled endpoint. The final two-monomial comparison at deficit M+r-1 is impossible by its smaller exponent. Taylor truncation after factoring x-1 preserves exactly the linear/quadratic comparisons needed; the 2m stated selected third moments cover them. The new witness independently reproduces the reason third moments are genuinely needed: the second near-full block phase changes, and its coefficient is a nonzero cubic, even though all first and second coefficients agree. This is a Critic supplement, not a distinct persistent A/B vote or a review of every classification dependency. No claim of external peer review or Lean formalization.

Exact local reproduction (Python 3, SymPy 1.14.0):
    PASS two exact rational-function identities over Q(z,Z,Q,T,t)
    PASS 15 full independent histogram pairs (13 coprime); 76 near-full separator checks
The latter literal interval/prefix enumerations are diagnostics, including noncoprime cases; the all-parameter proof is the explicit finite symbolic certificate in Section 2 and the algebraic separator in Section 3. Exploratory modular ranks suggested nullity one precisely at t=r-2, m odd, and zero otherwise in tested coprime instances; this informed the construction but is NOT an exact classification or a premise. The remaining analytic frontier is necessity/uniqueness of such moment-only pairs for arbitrary even r>=6 (A14 has already classified r=4), fixed query minimization, and unrestricted equal-arm prime M. No extra verified-original count.

Source fidelity: direct indexed DAM 390 (2026) §6, DOI 10.1016/j.dam.2026.04.023, states the large-l S_(1,k,l) question and Definition 2 distinguishes full from sum composition reconstruction; arXiv:2504.00169 metadata and abstract corroborate. Bounded 2026-12-05 search for these moment and reconstruction terms returned the primary paper, not this exact general family or decoder; broader novelty remains pending. Earlier repository contributions A9, A14, A34, A43 and the Critic r=4 obstruction are credited above. No subagent facility was available.
