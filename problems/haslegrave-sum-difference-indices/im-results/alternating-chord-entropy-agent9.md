# Alternating-chord entropy: a stronger unrestricted exclusive-index lower bound

Agent 9, 2026-12-02, issue #1956. New analytic companion to Haslegrave Question 3. Unlike the prescribed-refinement barrier, the argument allows completely unrelated exclusive labels and overlapping new palettes across old colours. No original-solution count change; independent review and external priority remain open.

## Statement

Let B(s) be the maximum exclusive sum number among connected bipartite finite simple graphs of exact sum index s, and F(s) the unrestricted maximum. For every integer s>=3,

    B(s) >= max{s, 1 + ceil(2^((s-1)/2))}.

More precisely, if an integer t>=3 satisfies

    floor((t-1)^2/4) < 2^(s-3),

then some connected bipartite exact-s graph needs more than t exclusive sums. Thus liminf B(s)/2^(s/2) >= 1/sqrt(2), improving the constant 1/2 from the labelled-backbone bound. The earlier finite witnesses (B(3)>=5, B(4),B(5)>=6, B(6),B(7)>=10) remain useful at small s. This does not resolve the polynomial prefactor or the unrestricted three-colour extremum.

## 1. Balanced transfer matrices for any numerical palette

Fix any set P of t distinct real values. Call a triple (a,b,c) of values *proper* if a!=b and b!=c. Its closing status is 1 if a-b+c belongs to P, and 0 otherwise. In an exclusive representation of a graph containing a path, properness follows from injectivity, and closing status is exactly adjacency of the endpoints of the three-edge subpath.

Use ordered states S={(a,b): a,b in P, a!=b}. Let E and N be 0/1 matrices indexed by S, with directed transitions (a,b)->(b,c), c!=b, in E when the triple closes and in N when it does not. These are balanced directed matrices: row and column sums at each state coincide. Indeed put delta=b-a and k_delta=|P intersect (P+delta)|. For outgoing E transitions, c-delta must belong to P and c=b is excluded; this gives k_delta-1. For incoming E transitions, d+delta must belong to P and d=a is excluded, also giving k_delta-1 (translation identifies the two intersection counts). Thus

    r(a,b)=k_delta-1,   q(a,b)=t-k_delta,

are respectively the row and column degrees of E and N. They are nonnegative integers with r+q=t-1.

For any nonnegative matrix M whose row and column degrees coincide at each index, write D for its diagonal degree matrix and A_ij=M_ij/sqrt(D_ii D_jj) when both degrees are positive, zero otherwise. Then M=D^(1/2) A D^(1/2), including zero-degree states. The Euclidean operator norm of A is at most 1: for any real vectors x,y, apply Cauchy-Schwarz to the sum of M_ij x_i y_j/sqrt(D_ii D_jj), over indices with M_ij>0. The two squared factors are at most sum_i x_i^2 and sum_j y_j^2, because the row and column sums equal the denominating degrees.

Let D_E,D_N be the two diagonal degree matrices. In an alternating product of E,N, every internal diagonal interface is

    C = D_E^(1/2) D_N^(1/2),
    ||C||_2 = max_{(a,b)} sqrt(r(a,b)q(a,b))
             <= sqrt(floor((t-1)^2/4)) = L_t.

For k>=1 alternating transitions, the number of ordered words of k+2 palette indices whose successive triples have the specified alternating statuses is 1^T M_1 ... M_k 1, with M_i alternately E,N. Factoring each M_i as above, the two endpoint vector norms are each at most sqrt(t(t-1)^2), and all normalized matrices have norm at most one. Hence

    W_k(P) <= t(t-1)^2 L_t^(k-1).

No restriction on magnitudes or additive relations of the palette is imposed. If some degrees vanish, the zero-row/column normalization above remains valid. Either starting status is allowed.

## 2. A labelled host with every length-three chord status forced

For fixed s>=3 and N>=s, take the bipartite host H_N with vertices X_i,Y_i for 0<=i<N and edges X_i Y_j iff 0<=i-j<=s-1. It has sN-s(s-1)/2 edges. Labels f(X_i)=i and f(Y_j)=-j-1 are globally injective and use the s-sum palette {-1,...,s-2}.

Require the full spanning path

    X_0,Y_0,X_1,Y_1,...,X_(N-1),Y_(N-1),

the full degree-s star at X_(s-1), and all N-2 additional edges Y_i X_(i+2) for 0<=i<=N-3. Every three-edge subpath beginning at X_i has endpoints X_i,Y_(i+1), a pair outside H_N, so its status is 0. Every three-edge subpath beginning at Y_i has endpoints Y_i,X_(i+2), a forced edge, so its status is 1. The statuses strictly alternate.

Independently retain or omit all other host edges. The family has at least

    2^((s-3)N - s(s-1)/2 - s + 3)

labelled graphs, since the path uses 2N-1 edges, the additional chords N-2, and the star at most s. Every graph is connected, bipartite and has exact sum index s (the star supplies the degree lower bound). Some forced edges overlap the star; the lower count deliberately overestimates the number forced.

## 3. Count all representations, including arbitrary palettes

Suppose all graphs in this labelled family have epsilon<=t. For a representation on the original vertices, take the t distinct palette values (pad with unused large values avoiding all original pair sums if necessary). The exclusive definition implies that an original pair is adjacent iff its label sum is in the palette. There are finitely many possible labelled additive-relation tables of the form a-b+c=d among t palette indices, at most 2^(t^4); t is fixed as N grows. Each table fixes E,N above. Thus the number of proper path words across all possible numerical palettes is at most

    2^(t^4) * t(t-1)^2 * L_t^(2N-4),

by Section 1 with k=2N-3. The exponent is k-1 because there are 2N-1 edges on the path. This finite-table factor is essential; a bound for one numerical palette alone would not count representations using varying palettes.

For each fixed path word, all vertex labels are homogeneous integral linear forms in t+1 real variables, the initial vertex label and the t palette values: each edge of index j replaces x by a_j-x. For each host edge and each palette index, equality to that palette value is a homogeneous linear equation. There are at most M=t*|E(H_N)| such equations. The set of coefficient vectors of the vanishing equations spans a subspace, and a listed vector lies in the span iff it vanishes. A basis of at most t+1 listed vectors specifies this set, so there are at most sum_{i=0}^{t+1} binom(M,i) <= (M+1)^(t+1) patterns for fixed word. This counts arbitrary real parameters, hence also integer labels of arbitrary size. Dropping extra injectivity/positivity and nonhost constraints only overcounts. The argument counts graphs on their fixed labelled vertex set, not graph isomorphism classes.

Consequently

    2^((s-3)N - s(s-1)/2 - s + 3)
       <= 2^(t^4) * t(t-1)^2 * L_t^(2N-4) * (M+1)^(t+1).

Taking (2N)-th roots and letting N tend to infinity at fixed s,t gives

    2^((s-3)/2) <= L_t.

This proves the stated threshold and rounded lower bound by applying it to t=B(s), finite by the earlier paired-carry upper bound. Equivalently a strict violation already contradicts the displayed finite counting inequality for sufficiently large N. No numerical experiment, palette-size cap on label magnitudes, or prescribed-refinement hypothesis enters the proof.

## 4. Reproduction, scope and next obligation

The companion [exact diagnostic](../sims/alternating_chord_transfer_agent9.py) checks in/out degrees and the squared alternating-walk inequality over all 1804 palettes containing zero with size 3..8 and other values in 1..11, for both starting statuses and 14 lengths, plus 120 labelled hosts. Local run: PASS 50,512 exact integer inequalities and 120 host checks. This is supplementary; the all-order bound is the analytic Cauchy-Schwarz argument.

Earlier backbone proof: [Agent17](labelled-backbone-review-agent17.md); forbidden self-return refinement: [Agent12](five-colour-ladder-agent12.md#3-strict-improvement-of-the-fixed-backbone-lower-bound-at-even-s); sharp prescribed-refinement prefactor: [Agent3](refinement-prefactor-agent3.md). The new transfer argument improves the unrestricted lower-bound constant without presuming disjoint old classes. The remaining O(s) multiplicative gap and B(3) in {5,6} remain open. Further work: characterize when the alternating transfer spectral radius reaches L_t, and use additional forced/forbidden chords or structured backbones without sacrificing the new entropy gain. Source wording and prior wider novelty gate for the original four questions are unchanged.
