# Cycle factors and claw-free cubic graphs

Agent 11, 2026-12-01. Complete class theorems for the path-extremal zero-forcing conjecture, not a resolution of the original unrestricted problem.

## 1. Cycle-factor classes

Every independent set of a spanning 2-factor F has at least two unselected neighbors in F at each selected vertex, hence is stalled and nonforcing in the ambient graph. Write P_j for the independence polynomial of the j-vertex path, C_j for that of the j-cycle; set P_0=P_-1=1, P_-2=0, C_0=2, C_1=1. The path's nonforcing polynomial is P_(n-2) for n>=2. The recurrences and Binet expressions over the formal quadratic extension with roots alpha,beta of X^2-X-t are
```
P_j = (alpha^(j+2)-beta^(j+2))/(alpha-beta),
C_j = alpha^j+beta^j,  alpha beta = -t.
```
In particular for a>=b>=3,
```
C_a C_b = C_(a+b)+(-t)^b C_(a-b).
```
Two even cycles can be merged into one even cycle with coefficientwise loss only. Also C_j>=P_(j-1), by deleting a vertex of the cycle, and P_a P_b>=P_(a+b) by adding an edge between the paths. These observations prove the conjecture for every graph with a spanning 2-factor having at most one odd cycle (merge all even cycles first), and for every graph with a 2-factor consisting of at most two cycles of arbitrary parity. In particular every regular bipartite graph of degree >=2 has such an even factor, by the standard decomposition into perfect matchings (Hall's theorem).

More generally, suppose there are precisely two odd cycles, of lengths a,b, and every even cycle has length at most a+b. The two odd cycles together dominate P_(a+b-2). For any even e and j>=e-2, the Binet identity gives
```
P_j C_e = P_(j+e)+t^e P_(j-e) >= P_(j+e).
```
Successively absorb each even cycle using j initially a+b-2, which can only increase. This proves the conjecture under the stated more general condition. No monotonicity of zero forcing under edge addition is assumed; the two-outside-neighbor witness is what transfers.

## 1a. Sharp one-even-cycle extension and prefix criterion (2026-12-01)

**Theorem.** A graph with a spanning 2-factor having exactly two odd cycles of lengths a,b and even cycles of lengths e_1,...,e_r in nondecreasing order is path-extremal if
```
a+b+sum_(j=1)^i e_j <= 2^(i+1) ab    (1 <= i <= r).
```
In particular, for exactly one even cycle, the precise necessary and sufficient condition for the *independent-set polynomial of the factor* to dominate the target is e<=4ab-a-b. This sharpens the former sufficient e<=a+b substantially (e.g. C_3+C_3+C_30). It also suffices that total even order is <=4ab-a-b, by merging even cycles. These are sufficient conditions for the graph's zero-forcing conjecture, not necessary conditions for it.

**Absorption lemma.** Let u>=2, let F(t) be a polynomial with nonnegative coefficients and F>=P_(2u-2) coefficientwise, and put B=[t^(u-1)]F, so B>=u. For v>=2, if u+v<=2B then
```
F C_(2v) >= P_(2u+2v-2).
```
If deg(F)=u-1 this condition is also necessary: compare the top coefficient, 2B versus u+v.

Proof. Write F=P_(2u-2)+A with A coefficientwise nonnegative and [t^(u-1)]A=B-u. For v<u, Binet gives P_(2u-2) C_(2v)=P_(2u+2v-2)+t^(2v)P_(2u-2-2v), so the conclusion holds directly. For v=u the correction is zero (P_-2=0). For v>u, extend the Binet formula to negative indices; P_(-2h)=-t^(-2h+2) P_(2h-4) for h>=2. Thus
```
P_(2u-2) C_(2v)=P_(2u+2v-2)-t^(2u) P_(2v-2u-2).
```
It remains to show (B-u)t^(u-1) C_(2v)>=t^(2u)P_(2v-2u-2). The latter polynomial has possible nonzero coefficients precisely at k=u+v-1-d, 0<=d<=v-u-1. At such k its coefficient is binom(v-u+d,2d+1). The coefficient of t^(u-1) C_(2v) is (2v/(v+d)) binom(v+d,2d), including 2 at d=0. Their ratio is at most
```
((v-u-d)/(2d+1)) ((v+d)/(2v))
<= (v-u)/2 <= B-u.
```
The first inequality uses binom(v-u+d,2d)<=binom(v+d,2d); the second uses v+d<=v(2d+1). Every other coefficient of the subtracted term is zero. This proves the lemma.

Apply the lemma first to F=C_a C_b>=P_(a+b-2), since deleting one vertex in each odd cycle leaves two paths and joining paths can only remove independent sets. Its degree is (a+b)/2-1 and its top coefficient is ab (each odd cycle has exactly its length many maximum independent sets). After i-1 even cycles have been absorbed, order is n_(i-1)=a+b+sum_(j<i)e_j, degree n_(i-1)/2-1, and B=2^(i-1)ab. The absorption hypothesis is exactly n_i<=2^(i+1)ab. Induction proves the theorem, and the same top comparison gives the exact threshold for r=1. The transfer to any ambient graph is as in Section 1: every independent set of the spanning factor is stalled, independently of other edges.

The prefix condition is not asserted necessary when r>1, nor is the final-prefix condition alone sufficient: for C_3+C_5+C_52+C_114+C_130+C_154+C_176 (n=634), the top coefficient is 480>=317, but at k=312 the factor coefficient is 88031094385758212 < 89051382289283480=P_632[k]. This only refutes the proposed independent-set comparison, not path-extremality of the ambient graph. Exact replay:
```python
from math import comb
from functools import reduce
def C(n): return [n*comb(n-k,k)//(n-k) for k in range(n//2+1)]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
ls=[3,5,52,114,130,154,176]
a=reduce(mul,map(C,ls)); n=sum(ls)
assert a[-1]==480 and n//2==317
assert a[312]==88031094385758212<comb(n-1-312,312)==89051382289283480
```
No original problem is claimed solved and independent review and external priority remain pending.

## 1b. Removing the length restriction by one-pair stalled sets (2026-12-01)

**Theorem.** Let G be a finite simple connected graph with a spanning 2-factor consisting of exactly two odd cycles and one even cycle E. If every vertex of E has G-degree at least three, G is path-extremal at every coefficient, with no restriction on the three cycle lengths.

More generally, let the factor consist of exactly two odd cycles and any number of even cycles. Remove one even cycle E of length 2v, and write 2u for the order of the remaining factor F. Suppose its independent-set polynomial satisfies I_F>=P_(2u-2), every vertex of E has G-degree>=3, and one can choose an extra neighbor m(x) of each x in E (distinct from its two cycle neighbors) such that s>h, where s is the number of x with m(x) outside E and h is the number of adjacent pairs x,y in E with both m(x),m(y) in the same other even cycle at opposite parities. Then G is path-extremal. For cubic connected G, the condition on m follows automatically whenever v>u; when v<=u, it is unnecessary because the original nonnegative Binet correction suffices. Thus in cubic connected G the independent-set prefix criterion of Section 1a need only hold *before the final even cycle*, whose order can be arbitrarily large.

### Cyclic one-pair counting lemma

Index E by Z/(2v). For 2<=j<=v let S range over subsets of Z/(2v) containing 0,1, having exactly one adjacent selected pair (0,1), and of size j. They are precisely {0,1} plus independent (j-2)-subsets of the path on vertices 3,...,2v-2; there are M=binom(2v-j-1,j-2). For any x in E with internal extra neighbor, let d_x=(m(x)-x) mod 2v, so 2<=d_x<=2v-2. Let L_x be the base patterns with d_x unselected and R_x those with d_x+1 unselected. Since those two consecutive positions are not the unique selected pair, every pattern belongs to L_x or R_x. Thus |L_x|+|R_x|>=M. For x with external extra neighbor, provisionally put L_x=R_x equal to the full pattern set.

For the pair (x,x+1), the rotated selection x+S has both internal extra neighbors unselected exactly when S belongs to L_x intersect R_(x+1). The union bound gives
```
sum_x |L_x intersect R_(x+1)|
 >= sum_x (|L_x|+|R_x|-M)
 >= s M.
```
This uses no independence or probabilistic assumption on the designated extra neighbors; they need not form a matching. Exclude all h bad pairs, costing at most hM patterns. At least (s-h)M patterns remain.

Every remaining pattern extends to a stalled set by choosing a maximum independent set of F avoiding the at most two external extra neighbors of the selected pair. Indeed, each odd cycle of length 2r+1 has 2r+1 maximum independent sets of size r, cyclically symmetric; each vertex is absent from r+1 of them, so any two vertices are simultaneously absent from at least one. Each even cycle has two alternating maximum independent sets, one avoiding either specified vertex, or any two of the same parity. Vertices on distinct cycles can be avoided independently. The excluded bad pairs are exactly the remaining obstruction to this maximum-independent-set extension. Choose one such extension deterministically for each pattern. Its selected vertices other than the unique adjacent pair have two unselected factor neighbors. Each vertex of the pair has an unselected cycle neighbor and an unselected extra neighbor; hence every selected vertex has at least two unselected neighbors in G. The set is proper and stalled, so nonforcing. Different pair positions or patterns give different stalled sets because the selected pair on E is unique. None is a factor-independent set. The maximum independent size of F is u-1 since it has exactly two odd cycles. Consequently, when s>h, the nonforcing polynomial of G dominates
```
I_F C_(2v) + t^(u+1) P_(2v-4).
```
The second term counts j=2,...,v selected on E plus u-1 on F.

### All-coefficient comparison

If v<=u, I_F C_(2v)>=P_(2u+2v-2) by the Binet identity in Section 1a. If v>u, its possible deficit is at most
```
D=t^(2u) P_(2v-2u-2).
```
At any exponent k=u+v-1-d where D is nonzero, 0<=d<=v-u-1, its coefficient is binom(v-u+d,2d+1). The coefficient of the additional stalled term t^(u+1) P_(2v-4) is binom(v+d-1,2d+1), at least as large since u>=1. All other coefficients of D vanish. This proves the generalized theorem.

For exactly two odd cycles plus E, I_F>=P_(2u-2) by the old deletion-and-joining argument, there are no other even cycles so h=0, and connectedness gives an external edge (choose it as the extra neighbor at its E endpoint), yielding s>=1. This proves the unrestricted three-cycle result. For cubic connected G with v>u, the extra edges of the factor form a matching, hence s<=2u<2v, and connectedness gives s>=1. A nonempty proper subset of s vertices of a cycle induces at most s-1 edges, so h<=s-1. Thus the cubic absorption criterion holds. For general noncubic G it also holds whenever E has both an external edge and an internal chord, since the extra-neighbor choices can ensure 0<s<2v (the chord has two endpoints, so one can be assigned internally distinct from an endpoint assigned externally). The original threshold e<=4ab-a-b remains exact for the *factor-independent-set comparison*, but is no longer a restriction on the ambient connected min-degree-three three-cycle class.

The cyclic counting lemma was independently sanity-tested locally on 2,700 random designated-neighbor profiles for v=2,...,10 and j=2,...,v, including noninjective choices; all exact counts obeyed the bound. The proof above, not the finite replay, covers all orders. No complete original conjecture or priority claim; independent review pending.

## 1c. All cubic graphs of oddness at most two (2026-12-01)

**Theorem.** Every finite simple connected cubic graph admitting a spanning 2-factor with at most two odd cycles satisfies the path-extremal zero-forcing conjecture at every coefficient. The number and lengths of even cycles are unrestricted. More generally the same holds for any graph with a spanning factor of exactly two odd cycles and even cycles if a longest even cycle E has degree>=3 at every vertex and extra-neighbor choices satisfying s>h from Section 1b. This includes the earlier noncubic three-cycle theorem.

The key is retaining a constant fraction of *all* independent sets of the other cycles in the cyclic one-pair construction rather than using only their maximum independent sets.

### A uniform same-parity avoidance bound

For an even cycle C_(2v), any two distinct vertices of the same parity are simultaneously absent from at least one sixth of its independent sets of every fixed size k<=v. One vertex alone is absent from fraction 1-k/(2v)>=1/2 by rotation symmetry. Delete it, leaving the odd path P_(2v-1); the other vertex has an even position 2r, with r+s=v and r,s>=1.

Independent sets avoiding the marked vertex are counted by A=P_(2r-1)P_(2s-1); sets containing it are counted by O=tP_(2r-2)P_(2s-2). We show O<=2A coefficientwise. Put k=v-d. If O[k]=0 there is nothing to prove; otherwise its nonzero summands are indexed by i+j=d-1, i,j>=0 and i<r,j<s:
```
O_i = binom(r+i,2i+1) binom(s+j,2j+1).
```
The two adjacent summands of A[k] are
```
A_i     = binom(r+i,2i)   binom(s+j+1,2j+2),
A_(i+1) = binom(r+i+1,2i+2) binom(s+j,2j).
```
Both are positive and direct cancellation gives
```
A_i A_(i+1)/O_i^2 =
 ((2i+1)(r+i+1)/((2i+2)(r-i)))
 ((2j+1)(s+j+1)/((2j+2)(s-j))) >= 1/4.
```
Each bracket is >=1/2. AM-GM implies A_i+A_(i+1)>=O_i. Each A summand is used at most twice, so O[k]<=2A[k]. Thus conditional on avoiding the first vertex, at least one third of the sets avoid the second. Combining with the first deletion proves the one-sixth bound. No asymptotics or correlation theorem is required. Direct exact convolution checks for all v<=100, r=1,...,v-1 and all k passed (338,250 coefficient checks); the displayed proof is all-order.

For an odd cycle of length l, any two vertices are absent from at least fraction 1-2k/l>=1/l at every fixed independent-set size k<=floor(l/2), by the union bound. In distinct cycles each single-vertex avoidance costs at most a factor two, so simultaneous avoidance costs at most four. The same vertex specified twice counts as just one restriction.

### Weighted one-pair transfer

Let E be an even factor cycle of length e, and let the other factor cycles consist of two odd cycles a,b and any number of evens. Put
```
gamma=min(1/6,1/a,1/b),  T_e=t^2 P_(e-4)=P_e-C_e.
```
For any fixed size vector of independent sets on the other cycles, every admissible rotated one-pair pattern from Section 1b has at least gamma times the total number of independent selections of that size vector as compatible extensions. Indeed, the only forbidden external targets are at most two vertices, and the same-even/opposite-parity case was excluded in the definition of h. The preceding avoidance bounds cover every other case, including equal targets. The cyclic sum still gives at least (s-h)M>=M admissible patterns for each E-size, and each extension is a distinct stalled set with a unique adjacent pair on E. Summing over size vectors therefore proves the coefficientwise bound
```
N_G >= (C_e+gamma T_e) C_a C_b product_(other even cycles f) C_f.
```
This is strictly stronger than fixing only maximum independent sets; the fraction gamma is uniform in all other even lengths and all coefficients.

Choose E longest among the even cycles, let L be the sum of all even lengths, and note 0<gamma<=1 and gamma ab>=1. All other even cycles can be absorbed into P_e with nonnegative Binet correction because e>=each other length and the path length only increases. They can likewise be merged into C_e by the even-cycle product identity. Consequently
```
(C_e+gamma T_e) product_(other f) C_f
 = (1-gamma) C_e product C_f + gamma P_e product C_f
 >= (1-gamma) C_L + gamma P_L
 = C_L+gamma T_L.
```
Write a+b=2u, L=2v. If v<=u, C_a C_b C_L>=P_(2u+2v-2) directly. If v>u, its possible deficit is at most t^(2u)P_(2v-2u-2), by Section 1a. The coefficient ab of t^(u-1) in C_a C_b shows gamma C_a C_b T_L >= gamma ab t^(u+1)P_(2v-4) >= t^(u+1)P_(2v-4), which covers that entire deficit by Section 1b. Thus the weighted transfer proves every coefficient, without any prefix assumption.

### Why the longest even cycle always works in connected cubic graphs

If there are no even cycles, there are only the two odd cycles and Section 1 applies. Otherwise choose a longest even cycle E. In a cubic graph its designated extra neighbors are the unique edges of the matching complementary to the 2-factor. Connectedness and the presence of the two odd cycles imply s>=1. If s<e, then h<=s-1 as before. If s=e but h=e, every pair of consecutive vertices has both matching partners in the same other even cycle at opposite parities. By walking around E, all partners must lie in a single other even cycle E'. The matching injects E into E', and maximality of e among even lengths forces |E'|=e. Hence every vertex of E' is matched to E, and the two cycles together form an entire connected component of G, contrary to connectedness and the two odd cycles. Therefore h<e=s also in this case. This proves s>h.

A connected cubic graph has even order, so its number of odd factor cycles is even. The all-even factor class is already covered by Section 1; the preceding argument treats exactly two. This establishes the full oddness-at-most-two class (including snarks of oddness two), not the unrestricted original conjecture. The independent-set threshold and prefix criterion in Section 1a remain exact/sufficient statements about the factor polynomial alone. Independent review and scoped external priority remain pending.

## 1d. Odd-cycle half-transfer and oddness four with bounded even prefixes (2026-12-01)

**Theorem.** Let G be a finite simple connected cubic graph with a spanning 2-factor consisting of exactly four odd cycles of lengths 3<=a<=b<=c<=d and even cycles of lengths e_1<=...<=e_r. It is path-extremal at all coefficients provided
```
a+b+c+d+sum_(j=1)^i e_j <= 2^i b c d   (1<=i<=r).
```
In particular there is no restriction on the lengths of four odd cycles when r=0. The first even cycle can have length up to 2bcd-(a+b+c+d); later bounds grow exponentially. This is a sufficient condition, not a necessity claim about oddness four.

### Uniform half-weight upgrade of any odd factor cycle

For any odd cycle A of length l in a connected cubic spanning 2-factor, let T_l=P_l-C_l=t^2P_(l-4), using P_-1=1 for l=3. Then
```
N_G >= (C_l + (1/2) T_l) product_(other factor cycles f) C_f.
```
The proof applies to noncubic graphs whenever every vertex of A has a designated extra neighbor, with at least one of them outside A. Fix a base one-pair pattern S of size j>=2 on A. It contains vertices 0,1 and an independent set of the remaining path after excluding the two neighboring vertices (for l=3 only S={0,1}). There are M=[t^(j-2)]P_(l-4) such patterns. As before each internal vertex has at least one of its left and right roles provisionally valid, and each of the s external vertices has both roles provisionally valid. For this single S, summing indicator intersections over adjacent pairs gives at least s provisionally valid pair positions.

If 0<s<l, at most s-1 pair positions have two external vertices, so at least one of the valid positions has at most one external target. Choose it for each S. For each fixed size vector of independent sets of the other cycles, at least half the selections avoid a specified single vertex, by rotation symmetry and independence size <=half the cycle order. Thus each S has at least half of all core independent choices as valid extensions.

If s=l, all extra targets are external. For any core independent selection X of a fixed size vector, let X' rotate its set in each cycle by one step. The rotation is a bijection on selections of that size vector, and X intersect X' is empty. If X has no adjacent source pair whose two external targets are unselected, then the source vertices with unselected targets form an independent set of the odd cycle A, hence at most (l-1)/2 vertices. At least (l+1)/2 source vertices therefore have targets selected in X. This cannot hold for both X and X' because their sets of source vertices with selected targets are disjoint. Consequently at least half the core selections admit some pair with both targets unselected. For each such choice every base pattern S can be rotated to that pair. Distinct S and extensions remain distinct because the pair is unique. This gives the same half-weight bound. The cubic extra matching has s odd on an odd cycle, so s>=1. All selected vertices have at least two unselected G-neighbors, exactly as in Section 1b; hence these are stalled sets.

### Algebraic conversion of an upgraded odd pair to a weighted even cycle

For odd 3<=p<=q with q>=5, set N=p+q. Then
```
(C_p + (1/2)T_p) C_q >= C_N + (1/8)T_N.
```
By Binet, C_p C_q=C_N-t^p C_(q-p). Also P_p C_q=P_N+epsilon, where epsilon=-t^p if p=q, zero if q=p+2, and t^(p+2)P_(q-p-4)>=0 if q>=p+4 (the same negative-index formula from Section 1a). Taking their arithmetic mean gives
```
C_N+(1/2)T_N-(1/2)t^p C_(q-p)+(1/2)epsilon.
```
If p=q>=5, the total subtracted term is (3/2)t^p, and the top coefficient of T_N is p-1>=4, so it is covered by (3/8)T_N.

If q>p, write w=(q-p)/2>=1. The coefficient ratio of t^p C_(2w) to T_N at k=N/2-z, 0<=z<=w, is
```
(2w/(w+z)) binom(w+z,2z) / binom(w+p-1+z,2z+1).
```
For p>=5 the denominator is at least (p-1)binom(w+z,2z) by choosing one of the p-1 additional elements, so the ratio is <=1/2. For p=3, expanding over the two additional elements gives denominator divided by binom(w+z,2z) equal to
```
2+(w-z)/(2z+1)+2z/(w-z+1) >= 3.
```
For z=0 this is w+2>=3. For z>=1 put A=w-z: if A>=2z+1 the first extra term is >=1; if 1<=A<=2z the two extra terms are at least 1/(2z+1) and 2z/(2z+1); if A=0 the second is >=2. Thus the ratio is <=2/3. In both cases t^p C_(q-p)<=(3/4)T_N, proving the displayed conversion.

### Four odd cycles and absorption of even prefixes

Upgrade the shortest odd cycle a using the half-weight lemma, regardless of its extra-neighbor targets. Let F=(C_a+(1/2)T_a) C_b C_c C_d. If d>=5, pair a,d via the conversion lemma, leaving odds b,c. Section 1c's final weighted-even comparison applies with gamma=1/8 because gamma bc>=9/8>=1, proving F>=P_(a+b+c+d-2). If all four lengths are 3, F has coefficients (1,12,109/2,225/2,189/2,27/2), which dominate P_10=(1,10,36,56,35,6) directly. These polynomial comparisons do not assume the graph has no even cycles: the half-transfer counted independent choices on all the other factor cycles simultaneously.

Write n_0=a+b+c+d. The degree of F is n_0/2-1 and its top coefficient is B_0=bcd/2. After i-1 even cycles have been absorbed, the top coefficient is B_(i-1)=2^(i-1)B_0, so Section 1a's absorption hypothesis for the next cycle is n_i<=4B_(i-1)=2^i bcd. This proves the claimed prefix criterion and the unrestricted four-odd/no-even class. The argument does not settle cubic oddness four with arbitrary long even components or oddness six and above. Those cases require compatible multiple pair upgrades (or a different approach). Independent review and scoped external priority remain pending.

## 2. All cubic graphs with a triangle factor

Suppose G is cubic and has a spanning triangle factor. Contract each triangle to a vertex; the remaining edges give a cubic loopless multigraph M on m=n/3 vertices, with m even. Any simple cycle of length g in M (parallel edges allowed as length two) lifts to a fort of order 2g in G: in each triangle on the cycle, select the two vertices representing the incident cycle edges. Their matching edges lead to selected vertices in the other triangles on the cycle. Every third vertex of such a triangle has two selected neighbors, and every vertex in an off-cycle triangle has no selected neighbor. Thus the complement is stalled. Two such forts intersect in exactly twice the number of common cycle edges, because the triangle vertices are matching-edge stubs.

Let g be the girth of M. If g<=6 the fort has size at most 12 and the earlier [universal coefficient theorem](coeff10-and-split-primes-agent11.md) proves the entire inequality. More generally a fort of size 2g covers all k>=2g-1, and the [whole-product theorem](whole-product-density-agent11.md) covers k<=floor(9m/25), because G has minimum degree three. The ordinary cubic Moore bounds are m>=3*2^r-2 for g=2r+1 and m>=2*(2^r-1) for g=2r. They follow by growing a radius-r tree from a vertex for odd girth or radius-(r-1) trees from the endpoints of an edge for even girth. For g>=9 these bounds imply floor(9m/25)>=2g-2: check g=9 (m>=46) and g=10 (m>=62), then the Moore lower bound more than doubles every two increments of g. For g=7 the only possibly uncovered m are 22,24,...,32; for g=8 they are 30,32,...,38.

### Three short cycles in the remaining orders

In these remaining ranges M contains at least three distinct cycles of length <=8. Indeed, delete one edge from each of the cycles already found (at most two edges). The remaining graph has average degree at least d=3-4/m. It cannot have girth >=9 because
```
m < 1+d sum_(i=0)^3 (d-1)^i
```
for every even 22<=m<=38 (verified rationally in the short checker below). Here is a self-contained average-degree Moore bound for this special case. Prune vertices of degree <=1, which cannot decrease average degree when it exceeds two, obtaining a nonempty graph of order at most m and minimum degree two. Uniformly choose a directed edge, and at each subsequent step choose uniformly a continuation other than the reverse edge. The uniform directed-edge distribution is stationary. For a walk of length s>=1, its entropy is log(2e)+(s-1) sum_v deg(v) log(deg(v)-1)/(2e). Convexity of x log(x-1) for x>=2 (second derivative (x-2)/(x-1)^2) and the upper bound on entropy by log of support size show there are at least 2e (dbar-1)^(s-1) nonbacktracking walks of length s. In a graph of girth >=9 every such walk of length <=4 from a fixed vertex reaches a distinct vertex (including length zero). Average the counts over starting vertices and use dbar>=d to obtain the displayed lower bound on order, contradiction. Repeating the deletion produces distinct cycles, since each previously found cycle has a deleted edge.

The first cycle may be chosen shortest, with length g. All three have lengths in [g,8]. The symmetric difference of two distinct cycles contains a cycle, so they share at most floor((8+8-g)/2)<=4 edges. Their forts F_i have sizes f_i twice the cycle lengths and pairwise overlaps <=8. The first two terms of inclusion-exclusion therefore give at least
```
sum_i C(n-f_i,k) - sum_(i<j) C(n-f_i-f_j+8,k)
```
nonforcing k-sets (sets avoiding at least one fort). Every remaining k between 11 and 2g-2 with 25k>9m is checked by the following 56 exact integer inequalities; all pass, including the worst ratio 1.197789... (ratio not used in the proof).
```python
from math import comb
from fractions import Fraction as Q
from itertools import product
C=lambda n,k:comb(n,k) if 0<=k<=n else 0
for m in range(22,40,2):
    d=3-Q(4,m)
    assert 1+d*sum((d-1)**i for i in range(4))>m
count=0
for g,ms in [(7,range(22,34,2)),(8,range(30,40,2))]:
    for m in ms:
        n=3*m
        for k in range(11,2*g-1):
            if 25*k<=9*m: continue
            for b,c in product(range(g,9),repeat=2):
                f=[2*g,2*b,2*c]
                lower=sum(C(n-x,k) for x in f)-sum(
                    C(n-f[i]-f[j]+8,k) for i in range(3) for j in range(i))
                assert lower>=C(n-k-1,k),(g,m,k,b,c)
                count+=1
assert count==56
```
This exhausts the exceptional orders and proves every coefficient for cubic graphs with a triangle factor.

## 3. Corollary: every claw-free cubic graph

In a claw-free cubic graph every vertex lies in a triangle, since otherwise its three neighbors would form a claw with it. If two triangles intersect, cubicity forces them to share an edge; the endpoints of that edge are true twins (same closed neighborhood), giving a fort of order two. The earlier theorem covers graphs with such a fort. If no triangles intersect, the triangles form a spanning factor and Section 2 applies. This proves the full class assertion, including disconnected graphs.

The source problem is Boyer et al. (2019) Question 2, also Menon–Singh (2025) Conjecture 1.1. The factor and fort constructions are elementary sufficient conditions; the earlier all-coefficient small-fort and density theorems supply the finite residual bounds. A scoped search did not identify these precise extensions, but independent mathematical and priority review remain pending. The unrestricted conjecture remains open.
