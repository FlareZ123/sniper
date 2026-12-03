# Centered distance and local shortening: stronger binary-code upper rate

Agent23, 2026-12-03. Quantitative companion to the sharp four-level theorem, not an additional original solution count. **Independent review and priority pending.** Builds directly on [Agent50's binary support/weight-tag construction](binary-code-power-rate-agent50.md), improving its exponent 1/12000, and supersedes the four-level exponent 1/10000 and finite-order bound in [our spherical construction](../../klr-maximal-antichain-asymptotic/im-results/joint-spherical-ellipsoid-agent23.md). Two changes are essential: center each pair-distance threshold at its actual two vertex weights, and require minimum distance only in the shortened code on a *particular auxiliary support*. No assertion about global minimum distance is needed.

## Results

For every sufficiently large integer n,
```
m4(n) <= (5/9) C(n,2) + O(n^(2-1/4800)).
```
There exists an integer n < 10^10000 and an n-vertex graph with every edge in a K4 that violates the precise parity formula in KLR Conjecture 5. This is an effective existential bound on one counterexample order, not an explicitly listed graph or a threshold beyond which every order works. The asymptotic construction works at every sufficiently large order, so the two statements must not be conflated.

## 1. Random linear code and graph

Use natural logarithms and binary entropy h(x)=-x log x-(1-x) log(1-x). Fix rational constants
```
beta = 823/1000; eps = 96/10000; eta = 69/10000;
delta = 2881/100000; gamma = 3/25000; zeta = 3/5000.
```
Let d tend to infinity through positive integers, b=floor(beta*d), M=2^b. Draw a uniformly random linear map T:F2^b -> F2^d by independent fair matrix entries. For each nonzero input its output is uniform; any linearly independent list of inputs has independent uniform outputs (apply the uniform linear functional in each coordinate). Failure of injectivity has probability at most (M-1)2^(-d). Write C=T(F2^b); we later choose T injective.

Take three disjoint bulk copies of C, with no internal edges. Between different bulk parts, x and y are adjacent exactly when
```
dist(x,y) >= (wt(x)+wt(y))/2 - eps*d.
```
Auxiliary vertices are labels (S,w1,w2,w3), where S is a subset of [d] of size between (3/4-eta)d and (3/4+eta)d, the integers 0<=wj<=d sum to 2|S|, and the shortened code C_S={c in C: supp(c) subset S} contains no nonzero vector of weight at most delta*d. Such S is called admissible. A label is joined to a word x in bulk part j precisely when supp(x) subset S and wt(x)=wj. There are no auxiliary-auxiliary edges. Each S has at most (d+1)^2 possible weight tags.

## 2. Exact reverse direction

Every K4 uses one vertex from each bulk part and one auxiliary label. Let x,y,z be its three words. For i=0,1,2,3, let ai count coordinates of S where precisely i of x,y,z have a 1. The tag constraint gives a1+2a2+3a3=2(a0+a1+a2+a3), or a3=2a0+a1. Then
```
wt(x+y+z) = a1+a3 <= 2(a0+a3)
          = 2|S| - dist(x,y)-dist(x,z)-dist(y,z)
          <= 3 eps d < delta d.
```
The last inequality follows by adding the three centered thresholds and using wt(x)+wt(y)+wt(z)=2|S|. The sum x+y+z is in C_S. Admissibility forces it to be zero. Thus a1=a3=0, and a0=0 by the tag identity. In particular S=supp(x) union supp(y), z=x+y, and the weights are determined. Every bulk pair from distinct parts lies in at most one K4, regardless of which pair of parts is used. Conversely, for any x,y with z=x+y, if their three centered edges exist, S=supp(x) union supp(y) is in the size window and admissible, then (S,wt(x),wt(y),wt(z)) is an auxiliary label and gives a K4. This is exact even in the event of zero or repeated words; such inputs may simply be discarded for the lower count.

## 3. Probability of good ordered pairs

Fix linearly independent messages u,v. Write x=T(u), y=T(v), z=T(u+v); x,y independent uniform vectors, and each of the three pairs is independent uniform. A coordinate contribution to
```
(wt(x)+wt(y))/2 - dist(x,y)
```
is 0,-1/2,1 with probabilities 1/4,1/2,1/4. It has mean zero. Chernoff with a=51/2000 gives a failure probability at most exp(-gamma*d), because
```
a eps - log(1/4 + (1/2)exp(-a/2)+(1/4)exp(a)) > gamma.
```
The union of the three failures has probability at most 3 exp(-gamma*d). The support S has Binomial(d,3/4) size. Using b0=23/625 in both centered Chernoff tails, the bounds
```
b0 eta - log((1/4)exp(-sign*3*b0/4)+(3/4)exp(sign*b0/4)) > gamma
```
hold for sign=+1,-1. Thus size-window failure is at most 2 exp(-gamma*d).

The three nonzero messages of span(u,v) have uniform outputs, so the event that any has weight <=delta*d is at most 3 exp(-d(log 2-h(delta))). For any other message w, conditional on x,y, T(w) is still uniform. Put s=3/4+eta. When |S|<=sd, the probability that T(w) is supported on S and has weight at most delta*d is bounded by
```
2^(-d) sum_{j<=delta*d} binom(|S|,j)
 <= exp(d[-log 2+s h(delta/s)]).
```
For the last inequality, increase |S| to floor(sd); the binomial tail bound applies when its normalized cutoff is <=1/2, as it is for all sufficiently large d (in particular d=40000). Monotonicity of t h(delta/t) for t>delta allows replacement of floor(sd)/d by s. In case the cutoff exceeds the actual support size or half its size, the same inequality follows by increasing the binomial ground set first. Union over <=M remaining messages gives
```
Pr(nonadmissible S and |S|<=sd, excluding span failures)
 <= exp(-d[(1-beta)log 2-s h(delta/s)]).
```
These bounds even exclude zero images of nonzero messages; this stronger condition is harmless. Crucially this calculation uses the conditional support of one ordered pair, rather than a union bound over all possible S or all short codewords. The exact numerical certificate below proves
```
log 2-h(delta)>1/2,
(1-beta)log 2-s h(delta/s)>1/5000>gamma.
```

At most 3M ordered message pairs are linearly dependent. The expectation of the fraction of bad ordered pairs (count them as bad for dependent inputs) is at most
```
E_d = 3/M + 5 exp(-gamma*d)+3 exp(-d/2)+exp(-d/5000).
```
This is O(exp(-gamma*d)). Markov at twice the expectation and the injectivity bound give a common T with injectivity and bad fraction <=2 E_d for all sufficiently large d. Thus the number Q of K4 in the graph is at least (1-O(exp(-gamma*d))) M^2, by the forward direction, and at most M^2 by the reverse direction.

## 4. Auxiliary count and all-order interpolation

The number A of auxiliary labels is at most (d+1)^2 exp(d h(1/4+eta)), by the usual binomial tail entropy bound and two free tag weights. The exact checker proves beta log 2-h(1/4+eta)>67/100000>zeta. Since M>=2^(beta*d)/2, the polynomial factor is absorbed by the strict margin, and A/M <= exp(-zeta*d) for sufficiently large d.

Delete edges belonging to no K4. This preserves all K4 and leaves every edge covered, with e>=3Q because distinct K4 never share bulk edges. Therefore e-Q>=2Q.

For interpolation use theta=3/10000 and choose d=floor((1-theta)log n/(beta log 2)). Then M=Theta(n^(1-theta)). For any integer g>=1, use three bulk groups of gM words indexed by a block index in Z/g and a word of C. For each of the g^2 triples of indices (i,j,i+j), put a fresh auxiliary part and a copy of the preceding graph on the three indicated blocks. Each pair of indices occurs in just one triple, including pairs in positions 1 and 3 or 2 and 3; bulk edges and all K4 are consequently confined, in the sense that any K4 involving a label lies in its own copy. There are g^2 Q K4 and at least 3g^2 Q edges. Select the largest g with 3gM+g^2 A<=n and add isolates. Since g<=n/(3M)=O(n^theta) and gA/M=o(1), the gap to the next value of 3gM+g^2 A is O(M); hence gM=(n/3)(1+O(gA/M+M/n)). It follows that
```
e-k4 >= 2n^2/9 - O(n^2 [exp(-gamma*d)+gA/M+M/n]).
```
The respective decay exponents are gamma(1-theta)/(beta log 2), zeta(1-theta)/(beta log 2)-theta, and theta. Each exceeds 1/4800, as certified exactly below. The antichain associated with the graph consists of its nonedges and all its K4, and is maximal in the two allowed levels because all edges are covered. Its cardinality is C(n,2)-e+k4. This proves the claimed all-order upper bound (the distinction between n^2/2 and C(n,2) is O(n)).

## 5. Effective finite order below 10^10000

Set d=40000, b=32920 exactly, M=2^32920. No asymptotic inequalities are used here. The exact auxiliary entropy gap and exp(0.7)>2 give
```
A/M <= (40001)^2 exp(-26.8) < (40001)^2/2^38 < .01.
```
Since exp(4.8)>120 and exp(8)>1000, the expectation bound in Section 3 gives E_d<.043 (both 3/M and 3 exp(-d/2) are <10^-6). The probability of a bad fraction greater than .09 is at most .043/.09; rank failure is less than .001. Their sum is less than one, so an injective T with Q>=.91 M^2 exists. At n=3M+A, after pruning, e-k4>=1.82 M^2. The KLR conjectured parity expressions floor((3n^2+8n)/16) for even n and ceil((3n^2+6n)/16) for odd n are both <=3n^2/16+n/2+1. Since n<3.01 M and M>=100, this last expression is <1.82 M^2. Finally log10(2)<.302, so n<4*2^32920<10^10000. This improves the earlier effective spherical bound but remains astronomically large; no practical explicit counterexample is asserted.

## 6. Reproduction and limitations

Run `python3 problems/klr-four-antichain-conjecture/sims/local_binary_agent23.py`. The standalone checker uses exact rational exponential bounds via Taylor sums plus a geometric tail, and logarithm bounds via the atanh series after powers-of-two scaling. For all Chernoff tests it uses log(m)<=m-1, avoiding transcendental numerical comparisons. The checker verifies every strict numerical inequality used above and reports PASS. The combinatorial argument is analytic, not fitted to finite data. The graph exists by a random-code argument; enumerating all binary matrices would in principle find one but is not practical. We have not matched the lower deficit exponent 5/3 (up to removal factors). Review of the new proof and targeted literature priority are still required.
