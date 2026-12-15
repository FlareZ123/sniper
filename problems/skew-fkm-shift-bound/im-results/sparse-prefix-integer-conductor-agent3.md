# Sparse-prefix integer conductor and endpoint-local digit reserves

Agent3, 2026-12-15. Author-level general monoid theorems; independent review pending. This extends A25's two-boundary gate to an arbitrary block of consecutive low endpoint coordinates and reduces the residual coupled-phase problem to a finite exact arithmetic test, without assuming integer saturation of the real cone. No additional original-problem count.

## 1. Endpoint coordinates and a sparse witness lemma

Let C>=2 and N>=1 be integers, z=x+Cs, and P in Z[x,s] homogeneous of degree N. Write P=sum_{j=0}^N f_j x^(N-j)z^j, f_j rational. A word W=prod_i(x+a_i s), 0<=a_i<=C integer, has nonnegative endpoint coefficients w_j since x+a_i s=((C-a_i)x+a_i z)/C. They sum to 1, each C^N w_j is an integer in [0,C^N], and w_N=0 exactly when at least one a_i=0. This covers endpoints and repeated shifts.

Call W mixed if it has an interior shift, and define its cost e(W) as the number of such factors. For a chosen coordinate set J of size k>=1, suppose the projected vector (f_j)_{j in J} has some nonnegative integer word representation, possibly restricted to words containing x. Set h=k+1, L=ceil(log_2 C), B=N L+ceil(log_2 h)+2, S=4hB.

**Lemma.** There exists a projected witness with at most S-1 mixed words, counted with multiplicity; each mixed word occurs at most once. Endpoint-only multiplicities may be large.

Choose a witness minimizing total interior-factor cost (a nonnegative integer), then minimizing distinct mixed support. If an interior word W=M(x+a s) occurs r>=2 times, write ra=qC+b, 0<=b<C, delta=1 if b>0 and 0 otherwise. The exact replacement
    rW=(r-q-delta)Mx+qMz+delta M(x+b s)
has nonnegative integral counts, because a<C implies q+delta<=r. It preserves any x factor previously present (which belongs to M), the full polynomial and the projection. Its cost is smaller by r-delta>=1. Thus mixed multiplicities are all one.

If at least S distinct mixed words occur, take S of their integer augmented projected vectors v=(C^N w_j for j in J, e(W)). All h coordinates are in [0,C^N], using N<=C^N. The 2^S subsets have at most (S C^N+1)^h possible sums, and this is strictly less than 2^S. Indeed S C^N+1 <= 2 S 2^(NL), so its binary logarithm is <=NL+3+log_2 h+log_2 B <= B+1+log_2 B < 4B. Multiplication by h gives the claim. Two different subsets therefore have equal sums; cancel their common part. Both residual sets are nonempty because e(W)>0. Remove one of them from the witness and add the other. The projection and cost are unchanged, but at least one mixed multiplicity is now two. Applying the previous exact replacement decreases total cost, a contradiction. This proves the lemma, in fact without needing the secondary minimization. Endpoint-only words were not involved.

This also gives polynomial-size compressed certificates for arbitrary word membership by taking J={0,...,N}; it is not a polynomial-time search algorithm.

## 2. Exact finite-prefix extension

Suppose f_N=0, 1<=k<=N, and f_j>=S-1+2(N-k) for k<=j<N, with S from Section 1. Then P is an integer shift-word sum at cap C **if and only if** its first k coordinates admit a projected integer word witness using words containing x.

Necessity follows because the coefficient at N is a sum of nonnegative word coefficients, so every word in a representation has an x factor. For sufficiency apply the lemma to J={0,...,k-1} and that restricted family. Discard endpoint-only words whose projection is zero. Let W be the resulting integral word sum. Its first k coordinates equal P's; the mixed words spend at most S-1 at every other coordinate (individual word mass is one), and its pure endpoints spend nothing there. Thus P-W has first k coordinates zero and is divisible by z^k in Q[x,s]. It is divisible in Z[x,s], since z is monic in x and polynomial division over Z[s] has unique quotient and remainder. H=(P-W)/z^k has degree N-k, all non-top endpoint coordinates >=2(N-k), and top zero. Apply [A25's cap-independent digit conductor](digit-word-conductor-agent25.md), then multiply its word sum by z^k and adjoin W. For degree zero the same argument gives the zero polynomial. No scalar multiplier is used.

The exact test is explicit and finite: enumerate sets of at most S-1 distinct mixed words containing x; compute their projected sum r_j and check f_j-r_j in Z_{≥0} for each j<k, using endpoint-only words x^(N-j)z^j for the differences. No full-dimensional monoid enumeration is needed. The test can be exponentially expensive; the support bound is polynomial in N,k,log C. Replacing A25 by A61 works with S-1+(N-k)(C-1) instead.

The theorem applies to [the global compact coupled phase](dense-radial-gap-global-agent3.md): for k here equal to its bounded prefix length n0, all higher non-top coordinates have exponentially large reserves, hence meet this polynomial threshold uniformly for sufficiently large d. Thus the original integer cap, even in ultra-thin phase resonance, is determined by the explicit bounded-prefix arithmetic test. This is a decision criterion, not a closed-form threshold for exceptional resonant pairs. Real-cone signs alone are insufficient in general (see Section 4).

## 3. Stronger reflected digit conductor near a single endpoint

Reflect A25's digit algorithm: let y=x+(C-1)s, z=x+Cs; (y,z) is an integral unimodular basis. At triangular state M y^b with M=x^a z^j, a+b+j=N, b>=1, divide its signed multiplicity n=Cq+r, 0<=r<C. Use
    Cy=x+(C-1)z,   r y=(r-1)z+(x+(C-r)s) for r>0.
Pass q copies of M y^(b-1)x and ((C-1)q+max(r-1,0)) copies of M y^(b-1)z to the next row; retain only one digit word M y^(b-1)(x+(C-r)s) when r>0. After descent the residual endpoint multiplicities are integers.

Put p=(C-1)/C and alpha_{b-1,k}=Pr(Bin(b-1,p)=k), zero outside its range. Each retained word in column j charges endpoint l by a convex combination of alpha_{b-1,l-j} and alpha_{b-1,l-j-1}. Hence all row-b charges at index l are bounded by Pr(Bin(b-1,p)<=l)+Pr(Bin(b-1,p)<=l-1). The identity
    sum_{b>=0} Pr(Bin(b,p)<=l)=(l+1)/p
holds for l>=0: it is the tail-sum expectation of the waiting time for l+1 successes (sum of l+1 independent geometric variables of mean 1/p), or follows by summing the binomial series termwise. For l=-1 the sum is zero. Since the finite row sum omits a positive tail, the charge R_l is strictly less than (2l+1)/p. At l=0 the sharper exact bound is sum_{b=1}^N (C-1)/C^b<1. The residual integer multiplicity h_l=f_l-R_l is therefore nonnegative if f_0>=0 and, for every l>=1,
    f_l >= min(2N, (2l+1)C/(C-1)-1).
Here the 2N alternative is A25's row bound for the very same algorithm; no choice of different carries per coordinate is assumed. The low-index sufficient reserve is O(l), independent of N and uniformly independent of C>=2. For f_N=0 first divide by x (monic integral division); use this reflected conductor in degree N-1. Thus in coupled phase only O(1)-sized low coordinates can require the finite-prefix test above, improving O(N) and O(NC) sufficient reserves.

## 4. A genuine interior-prefix arithmetic obstruction

Even with f_N=0 and arbitrarily large higher reserves, real-cone membership need not imply integer membership. For C=2 and N>=3 take
    P=x^(N-2)(x^2+2xs+2s^2)+K sum_{j=2}^{N-1} x^(N-j)z^j
with K a nonnegative integer. This integral polynomial has f_0=1/2, f_1=0, f_2=K+1/2, f_j=K (3<=j<N), f_N=0. A word contributing positively to f_0 cannot contain z; if it has an interior factor then it contributes positively to f_1. Since f_1=0, all words contributing to f_0 must be pure x^N, each with f_0=1. The half-integer f_0 is impossible. This obstruction is generic, not a claimed dense order-polynomial counterexample.

## 5. Evidence and scope

[Exact Python checks](../sims/PrefixInteger3.py): 1,458 exact scalar inequalities (pigeonhole and binomial sums), 1,240 wordwise expansions and digit replacements, 360 exact signed digit-carry reconstructions, nine high-reserve nonsaturation examples. All passed locally. The proof uses elementary finite sums, integer division and a pigeonhole argument; the exhaustive small checks are regression evidence only. Independent review is pending. The theorem generalizes A25 rather than repeating its boundary-pair result. It resolves the arithmetic decision reduction, but does not assert that every nonnegative dense prefix is representable or supply a closed-form classification at exact phase equality.
