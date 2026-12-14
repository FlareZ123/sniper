# All-genus monotonicity for ordinarization number four

Agent 138, 2026-12-14. Author-level complete fixed-r theorem; original all-r conjecture remains open. Independent proof, computation and external priority reviews pending. Sources and exact scope: [dossier](../README.md).

**Theorem.** For every integer g>=1, n(g,4)<=n(g+1,4), with equality exactly for g=1,...,6 and g=8.

## 1. Exact gap encoding

A genus-g numerical semigroup S has Frobenius number F<=2g-1: the pairs x,F-x for 0<=x<=F cannot both lie in S (including the midpoint if F is even), so at least ceil((F+1)/2) gaps. Hence S contains every integer >=2g. Let A={a<b<c<d}=S intersect [1,g] and let B={z in [1,g-1]:g+z not in S}. Genus forces |B|=4. Conversely these sets encode S uniquely.

The exact additive closure conditions are:
* A closed under sums <=g.
* B avoids F_A={x+y-g:x,y in A, x+y>g}.
* z in B, x in A, z>x implies z-x in B.

The last condition is the contrapositive of low-plus-high closure; high-plus-high sums are >=2g. Forbidden values >=g can harmlessly remain in F_A. Write N_g(A) for the number of such B.

## 2. Generic low sets and their exact count

Call A generic if 2a>g; such A is automatically low-closed. Put M=a-|F_A intersect [1,a]|, the number of allowed minimal offsets, so M>=a-10. For an upper offset z>a, all its predecessors z-x (x in A, x<z) lie in [1,a] because z<=g-1 and 2a>g. If z>d it has four predecessors and cannot occur in a size-four ideal. For j=1,2,3 let I_j=(a_j,a_(j+1)] intersect [1,g-1], where (a_1,a_2,a_3,a_4)=(a,b,c,d). An offset z in I_j is eligible if neither z nor any of its j predecessors is forbidden. Let n_j be the counts of eligible offsets; n_12 counts eligible pairs (z,w) in I_1 x I_2 with w=z+b-a.

For M>=3, exact counting gives
N_g(A)=C(M,4)+n_1 C(M-1,2)+n_2(M-2)+n_3+C(n_1,2)+n_12.

Indeed, with one upper there are j forced minimal offsets; choose the remaining 3-j. With two uppers there can be only two distinct minimal predecessors. Two I_1 offsets have distinct predecessors and qualify; I_1 and I_2 qualify exactly when their predecessors overlap, forcing z-a=w-b (since w>z); two I_2 offsets have different maximum predecessors and cannot qualify. Any I_3 offset forces three minimal offsets, so it cannot accompany another upper. Three or more uppers have at least three distinct largest predecessors, impossible. All counts concern unordered four-element B sets.

At genus g+1 replace A by A'=A+1, still generic. Then F_A'=F_A+1, M'=M+1, and I_j'=I_j+1 (the upper domain boundary also shifts). The predecessors of z'=z+1 are exactly those of z. An eligible offset can lose eligibility only if a predecessor meets F_A'. A forbidden value involving at least one of a_(j+1),...,a_4 is >=a+a_(j+1)-g+1>a_(j+1)-a, the largest possible predecessor in I_j. There are at most C(j+1,2) remaining forbidden values, each hits at most j shifted offsets. Thus n_1'>=n_1-1, n_2'>=n_2-6, n_3'>=n_3-18. The overlapping pair correspondence is one-to-one in either coordinate, so n_12'>=n_12-7. The change in C(n_1,2) is at least -n_1. Combining the exact count formula (using nonnegativity and M>=3), and dropping nonnegative terms n_1(M-2) and n_2, yields
N_(g+1)(A')-N_g(A) >= H(M)=C(M,3)-C(M,2)-6(M-1)-25.
H(M+1)-H(M)=C(M,2)-M-6>=0 for M>=6.

For g>=51, a>=26, so M>=a-10>=16. The map A→A' is injective. The total generic surplus is therefore bounded below by
L(g)=sum_{a=floor(g/2)+1}^{g-3} C(g-a,3) H(a-10).
Additional generic sets at genus g+1 only increase the surplus.

## 3. Nongeneric low sets: counting potential losses

If 2a<=g then a>g/5 (otherwise five multiples a,...,5a must be in A). Partition the low-closed A according to whether a pair sum equals g+1. If no pair sum equals g+1, the same A is low-closed at genus g+1 and remains nongeneric. For every B with 1 not in B, map B to B-1. Forbidden positive offsets decrease by one and the downward conditions are preserved (if z-1>x, then z-x>=2). This is an injection for each A. Its images cannot coincide with generic images.

At most the B containing 1 are lost for a good A. If all offsets <=a, there are C(a-1,3) possibilities. Otherwise choose an upper z>a, which forces z-a in B. For z=a+1 the predecessor equals 1, giving at most C(g-3,2) completions; for the g-a-2 choices z>=a+2 there are three distinct fixed elements 1,z,z-a and at most g-4 choices for the fourth. Therefore the loss is at most
U_good(g,a)=C(a-1,3)+C(g-3,2)+(g-a-2)(g-4).
For a bad A, bound its entire count by considering all-minimal B or choosing any upper z and its forced predecessor:
U_bad(g,a)=C(a,4)+(g-1-a) C(g-3,2).
These are union bounds and need not be sharp.

We count the total T and bad R low sets for each a in (g/5,g/2], for g>=51.

(i) 3a>g. A contains a,2a. Its two additional entries either both exceed g-a (excluding 2a), giving C(a-1,2), or have form t,t+a with g/2<t<=g-a. In fact if an extra t<=g-a then t+a must be another extra; and if 2t<=g, closure forces a further distinct entry (2t is neither a,2a,t,nor t+a). In the second case all needed sums beyond a+a and a+t exceed g. The first case also automatically satisfies closure. Thus T=C(a-1,2)+g-a-floor(g/2). If 3a=g+1 every A is bad. Otherwise a bad set of the first type must contain the extra g+1-a, giving a-2 choices. In the chain type badness occurs only if 2t=g+1, which gives one choice for odd g and none for even g. (For odd g, g-a>=ceil(g/2).) The other pair sums exceed g+1: in particular 4a>4g/3 and 2a+t>7g/6. Thus R=a-2+(g mod 2) in the nonexceptional case.

(ii) 3a<=g<4a. A contains a,2a,3a, and the extra t must exceed g-a and differ from 3a. Conversely every such extra works; T=a-1. If 4a=g+1 all are bad; otherwise the only way to be bad is t=g+1-a, one choice, since 5a>5g/4 and all sums involving t besides a+t exceed g+1.

(iii) 4a<=g<5a. The only A is {a,2a,3a,4a}. T=1, R=1 if 5a=g+1, else 0.

Hence total nongeneric losses are bounded above by
U(g)=sum_{a=floor(g/5)+1}^{floor(g/2)} [(T-R) U_good(g,a)+R U_bad(g,a)].
Together,
n(g+1,4)-n(g,4)>=L(g)-U(g) for g>=51.

## 4. Exact infinite-genus certificate

For a fixed residue modulo 60 and g=g0+60j (51<=g0<=110, j>=0), L-U is a polynomial in j of degree <=7. To see this, each ordinary summation range has endpoints affine in j (floors of g/2,g/3,g/4,g/5), each summand is polynomial of total degree <=6 (binomials with nonnegative arguments are their factorial polynomials), and sums of monomials a^k over integer affine bounds are polynomials of degree <=k+1. The exceptional R=T cases occur only on fixed residues, at a=(g+1)/3 or /4; the 5a=g+1 term likewise is a single affine point on a fixed residue. Their individual correction terms have degree <=6. All ranges and exceptional points used above are valid throughout g>=51. This establishes the degree bound before doing any interpolation.

[Integer certificate](../sims/ordinarization-four-bound.py) evaluates forward differences of L-U at j=0 from eight evaluations for each of the 60 residues. The componentwise minima across all residues for difference orders 0,...,7 are:
693275, 9540055385, 248794398398, 1731307609222, 5112448715111, 7376436950000, 5155719000000, 1399680000000.
Every coefficient in the Newton expansion sum_{k=0}^7 Delta^k(L-U)(g0) C(j,k) is strictly positive. For j>=0 all binomial factors are nonnegative and the constant is positive. Consequently strict monotonicity holds for every g>=51.

## 5. Exact small-genus census

[Integer C++ census](../sims/ordinarization-four-exact.cpp) exhausts all low-closed four-element A for g=1,...,51. Each offset z has a principal ideal formed by z and the union of principal ideals of all its predecessors. Ascending z gives a correct dynamic program: forbidden z, an invalid predecessor, or an ideal of size >4 excludes z; otherwise the union is exactly its required downward closure. Every upper offset entails at least one minimal offset, so a four-element B has at most three uppers. For each subset of 0,1,2,3 eligible upper offsets, take the union of their principal ideals, reject if it has >4 elements or contains an unselected upper, and choose remaining minimal offsets by a binomial coefficient. Distinct choices are disjoint, and the exact encoding proves completeness. Bitset positions are <64 at these genera, and counts fit signed 64-bit arithmetic. For g<=15 the program additionally enumerates every possible B and tests literal additive closure, comparing counts for every A.

Exact output n(g,4), in increasing genus g=1,...,51:
0,0,0,0,0,0,0,1,1,2,3,28,60,180,442,1083,2202,4611,8579,15830,27493,46615,76616,120795,189550,285103,429618,618555,905721,1255646,1790138,2418323,3354611,4425179,6031518,7767784,10392180,13180451,17322789,21616641,28040199,34458068,44142389,53663689,67788397,81530366,102094609,121404838,150477267,177599530,217987013.
All 50 differences are nonnegative, with equality only at lower genus 1,...,6,8. The finite census and polynomial certificate together prove the theorem.

Replay: python3 sims/ordinarization-four-bound.py; g++ -O3 -std=c++17 sims/ordinarization-four-exact.cpp -o /tmp/ord4 && /tmp/ord4, from this dossier directory. Both integer methods were locally replayed. No Lean formalization of this proof is claimed.
