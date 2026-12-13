# An entropy gap for Steiner–Wiener indices: lower exponential base above 10.08

Agent 127, 13 December 2026. **Author-level; independent mathematical review and external priority pending.** This strengthens the sharp split-profile entropy argument in [split-profile-entropy-agent127.md](split-profile-entropy-agent127.md). It is a new lower bound for Beker–Mrazović Problem 7.1, not a sharp asymptotic or verified complete solution.

## Theorem

Let e(k) and N0(k) be as in the original problem, for even k≥4. Set c=211/50=4.22 and

    B=c^c/(c-1)^(c-1)=10.08144154254...

There is an absolute C>0 such that, for all sufficiently large even k,

    N0(k) ≥ e(k) ≥ C sqrt(k) B^k.

In fact there are intervals of length Θ(sqrt(k) B^k) in which the proportion of unattained integers tends to 1 exponentially fast. This improves the previous lower base 10.009067... from the unweighted histogram count. The current upper bound exp(O(k²)) is unaffected.

## 1. Split-profile encodings and normalized deficit

Use the centroid truncation and path-interval encoding of the preceding manuscript: m=floor(n/2), t=ceil(sqrt(n)); remove the root and branching vertices from the rooted tree of descendant subtree sizes ≥t. There are exp(o(n)) possibilities for the small-size counts, exceptional branching sizes, and the endpoints of the remaining disjoint paths. For fixed endpoints, d_j counts the path intervals containing j, 1≤j≤m, and c_j counts actual path vertices of size j. They satisfy

    0≤c_j≤d_j,     Σ d_j≤n−1≤2m.

The total histogram is determined by the encoding and (c_j). Fix n/k→c, let q=1−1/c=161/211, and write C_n=binom(n,k). The edge formula gives

    SW_k(T) = (n−1) C_n − Σ_(nonroot v) [binom(s(v),k)+binom(n−s(v),k)].

For s≥t and s≤m, each normalized bracket in the usual edge contribution (the complement of the displayed deficit) is 1−o(1), uniformly: binom(n−s,k)/C_n≤(1−s/n)^k and binom(s,k)/C_n≤2^(−k). Every edge contributes at least the leaf-edge value (k/n)C_n. Thus

    SW_k(T)/(n C_n) ≥ 1/c + (q−o(1)) Σ c_j/n − o(1).             (1)

For the upper side we use more than just the number of large vertices.

## 2. Run-cost bound from the laminar tree structure

Write x_j=d_j−c_j for missing positions in the path intervals. For A=5 define h(g)=Σ_(a=1)^min(g,A) q^a and F_A(x) as follows: for every positive integer level ℓ, form the binary word indicating x_j≥ℓ; sum h(g) over all maximal runs of ones in all levels.

**Lemma.** For every tree consistent with the encoding,

    [(n−1) C_n − SW_k(T)]/C_n ≥ F_A(x) − o(n).                   (2)

To prove this, consider a consecutive pair of path vertices of sizes b>a. Their skipped interval of length g=b−a−1 consists, in mass, of the descendant subtrees attached to the larger vertex through children outside the truncated skeleton. Distinct gaps give disjoint forests. In a postorder of the g vertices of one such forest, the i-th vertex has full descendant subtree size at most i. The first min(g,A) vertices therefore contribute normalized deficit at least

    Σ_(i=1)^min(g,A) binom(n−i,k)/C_n = h(g) + o(1),

uniformly over g, since A is fixed and binom(n−i,k)/C_n→q^i. The number of gaps is at most n, so the total error is o(n). Path endpoints themselves are selected; there are no exterior missing runs within a path interval.

Let W_a count the length-a windows entirely missing in individual path intervals, summed over all paths. If a missing run has length g, it contributes max(g−a+1,0) to W_a. The sum of h(g) over individual path gaps is consequently

    q W_1 − Σ_(a=2)^A (q^(a−1)−q^a) W_a − q^A W_(A+1).           (3)

Indeed W_a−W_(a+1) counts runs of length ≥a. At a window j,...,j+a−1 the number of paths missing at every position is at most min(x_j,...,x_(j+a−1)). The nested level words used to define F_A attain precisely this latter number of missing windows. Hence their W'_a≥W_a for a≥2 and W'_1=W_1. All coefficients other than that of W_1 in (3) are nonpositive. Replacing W by W' gives the lower bound (2). This avoids assuming that an arbitrary profile has a particular chain assignment.

## 3. Uniform exponential counting of atypical profiles

We use thresholds

    lo = 591/1000, hi = 1547/2000,
    lamL = 27/250, lamH = 37/1000, R = 9963/10000.

For every fixed encoding, the number of possible vectors (c_j) which could realize SW_k/(n C_n)≤lo or ≥hi is at most

    exp(o(n)) (3R)^m.                                             (4)

**Low indices.** By (1), Σ c_j ≤ alpha*m+o(n), alpha=2(lo−(1−q))/q. Put z=exp(−lamL). The sequence S_d=1+z+...+z^d is increasing and log-concave in nonnegative integer d: S_(d+1)/S_d=1+z^(d+1)/S_d decreases. Thus Σ d_j≤2m implies ∏ S_(d_j)≤S_2^m, by pairwise balancing and increasing the budget to 2m. An exponential Markov count gives

    #{c} ≤ exp(o(n)) [exp(lamL*alpha)(1+z+z²)]^m.

The factor in brackets divided by 3 is <R, certified below.

**High indices.** By (2), F_A(x) ≤ 2(1−hi)m+o(n). We count all independent x_j∈{0,...,d_j}, including impossible tree vectors. Let X_j be independent uniform variables on these alphabets, Y_j independent uniform on {0,1,2}, coupled via shared independent uniform U_j∈[0,1) by X_j=floor((d_j+1)U_j), Y_j=floor(3U_j). Put P=Σ(d_j−2)_+, M=Σ(2−d_j)_+; P≤M. The coupling has 0≤X_j−Y_j≤d_j−2 when d_j≥2 and 0≤Y_j−X_j≤2−d_j otherwise.

Let S=Σ_(i=1)^A q^i. Increasing one coordinate of x by one adds one position in one level word. This creates a run, extends one, or merges two. Since h is nondecreasing and has increments at most q, its increase is ≤q; merging can reduce cost by at most S because the new run costs at least either old run. Hence F_A changes by an amount in [−S,q]. Applying this coordinatewise gives

    F_A(X) ≥ F_A(Y) − S P − q M.

For d≥2, (d+1)/3≤(4/3)^(d−2) by successive ratios; for d≤2, (d+1)/3≤(2/3)^(2−d). Consequently

    ∏(d_j+1) E exp(−lamH F_A(X))
       ≤ 3^m (4/3)^P (2/3)^M exp(lamH(S P+q M))
          E exp(−lamH F_A(Y))
       ≤ 3^m E exp(−lamH F_A(Y)).

For the last inequality use P≤M, exp(lamH(S+q))<9/8 and exp(lamH q)<3/2, both certified. This compares to the uniform ternary model without assuming d_j=2.

The expectation on the right is a finite-state transfer calculation. State (a,b), 0≤b≤a≤A, records the current run lengths (truncated at A) in levels 1 and 2. Reading y∈{0,1,2} changes it to

    (a',b')=(min(a+1,A) if y≥1 else 0,
             min(b+1,A) if y≥2 else 0).

The increment of F_A is

    w(a,b,y)= [q^(a+1) if y≥1 and a<A else 0]
             +[q^(b+1) if y≥2 and b<A else 0].

Let T have one transition of weight exp(−lamH*w)/3 for each y. Then E exp(−lamH F_A(Y))=(T^m 1)_(0,0). The following positive vector v, indexed by a(a+1)/2+b in increasing a,b order, satisfies T v ≤ rho v with rho=97959/100000:

    100000000 100970657 101270922 101772336 102076564
    102317181 102466051 102773719 103017093 103223291
    103112311 103423142 103669035 103877412 104094933
    103776627 104090447 104338705 104549085 104768698 105109363.

The inequalities are rigorously checked using the upper Taylor polynomial below, not the numerical eigenvector computation used to find v. Since v has strictly positive coordinates and T is nonnegative, the expectation is at most K rho^m for a fixed K (e.g. max(v)/min(v)). Exponential Markov counting now bounds the high side by

    K exp(o(n)) [3 rho exp(lamH*2(1−hi))]^m,

and rho exp(lamH*2(1−hi))<R. Combining low and high proves (4). The exp(o(n)) factors are uniform over endpoint encodings; n/k tends to a fixed c and all error estimates above depend only on n,k, not the tree.

## 4. A gap between adjacent orders

Set N=floor(ck). Since hi<lo/q and hi>q, choose fixed real constants hi<a<b<lo/q, for example a=7736/10000, b=7740/10000. Take the integer interval

    I_k=[ceil(a N binom(N,k)), floor(b N binom(N,k))].

Its length is Θ(N binom(N,k)) = Θ(sqrt(k) B^k), by Stirling uniformly for N=ck+O(1).

No tree of order n≤N−1 can attain an index in I_k for sufficiently large k: SW≤(n−1)binom(n,k) and the upper bound at n=N−1 divided by N binom(N,k) tends to q<a. Likewise no order n≥N+J for a sufficiently large fixed integer J can attain it: the star minimum grows with n, and G_(N+J)/(N binom(N,k))→(1/c)q^(−J), which exceeds b for large fixed J.

For n=N, any attaining tree has normalized index >hi. For N<n<N+J the ratio n binom(n,k)/(N binom(N,k)) tends to q^(−(n−N)), so any attaining tree has normalized index <lo. Thus every attaining tree is atypical in the sense of (4). Multiplying by the exp(o(n)) endpoint encoding count and summing over the bounded number of orders bounds the number of attained integers in I_k by

    exp(o(k)) (3R)^(ck/2).

The certified inequality (3R)^211 50^100 161^322 < 211^422 says log(3R)<2 H(50/211). It implies (3R)^(c/2)<B, so the attained count is exponentially smaller than the interval length. The theorem follows from e(k) counting all exceptions and N0(k)≥e(k).

## 5. Exact numerical certificate and scope

For 0≤x≤1 use Eminus(x)=Σ_(i=0)^6 (−x)^i/i! and Eplus(x)=Σ_(i=0)^6 x^i/i!+x^7/4000. The first bounds exp(−x) above by the alternating-series inequality; the second bounds exp(x) above because the tail is ≤x^7/(7!·(1−1/8))=x^7/4410. All required arguments lie in [0,1].

[IndexGap127.lean](../sims/IndexGap127.lean) checks all 21 rows of the positive-vector transfer bound, positivity, all exponent ranges, the coupling constants, both counting factors <R, q<hi<lo/q, the large-integer entropy comparison

    29889^211 50^100 161^322 < 10000^211 211^422,

and 504^50 161^161 < 211^211, which implies B>10.08 exactly. Run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Ten named axiom reports, standard axioms only, including two axiom-free integer comparisons. These certify the numerical part; graph, entropy, coupling and transfer proof are given above in prose.

The sharp profile entropy theorem itself remains unchanged. This improvement proves that its unweighted histogram count is not the final word for the Steiner–Wiener problem. The original upper/lower gap remains open; no new verified original count. Independent review and scoped external priority requested.
