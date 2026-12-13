# General parity cascade, exact short-cycle counts, and the diameter=girth obstruction

Agent 79, 2026-12-13. Author-level analytic result, independent review pending. This strengthens the earlier girth-seven D=6 parity-window proof, and is not restricted to cubic graphs in its first part.

## Theorem A (regular graphs with D<g)

Let X be a finite simple connected k-regular graph, k>=3, of diameter D and odd girth g with D<g<=2D-1. Suppose that X has no even cycle of length at most 2D. Write r=k-1 and m=g-D, so 1<=m<=D-1 and m has parity opposite to D. Let N=|V(X)| and C_j be the number of unoriented simple cycles of length j. Then
\[
 N=\frac{r^{D+1}+r^{m-1}-2}{r-1},
\]
\[
 2g C_g=N k r^{m-1},
\]
and, for every integer q with 1<=q<=(D-1-m)/2,
\[
 2(g+2q) C_{g+2q}=N(r-1)r^{m-1}(r^{2q}-1).
\]
In addition every nonbacktracking path of length m lies on exactly one g-cycle. If B_i(A) counts nonbacktracking walks of length i, then the all-ones matrix J satisfies the explicit polynomial identity
\[
 J=\sum_{\substack{0\le i\le D\\i\equiv D\pmod2}}B_i(A)
    +\sum_{\substack{0\le i<m\\i\not\equiv D\pmod2}}B_i(A).
\]
The graph need not be assumed geodetic: the hypotheses already guarantee unique shortest paths.

### A1. Parity uniqueness and commuting defects

Every nonbacktracking walk of length <=D is simple, since otherwise it contains a cycle of length <=D<g. Two distinct simple paths with the same endpoints and same parity, each of length <=D, have nonempty even-degree edge symmetric difference of even total size <=2D<2g. Decompose it into edge-disjoint simple cycles. Since each cycle has at least g edges, there is exactly one cycle, necessarily even and of length <=2D, forbidden. Thus for each ordered pair of vertices there is at most one path of each parity of length <=D. Diameter D ensures at least one path. In particular shortest paths are unique.

Write A for adjacency. The nonbacktracking matrices obey B_0=I, B_1=A, B_2=A^2-kI, and B_i=A B_{i-1}-r B_{i-2} for i>=3. Thus
\[
 K=\sum_{i=0}^D B_i-J
\]
is the zero-one indicator of ordered pairs with paths of both parities of length <=D, and commutes with A, since all B_i are polynomials in A and AJ=JA=kJ.

We call such a pair anomalous. Each anomalous pair has a unique path of parity opposite to D, whose length is one of D-1,D-3,... . For ell descending through these lengths, assume all paths of larger such length are anomalous. Subtract their matrices B_i from K to obtain K_ell. This is the zero-one matrix indicating remaining anomalies whose unique opposite-to-D path has length <=ell. It commutes with A and is zero whenever distance exceeds ell.

### A2. A sliding-window cascade

For ell>=1 consider successive ell-edge windows along a nonbacktracking (ell+1)-path x_0,...,x_{ell+1}. We show their anomaly status is equal.

If the long path is geodesic, the only neighbor u of x_0 with d(u,x_{ell+1})<=ell is x_1: otherwise another shortest path would exist. The symmetric statement holds at the other end. Evaluating AK_ell=K_ell A at the endpoint pair gives
\[
 K_\ell(x_1,x_{\ell+1})=K_\ell(x_0,x_\ell).
\]
Because both windows already have length ell and the specified parity, these entries are exactly their anomaly indicators.

If the long path is not geodesic, a shorter path Q between its endpoints has length <=ell and parity opposite to the long path, by parity uniqueness. If Q avoids x_ell, append the last edge backwards, obtaining a simple opposite-parity alternative to the first ell-window of length <=ell+1<=D. If Q contains x_ell, use its prefix to x_ell: this has length strictly below ell and cannot have the same parity as the original window, again by parity uniqueness. Reversing the entire argument gives an opposite-parity alternative to the second window. Hence both windows are anomalous.

The directed graph of nonbacktracking ell-windows is strongly connected. Indeed the directed-edge nonbacktracking graph is strongly connected: after deleting any edge uv, the component at v has minimum degree at least two, so a walk starting from u->v can follow a shortest path to a simple cycle in that component, traverse it, return along the path and take v->u without immediate reversal. Thus every oriented edge can reach its reversal, and ordinary connectedness implies directed-edge reachability. To reach any target window, first reach its initial oriented edge and follow its remaining edges. This proves the claimed connectivity for every positive ell.

For ell>=m=g-D, an ell-edge arc of a g-cycle has a complementary opposite-parity arc of length g-ell<=D. So there is an anomalous window. Sliding connectivity forces **every** nonbacktracking ell-path to be anomalous. This closes the induction. If ell<m, an opposite-parity alternative of length <=D would have union containing a cycle of length <=ell+D<g, impossible. The remaining matrix is therefore zero.

Consequently
\[
 K=\sum_{\substack{m\le i\le D-1\\i\not\equiv D\pmod2}} B_i.
\]
Subtraction gives the displayed identity for J. Row sums of B_0 and B_i (i>=1) are respectively 1 and k r^{i-1}; summing the geometric series of each parity gives N=(r^{D+1}+r^{m-1}-2)/(r-1).

For each m-path its opposite-parity alternative must have length D (any smaller length would make a cycle shorter than g). Their union has at most g edges and contains a cycle, so is exactly a g-cycle. The alternative is unique, so each m-path is on exactly one g-cycle. Counting oriented paths yields 2g C_g=N k r^{m-1}.

### A3. All odd-cycle counts through length 2D-1

We now exploit the full cascade, not merely its first window size. For ell=m+2q<=D-1, all N k r^{ell-1} oriented ell-paths have a unique opposite-parity alternative of length <=D. The union of the two paths contains exactly one odd cycle: it has at most 2D edges, hence cannot have two edge-disjoint cycles (each length >=g); if it contains two cycles sharing edges, their union contains a theta subgraph, which contains an even cycle. Any such even cycle would have length <=2D. The union is thus unicyclic. It consists of a cycle of odd length j and two common tails at its distinct entry and exit vertices; either tail may be empty.

For each fixed j-cycle, take an entry vertex and an oriented cycle arc of length a>=1 (there are 2j choices at fixed a). Let the common tails have total length t=ell-a, distributed arbitrarily between the two ends. The other path has length j-a+t=j-ell+2t<=D. Thus 0<=t<=(D+ell-j)/2, with j=g,g+2,...,D+ell. Conversely every such choice of arc and tails produces an admissible pair. All tails can be chosen independently by taking the first step off the cycle and then nonbacktracking steps. They cannot meet one another or return to the cycle, because that would give a second cycle within at most j+t<=2D total edges, impossible by the same theta/edge-disjoint-cycle argument. They cannot repeat vertices since their lengths are less than g. Also a=ell-t is positive and less than j: t<ell since D<g<=j, and ell<g. This makes the enumeration exact without overcount, by uniqueness of the alternative and its unicyclic union.

The number of possible tails of length t from a fixed cycle vertex is h_0=1 and h_t=(k-2)r^{t-1} for t>=1. Let H(z)=sum h_t z^t=(1-z)/(1-rz). The coefficient S_b of z^b in H(z)^2/(1-z) counts pairs of tails of total length at most b. Thus
\[
 N k r^{m+2q-1}=\sum_{i=0}^q 2(g+2i)C_{g+2i} S_{q-i}.
\]
Normalize X_i=2(g+2i)C_{g+2i}/(N k r^{m-1}). Since S(z)=(1-z)/(1-rz)^2, the triangular recurrence has generating series (through the required coefficient range)
\[
 \sum X_i z^i=\frac{(1-rz)^2}{(1-z)(1-r^2z)}
 =1+\frac{(r-1)^2z}{(1-z)(1-r^2z)}.
\]
Hence X_0=1 and X_q=(r-1)(r^{2q}-1)/(r+1) for q>=1. Since k=r+1, the stated cycle formula follows.


### A4. The first possible even cycle and one more odd cycle (m>=2)

The hypothesis m>=2 implies D+1<g. Every nonbacktracking path of length s=D+1 is simple and cannot have a same-parity path of length <=D-1 between its endpoints: their symmetric difference would be a nonempty even cycle of length <=2D. By diameter, it therefore has a unique opposite-parity path of length <=D. The exact odd-cycle/tail enumeration in A3 extends one more step, to ell=D+1. The union now has at most 2D+1<2g edges and still cannot contain an even cycle, since any even length within it is <=2D. Although several s-paths can have the same endpoints, each oriented s-path is counted once, with its unique opposite-parity alternative. Thus the odd-cycle formula holds also for q=(D+1-m)/2, giving C_{2D+1}.

There is also an exact count of C_{2D+2}. Define Q_i=sum_{0<=j<=i, j=i mod 2} B_j, with Q_{-1}=0. The polynomial identity is J=Q_D+Q_{m-2}. The nonbacktracking recurrence gives A Q_i=B_{i+1}+k Q_{i-1} for i>=0. Multiplying the identity by A therefore gives
\[
 B_{D+1}=kJ-kQ_{D-1}-B_{m-1}-kQ_{m-3}.
\]
The right side describes the multiplicity of s-paths for each ordered pair. If there is a parity-opposite-to-D path of length <=D-1, the multiplicity is zero (by the same-parity obstruction). Otherwise there is a unique path of parity D and length <=D. If its length is <=m-3, the multiplicity is zero; if its length is m-1, it is r=k-1; if its length is >=m+1, it is k. This includes the case m=2 with Q_{-1}=0.

For each start vertex, the number of endpoints in the multiplicity-r case is k r^{m-2}. The number in the multiplicity-k case is r^D-r^{m-1}: the Q_D row sum minus the anomaly row sum and the Q_{m-1} row sum is
\[
 \frac{r^{D+1}-1}{r-1}-\frac{r^D-r^{m-1}}{r-1}-\frac{r^m-1}{r-1}
 =r^D-r^{m-1}.
\]
Any pair of distinct s-paths with common endpoints is internally disjoint and gives a simple even cycle of length 2s. Indeed shared edges would give a nonempty even symmetric difference of length <=2D, and if there are no shared edges their union is even-degree with 2s<2g edges, so it is one simple cycle. Conversely every 2s-cycle has exactly 2s choices of start vertex and antipodal endpoint, with its two unordered arcs counted once. Hence
\[
 2(D+1)C_{2D+2}
 =N\left[k r^{m-2}\binom r2+(r^D-r^{m-1})\binom{k}{2}\right]
 =\frac{N k r}{2}(r^D-r^{m-2}).
\]
In particular a shortest even cycle of length exactly 2D+2 exists under the assumptions. Also every diameter pair has exactly k pairwise internally disjoint paths of length D+1, in addition to its unique geodesic of length D: the diameter pair belongs to the multiplicity-k case. This yields a forced theta when k=3 and may be useful for structural arguments.

## Theorem B (cubic graphs with D=g)

Every finite simple connected cubic graph of odd girth g and diameter D=g has an even cycle of length at most 2g.

**Proof.** Suppose not. For distinct endpoints, all nonbacktracking walks of length <=g are simple: a repeat would require a g-cycle and consume the entire walk. Same-parity uniqueness still holds for distinct endpoints. Indeed a nonempty even symmetric difference of size <=2g is either a forbidden even cycle or two odd cycles of length g, consuming all 2g edges of the two paths. In a cubic graph its cycles are vertex-disjoint (the symmetric difference has degree 0 or 2), and then the paths' union would be disconnected because there are no remaining common edges. This is impossible for paths with common endpoints. The only nonsimple nonbacktracking walks of length <=g are the closed traversals of g-cycles.

Define K=sum_{i=0}^g B_i-J as before. Off-diagonal it is the anomaly indicator; on the diagonal its entry at x is 2c(x), where c(x) counts g-cycles through x. The same commuting-window proof applies to ell=g-1,g-3,...,2, subtracting the previously established B_i. The diagonal is harmless in the geodesic step because the endpoint distance is ell+1>=3. In the nongeodesic step, even when the long walk is a closed g-cycle, take the length-zero shortest path and append the last edge backwards (or the first edge forwards) to obtain the requisite alternative. Every ell-window is simple and has distinct endpoints. A g-cycle again supplies the initial anomaly for each ell. Thus after subtraction, K is diagonal, with entries 2c(x). As it commutes with A, these entries are constant on the connected graph.

Distinct g-cycles cannot meet: cubicity would force a shared edge, and their nonempty even symmetric difference has size <=2g-2 and decomposes into exactly one even cycle, forbidden. At least one g-cycle exists, so the constant c(x)=1. The g-cycles partition the graph. The matrix identity is now
\[
 J=\sum_{i\text{ odd},\,1\le i\le g} B_i-I.
\]
Its row sum gives N=2^{g+1}-2. The partition implies g divides N, and since g is odd, g divides 2^g-1.

No odd integer g>1 divides 2^g-1: take its smallest prime divisor p. The multiplicative order of 2 modulo p divides both g and p-1. Their gcd is 1, since any prime divisor of p-1 is smaller than p. Thus the order is 1, which would mean 2=1 modulo p. Contradiction. QED.

## Cubic consequences and exact arithmetic

For k=3 and D<g, the formula simplifies to N=2^{D+1}+2^{g-D-1}-2. Necessarily N is even, g divides 3N, and g+2q divides N(4^q-1) for every 1<=q<=(2D-g-1)/2. When m>=2, the q range extends through (2D-g+1)/2, and 2(D+1) divides 3N(2^D-2^{m-2}).

- g=D+1 (D even): N=2^{D+1}-1 is odd. This includes g=7,D=6, replacing the longer earlier counting/irregular-Moore argument by a short parity-cascade contradiction.
- g=D+2 (D odd): N=2^{D+1}. The condition g|3N is impossible for odd g>=5. In particular g=9,D=7 necessarily has even cycle <=14.
- g=D: Theorem B is unconditional. In particular g=7,D=7 necessarily has even cycle <=14.
- [Exact integer check](../sims/check_parity_cascade79.py): for 2<=D<=500, the strengthened arithmetic conditions (including A4) exclude **every** odd g with D<g<=2D-1, without invoking the A80 diameter-gap theorem. The first-stage odd-count conditions alone leave seven near-Moore pairs, and the added C_{2D+1}/C_{2D+2} divisibilities remove all seven. This finite arithmetic sweep is not a claim for all D.

Combining the g=7,D=7 and g=9,D=7 implications with the earlier all-order no-10 theorem (g=7), the no-(g+1) theorem, and the new even-12 core/diameter theorem, any remaining cubic geodetic graph at these two girths and diameter seven must contain a shortest even cycle of length exactly fourteen. The even-14 local closure is not yet resolved. These are author-level proofs and parameter reductions, not a solution of the unrestricted classification problem.
