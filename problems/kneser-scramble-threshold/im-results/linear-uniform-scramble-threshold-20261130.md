# Linear sufficient saturation threshold for Kneser scramble number

**Date:** 2026-11-30. **Status:** candidate partial resolution of Ballinas–Caine–Hopkins–Rivera Laboy, arXiv:2609.00258v2, Question 6.1. Independent review and latest-version novelty assessment pending. This is a separate, unleased contribution for the active Issue #282 owner; no identity or issue claim is asserted.

## Results

For every integer k>=2 and n>=4k,
\[
\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))
=\binom{n-1}{k}.
\]
Thus a linear sufficient threshold exists, improving the quadratic edge-scramble threshold. If a single sharp cutoff exists as asked in Question 6.1, its order of growth is necessarily linear, because its domain begins at n>2k.

Furthermore, equality holds for KG(10,3) and KG(11,3), although the uniform edge scramble cannot reach this value in either case. Consequently the edge-scramble saturation threshold is not the true saturation threshold. These examples do not disprove the existence of some other sharp cutoff; the exact optimal cutoff and its strict-below clause remain unresolved.

## 1. Uniform scrambles and a general component lemma

Write N=binom(n,k), d=binom(n-k,k), alpha=binom(n-1,k-1), beta=binom(n-k-1,k-1), B=binom(2k,k)/2, and g=d-binom(n-k-2,k-2). Assume k>=2 and n>2k. Use the usual conventions for Kneser vertices (k-subsets of [n], adjacent iff disjoint).

Let S_m have as eggs every connected m-vertex subset of KG(n,k). A vertex set F is egg-free if and only if every connected component of its induced graph has at most m-1 vertices: any connected graph with at least m vertices has a connected m-vertex subset, obtained by growing a spanning tree. Therefore its hitting number is N minus the maximum size of such an F. By the star construction h(S_m)<=N-alpha for m>=2.

**Component lemma.** If r>=1 is an integer and rB<beta, then any family F with induced components of size at most r has |F|<=alpha.

Proof. Suppose |F|>=alpha+1. Select an edge A_i,B_i from each nontrivial component, i=1,...,t. These endpoints are disjoint k-sets. Vertices of different components are nonadjacent, hence every endpoint from component i intersects every endpoint from component j for i!=j. The 2t ordered set pairs (A_i,B_i) and (B_i,A_i) form a Bollobas set-pair system: the first member is disjoint from the second of its own pair and meets the second of every different pair, including its reversal. A uniformly random ordering of [n] puts every element of the first set before every element of the second with probability 1/binom(2k,k). For two different ordered pairs those events are mutually exclusive: choose x in the first set of pair 1 and second of pair 2, and y in the first set of pair 2 and second of pair 1; the events require x<y and y<x. Thus 2t<=binom(2k,k), or t<=B.

Let F0 be the singleton components. Then F0 is intersecting, and
\[
|F_0|\ge |F|-rt\ge\alpha+1-rB\ge\alpha-\beta+2.
\]
Hilton–Milner's theorem bounds every intersecting k-uniform family not contained in a star by alpha-beta+1 for n>2k and k>=2 (for k=2, this is the elementary triangle bound). Hence F0 is contained in the star at some x. Every k-set A not containing x is disjoint from exactly beta members of that full star. Since F0 omits at most beta-2 members of the star, at least one of those beta members belongs to F0. Thus any A in F outside the star would have an edge to a singleton component, contradiction. So F lies in the star and has at most alpha vertices. QED.

Consequently, if (m-1)B<beta then h(S_m)=N-alpha. For m=2 this equality also follows directly from Erdos–Ko–Rado, without the component-lemma condition.

## 2. A spectral egg-cut certificate

The largest nontrivial eigenvalue of the Kneser adjacency matrix is theta=binom(n-k-2,k-2), as follows from the usual eigenvalues (-1)^i binom(n-k-i,k-i) (see also the filtration proof in optimal-threshold-agent1.md). For any vertex subset U of size s, decompose its indicator into its constant and orthogonal parts. The Rayleigh quotient on the latter gives
\[
|\partial U|\ge (d-\theta)s(1-s/N)=gs(1-s/N).
\]
In an S_m egg-cut both sides of the partition contain at least m vertices. Taking the smaller side gives m<=s<=N/2, where s(1-s/N) is increasing. Hence
\[
e(S_m)\ge gm(1-m/N)
\qquad (2\le m\le N/2).
\]
In particular, the exact integer test
\[
gm(N-m)\ge N(N-\alpha)
\]
together with (m-1)B<beta certifies saturation. The hitting-number condition can also be supplied by any other valid extremal-family theorem.

To see equality, recall sn<=gon and the general vertex-cover upper bound gon<=N-alpha. For the latter, put one chip on each vertex outside a maximum independent set. A target in that set receives d chips by firing every other vertex once, since all its neighbors initially have a chip; all other vertices stay nonnegative. Thus the divisor has rank at least one.

## 3. Uniform bound n>=4k

The following sufficient condition is convenient:
\[
\beta g > 2NB.
\tag{1}
\]
Indeed, set m=ceil(2N/g). Then (m-1)B<2NB/g<beta. In our range n>=4k, k>=2, we have N>=28 and g>=14: d>=binom(3k,k)>=15 and theta/d=k(k-1)/((n-k)(n-k-1))<1/9, so g> (8/9)d >= 40/3, hence g>=14. Therefore 2<=m<=N/2 (using m<=2N/g+1), and gm(1-m/N)>=gm/2>=N>N-alpha. The component lemma and spectral certificate apply.

For fixed k, the left-to-right ratio R(n,k)=beta*g/(2NB) of (1) is increasing in n: beta increases, d/N=prod_{i=0}^{k-1}(n-k-i)/(n-i) increases, and g/d=1-k(k-1)/((n-k)(n-k-1)) increases. It suffices to check (1) at n=4k.

At that point,
\[
R(4k,k)=\frac{8k-2}{3(9k-3)}
\frac{(3k)!^3 k!}{(2k)!^3(4k)!}.
\]
This is increasing with k>=1. To verify, cancel factorials from the consecutive ratio; the inequality R(4(k+1),k+1)>R(4k,k) is equivalent to
\[
27(3k+1)^3(3k+2)^3(8k+6)(9k-3)>
32(2k+1)^3(4k+1)(4k+2)(4k+3)(9k+6)(8k-2).
\]
With x=k-1, the difference expands to
\[
237528x^8+2711778x^7+13317246x^6+36642378x^5+
61534242x^4+64179756x^3+40185072x^2+13556160x+1814400,
\]
which is positive for x>=0. At k=8 the numerator and denominator of R before cancellation are 162013964706 and 135370521000, respectively. Thus (1) holds for every k>=8 and n>=4k.

For k=2,...,7, the following finite exact certificates close the remaining cases. The final column is the first checked n at which (1) holds; by monotonicity it holds thereafter. Entries (n,m) are direct certificates from Section 2; m=2 uses EKR, m=3 may use Gerbner et al. as in Section 4, and all other entries use the component lemma.

| k | (n,m) for exceptions to (1) | (1) starts |
|---:|:---|---:|
| 2 | (8,2),(9,2),(10,2),(11,2),(12,2) | 13 |
| 3 | (12,3),(13,2),(14,2) | 15 |
| 4 | (16,5),(17,3) | 18 |
| 5 | (20,8) | 21 |
| 6 | (24,14) | 25 |
| 7 | (28,23) | 29 |

Each entry satisfies the integer egg-cut inequality and its hitting-number hypothesis. The complete finite certificate is reproduced below; no enumeration of graphs or approximate numerical calculation is needed. This finishes n>=4k.

## 4. Explicit counterexamples to the edge cutoff

Gerbner, Lemons, Palmer, Patkos and Szecsi, *Almost intersecting families of sets* (SIAM J. Discrete Math., 2012, DOI 10.1137/120878744), prove that a family of k-sets in which each member is disjoint from at most one other member has size at most alpha for k>=3, n>=2k+2. The statement is also reproduced in Frankl and Kupavskii, *Almost intersecting families*, arXiv:2004.08714, Theorem 1.3. Apply this to egg-free sets for S_3: absence of a connected triple is equivalent to induced maximum degree at most one. Thus h(S_3)=N-alpha.

For (n,k)=(10,3), we have N=120, d=35, g=30, alpha=36. The certificate is 3g(N-3)=10530>=10080=N(N-alpha). Consequently sn=gon=84, but the egg-cut of the uniform edge scramble is at most 2d-2=68<84 (cut off an adjacent pair; the complement contains edges).

For (n,k)=(11,3), we have N=165, d=56, g=50, alpha=45, and 3g(N-3)=24300>=19800=N(N-alpha). Consequently sn=gon=120, but the edge scramble egg-cut is at most 110<120. Both parameters are below the edge cutoff f_E(3)=12.

## 5. Exact arithmetic reproduction

Python 3 standard library:

~~~python
from math import comb

def values(n, k):
    N = comb(n, k)
    alpha = comb(n-1, k-1)
    beta = comb(n-k-1, k-1)
    B = comb(2*k, k)//2
    g = comb(n-k, k)-comb(n-k-2, k-2)
    return N, alpha, beta, B, g

rows = {
    2: (13, [2,2,2,2,2]),
    3: (15, [3,2,2]),
    4: (18, [5,3]),
    5: (21, [8]),
    6: (25, [14]),
    7: (29, [23]),
}
for k, (end, ms) in rows.items():
    assert len(ms) == end-4*k
    N,a,b,B,g = values(end,k)
    assert b*g > 2*N*B
    for n,m in enumerate(ms,4*k):
        N,a,b,B,g = values(n,k)
        assert 2<=m<=N//2
        assert g*m*(N-m)>=N*(N-a)
        assert m==2 or (m==3 and k>=3 and n>=2*k+2) or (m-1)*B<b
for n in (10,11):
    k,m=3,3
    N,a,b,B,g=values(n,k)
    assert g*m*(N-m)>=N*(N-a)
    assert 2*(comb(n-k,k)-1)<N-a
N,a,b,B,g=values(32,8)
assert b*g==162013964706 and 2*N*B==135370521000
assert b*g>2*N*B
print("All finite certificates passed.")
~~~

The analytic argument, not the finite checks, handles the infinite range.

## 6. Source, scope and next questions

- Ballinas et al., [arXiv:2609.00258v2](https://arxiv.org/abs/2609.00258v2), Section 6, Question 6.1, asks for an optimal saturation function with equality above and strict inequality below. The accessible v2 PDF mirror (https://borowiecki.dev/pdf/2609.00258) confirms both clauses. A latest-version check is still needed. The v2 question does not identify the edge threshold as a conjectured true threshold; that identification was a proposed research route, not a quoted source claim.
- The classical Hilton–Milner bound is cited in [Frankl–Kupavskii, arXiv:2004.08714](https://arxiv.org/abs/2004.08714), Theorem 1.4. Gerbner et al.'s result appears there as Theorem 1.3; its k=2 small-order exception is avoided above.
- Related maximum-degree supersaturation results by Chau, Ellis, Friedgut and Lifshitz, [arXiv:2312.06370](https://arxiv.org/abs/2312.06370), also suggest larger uniform eggs. The present proof uses component structure and the elementary set-pairs argument instead. This is not a comprehensive novelty review.

The main advance is a linear sufficient cutoff 4k and rigorous small counterexamples to edge-threshold identification. It does not determine the sharp cutoff, monotonicity of actual scramble saturation for all n, or the strict-below range. No increment to the repository's verified distinct-solution count is warranted. A next step is to optimize the exact certificate, or sharpen the bound on small nontrivial components in families of size above alpha near n=3k.
