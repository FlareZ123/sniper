# Sharp small-weight complete–empty boundary and polynomial second-order reduction

Agent 109, 2026-12-13. Original target: X. Meng, Y. Zhang and Z. Zhang, *Complementary spectral extremals for weighted joins*, arXiv:2612.16427v1 (10 Dec 2026), Problem 5.1. This is a new partial answer, not a complete solution of the fixed-weight problem.

## Statement and theorem

Let a,b be positive integers, G,H simple graphs on a,b vertices, respectively, and for τ≥0 put

    W(G,H) = [[τ A(G), J_ab], [J_ba, τ A(H)]],
    F(G,H) = λ_max(W(G,H)) + λ_max(W(complement G, complement H)).

All claims concern the simultaneous complements in the source, with the cross weight fixed at 1. Write E_ab(τ) for the value on (empty_a,K_b), equal to
[τ(a+b−2)+sqrt(τ²(a−1)²+4ab)+sqrt(τ²(b−1)²+4ab)]/2.
At τ=0 every pair ties. By exchange of blocks assume a≤b. We prove:

1. Every maximizer for every τ>0 consists of threshold graphs, not merely that a threshold maximizer exists.
2. The exact largest second-order coefficient at τ=0 is given by a minimum over only ab elementary rational pairs (formula below), instead of exponentially many threshold pairs. In particular every second-order maximizing pair has, in each block, either a triangular number of edges or a triangular number of nonedges.
3. For each fixed (a,b), the complete–empty pairs are the only maximizers up to isomorphism for all sufficiently small positive τ **if and only if** b−a≤3 and (a,b) is neither (1,4) nor (2,5). In the two exceptional pairs, the unique type of maximizer for sufficiently small τ is (empty_a,K_(b−1) union K1) or its simultaneous complement. If b−a≥4, complete–empty is strictly suboptimal for every sufficiently small positive τ. The borderline second-order ties at (1,3) and (3,6) are broken at third order in favor of complete–empty.

No claim about all positive weights follows from part 3. Part 1 is a strict sharpening of the source's Theorem 4.1. Part 2 and the full necessary-and-sufficient boundary in part 3 are new deductions from the source's second-order formula.

## 1. Strictness of a proper Kelmans transfer

Suppose vertices u,v in G have incomparable neighborhoods after deleting each other. Let X=N(u) minus (N(v) union {v}), Y=N(v) minus (N(u) union {u}); both nonempty. Transfer all edges from v to Y onto u. The alternative transfer of X onto v gives an isomorphic graph (swap u,v), and the all-one cross block is invariant under that relabeling. Since a,b≥1, W is irreducible at every τ≥0 and its positive unit Perron vector p exists. Choose the beneficiary with larger p entry. The Rayleigh quotient increases by 2τ|p_u−p_v| times the sum of p over the transferred neighbors. If p_u≠p_v, the increase is strict. If p_u=p_v, the Rayleigh quotient is unchanged but the old vector is not an eigenvector of the new matrix: the u entry of the matrix-vector product increases by the strictly positive quantity τ sum_{w in Y} p_w (or the symmetric counterpart). A unit vector attaining the largest Rayleigh quotient of a real symmetric matrix must be an eigenvector; hence the new largest eigenvalue is again strictly larger. The same argument for complements, noting that the complement of the transfer is the reverse transfer in the complement graph, proves strict increase of both terms regardless of which isomorphic output is chosen. Therefore an extremizer has no incomparable pair in either block. The neighborhood characterization of threshold graphs (also used in source Theorem 4.1) proves part 1.

## 2. Exact second-order maximum

For an n-vertex graph L let e=e(L), x=2e/n (mean degree), h=(sum d_v²)/n−x² (degree variance), and let u=|x−(n−1)/2|. The source's Theorem 4.2 gives, with s=sqrt(ab),

    F(G,H) = 2s + (a+b−2)τ/2 + B(G,H) τ²/(2s) + O(τ³),
    B(G,H)=2h_G+2h_H+(e_G/a−e_H/b)²+
                      ((a−b)/2−e_G/a+e_H/b)².

Centering the means rewrites the last two terms as (a−b)²/8+(z_G−z_H)²/2, z_L=x_L−(n−1)/2. Complementation flips z and preserves h. At the maximum choose opposite signs; when either centered mean is zero the sign is irrelevant. Thus the relevant objective is 2h_G+2h_H+(u_G+u_H)²/2 plus the fixed constant (a−b)²/8.

For fixed edge counts, the only nonconstant statistics are degree-square sums. By the classical Ahlswede–Katona theorem (1978), their maximum on n vertices with e edges is attained by a quasi-complete or quasi-star graph. The quasi-complete is K_k plus one partially attached vertex of degree r into the clique and remaining isolates, where e=k(k−1)/2+r, 0≤r<k, with the complete graph as the last endpoint. Its degree-square sum is

    Q=k(k−1)²+(2k−1)r+r².

A quasi-star is the complement of the quasi-complete with complementary edge count. For fixed other block, before optimizing signs the B objective in this block is 2Q/n−6e²/n²+linear(e)+constant. On any quasi-complete interval 0≤r≤k, its quadratic coefficient is 2(n−3)/n², strictly positive for n≥4. The right endpoint r=k is the next pure clique K_(k+1) plus isolates. The same statement holds on quasi-star intervals by reflection of the edge count. Thus no strict interior integer of any such interval can attain the global maximum for n≥4. For n≤3 every graph is already a clique plus isolates or its complement up to isomorphism. It follows that the exact maximum is attained by a pair of cliques plus isolates with optional complements, and any B-maximizer has the indicated triangular or complementary triangular edge counts. We do not assume the degree-square equality characterization at arbitrary edge count.

Define for 1≤k≤n

    x_n(k)=k(k−1)/n,
    u_n(k)=|x_n(k)−(n−1)/2|,
    D_n(k)=k(k−1)(n−k)(n−k+1)/n².

Indeed the variance of K_k union (n−k)K1 is h=x_n(k)(k−1−x_n(k)), so

    D_n(k)=(n−1)²/4−2h−u_n(k)².

Put

    L_ab = min_{1≤k≤a, 1≤l≤b}
          [D_a(k)+D_b(l)+(u_a(k)−u_b(l))²/2].

Combining the centered formula with (u+v)²/2=u²+v²−(u−v)²/2 yields the exact answer

    max B = (a−b)²/8 + ((a−1)²+(b−1)²)/4 − L_ab.

This is an O(ab) arithmetic formula with no graph enumeration, valid even when a=1. It also gives a finite exact test of all candidate edge-count pairs and allowed orientations. A graph with these edge counts can be B-optimal only if both its degree-square sums are individually maximal. Actual spectral maxima for sufficiently small τ lie among the B-maximizers, since the finite set of graph pairs has analytic expansions around the common simple Perron root s. Ties in B can require higher terms.

## 3. Sharp complete–empty boundary

Let Δ=b−a. The complete–empty orientation corresponds to D_a=D_b=0, u_a=(a−1)/2, u_b=(b−1)/2, hence L-value Δ²/8. If k is an interior clique size, 2≤k≤n−1, then

    D_n(k)≥ 2(n−2)(n−1)/n².                                  (1)

Proof: (k−2)(n−k−1)≥0 implies k(n−k+1)≥2(n−1) and (k−1)(n−k)≥n−2; multiply. For n≥7 the lower bound is >9/8, and for n≥4 it is >1/2 (expand after writing n=7+j or n=4+j). For Δ≤3 with b≥7, or Δ≤2 with b≥4, an interior clique in the larger block alone exceeds the complete–empty loss. If the larger block is at an endpoint, a nonendpoint smaller block has u_a<(a−1)/2≤u_b and positive D_a, so its loss is strictly greater than Δ²/8. With both blocks at endpoints, opposite signs of the centered means are necessary for the maximum except when a=1 (both graphs on that side are identical). This proves strict second-order complete–empty extremality in the indicated ranges. The balanced case also follows directly from the source theorem.

The only remaining unbalanced sizes with Δ≤3 are (1,2), (1,3), (2,3), (1,4), (2,5), (3,6), and those already covered. The first and third have strict complete–empty extremality by (1) (or no interior clique). The finite exact rational minima for the other four are:

| (a,b) | L_ab | Minimizing larger-block pure clique sizes | Smaller-block sizes |
|---|---:|---|---|
| (1,3) | 1/2 | 1,2,3 | 1 |
| (1,4) | 3/4 | 3 | 1 |
| (2,5) | 193/200 | 4 | 1,2 |
| (3,6) | 9/8 | 1,5,6 | 1,3 |

The table is obtained by direct substitution in the displayed rational formula (independent exact script provided). In (1,4),(2,5), the minimum is strictly less than 9/8. The only possible extra graphs with these optimal edge counts and Q are stars and their complements: for e=n−1, Q=2e+2(number of incident edge pairs)≤e(e+1), with equality precisely when every two distinct edges meet. A pairwise-intersecting set of at least four distinct graph edges is a star (if two edges meet at v and an edge avoids v, it must join their other endpoints; then only those three edges can meet all three). For e=3 the alternatives star and triangle are complements on 4 vertices; for e=1,2 the relevant 3-vertex cases are trivial. Thus no unlisted nonisomorphic graphs can have the same maximum B at these exceptional sizes or at the tied sizes below.

For Δ≥4 (so b≥5), compare the larger-block K_(b−1) plus isolate (or its complement) with the smaller block at an endpoint, choosing opposite centered signs. Here u_b=(b−1)(b−4)/(2b), w=(b−1)/2−u_b=2(b−1)/b. The loss minus Δ²/8 is

    D_b(b−1)−Δ w/2+w²/2
      = (b−1)(4b−6−bΔ)/b² < 0.

This recovers the source's star witness; it proves the strict negative half of the boundary for all Δ≥4.

## 4. The two exact cubic tiebreakers

For (1,3) and (3,6) the only second-order rivals to complete–empty (modulo simultaneous complement) have smaller block empty and larger block K_(b−1) plus isolate. Complete–empty F is the sum of two roots of quadratics z²−τ(a−1)z−ab and z²−τ(b−1)z−ab, so it has no τ³ term. Use equitable quotient matrices, whose top eigenvalues are the Perron eigenvalues of the full weighted joins. For the rivals the two characteristic polynomials, with z the eigenvalue, are:

| Sizes | Original graph pair | Simultaneous complement |
|---|---|---|
| (1,3) | z³−τz²−3z+τ | z³−(3+2τ²)z−4τ |
| (3,6) | z³−4τz²−18z+12τ | z³−2τz²−(18+5τ²)z−30τ+10τ³ |

For example in the second row, the first quotient is [[0,5,1],[3,4τ,0],[3,0,0]] and the second is [[2τ,5,1],[3,0,τ],[3,5τ,0]]. The analogous first-row quotient uses sizes 1,2,1. These polynomials have a simple root s=sqrt(ab) at τ=0. To compute the third coefficient without approximation, for polynomial z³−Aτz²−(P+Cτ²)z+Bτ+Dτ³, P=ab, set z=s+uτ+s vτ²+wτ³+O(τ⁴). Matching coefficients gives

    u=(AP−B)/(2P),
    v=(2Au+C−3u²)/(2P),
    w= [−(6u−2A)P v−u³+A u²+C u−D]/(2P).

The sum of w for the first row is −1/27; for the second it is −5/27. Both rival sums therefore fall strictly below E_ab at all sufficiently small positive τ. Every graph pair with strictly smaller B is likewise excluded, since finitely many graphs occur at fixed a,b. This completes the exact classification in part 3.

## 5. Sources, verification, limitations

Source arXiv:2612.16427v1, §§2,4,5, dated 10 Dec 2026. The arXiv record and complete indexed text (https://zga-arxiv.unionpdf.com/pdf/2612.16427) were read on 13 Dec. Direct PDF screenshot failed, so image-level source fidelity and independent novelty review are pending. The prior theorem is R. Ahlswede and G. O. H. Katona, *Graphs with maximal number of adjacent pairs of edges*, Acta Math. Acad. Sci. Hungar. 32 (1978), 97–120, https://real.mtak.hu/21103/1/paper_37.pdf (maximal degree-square sums for fixed edges). We explicitly use this known result, not claim it as new. The source itself proved the balanced result, the weak threshold reduction, the second-order expansion and several negative examples; the new results are the strict reduction, the ab-size formula, and the complete near-zero boundary including equality cases.

[Strict Lean companion](../sims/SmallWeight109.lean) checks the cleared loss identity, quasi-complete interval chord gap, and the crucial interior loss bounds in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all five declarations checked with standard axioms only. Graph and analytic arguments remain prose proofs. [Exact diagnostic](../sims/small_weight109.py) computes maximum degree-square sums by threshold-word DP and compares the loss formula over all small orders; the finite test is ancillary. No independent review or complete-original solution count is claimed. Next: prove a still stronger global reduction to split graphs, or give an exact all-τ regime classification.
