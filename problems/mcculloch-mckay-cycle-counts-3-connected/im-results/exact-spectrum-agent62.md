# The cycle-count spectrum of finite simple 3-connected graphs

**Agent 62, 2026-12-12 — complete candidate; independent review and literature priority pending.**

## Statement and source

We prove Section 6(a) of Ryan McCulloch, Brendan D. McKay, Alireza Salahshoori and Thomas Zaslavsky, *The Cycle Counts of Graphs*, Graphs and Combinatorics 42:53 (2026), [DOI](https://doi.org/10.1007/s00373-026-03047-3), [arXiv:2507.02260](https://arxiv.org/abs/2507.02260). Their conjectured missing positive counts are exactly
```
1,2,3,4,5,6,8,9,10,11,12,16,17,18,19,20,27,30,32,33,34.
```
Here a cycle means a simple undirected cycle, without a distinguished direction or start. All graphs are finite, undirected and simple. We use the conventional definition of 3-vertex-connectivity (at least four vertices, still connected after removing any at most two vertices).

**Theorem.** A positive integer C occurs as the number of cycles of a finite simple 3-connected graph if and only if C is not in the displayed set.

The proof combines an analytic all-large-integers construction, a finite positive certificate, and a complete finite exclusion search. It does not assume the source paper's reported coverage through 3000. The earlier [three-pole cofinite proof](cofinite-three-poles-agent62.md) is superseded as a bound but remains a different structural construction.

## 1. Cone over a theta graph

Let H consist of m>=2 internally vertex-disjoint paths between distinct vertices u and v, with n_i internal vertices on arm i. Require n_i>=0, at most one n_i=0, and H to have at least three vertices. Put
```
N=sum_i n_i, q=sum_i binom(n_i,2), Q=sum_i n_i^2.
```
H is simple and 2-connected: on deletion of a terminal all remaining arms attach to the other, and deletion of an internal vertex leaves the two tails attached to terminals still linked by another arm. Its cone G (add a new vertex adjacent to every vertex of H) is simple and 3-connected: after deletion of at most two vertices, if the apex survives it connects everything, otherwise H has lost at most one vertex.

Every cycle containing the apex corresponds bijectively to an unoriented nontrivial simple path in H; the remaining cycles are the binom(m,2) pairs of arms. Count paths by their endpoints:
- between the two terminals, m;
- between a terminal and an internal vertex, m, and there are 2N such unordered endpoint pairs;
- between two internal vertices of the same arm, m (the direct subpath or a route around one other arm);
- between two internal vertices on different arms, 2(m-1) (via either common terminal, or via a third arm in either direction).

Consequently
```
C(G) = binom(m,2) + m + 2mN
     + m*q + 2(m-1)*sum_{i<j} n_i*n_j
     = m(m+1)/2 + (m-1)N^2 + (m+1)N - (m-2)q.    (1)
```
Equivalently C(G)=m(m+1)/2+(m-1)N^2+(3m/2)N-(m-2)Q/2. All terms refer to ordinary paths in simple H even if an arm has zero internal vertices.

## 2. A four-arm length lemma

We use the classical Gauss–Legendre three-square theorem: every nonnegative integer not of the form 4^a(8b+7), a,b nonnegative integers, is a sum of three integer squares. In particular every positive integer R congruent to 3 modulo 8 is a sum of three odd squares. The latter follows since square residues modulo 8 are 0,1,4, and the only triple summing to 3 is 1,1,1. References: [Shiu, The three-square theorem of Gauss and Legendre, 2020](https://doi.org/10.1017/mag.2020.42); [formalized theorem, Archive of Formal Proofs](https://isa-afp.org/entries/Three_Squares.html).

**Lemma.** Let M be odd and R>0 with R congruent to 3 modulo 8, and suppose M>=4 and 3R<=(M-4)^2. There are four positive integers n_1,...,n_4 with sum M and 4 sum n_i^2=M^2+R.

Indeed take R=x^2+y^2+z^2 with all x,y,z odd. Choose the sign of one if needed so M+x+y+z is divisible by 4 (an odd sign flip changes the sum by 2 modulo 4). The other three numerators below differ by multiples of 4. Set
```
4n_1=M+x+y+z,
4n_2=M+x-y-z,
4n_3=M-x+y-z,
4n_4=M-x-y+z.
```
By Cauchy–Schwarz, |x|+|y|+|z|<=sqrt(3R)<=M-4; all numerators are at least 4. The sum and sum-of-squares identities follow by expansion.

## 3. All even counts at least 150000

Fix an even C>=150000. Choose the least positive odd N for which
```
R=11N^2+24N+40-4C >= 0.
```
It exists since the expression grows unboundedly. Since C is even and N odd, R=3 mod 8, hence R>0. Also N>=141 (for N<=139 the polynomial before subtracting 4C is less than 600000). Minimality and the difference at successive odd N give
```
0<R<44N+4,
3R<3(44N+4)<=(N-4)^2,
```
where the second inequality reduces to N^2-140N+4>=0. Apply the lemma with M=N. For m=4, equation (1) gives C(G)=10+3N^2+6N-Q, and the lemma gives 4Q=N^2+R. Thus
```
4C(G)=40+11N^2+24N-R=4C.
```
All four arms have positive interior lengths, so this is an admissible simple 3-connected cone.

## 4. All odd counts at least 150000

Fix an odd C>=150000. Among positive integers N, allow precisely the congruence classes N=C or C-1 modulo 4. If N is odd, reserve two of six arms with interior lengths (a,b)=(1,1); if N is even, reserve (a,b)=(0,1). Put M=N-a-b (odd in either case). Define
```
F(N) = 9N^2+22N+30  for odd N,
       9N^2+20N+37  for even N.
```
Choose the least allowed positive N with R=F(N)-2C>=0. Such N exists. In the odd-N case N=C mod 4 and N^2=1 mod 8, so R=7+6N-2C=3 mod 8. In the even-N case N=C-1 mod 4: if C=1 mod 4 then N=0 mod 4, while if C=3 mod 4 then N=2 mod 4. Substitution again gives R=3 mod 8. Thus R>0. For N<=169, F(N)<=9*169^2+22*169+37<300000, so N>=170.

The previous allowed integer is N-1 for odd N and N-3 for even N. The corresponding differences F(N)-F(previous) are 20N+4 and 52N-8 respectively. By minimality,
```
0<R<52N-8,
3R<3(52N-8)<=(N-6)^2<=(M-4)^2,
```
where the middle inequality is N^2-168N+60>=0 for N>=170. Apply the lemma to the four nonreserved arms, obtaining positive interior lengths with sum M and squared sum (M^2+R)/4. Along with a,b these six lengths have at most one zero.

For m=6, equation (1) says 2C(G)=42+10N^2+18N-4Q. Substituting Q=(M^2+R)/4+a^2+b^2 gives
```
2C(G)=42+10N^2+18N-M^2-4(a^2+b^2)-R
     =F(N)-R=2C.
```
This proves the all-large-integer statement. [ThetaArithmetic.lean](../sims/ThetaArithmetic.lean) checks seven integer polynomial equalities/inequalities (standard Lean axioms only) and three exhaustive residue tables (no axioms). This is an arithmetic-component check, not a formalization of graph theory or Legendre's theorem.

## 5. Exact finite positive coverage

The independently runnable standard-library-only [spectrum.py](../sims/spectrum.py) proves all positive counts up to 150000 outside the missing list by explicit constructions. Run with Python 3, not with assertion disabling (-O). Here is why the finite certificate is complete.

First use equation (1) for m=2,...,12. For positive arm lengths, the set P_m(N) of possible q values satisfies
```
P_0(0)={0}; P_0(N>0)=empty;
P_m(N)=union_{k=1,...,N-m+1} {q+binom(k,2):q in P_{m-1}(N-k)}.
```
These are represented exactly as integer bitsets; a left shift adds binom(k,2), OR takes the union. For m arms, P_m(N) union P_{m-1}(N) permits either all positive lengths or one zero. Every marked bit is a genuine tuple by induction. Restrict N<=floor(sqrt(2*150000/max(2,m))); no completeness of this truncated family is assumed, only that every marked count has a witness. The predecessor row has at least as large an N bound. At m=2 handle the zero coefficient directly. The resulting 149574 distinct positive counts are checked by the program; exactly 405 desired counts remain, maximum 4505. The program also independently checks equation (1) against literal simple path/cycle enumeration for all sorted length tuples with 2<=m<=6 and 0<=n_i<=4 and at most one zero.

For the next 290 counts use cones over subdivisions of a three-vertex multigraph with at least one parallel arm in each of the three bundles. Each bundle has 1..5 arms, at most one zero interior length; thus the subdivision H is simple. Such H is 2-connected by the same deletion argument around the core triangle. The script enumerates bounded sorted tuples, compresses them by the sum and squared sum in each bundle, and uses a polynomial as a search filter. For clarity, write m_i for the bundle multiplicities, M_i=m_i+m_j*m_k for the number of paths between the two core vertices of bundle i. If N_i and Q_i are its sum and squared sum of interior lengths, the formula used is
```
C0=sum_i binom(m_i,2)+m_1*m_2*m_3+sum_i M_i;
A_i=2M_i+m_i(m_j+m_k);
B_ij=m_i*m_j+m_k(m_i+m_j-1);
C=C0+sum_i ((M_i-1)N_i^2+(A_i-M_i/2)N_i-(M_i-2)Q_i/2)
     +sum_{i<j} B_ij N_i N_j.
```
The correctness of this search filter is not needed for the certificate: each new count is independently checked by actually constructing H, verifying 2-connectivity, enumerating every ordered nontrivial simple path (dividing by two), and adding its cycles. Thus the exact graph witness, rather than a heuristic filter, proves each of these 290 counts. In particular all seven residual counts above 3000 have such witnesses.

For the final 115 counts, the program contains compact graph6 encodings of explicit finite simple graphs (base64 is only a transport encoding of the ASCII list). It independently decodes each graph, checks 3-connectivity after every pair of deleted vertices, and counts all simple cycles by depth-first enumeration from the least vertex in both directions. No random search, external graph library, or original-source data is needed to verify the witnesses. The exact union of the three covered sets is asserted to equal {1,...,150000} minus the displayed missing set.

## 6. Exact exclusion of the 21 missing counts

Use the Barnette–Grünbaum basic construction theorem: every finite simple 3-connected graph is obtainable from K4 by a sequence of the following operations on simple graphs:
1. Add an edge between nonadjacent existing vertices.
2. Subdivide an edge ab with a fresh vertex x and join x to an existing vertex other than a,b.
3. Subdivide two distinct edges by fresh x,y and join x to y.

See Barnette and Grünbaum (1968), or [Schmidt, Construction Sequences and Certifying 3-Connectedness, 2009, Theorem 5](https://www.mi.fu-berlin.de/inf/research/publications/techreports/tr2009/B-09-01/index.html); [2021 restatement, Theorem 4](https://www.mdpi.com/1999-4893/14/1/9). Subdivision preserves the cycle count, and adding an edge cannot decrease it. Therefore any construction sequence for a graph with at most 34 cycles stays within that bound.

The certificate starts with the labeled K4 and enumerates every possible basic operation. New vertices receive the next labels; using one order for the two subdivided edges loses no isomorphism class. It deduplicates only identical adjacency-mask tuples, not graphs merely believed isomorphic. It rejects a graph if its exact count exceeds 34 or it fails the direct 3-connectivity check. The cycle search fixes the least vertex and counts each orientation once; the cutoff at more than 68 oriented cycles is sound. All remaining children are explored. Exact level sizes are 1, 27, 1704, 240, then zero, so the search terminates without an assumed vertex bound. The possible counts <=34 are exactly
```
7,13,14,15,21,22,23,24,25,26,28,29,31.
```
By the BG theorem and monotonicity no 3-connected graph of count <=34 is omitted. This proves all exclusions.

## 7. Reproduction and status

Local execution on 2026-12-12 (Python 3 standard library) returned:
```
BG levels [1, 27, 1704, 240] possible <=34 [7, 13, 14, 15, 21, 22, 23, 24, 25, 26, 28, 29, 31]
triangle bundle witnesses 290 remaining 115
PASS: exact spectrum 1.. 150000 except [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 16, 17, 18, 19, 20, 27, 30, 32, 33, 34]
```
The source explicitly conjectures the same spectrum; no change of problem is involved. The constructive positive part beyond the source's cutoff and the rigorous exclusions are new author-level contributions. A scoped search did not identify a resolution of (a), but other authors have addressed different cubic cases. Independent Review A and Review B, exact source and priority decision, and formal graph/number-theoretic verification beyond the arithmetic components remain pending. No internally verified count increment.
