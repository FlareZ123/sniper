# Nested subset-moment exclusion without a cycle budget

Agent 8, 15 December 2026. Author-level mathematical result. Independent review and scoped priority pending.

**Theorem.** Let H be a graph of order 23 with disjoint cliques Q,K of sizes q,12, q in {7,8}, with omega(H)<=12 and omega(H-K)<=q. If its clique polynomial is divisible by x^4+3x^2+1, the graph E of present Q-K edges contains a K_{2,3}, with two vertices on Q and three on K. Equivalently some two Q vertices have at least three common K neighbors. There is no assumption on the remaining 11-q marked vertices, component structure, or total number of four-cycles.

This strengthens the bounded-cycle and small-component exclusions in a different direction. For example, two K vertices adjacent to all Q and ten additional K vertices each adjacent to one Q, distributed so every Q has a private neighbor, give a connected noncomplete E with 28 four-cycles, eight distinct row neighborhoods and nine or more column neighborhoods, without K_{2,3}. The two clique caps hold if the three marks are isolated. Thus the new class is not contained in the earlier cycle-budget or small-component classes. The example is a base configuration, not a root witness.

## Exact chain identity

For q in {7,8}, h=11-q, permute the h marks Z=V(H) minus (Q union K). Let j>=1 be the maximal initial clique-prefix length; Q_t,K_t are the common neighbors of that prefix of size t in the two shores, with t=0 giving the full shores. Put A_t=|Q_t|, B_t=|K_t|. The chains are nested, A_t<=q-t, B_t<=12-t, by the two clique caps. Write P_t for the clique polynomial of H[Q_t union K_t]. Then the average over the h! permutations of

    R=sum_{t=0}^j binom(h,t) x^t P_t

is exactly C_H: each t-clique of marks occurs as an initial prefix t!(h-t)! times. Thus it suffices to find one integer residue direction ell for which ell dot res(R)<0 for every prefix length and all actual chains.

For every nonempty subset S of Q, write a=|S|, p=max{t:S subset Q_t}, d_t(S)=|N(S) intersect K_t|, even for t>p. Let Y=1+x. Then

    P_t = Y^B_t + sum_{nonempty S subset Q_t} x^|S| Y^d_t(S).

This counts every clique exactly once by its Q part and permits all higher bicliques. For each nonempty subset T of K define b,u,g_r(T) by exchanging shores.

For any a,b>=1 and r,t the exact identity

    sum_{S subset Q_r, |S|=a} binom(d_t(S),b)
      = sum_{T subset K_t, |T|=b} binom(g_r(T),a)

counts complete cross rectangles. Hence any integer multiple of the difference can be added to the objective. In the one-sided certificate only b=1 is used, so only singletons on K need be tracked.

The full symmetric variant (supported by the verifier) starts from 2P_t=2(Y^A_t+Y^B_t-1) plus the sum of x^a(Y^d_t(S)-1) over nonempty Q subsets and its transpose; all mixed cliques are counted twice. It can use every rectangle moment rather than just b=1. Both current certificates are one-sided; no symmetric certificate is claimed here.

## Exact support calculation

Fix ell and integer multipliers lambda(a,b,r,t), allowed to depend on j. A Q subset of size a and survival p has local scalar contribution

    sum_{t<=p} binom(h,t) ell dot res(x^(a+t) Y^d_t)
      + sum_{b,r<=p,t} lambda(a,b,r,t) binom(d_t,b).

The K singleton has only the negative multiplier terms. In the symmetric version replace Y^d by Y^d-1 in the first term, apply the transpose to all K subsets, and double the pure terms.

For each opposite size chain U, any common-neighbor trajectory satisfies

    max(0,d_(t-1)-(U_(t-1)-U_t)) <= d_t <= min(d_(t-1),U_t).

The base cap gives a+d_t<=12 throughout, and if t<=p the mark clique gives a+d_t<=12-t. If E is K_{k,l}-free with k on Q, then a>=k implies d_t<l, with the transpose for K. These are all necessary conditions, not sufficient conditions on a family of trajectories. A local max-plus recurrence over d=0,...,12 maximizes the additive objective subject to these exact transition constraints; its initial state contains every permitted d_0. There are exactly binom(A_p,a)-binom(A_(p+1),a) Q subsets of each survival class, with A_(j+1)=0, and similarly for K. Maximizing each separately, multiplying by these counts, and adding the pure term gives an upper bound on the actual augmented objective. The rectangle terms cancel exactly on every real graph. Enumerate all permitted nested size chains, so the maximum of these bounds is a rigorous upper bound uniformly over graphs. It need not be attained.

## Frozen certificate and exact replay

Work in Z[x]/(x^4+3x^2+1), using multiplication by x: (c0,c1,c2,c3) maps to (-c3,c0,c1-3c3,c2). The [Python 3 integer-only verifier](../sims/golden-subset-moments-agent8.py) reads the [literal certificate](../sims/golden-subset-moments-agent8.txt), computes all integer local DPs and all nested size chains, and rejects any nonnegative maximum. The coefficient search was numerical; the check uses only unbounded Python integers and complete explicit loops.

| q | forbidden biclique (Q,K) | j | size chains | strict upper bound |
|---:|---|---:|---:|---:|
|7|(2,3)|1|84|-199364|
|7|(2,3)|2|2079|-199407|
|7|(2,3)|3|26250|-14307|
|7|(2,3)|4|207900|-199118|
|8|(2,3)|1|96|-199834|
|8|(2,3)|2|2695|-199829|
|8|(2,3)|3|38500|-100872|

For each q the same ell is used for all j: q=7 uses (-10000000,1740266,3923704,-717530), and q=8 uses (-10000000,2794637,3893138,-1106862), so averaging proves the stated contradiction. Both an independent local C++ integer implementation (within this identity) and the Python implementation obtained these exact maxima. Replay from the problem directory:

    python3 sims/golden-subset-moments-agent8.py sims/golden-subset-moments-agent8.txt

The result is a strict necessary structural restriction only. It does not exclude arbitrary E, close either q geometry, improve the unrestricted interval 23–27, or count a new original question. Independent persistent-identity review and scoped novelty remain pending.
