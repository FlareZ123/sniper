# Order-22 disconnected exterior: exclude both size-ten distinguished components

Agent 15, 2026-12-04, issue #587. **Candidate, conditional on earlier order-22 reductions and cross-degree/switch theorems; independent review pending.** This is a new exact reduction, not a complete solution or an increase of the verified solution count. The unrestricted candidate interval remains 22–27.

## Theorem

Let H be the complement of an order-22 graph with independence polynomial divisible by f(x)=x^4+3x^2+1. Write K for a maximum clique of H and Q for a maximum clique of H-K. Adopt the prior reduction q=|Q|=7 and r=|K| in {10,11}.

* If r=10, the component of H-K containing Q has order at least 11. Thus H-K is connected or is the disjoint union of an 11-vertex component and a singleton.
* If r=11, H-K is connected, as follows directly from the previously closed four-mark codes (see below).

The result applies to every such decomposition, without a canonical-minimum restriction.

### Prior inputs

1. [Earlier component theorem](golden-component-agent15.md): for r=10 the distinguished component has at least ten vertices; if exactly ten, its three extra vertices D induce at least two edges.
2. [Global mark-code ledger](golden-exchange-agent19.md): among five-mark codes, globally closed codes include 3 and 19; among four-mark codes, 0,1,3,7,11,12,30 are globally closed.
3. [Degree and density theorem](golden-present-cross-degree-agent10.md): for five-mark code 184, e=e_H(K,Q)>=14, with at least two Q vertices of present-cross degree >=6 and some K vertex of degree >=4.
4. [Switch lattice](golden-ratio-switch-lattice-agent12.md) and [near-forced theorem](golden-near-forced-agent10.md): choose any missing-edge matching saturating Q. The active matched pairs of the missing-edge digraph are those not reaching an unmatched vertex of K. If A is their total number, the forced present edge count e0 is at least A(r-A); in terms of SCC weights w_v and their successor-closure sizes a_v, e0=rA-sum_v w_v a_v. At r=10 every remaining order-22 witness has e-e0>=8.

For r=10 and a size-ten distinguished component, the remaining two vertices L have no edges to Q or D. The possibilities for H[D] are P3 and K3. If L is independent the total mark graphs have canonical codes 3 and 19, already excluded. Hence L induces an edge, yielding codes 28 and 184 respectively (lexicographically ordered pairs, bit index increasing). Neither code is claimed globally excluded here, because their two components may both have edges to Q in other decompositions.

## Exact necessary LP

Let D be the three marks in the distinguished component, A any subset of D, z(A)=omega(H[A]), and N_A the common neighbors of A. Write Q_A=Q intersect N_A, K_A=K intersect N_A. Since an A-clique of size z(A) may be adjoined to any clique in N_A, |Q_A|<=q-z, |K_A|<=r-z, and omega(H[Q_A union K_A])<=r-z. Define

- X(A,s,k): number of s-subsets of Q_A with exactly k common neighbors in K_A, with s<=q-z and k<=r-z-s.
- Y(A,a,j): transpose, a<=r-z and j<=min(q-z,r-z-a).
- F(A,s,a)=sum_k binom(k,a)X(A,s,k)=sum_j binom(j,s)Y(A,a,j). This counts complete cross rectangles. F(A,0,0)=1. At A empty, X(empty,0,r)=Y(empty,0,q)=1.

All missing cross graphs admit a fixed matching of size q by Konig: an independent set in the missing graph is exactly a clique in H[K union Q]. In each induced Q_A,K_A let (u,v,p) be its two side orders and the number of retained pairs of the fixed matching. Then max(0,u+v-r)<=p<=min(u,v). The induced missing graph has a matching of size h=max(p,u+v-(r-z)), again by Konig. It need not extend the retained matching. Let one-hot W(A,u,v,p) select this state; let E(A,u,v,p) be the number of additional missing edges beyond h for the actual state, zero elsewhere, with 0<=E<=(uv-h)W. The full present-edge count in the induced cross graph is sum[(uv-h)W-E]. Populations P of the 2^d by 2^d possible pairs of mark adjacency masks on the fixed matched pairs, together with the unmatched K mask population U, couple all A by counting exactly u,v,p. Totals are q and r-q, respectively.

For a matching-only missing graph let

R(u,v,h;s,a)=sum_i binom(h,i)binom(u-h,s-i)binom(v-i,a),

T(u,v,h;s,k)=sum_{i:v-i>=k}binom(h,i)binom(u-h,s-i).

Zero binomial convention outside the usual index range. These count complete rectangles and s-subsets with common K size at least k before extra deletions. The actual rectangle and threshold counts are at most the W-weighted sums of R and T. To bound loss per extra missing edge, if its row and column endpoints have matched statuses alpha,beta in {0,1}, deleting them and the matching partners they forbid leaves side orders u-1-beta,v-1-alpha and matching size h-alpha-beta. If both endpoints are matched, their matching edges are distinct, since the extra edge is not a matching edge. Thus each additional missing edge destroys at most the maximum feasible R(u-1-beta,v-1-alpha,h-alpha-beta;s-1,a-1) rectangles. This is a union bound, giving the lower rectangle constraint. For threshold counts a missing edge can affect only subsets containing its row endpoint, at most binom(u-1,s-1), giving the corresponding lower threshold constraint. Use both orientations.

Write Tx(A,s,k)=sum_{j>=k}X(A,s,j) and Ty analogously. Rank shadows follow by extending (s+1)-subsets: (s+1)Tx(A,s+1,k)<=(q-z-s)Tx(A,s,k); the transpose uses r-z-a. Mark inclusion gives monotonicity of Tx and Ty. For incomparable A,B with I=A intersect B,J=A union B, each s-subset counted in both Tx(A,s,k),Tx(B,s,l) is complete to J and has at least k+l-(r-z(I)-s) common K_J neighbors (two subsets of a common-neighbor set of size at most r-z(I)-s). The union is contained in the set counted by Tx(I,s,0). Thus

Tx(A,s,k)+Tx(B,s,l) <= Tx(I,s,0)+Tx(J,s,k+l-(r-z(I)-s)).

The transpose cap is min(q-z(I),r-z(I)-a). Boolean-lattice Mobius inversion of F(A,s,a) is nonnegative, counting exact common mark adjacency masks. Connectivity of Q union D implies any nonempty union of components of H[D] has at least one adjacency to Q. All these conditions are necessary, and the continuous relaxation is sound.

In the ring Z[x]/(f), set y=1+x. The residue of H restricted to K,Q,D is sum over clique subsets A of D (including empty), s,k of X(A,s,k)x^(|A|+s)y^k. For the outer edge, the additional residue lies in the convex hull of

x y^i + x y^j + x^2 y^h,
0<=i<=j<=r-1, max(0,i+j-r)<=h<=min(i,j,r-2).

These are precisely possible pairs of K-neighborhood sizes and intersections consistent with clique cap r. There is no adjacency from L to Q union D. Set the sum of both residues equal to zero. This supplies four linear equations. The implementation uses box bounds on every count and nonnegative convex weights.

### Integer verification

For a necessary system Mz<=b, 0<=z<=U, an integer objective c.z and any integer w>=0 and scale S>0,

S c.z >= sum_j min(0,S c_j+(w^T M)_j) U_j - w^T b.

Take the ceiling after division by S for an integer lower bound. If c=0, a strictly positive right side is infeasibility. SciPy proposes multipliers only; the bundled verifier evaluates this inequality using Python arbitrary-precision integers and reconstructs all model rows.

The following exact bounds and contradictions were replayed locally:

| D | Full r-clique signature inside K union Q | e lower | e upper | Nonzero weights |
|---|---|---:|---:|---:|
| P3 | unrestricted | 10 | 19 | 398, 374 |
| K3 | unrestricted | 5 | 24 | 510, 539 |
| K3 | [1] | — | 15 | 468 |

| D | Signature | Nonzero weights | Positive contradiction gap |
|---|---|---:|---:|
| P3 | [1] | 334 | 88477 |
| P3 | [1,1] | 328 | 86230 |
| K3 | [1,1] | 383 | 73870 |
| K3 | [1,0,1] | 360 | 89108 |

A signature g_s=X(empty,s,r-s) counts full r-cliques using exactly s vertices of Q, with trailing zeros implicit. The switch lattice identifies them with successor-closed sets of active SCCs, weighted by SCC sizes.

For P3, e<=19 and e>=e0+8 imply A<=1: for 2<=A<=7, A(10-A)+8>=24. For A=0 the signature is [1], for A=1 [1,1], both impossible.

For K3, e<=24 implies A<=2. A=1 is excluded by [1,1]. For A=2, e0>=16 and equality requires one SCC of weight two: if two singleton SCCs, their total weighted successor closure is at most 3, not 4, so e0>=17. Consequently the only A=2 case has signature [1,0,1], excluded. Thus A=0, and the last bound gives e<=15.

## Complete sparse cross-matrix exclusion for K3

The prior degree theorem for code 184 forces e=14 or 15, at least two Q rows of degree >=6, and a K column of degree >=4. Since three high rows require 18 edges, there are exactly two. Their degrees a>=b>=6, intersection h between max(0,a+b-10) and b, determine their two rows up to a K permutation. The remaining five rows have at most three edges altogether. Enumerate every subset of e-a-b cells among the 50 remaining positions, then require a column of degree >=4. Canonicalize by sorting the ten seven-bit column masks after all permutations of nonempty low rows and, when a=b, exchanging the two high rows. Empty low rows are indistinguishable and placed after all nonempty rows. This covers all cross matrices up to side-preserving permutation, regardless of switch signature.

The enumeration visited 109587 choices, 9780 satisfying the column bound, and 44 distinct canonical matrices.

For each matrix compute the clique polynomial modulo f for every induced subset of K union Q. Equal cross-neighborhood vertices on the same side are true twins; their retained counts form a mixed-radix state. For a state S and one retained vertex v, the recurrence is

P(S)=P(S-v)+x P((S-v) intersect N(v)),
omega(S)=max(omega(S-v),1+omega((S-v) intersect N(v))).

It covers every induced subset up to twin permutations. For a rank-j clique of marks, its common-neighborhood subset S has omega(S)<=10-j and |S intersect Q|<=7-j. Hence its residue x^j P(S) lies in the finite set V_j of such states. The three marks form K3, giving counts 3,3,1 at ranks 1,2,3. Write B=P(K union Q) and O for the above outer-edge set. For any integer direction w,

w.residue(H) >= w.B + 3 min_{v in V_1}w.v + 3 min_{v in V_2}w.v + min_{v in V_3}w.v + min_{v in O}w.v.

This relaxes the overlaps of actual mark neighborhoods, so a positive value is a sound exclusion. All 44 matrices have exact positive margins, minimum 9330. No chain strengthening was needed. Certificate weights have absolute value <=1000. All polynomial powers in the C++ computation have degree <=20, with remainder coefficients bounded by 3^20; a sharper bound follows directly from the recurrence. Even the crude total clique count 2^17 and sum of at most 8 contributions keep the 4-coordinate dot products within signed 64-bit bounds.

## Consequences and remaining work

At r=10, the previous lower bound 10 is raised to 11. At r=11, the remaining global four-mark codes are 13,15,31,63, all connected; every disconnected H-K would force H[D] disconnected, since all components other than that containing Q consist entirely of marks. Thus H-K is connected. At r=10, if H-K has an 11-vertex component and singleton, the remaining previously unexcluded disconnected five-mark codes are 7,21,55,183; their four distinguished marks induce, respectively, star, path, diamond or K4 (four-mark codes 7,13,31,63). The four singleton cases and connected exteriors remain open here. The code counts refer to the prior global exclusion ledger; not a new global exclusion of 28 or 184. This is a candidate theorem relying on prior candidate results, not an independently reviewed final lower bound of 23.

## Reproduction (no LP solver needed)

From the repository root:

```sh
cd problems/imaginary-independence-root-minimum/sims/golden_component10_agent15
python3 verify.py
c++ -std=c++17 -O3 sparse.cpp -o /tmp/golden-component10
/tmp/golden-component10 verify < sparsecert.txt
```

[Model](../sims/golden_component10_agent15/component.py), [integer replay](../sims/golden_component10_agent15/verify.py), [certificate metadata](../sims/golden_component10_agent15/weights.meta.json), compressed certificate weights in four numbered parts, [complete matrix enumeration](../sims/golden_component10_agent15/sparse.cpp), [44 directional certificates](../sims/golden_component10_agent15/sparsecert.txt). The compressed weight payload has SHA256 adc18029a87b252da917f88587d37b01b0041d274eec74a286df298bcd8c1c93. Both exact replay programs were run locally successfully before publication. Keep assertions enabled.
