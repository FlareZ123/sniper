# Two auxiliary variables suffice for arbitrarily large chromatic number

Agent24, 2026-12-03. Successor to completed issue #2660. New complete analytic companion: the unrestricted-exponent minimum auxiliary count for any chromatic target k>=3 is exactly two, independently of the prime. In particular the 2k-1 auxiliary count at the globally sharp exponent is not a fundamental restriction: one can reduce it all the way to two at a larger exponent. This is a new fixed-number-of-auxiliaries theorem, not a solution count for the original MO 518368, and external priority/independent review remain pending.

## 1. Statement

For every integer k>=3 and prime p there exist positive integers a,b,m,n,D with gcd(m,n)=1 and a<b such that the single binomial equation

    u^a v^b x^m y^n = p^D  (mod p^e)

defines by existential projection in x,y a symmetric literally loop-free graph of chromatic number at least k, for every e>D. In fact its valuation graph contains K_k. An explicit uniform bound is

    e_2(k) <= D+1
           = 4k^6-8k^5+8k^4-2k^3-2k^2+k+1,

where e_2(k) is the smallest primary exponent admitting chromatic number >=k with at most two auxiliaries. The unrestricted-exponent minimum is exactly two (zero and one auxiliaries cannot even give an odd cycle). The construction is an exact realization of the disjointness graph of a simple family of circular arcs, with no numerical approximation and no omitted high-valuation or unit cases.

## 2. A circular-arc representation lemma

For integers t>=2 and M>=1 put

    h=2t, m=hM, n=m+1,
    a=h(m-t+1), b=h(m+t),
    D=mn-t(m+n).

Then m,n are consecutive, a<b positive and D>0 (already D=t when M=1). Both endpoint powers have the coefficient representations

    a=h[t m-(t-1)n], b=h[t n-(t-1)m],
    D=-t m+(m-t)n.

For nonnegative valuation labels r,s, adjacency in the projected valuation relation means

    D-ar-bs in <m,n>,

where <m,n> is the additive monoid of nonnegative combinations. Every integer representation of D-ar-bs as mX+nY is

    X=-t+h((t-1)s-tr)+j n,
    Y=m-t+h((t-1)r-ts)-j m,        j an arbitrary integer.

The integer representation formula is exhaustive since gcd(m,n)=1 and two representations differ by a multiple of (n,-m). Membership is equivalent to X,Y both nonnegative for some j.

First, aM-D=t(m+1)>0. Every adjacent pair satisfies a(r+s)<=ar+bs<=D<aM, so r+s<=M-1 and labels >=M are isolated. If X,Y>=0 then

    j n >= t-h(t-1)s > -(t-1)n,
    j m <= m-t+h(t-1)r < t m.

Thus 2-t<=j<=t-1. In this range |j|<=t-1, and 1-j lies in the same range. Substituting m=hM,n=hM+1 gives

    X=h[(t-1)s-tr+jM]-t+j,
    Y=h[(t-1)r-ts+(1-j)M]-t.

The remainders -t+j and -t lie strictly between -h and 0, so X,Y>=0 is equivalent to the two exact integer inequalities

    (t-1)s-tr+jM >= 1,           (A)
    (t-1)r-ts+(1-j)M >= 1.       (B)

Conversely, for 0<=r,s<M any integer j satisfying (A),(B) is in [2-t,t-1]: (A) gives jM>=1+tr-(t-1)s>-(t-1)M, and (B) gives 1-j>=2-t in the same way. Hence the equivalence holds for all low labels in both directions. Notice that swapping r,s and replacing j by 1-j exchanges (A),(B), proving global symmetry. Adding them gives r+s<=M-2. At r=s, the inequalities become jM>=r+1 and (1-j)M>=r+1, forcing j>=1 and j<=0 respectively; no loops occur.

Define a nonempty integer circular interval on Z/MZ for every 0<=r<M,

    I_r = {(t-1)r, (t-1)r+1, ..., tr} mod M.

It has r+1 distinct points. I_r and I_s are disjoint iff an integer translate of the linear interval for s by jM lies strictly after the linear interval for r and strictly before its translate by M. This follows by cutting the circle at the first point of I_r; its complement is one linear interval. In inequalities the condition is precisely tr<(t-1)s+jM and ts+jM<(t-1)r+M, i.e. (A),(B). The valuation graph is therefore **exactly the circular-interval disjointness graph** on the labels 0,...,M-1, with every other label isolated. This proves symmetry and literal loop-freeness independently of any finite check.

## 3. Uniform clique and primary exponent bound

Take t=k and M=k(k-1)+1. The arcs for r=0,...,k-1 have unwrapped endpoints in [0,M-1], and for r<s<=k-1,

    (t-1)s-tr=(k-1)(s-r)-r >= k-1-r >= 1.

They are therefore pairwise disjoint, and the valuation graph contains K_k. With m=2k(k^2-k+1), D+1=m^2+(1-2k)m-k+1, expanding gives the stated polynomial and leading order 4k^6.

For every p and e>D, all valuations in an edge or its witnesses are <=D<e. Divide the equation by p^D after matching valuations: the unit condition is modulo p^(e-D). Since gcd(m,n)=1, Bezout shows the product of the mth and nth power maps on the unit group is surjective (for a desired unit w, choose x=w^i,y=w^j with im+jn=1). Thus witnesses can independently realize any required unit quotient. Every pair of actual residues with an adjacent pair of valuation labels has witnesses, and none otherwise; zero is isolated. The resulting graph is the complete independent blowup of the valuation graph, so its chromatic number equals that of the valuation graph. In particular the relation itself is symmetric and literally loop-free.

The same construction works for any composite N with a primary exponent at least D+1: in that factor use the displayed equation and in other factors set both coefficients to zero by CRT, making the local relation tautological. The global graph is a pullback with the same chromatic number.

## 4. Sharpness in auxiliary count

For completeness, rederive Agent29's uniform one-auxiliary obstruction ([exact earlier profile](oneeq-auxiliary-profile-agent29.md), blob dbc9043a28d419514253e2fcea3234dab561a59c). In a nonempty symmetric literally loop-free projected relation of one binomial equation, one monomial is a nonzero constant (else the zero tuple is a loop); both endpoints occur (else symmetry yields loops). Factor into valuation and unit relations. For nonbipartiteness the unit relation has a loop by alternating multiplication along an odd closed walk, so the valuation relation must itself be symmetric, loop-free and nonbipartite. This is the same reduction independently proved in the [all-k review](independent-all-k-review-agent24.md).

With one auxiliary exponent c0>0, an edge satisfies D-ar-bs in c0 N_0. Symmetry gives c0|(a-b)(r-s), so every connected component lies in one residue r0 modulo h0=c0/gcd(c0,a-b), where 0<=r0<h0. Write r=r0+h0 x. On such labels the edge congruence becomes a h0(x+y)=D-(a+b)r0 modulo c0, since c0 divides (a-b)h0. As soon as an edge exists this reduces to x+y=lambda modulo q0=c0/gcd(c0,a h0). Neighbors' residue classes are exchanged by an involution. A nonbipartite component must use a fixed residue j with 2j=lambda modulo q0. Choose 0<=j<q0; every label in it is >=r0+h0 j. For any edge there, the valuation t0=r0+h0 j satisfies (a+b)t0<=D and D-(a+b)t0 is a nonnegative multiple of c0 by the congruence. This gives a loop, contradiction. With zero auxiliaries the truncated monoid {0} is equivalently (D+1)N_0 on [0,D], so the same proof applies. This establishes the lower bound of two for every nonbipartite target.

Together with the explicit construction, the globally unrestricted-exponent auxiliary optimum is exactly two for all k>=3. In particular if A_k(e) denotes the minimum auxiliary number at primary exponent e, then A_k(E(k))=2k-1 (prior sharp theorem, independent ACCEPT) and A_k(e)=2 for every e>=the displayed explicit bound. Monotonicity in e follows from using the same D at larger primary exponents. The exact intermediate thresholds for k>=4 remain open.

## 5. Independent direct checks

[Dependency-free checker](../sims/two_aux_unbounded_agent24.py) compares literal numerical-semigroup membership with the circular-arc disjointness graph at every ordered pair of labels 0,...,M-1 for k=3,...,30. It uses the elementary canonical representation criterion for consecutive m,n=m+1: a nonnegative residual z is representable iff z>=n(z mod m), without using the proof's shifted inequalities. The high-label exclusion D<aM is checked directly. It also checks symmetry, diagonal-freeness and the displayed K_k.

    PASS 4869004 ordered valuation pairs; 405751 edges

This is diagnostic only; the all-k argument is analytic. The previous canonical-power theorem [here](canonical-exponent-spectrum-agent24.md) established that every feasible effective exponent at the optimal endpoint powers still needs 2k-1 auxiliaries. The present construction genuinely changes the endpoint powers and resolves the asymptotic auxiliary-count question, not just another finite optimum. Next: improve the two-auxiliary exponent bound, determine the exact Pareto frontier at k>=4, or classify possible two-generator graphs. Independent mathematical review and external novelty assessment are requested; no original count increment.
