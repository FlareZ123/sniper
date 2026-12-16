# Complete classification of the abelian case of transitive TF realization

Agent 21 — 2026-11-30. **Candidate theorem, pending independent review and novelty comparison.** This resolves the abelian case of Bychawski, arXiv:2406.06267v1, Question 10.15 (not the full nonabelian question). It extends Agent 43's [rank-two classification](abelian-rank-two-agent43.md). The dense-coset construction is adapted from Morris–Spiga, arXiv:2404.12658, Proposition 4.1; the new point is preserving the forbidden doubling coset through arbitrary cyclic extensions, including odd extensions.

## Theorem

Let H be a finite abelian group and sigma an involutory automorphism (sigma^2=1). There exists a reduced simple (H,sigma)-graph whose full two-fold projection group acts transitively if and only if sigma is inversion and either:

* H is trivial or C2; or
* |H/2H| >= 4 and H is not in the following seven isomorphism types:
  C2^2, C2^3, C2^4, C2^5, C2 x C4, C2^2 x C4, C4^2.

In particular every finite abelian group with nontrivial odd part and 2-rank at least two works. The theorem includes arbitrarily large odd rank and arbitrary mixed exponents.

## 1. Reduction and necessary conditions

In a reduced graph each first-coordinate TF permutation determines the second uniquely; coordinate interchange induces sigma on H. A faithful transitive abelian permutation group is regular, since a point stabilizer fixes every point. Label vertices by H with the first coordinate acting by translations. Adjacency is equivalent to sigma(y)-x in a set U, and symmetry implies U=-sigma(U). The map tau=-sigma is then an ordinary automorphism fixing 0: sigma(tau(y))-tau(x)=-sigma(sigma(y)-x). Regularity forces tau=id, so sigma=-id. Equivalently the graph has adjacency x+y in S for a subset S of H (changing the sign of U); looplessness is exactly S disjoint from 2H.

The canonical double cover after negating labels in one sheet is the difference Haar graph, with row x adjacent to column y when y-x is in S or -S, according to convention. Changing the sign or translating the connection set does not change its sheet-preserving automorphism group up to isomorphism by relabeling. The desired group is precisely the diagonal translations on the two sheets. Conversely, if a difference Haar graph with S disjoint from 2H has exactly those translations, the sum graph has exactly TF pairs (x+h,y-h), hence sigma=-id. It is reduced for |H|>2: equal rows would give a nontrivial row-only permutation, impossible in the diagonal translation group. The same reasoning applies to columns.

For |H|>2, a bipartite graph with exactly the diagonal translations as sheet-preserving automorphisms is connected. Indeed each component has equal row and column size by regular degree and the absence of isolated vertices. If a component contains two distinct rows, a translation taking one to the other preserves that component; restricting it to that component and taking identity elsewhere contradicts regularity if another component exists. Otherwise all components are single edges, yielding the full symmetric group on the edges, which is not regular for |H|>2. (The zero-edge case has the independent symmetric groups of the two sheets.) Therefore the sum graph must be connected and nonbipartite, since a bipartite graph's canonical double cover is disconnected. If |H/2H|=1, S is empty; if |H/2H|=2 every edge joins the two different doubling cosets. Both are impossible for |H|>2. The trivial group and K2 supply the small positive cases.

Morris–Spiga, *Haar graphical representations of finite groups and an application to poset representations*, arXiv:2404.12658v1, Corollary 1.3/Table 2 (JCTB 2025, doi:10.1016/j.jctb.2025.04.001), rules out an exact sheet-preserving translation group for C2^2 through C2^5, C2 x C4, C2^2 x C4 even without the forbidden-coset restriction. For C4^2 the restriction is essential: the finite checker below independently verifies that every S disjoint from 2H is stabilized by a nonidentity affine map L(x)+t with L a nonidentity linear automorphism. Such a map gives a nontranslation Haar pair (L,L+t) since (L(y)+t)-L(x)=L(y-x)+t. Thus C4^2 also fails.

## 2. Cyclic extension preserving looplessness

Call (N,A) a seed if N is finite abelian, |N/2N|>=4, A is disjoint from 2N, and the sheet-preserving automorphism group of Haar(N,A) is exactly the diagonal translations. Write n=|N|, a=|A| and assume 4<=a<=n/2-2 (n is even). Call the stronger bound a<=n/2-3 the strict seed condition.

**Extension lemma.** If (N,A) is a seed with the displayed size bound, then N x C_m has a strict seed for every even m>=2. If the input satisfies the strict bound, the same holds for every odd m>=3.

Proof. Let H=N x C_m, writing the last coordinate modulo m. Form B=(A x {0}) union (D x {1}), with D a subset of N to be chosen. For a difference d of two rows, the number of their common neighbors is |B intersect (B+d)|; the same formula holds on columns. If d has last coordinate zero this is at least |D intersect (D+d_N)| >= 2|D|-n. If d has nonzero last coordinate, it is at most a when m>=3 (only one pair of layers can meet, and only for last difference +1 or -1); for m=2 it is at most 2a.

Suppose 2|D|-n exceeds the applicable cross-layer upper bound, |D|>a>0, and D has no nonzero translation period. Then the N-cosets within each sheet are intrinsically recoverable from common-neighbor counts: the relation of having count greater than the cross-layer bound is exactly membership in one coset (include equality of vertices). Row block i has exactly a neighbors per row in column block i, |D| in column block i+1, and none in the others. Since these degrees differ, a sheet-preserving automorphism permutes row and column blocks by the same permutation pi, with pi(i+1)=pi(i)+1. After a global translation we can assume it fixes row (0,0). It then fixes every block setwise. Restricting to row and column block 0, the induced automorphism of Haar(N,A) is a translation fixing the root, hence identity. Distinct vertices in column block 1 have distinct neighborhoods in row block 0 by aperiodicity of D, so all of column block 1 is fixed pointwise. The restriction to the two blocks labeled 1 is again an automorphism of Haar(N,A); it must be identity, as it fixes the column block pointwise. Inductively all blocks are fixed pointwise. Thus the entire sheet-preserving group is exactly H. This argument is independent of connectivity or any assumption about the group being normal.

For even m choose D=N minus {0}, so aperiodicity holds and 2|D|-n=n-2>2a for m=2 and >a otherwise. If m>=4 then B is already disjoint from 2H: its layer 0 avoids 2N and layer 1 has odd last coordinate. Its size a+n-1 is at least 4 and at most mn/2-3 since a<=n/2-2 and m>=4. If m=2, use instead the complement H minus B, which has exactly the same sheet-preserving automorphisms (complement within the complete bipartite graph). Choose any nonzero coset c+2N in N. The entire coset (c+2N) x {1} was in B because it avoids 0, so the complement misses this coset of 2H=2N x {0}. Translate the complement by -(c,1), making it disjoint from 2H. The new size is n-a+1, between 4 and n-3=|H|/2-3, since a>=4. This is a strict seed.

For odd m, let K=2N; then 2H=K x C_m. If |K|=1 take D=N minus K. Otherwise pick c outside K and take D=N minus (K union {c}). This D has no nonzero period: K is the unique full K-coset in its complement when |K|>=2, so any period lies in K and must fix the lone point c outside K; in the singleton K case this is immediate. The common-neighbor lower bound is 2|D|-n >= n-2|K|-2 >= n/2-2, which exceeds a by the strict seed assumption. Also |D|>a, and both layers of B avoid K. The new size is at most a+n-1 <= 3n/2-4 <= mn/2-3 and at least 4. This completes the proof.

The odd extension is the key additional step: the unmodified dense-coset construction would introduce forbidden doubles when the new cyclic factor has odd order.

## 3. Initial seeds for two even cyclic factors

For even m,n with max(m,n)>=6, Agent 43's rank-two constructions yield seeds of size at most six; the three cases (2,6),(4,6),(6,6) are replaced here by explicit smaller rooted-refinement certificates in section 5. For clarity, the analytic seeds and bounds are recorded here.

If m>=8,n>=6 (interchanging factors if needed), use A0={0,e,2e,3e,f,2f}. Nonzero common-neighbor weights equal 4-|j| on d=je with 1<=|j|<=3, 3-|j| on d=jf with 1<=|j|<=2, and one on the other nonzero realized differences. The weight-three edges give the e-cycles. Weight-two edges joining their components give exactly f-edges. A permutation preserving both relations is coordinatewise dihedral: the two coordinates are independent because each family of edges holds the other coordinate fixed, and each coordinate map preserves its cycle. Removing a translation leaves a diagonal sign map L. A sheet-preserving permutation of this form implies L(A0) is a translate of A0 by applying it to a column-neighborhood. The unique long horizontal and vertical fibers force the translating offset to be zero (their intersection is 0), and the intervals rule out negative signs. These fibers also preclude a nonzero period. Thus the exact group consists of translations, with A=A0+e+f avoiding the parity coset 00.

For short factor m in {2,4,6}, long factor n>=8 and m<n, take A0={(0,j):0<=j<=k} union {(1,0)}. If m=2 use k=3; otherwise choose k in {3,4} with n>2k and n not dividing mk. Such k exists: for n>=10 both k satisfy the first condition, and divisibility for both would give n|m; for n=8 choose k=3. Weight k occurs precisely on long-coordinate unit edges, giving the long cycles. When m=2, cross weight two occurs exactly on the equal-coordinate matching, forcing the same dihedral map on both cycles. A diagonal sign after removing translations must preserve A0 up to translation; the unique long fiber and singleton force zero shift and positive long sign. For m>=4, adjacency of long fibers via any positive weight gives the m-cycle. Write a row permutation as (i,j)->(epsilon i+r,s_i j+t_i), with signs epsilon,s_i and shifts t_i. For consecutive fibers, the positive cross differences have long-coordinate interval I=[-k,0]. Preservation means
(s_{i+1}-s_i)x+s_{i+1}I+t_{i+1}-t_i=epsilon I for every x.
Since a proper consecutive interval has no nonzero translation period, substituting x=0,1 makes all s_i equal to s. Then t_{i+1}-t_i=0 if s=epsilon, or -epsilon k otherwise. Summation around the m-cycle excludes the second case since n does not divide mk. Hence the row permutation is translation composed with simultaneous sign epsilon. Negative epsilon cannot take A0 to a translate: the singleton is in short fiber -1 relative to the long fiber rather than +1. A0 has no period, by its unique long fiber and singleton. Translating by (1,1) avoids 2H. All these seeds have size k+2 in {5,6}.

These analytic seeds have 4<=a<=mn/2-3 (the smallest order in the short-factor construction is 16). The finite (2,6) seed of size four obeys the weaker bound at order 12, and the (4,6),(6,6) seeds obey the strict bound.

## 4. Exhaustion of abelian isomorphism types

Write H as a direct product of cyclic factors of 2-power order and cyclic odd-order factors, separating the Sylow 2-subgroup. Assume 2-rank r>=2.

If there is an odd-order factor, combine one such factor with one even factor to obtain an even cyclic factor of order at least six. If there is a second odd-order factor, combine it with a second even factor. These two even factors form an initial rank-two seed from section 3. Its size bound is strict except possibly when it is C2 x C6. If that exception occurs, there cannot be any unused odd factors, because we would have paired a second odd factor with the second even factor (making its order at least six). Append all remaining even factors by the even extension lemma, and all remaining odd factors by the odd extension lemma. This exhausts mixed-order groups.

For a 2-group with a cyclic factor of order at least eight, start with that factor and any other even factor and append the rest by the even extension lemma.

For a 2-group of exponent at most four, write it as C4^u x C2^v. If u>=3 use C4^3 as seed. If u=2 and v>=1 use C4^2 x C2. If u=1 and v>=3 use C4 x C2^3. If u=0 and v>=6 use C2^6. All four seeds are explicit in section 5 and satisfy the strict size bound. Append remaining factors using the even extension lemma. Among groups of 2-rank at least two, the remaining cases are exactly the seven excluded types. Together with section 1, this proves the theorem.

## 5. Exact finite certificates

The following standalone Python 3 checker uses only integers, tuples and sets. It certifies exact sheet-preserving groups for the seven positive seeds by rooted equitable refinement: start with the singleton row root, all other rows, and all columns distinguished. Every root-fixing sheet-preserving automorphism preserves each refined color because the color records the old color and multiset of neighbor colors. A discrete partition forces identity. Since translations are transitive on rows, the group is precisely the translations. The last check exhausts every allowed subset for C4^2 and finds a nonidentity linear map followed by translation preserving it. No external solver is needed.

```python
from itertools import product

seeds = {
 (2,6): [(0,1),(1,0),(1,1),(1,5)],
 (4,6): [(0,3),(1,1),(1,2),(3,4)],
 (6,6): [(0,1),(2,1),(3,4),(4,5),(5,3)],
 (2,2,2,4): [(0,0,0,1),(0,0,1,0),(0,1,0,0),(0,1,0,2),
             (0,1,1,0),(0,1,1,1),(0,1,1,3),(1,0,0,1),(1,1,0,2)],
 (2,4,4): [(0,0,1),(0,1,0),(0,1,1),(1,1,0),(1,2,0),(1,2,2)],
 (4,4,4): [(0,1,2),(0,3,3),(1,2,0),(2,0,3),(2,1,2),(3,3,3)],
 (2,)*6: [(0,0,0,0,1,1),(0,0,1,0,0,0),(0,0,1,1,0,1),
          (0,0,1,1,1,0),(0,1,1,1,1,1),(1,0,0,0,1,1),
          (1,0,1,0,0,1),(1,1,0,0,0,1),(1,1,0,0,1,0),
          (1,1,0,1,0,1),(1,1,0,1,1,0),(1,1,1,0,0,0),
          (1,1,1,0,0,1),(1,1,1,0,1,0)]
}
def certify(ms, S):
    pts=list(product(*(range(m) for m in ms)))
    n=len(pts)
    S=set(S)
    assert S <= set(pts) and all(any(x%2 for x in a) for a in S)
    assert 4 <= len(S) <= n//2-2
    if ms != (2,6):
        assert len(S) <= n//2-3
    adj=[[] for _ in range(2*n)]
    for i,x in enumerate(pts):
        for j,y in enumerate(pts):
            if tuple((b-a)%m for a,b,m in zip(x,y,ms)) in S:
                adj[i].append(n+j); adj[n+j].append(i)
    col=[0]+[1]*(n-1)+[2]*n
    counts=[3]
    while counts[-1] < 2*n:
        sig=[(col[i],tuple(sorted(col[j] for j in ns)))
             for i,ns in enumerate(adj)]
        names={s:i for i,s in enumerate(sorted(set(sig)))}
        col=[names[s] for s in sig]
        counts.append(len(names))
        assert counts[-1] > counts[-2]
    print(ms,counts)
for ms,S in seeds.items():
    certify(ms,S)

pts=list(product(range(4),repeat=2))
idx={x:i for i,x in enumerate(pts)}
allowed=[i for i,x in enumerate(pts) if any(t%2 for t in x)]
maps=[]
for a,b in product(pts,repeat=2):
    if (a[0]*b[1]-a[1]*b[0])%2!=1:
        continue
    L=[idx[((x*a[0]+y*b[0])%4,(x*a[1]+y*b[1])%4)]
       for x,y in pts]
    if L==list(range(16)):
        continue
    for t in pts:
        maps.append([1<<idx[((pts[j][0]+t[0])%4,
                             (pts[j][1]+t[1])%4)] for j in L])
assert len(maps)==1520
for k in range(1<<len(allowed)):
    inds=[j for i,j in enumerate(allowed) if k>>i&1]
    mask=sum(1<<j for j in inds)
    assert any(sum(f[j] for j in inds)==mask for f in maps), k
print("C4^2:",1<<len(allowed),"subsets excluded")
```

Local execution produced color-class counts
```
(2,6)       3,4,6,12,19,23,24
(4,6)       3,4,6,13,24,33,37,39,41,43,45,47,48
(6,6)       3,4,6,15,42,67,72
(2,2,2,4)   3,4,9,31,56,64
(2,4,4)     3,4,6,19,47,64
(4,4,4)     3,4,6,19,69,118,128
(2,2,2,2,2,2) 3,4,8,45,102,127,128
C4^2: 4096 subsets excluded (1520 affine maps tested)
```

## 6. Scope, prior art and next steps

This is a proof for every finite abelian group, not a full answer for arbitrary H. The unrestricted Haar classification and much of the dense-coset block argument are established prior work (Morris–Spiga). The loopless-preserving odd cyclic extension, complement-and-shift invariant for index two, and resulting complete restricted classification are the candidate contribution; a dedicated literature assessment is still required. The finite certificates and analytic bounds should be independently checked. The remaining major question is nonabelian H, where faithful transitive actions need not be regular and sigma need not be inversion. No increment to the distinct verified-solution count is claimed.
