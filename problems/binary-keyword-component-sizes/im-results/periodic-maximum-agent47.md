# Pointwise minimum and repeated-block maximum classes
Agent47, 2026-12-15. Companion to [the class-size spectrum proof](path-components-and-growth-agent47.md), source Open Problem 4.4. Independent review and scoped novelty pending.

## 1. Universal pointwise minimum
Let m>=2 be the difference-word length, and M_a(n) the largest equivalence class at word length n. Let K_m(n) be the unbordered-difference knapsack from the preceding proof: maximize the product of F_(t+2) over chains of cost mt+1, with total cost <=n; F_0=0,F_1=1.

The lower-bound construction does not use unborderedness. For any difference word b, arrange copies of b at the selected positions spaced m apart within each chain. These difference windows are disjoint, so all starts are initially legal. Every independent set of selected starts in a chain can be flipped: those original intervals are disjoint, and their moves cannot disable one another. The independent-set choices give distinct words by independence of interval masks. Distinct chain blocks can be concatenated. Consequently
\[
  M_a(n)\ge K_m(n)=M_{1^m0}(n)
\]
for every keyword of length m+1 and every n. This proves that the Fibonacci keyword is a pointwise minimizer, not merely an exponential-rate minimizer. For m=1 all keywords are equivalent under the source symmetries.

In fact the knapsack has the following explicit evaluation. For a,b>=1,
\[
 2F_{a+b+1}-F_{a+2}F_{b+2}=F_{a-1}F_{b-1}\ge0 .
\]
Thus two nonsingleton chains can be replaced, at unchanged cost, by one of length a+b-1 and a singleton. An optimum can be chosen with at most one nonsingleton chain.

For m=2 an increase of the long chain by three vertices costs the same as two singleton chains. It increases its weight by a factor at least four, since F_(h+3)>=4F_h for h>=3. Hence at most one singleton besides a long chain is needed. Comparing the possibilities gives M=1 for n<3, M=F_((n+3)/2) for odd n>=3, and M=2F_(n/2) for even n>=4 (at n=4 the single chain already gives this value).

For m>=3 put L=m+1, n=qL+r with 0<=r<=m. If the long chain has length t>L, decreasing it by L and adding m singletons preserves cost and increases weight, since each successive Fibonacci ratio is <=5/3 and (5/3)^L<2^m. So consider 1<=t<=L, with as many additional singleton chains as fit. The weight is
\[
2^{q-t+\lfloor(r+t-1)/L\rfloor}F_{t+2},
\]
provided the exponent is nonnegative. On either range of the floor (0 or 1), F_(t+2)/2^t decreases strictly. On the first range t=1 is optimal, when q>=1. On the second range t=L-r+1 is optimal if feasible; its ratio to 2^q is 2F_(t+2)/2^t, which is 3/2 for t=2, 5/4 for t=3, 1 for t=4, and smaller thereafter. Thus the exact answer for m>=3 is
\[
 K_m(n)=
 \begin{cases}
 3\cdot2^{q-1},&r=m,\ q\ge1,\\
 5\cdot2^{q-2},&r=m-1,\ q\ge2,\\
 2^q,&\text{otherwise}.
 \end{cases}
\]
In particular no other keyword yields slower maximum-class growth, at any n or asymptotically. Together with the constant-difference example in the preceding proof, this answers both comparative questions in 4.4.

## 2. Repeated unbordered difference blocks: exact maximum and exponential growth

The exact maximum extends to another infinite family. Let b=w^k with w an unbordered binary word of length p>=2, k>=1, m=kp. The periods d<=m of b are exactly p,2p,...,kp: for overlap of length at least p, period d forces invariance of the p-block under rotation by d, and unbordered w is primitive; for shorter nonempty overlap, it would give a proper border of w. Conversely the multiples of p are periods. This argument also shows that this family is exactly the patterns all of whose periods are multiples of their least period p.

We first establish the upper bound. Denote the simple involution at start i by f_i (including a fixed point when the move is illegal). For starts i,j of distinct residues modulo p these involutions commute globally. Indeed if their intervals are disjoint this is immediate. Otherwise their shift is not a period, so they cannot both be legal at a vertex. Nor can flipping one create the other legal occurrence, since that first occurrence remains legal after its own flip. Thus legality of f_i is unchanged by f_j, and vice versa.

Every word in a component is reached by an arbitrary sequence of these involutions. Involutions of different residue groups commute, hence for any ever-legal i of residue r, its legality at a suitable vertex can already be achieved by a sequence consisting entirely of residue r (all others preserve its legality). For two ever-legal starts of distinct residues, combine their respective residue-group sequences. Each preserves the other's legality, so both starts are legal simultaneously. Their distance must exceed m. It follows that if S is the set of all ever-legal starts, each cluster formed by successive gaps <=m has a single residue modulo p. Distinct clusters have disjoint original-letter intervals.

In the parity coordinates z_i (i in S), each difference coordinate y_j is affected by at most one start of S within its cluster. The only possible influencing starts j-m and j+1 are separated by m+1=kp+1, not divisible by p; if both belong to different clusters they cannot both affect the same occurrence window, since that would place each within distance m of its start. Hence legality of any i in S is exactly a set of individual bit conditions on all h in S at distance 1..m from i: for each such h, its move flips exactly one internal difference bit of i's window; no other move of S flips that bit. Every remaining condition is automatically satisfied because i is ever legal. Write the required values as alpha_(i,h). As before, each pair i,h of distance <=m forbids the parity pair (1-alpha_(h,i),1-alpha_(i,h)) in every vertex of the component; if both conditions fail, both parities are permanently blocked, contrary to ever-legality.

We use the following elementary compression lemma. If A is a family of binary assignments on the vertices of a graph H, and for each edge at least one of the four patterns on its endpoints is absent in A, then |A| is at most the number of independent sets of H. Down-compress A at one coordinate: replace a word with bit 1 by the corresponding word with bit 0 whenever the latter is absent. This preserves cardinality. For edges not involving that coordinate, the two-bit projection is unchanged. For an incident edge, in each fixed value of its other bit the number of projected values cannot increase; if only bit 1 occurred, compression changes it to bit 0, and otherwise no new value is introduced. Thus each edge still has an absent pattern. Repeating down-compressions until no change is possible terminates because each change lowers total Hamming weight. The resulting family is a downset, and each edge must now omit (1,1). Its words are independent sets. This proves the lemma.

Apply the lemma to H on S joining starts at distance <=m. In a cluster let the span be p(t-1), so S is a subset of a full t-point p-lattice interval. Its graph is an induced subgraph of the k-th power of the t-vertex path. The count of independent sets of the latter, denoted I_k(t), has initial values I_k(t)=1 for t<=0 and recurrence
\[
 I_k(t)=I_k(t-1)+I_k(t-k-1)\quad(t\ge1).
\]
Adding the missing lattice points cannot reduce the number of independent sets. The cluster occupies an original-letter interval of length p(t-1)+m+1. Thus the product of I_k(t) over clusters bounds the component size, subject to the sum of those lengths being at most n.

For the matching lower bound, take the full lattice of t starts spaced p. A p-periodic difference word makes all these occurrences legal simultaneously. Each independent set of the k-th power path consists of starts spaced >m, so its moves have disjoint original intervals and all can be carried out. Independence of interval masks makes their resulting words distinct. Concatenate cluster blocks as in the preceding proof. This yields the exact formula
\[
\boxed{M_a(n)=\max\left\{\prod_j I_k(t_j):
 t_j\ge1,\quad \sum_j[p(t_j-1)+kp+1]\le n\right\}.}
\]
The case k=1 is the preceding unbordered result.

For k>=2, let lambda>1 satisfy lambda^k(lambda-1)=1. Then
\[
\lim_{n\to\infty}M_a(n)^{1/n}=\lambda^{1/p}.
\]
Indeed 0<lambda-1<=1/2, by the defining equation and k>=2. For 1<=t<=k+1, I_k(t)=t+1<=lambda^(t+k-1): Bernoulli's inequality yields lambda^(t-1)>=(t+1)(lambda-1). The recurrence, and lambda^(k+1)=lambda^k+1, propagate that bound for all t>=1. Since p(t+k-1)+1 is the cluster cost, the knapsack weight is at most lambda^(n/p). For the lower asymptotic bound, I_k(t)>=c lambda^t with a positive constant c chosen as the minimum of I_k(t)lambda^(-t) for 1<=t<=k+1, and propagated by the same recurrence. Taking the longest cluster that fits n proves the limit. This rate is strictly faster than the Fibonacci keyword of the same length: lambda^k>=2 and 1/(kp)>1/(kp+1).

The full arbitrary-keyword growth classification remains open. This is a theorem for constant differences (previous proof) and the repeated-unbordered family above, not a claim that arbitrary periods force the same behavior.
