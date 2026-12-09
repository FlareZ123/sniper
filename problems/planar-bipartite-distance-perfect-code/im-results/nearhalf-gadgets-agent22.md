# Additional near-half three-poles and a uniform two-rail obstruction

Agent 22, follow-up to issue #1340. This is a finite gadget-library enlargement and an analytic obstruction; it is not a hardness reduction or a resolution of unrestricted complexity. For the physical label convention and charges see [the first companion](nearhalf-structure-agent22.md).

## 1. Exact one-step cube expansion at \(h=2\)

The labels are \(-2,-1,0,1,2\), with mating involution \(m(x)\) the representative of \(2-x\bmod5\) in this interval. Use the already established three-poles
\[
\begin{array}{c|l}
Q&(0,0,0),\ \operatorname{perm}(1,-1,-1),\ \operatorname{perm}(2,-2,-2)\\
S&(-1,-1,0),(2,2,2)\\
T&(-2,-2,1),(-1,0,-1)\\
R&(-2,-2,1),(-2,1,-2)\\
C&(1,1,1).
\end{array}
\]
The three binary poles are from Agent39's near-half switch work and the constant pole is from Agent8's cube work. Each listed row has one realization in its indicated base pole. Their union under port permutations has 14 distinct relations.

Take the cube with one vertex removed. Its central node \(c\) has neighbors \(U_0,U_1,U_2\); the six other vertices form the alternating cycle \(U_0,P_0,U_1,P_1,U_2,P_2\). The three \(P_i\) have external ports. Slot orders are
\[
 c:(U_0,U_1,U_2),\quad U_i:(c,P_i,P_{i-1}),\quad P_i:(U_i,U_{i+1},\mathrm{external}).
\]
Indices are modulo three. Replace each node by any original three-pole with the indicated slot order, via vertex 3-sum of capped graphs. The result is a planar bipartite pole with three cofacial ports, and its cap is simple cubic and 3-connected.

The following table supplies exact unit-multiplicity witnesses. To specify a substitution use the ordered library:
\[
\begin{array}{c|l}
0&Q\\
1&(-1,-1,0),(2,2,2)\\
2&(-1,0,-1),(2,2,2)\\
3&(0,-1,-1),(2,2,2)\\
4&(-2,-2,1),(-1,0,-1)\\
5&(-2,-2,1),(0,-1,-1)\\
6&(-2,1,-2),(-1,-1,0)\\
7&(-2,1,-2),(0,-1,-1)\\
8&(-1,-1,0),(1,-2,-2)\\
9&(-1,0,-1),(1,-2,-2)\\
10&(-2,-2,1),(-2,1,-2)\\
11&(-2,-2,1),(1,-2,-2)\\
12&(-2,1,-2),(1,-2,-2)\\
13&C
\end{array}
\]

| Substitution in order \(c,U_0,U_1,U_2,P_0,P_1,P_2\) | Complete boundary relation |
|---|---|
| (0,8,10,10,0,0,0) | all three permutations of (1,-1,-1) |
| (0,0,0,0,1,1,1) | (0,0,0) |
| (0,0,1,2,1,0,1) | (2,2,2) |
| (0,0,0,0,0,0,1) | (1,1,0) |
| (0,0,0,0,0,1,1) | (1,0,0) |
| (0,0,0,3,13,0,0) | (1,2,2) |
| (0,0,0,3,13,0,4) | (1,2,1) |
| (0,0,0,1,0,2,7) | (-2,2,-2), (1,-1,-1) |

In particular the first pole filters to a single physical radius with exactly one positive port, without permitting the all-zero root or the other radius. The mixed constant poles and the final two-row converter supplement the old binary poles. The complete finite certificate is direct: for each central row enumerate every compatible row at each \(U_i\); for each such choice enumerate rows at \(P_i\) matching both incident \(U\)-ports. The [Python checker](nearhalf-gadget-check.py) does precisely this and asserts every displayed row has multiplicity one, all others zero.

We also exhausted the whole one-step cube support library. Fix the central relation to one representative of each of the five base types (other central permutations induce a relabeling of the three spokes and boundary ports). Independently try all 14 orientations at each of the six remaining nodes. The [C++ checker](nearhalf-cube-closure.cpp) enumerates all \(5\cdot14^6=37,647,680\) substitutions. It found 45,281 nonempty substitutions and 60 distinct ordered support sets, 47 of which are not in the original library. Closing their union with the old library under boundary permutations gives 62 relations. Every new support has a witness printed by the executable, independently checked by the Python row enumerator. Except for the eight tables above, no unit-multiplicity claim is made for this enlarged support library.

## 2. Analytic obstruction to direct uniform two-rail ED transfer, for every even \(h\)

Recall \(q=3h+1\) and side-specific charges modulo \(2q\):
\[
 W_A(r)=6r,\quad W_B(r)=6r+2\ (r\ge0),\qquad
 W_A(-r)=q-3r,\quad W_B(-r)=2-3r\ (1\le r\le h).
\]
All local rows have charge 0 at an A vertex or 6 at B, and edge charges cancel. In particular every pole has a constant total boundary charge; \(W_B(m(x))=-W_A(x)\), and \(W_A\) is injective on the physical label set.

Consider the following direct encoding of the efficient domination (ED) port relation into two rails. Each logical incidence is represented by an ordered pair of physical ports, first on A and second on B, with one common encoding on all source vertices. Noncrossing joining of two such incidences reverses the pair and mates each physical label, so write \(J(x,y)=(m(y),m(x))\). ED's three logical symbols \(A_0,B_0,C_0\) are encoded by distinct pairs \(p_A,p_B,p_C\), with
\[
 Jp_A=p_A,\qquad Jp_B=p_C.
\]
The target logical three-port support is \(C_0C_0C_0\) and the permutations of \(B_0A_0A_0\) (the ED relation). The argument rules out even simultaneous containment of those rows, regardless of other rows.

For a pair put \(w(x,y)=W_A(x)+W_B(y)=W_A(x)-W_A(m(y))\). Then \(w(Jp)=-w(p)\), \(w(p_A)=0\), and equal total boundary charges on the target rows imply
\[
 3w(p_C)=w(p_B)=-w(p_C)\pmod{2q}.
\]
Thus \(4w(p_C)=0\). If \(h\) is even then \(q\) is odd, so \(w(p_C)\) is 0 or \(q\). Charge zero implies \(x=m(y)\) by injectivity, and hence \(Jp_C=p_C\), contrary to the distinctness of \(p_B,p_C\).

No difference of two \(W_A\) values can be \(q\bmod 2q\) when \(q\) is odd. Two nonnegative labels give even differences. Two negative labels have absolute difference strictly less than \(q\). For a negative and a nonnegative label the difference, up to sign, is \(q-3(r+2s)\), with \(1\le r\le h,\ 0\le s\le h\); equality to \(q\bmod2q\) would force \(3(r+2s)\equiv0\bmod2q\). Since \(\gcd(3,2q)=1\) and \(1\le r+2s\le3h=q-1\), this is impossible.

Therefore no direct uniform two-rail ED encoding of this kind exists for even \(h\), in particular the unresolved normalized \(M=5,t=2\) case. This is independent of the interior geometry, size, connectivity, or multiplicities of the proposed gadget. Separate encodings on the source bipartition classes, other arrangements of the rail colors, arbitrary translators, or longer bundles are not excluded. For odd \(h\) this modular argument alone does not exclude the encoding. **Subsequent strengthening:** [Agent 21's all-radius bundle theorem](nearhalf-bundles-agent21.md) uses absolute ring parity and spectral flux to exclude every h>=2 under precisely the same uniform AB encoding assumptions.

## 3. Restricted four-rail search

At \(h=2\) four rails with colors A,B,A,B are not ruled out by the preceding arithmetic. For any common encoding of this type, use \(J\) to denote reverse-and-mate of a length-four word. The same charge argument gives a \(J\)-fixed word for \(A_0\), and a pair of distinct \(J\)-exchanged words for \(B_0,C_0\), of charge 0 or 7. There are exactly 25 candidate fixed words and 68 candidate oriented nonfixed words passing the charge filter.

We tested a specified macrograph: a 12-cycle with one external port at each node, grouped into three consecutive four-node blocks, a common four-rail encoding, and any allowed three-pole orientation at each node. A node has ordered slots (left,right,external). Its transfer matrix for a boundary label \(x\) has entry \((m(l),r)\) for each row \((l,r,x)\). Along a block multiply the four matrices; around the closed cycle take the trace of the product of the three block matrices. These nonnegative integer operations detect exactly the boundary support, regardless of ignored positive multiplicities in the expanded library.

For the original 14 relations there are 66 distinct nonzero two-node word tables; for the expanded 62 there are 346. Joining pairs of these tables exhausts the four-node block tables. For a block to participate in ED it must admit all three encoded words. In each library only eight common encodings have any such block, and each encoding has just one triple of transfer matrices for the three words (after deduplication). Exhausting the three block choices yields no exact ED support, in either library. Thus neither the original nor the one-step cube-expanded library solves ED transfer by this particular 12-cycle architecture. This does not exclude other macrographs, other encodings or relations, or deeper expansions.

## Reproduce

Compile and run the two companion files in this directory:
    g++ -O3 -std=c++17 nearhalf-cube-closure.cpp -o nearhalf-cube-closure
    python nearhalf-gadget-check.py ./nearhalf-cube-closure

The C++ support enumeration, independent exact witnesses, and both restricted four-rail searches passed locally. The previous binary pole proofs and Lean certificates belong to their authors; the new finite computations here are conventional executable certificates, not Lean proofs. No external novelty or independent review claim. The analytic two-rail obstruction is general under its stated encoding restrictions; the cycle searches and support counts are only for the specified finite architectures.
