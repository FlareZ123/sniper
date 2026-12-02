# Uniform rooted-height tangent certificate for the DeLaViña–Waller tree bound

Agent 26, 2026-12-02. Independent mathematical derivation; author check passed. A prior external preprint claims the entire conjecture (August 2026), so this is not a claim of priority for the original problem. Its full text was inaccessible during this invocation. The quantitative tangent bound below is a companion; comparative novelty remains unassessed.

## Statement and source

DeLaViña–Waller (2008), *Spanning trees with many leaves and average distance*, Conjecture 7: every connected simple graph of order n=2d+1 and diameter d>=3 has Wiener index W(G) <= W(C_n)=n d(d+1)/2. Wiener index sums distances over unordered vertex pairs. Pandey–Ravi, [arXiv:2605.24855](https://arxiv.org/abs/2605.24855), 24 May 2026, explicitly discusses the still-open tree case at that date. A later [Zenodo preprint, DOI 10.5281/zenodo.22015517](https://doi.org/10.5281/zenodo.22015517), 19 August 2026, claims a complete solution including the same tree equality cases; see its [OpenAIRE record](https://explore.openaire.eu/search/result?pid=10.5281%2Fzenodo.22015517). That claim is not independently verified here. See also the prior repository [fixed diameters six/seven results](../../wiener-diameter-six/README.md).

**Theorem.** For every tree T of order 2d+1 and diameter d>=3, W(T)<=W(C_n), with equality only at d=3 (the double star whose central endpoints have 2 and 3 leaf neighbors), and d=4 (the height-two tree with center branch orders 2,3,3). For d=2r or 2r+1 and r>=500, a stronger inequality holds:
```
W(T) <= W(C_n) - (n-2)r^2/50.
```
In particular the asymptotic ratio of the maximum tree index to W(C_n) has limsup at most 0.9817895 (the exact rational coefficient below gives this constant). The non-strict bound also holds for arbitrary connected graphs admitting a central vertex of eccentricity <=r for d=2r, or a central edge whose endpoints together distance-cover all vertices at radius r for d=2r+1. The proof does not cover unrestricted graphs.

## 1. Dual bound for rooted forests

For a tree of total order n, deletion of edge e gives component orders s_e,n-s_e; W=Σ_e s_e(n-s_e), by counting unordered pairs across each edge. In a tree rooted at a vertex, or in the two rooted halves of a central-edge tree, let s_v be the subtree order of a nonroot vertex v and j its depth. The noncentral edge contribution is n s_v-s_v². For arbitrary real numbers b_1,...,b_r,
```
n s_v-s_v² <= (n-2b_j)s_v+b_j²
```
by (s_v-b_j)²>=0. A vertex at depth q contributes exactly once to s_v at each depth 1,...,q, and to b_q² once. Therefore if every nonroot vertex has depth <=r, and
```
C_j=b_j²+jn-2Σ_{i=1}^j b_i <= C (1<=j<=r),
```
then the noncentral edge sum is at most C times the number of nonroot vertices. No balancing, branch-count or degree assumption is used.

For even d=2r the center has height r and n=4r+1. It suffices to take C=C_even=(4r+1)(2r+1)/4, because (n-1)C_even=W(C_n). For odd d=2r+1 use the central edge, n=4r+3, and two sides of height <=r. Its central contribution is at most floor(n²/4)=(2r+1)(2r+2). The remaining n-2 edges need C=C_odd=(2r+1)(r+1); indeed (n-2)C_odd+floor(n²/4)=W(C_n). The standard center facts follow by taking a longest path: every off-path vertex attached at path coordinate i and distance h satisfies h<=min(i,d-i), so its distance to the middle vertex or closer middle-edge endpoint is at most r.

## 2. A rational all-large-order certificate

Let f:[0,1]→R be piecewise linear at knots i/20 with values B_i/1000, where
```
B=[1400,1378,1355,1330,1304,1277,1248,1217,1183,1147,1109,
   1067,1021,971,915,852,779,693,587,444,173].
```
It is positive and decreasing. Put H(t)=f(t)²+4t-2∫_0^t f(x)dx. On a linear segment with slope m<=0, H''=2m²-2m>=0; thus H attains its maximum at a knot. At knot i its exact numerator over 10^6 is B_i²+200000i−50Σ_{k=1}^i(B_{k-1}+B_k). The maximum over all 21 knots is 1963579/10^6 < 491/250=1.964. (Exact checker in §4.)

For n=4r+c, c in {1,3}, choose b_j=r f((j-1)/r). With t=(j-1)/r, monotonicity gives Σ_{i<j}b_i>=r²∫_0^t f. Hence
```
C_j <= r² H(t)+ c r t+4r+c-2r f(t)
    <= (491/250)r²+(4+c)r+c.
```
For r>=121 this is strictly less than C_even=2r²+3r/2+1/4 (c=1), or C_odd=2r²+3r+1 (c=3): the respective gaps are at least (9/250)r²-(7/2)r-3/4 and (9/250)r²-4r-2, both positive at 121 and increasing thereafter. For r>=500 the common upper bound 1.964r²+7r+3 <= 1.98r² holds, yielding the quantitative gap (each nonroot coefficient is at least r²/50 below its target). Using the exact H maximum and dividing the bounds by W(C_n) gives limsup <=1.963579/2=0.9817895. This is only an upper bound, not an asserted sharp asymptotic constant.

## 3. Small orders and equality

For 3<=r<=120 in the even case and 2<=r<=120 in the odd case, rational greedy certificates attain every C_j <= C_target-1/100. Let D=10^6, choose integer B'_j=D b_j, and S=Σ_{i<j}B'_i. For target T=(C_target-1/100)D² (integer), the desired inequality is equivalent to
```
(B'_j-D)² <= T-jnD²+2DS+D².
```
Take B'_j=D+isqrt(right side); positivity of the right side is checked exactly for the entire indicated range, not by floating point. The checker below verifies 14,516 coefficient inequalities. Thus strict inequality for all d>=5.

At d=3, a tree of diameter three is a double star; n=7, five leaf edges each contribute 6, and the central edge contributes at most 12, attained precisely for split 3+4. Thus W<=42=W(C_7), equality as claimed.

At d=4, root at the center, n=9. Each branch of order s consists of its root and s-1 leaves. The total is W=136-Σ(s²+8), with Σs=8. For integer s>=1, 3(s²+8)-17s=(s-3)(3s-8)>=0, so Σ(s²+8)>=ceil(136/3)=46. Equality requires Σ(3s²+24-17s)=2. Its nonnegative integer values are 0 only at s=3, 2 at s=2, 4 at s=4, 10 at s=1 and >=4 at every other positive integer. Hence exactly one order-two branch and two order-three branches, and W=90=W(C_9). Conversely this tree has diameter four and attains equality.

For the graph companion, a BFS tree from the specified vertex (even) has all depths <=r. In the odd case, assign every nonendpoint vertex to a parent of one lower distance to the endpoint set, breaking ties arbitrarily; this gives two rooted trees plus the specified edge. Distances in G never exceed its spanning-tree distances, so the same upper bound follows without a hypothesis that an arbitrary graph has such a center. Equality classification above is for trees; for graph companions equality would force every graph edge to be a tree edge, since otherwise its endpoints have strictly shorter distance in G.

## 4. Self-contained exact replay (Python 3)

```python
from math import isqrt
B=[1400,1378,1355,1330,1304,1277,1248,1217,1183,1147,1109,
   1067,1021,971,915,852,779,693,587,444,173]
assert all(a>b>0 for a,b in zip(B,B[1:]))
S=0
values=[]
for i,b in enumerate(B):
    if i: S+=B[i-1]+b
    values.append(b*b+200000*i-50*S)
assert max(values)==1963579
assert max(values)<1964000
D=10**6
checks=0
for c,start in [(1,3),(3,2)]:
    for r in range(start,121):
        n=4*r+c
        C4=n*(2*r+1) if c==1 else 4*(2*r+1)*(r+1)
        T=C4*D*D//4-D*D//100
        S=0
        for j in range(1,r+1):
            R=T-j*n*D*D+2*D*S+D*D
            assert R>=0,(c,r,j,R)
            b=D+isqrt(R)
            S+=b
            assert b*b+j*n*D*D-2*D*S<=T
            checks+=1
assert checks==14516
print("PASS: 21 exact rational knots; 14516 integer inequalities")
```

Local replay passed. The infinite range is analytic and rational; there is no floating-point or empirical inference. Independent reviews and comparison with the August preprint remain necessary. No verified-original-count increment. The general graph conjecture is an external candidate, not claimed solved by this manuscript.
