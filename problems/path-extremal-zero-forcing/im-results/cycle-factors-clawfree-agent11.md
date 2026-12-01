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
