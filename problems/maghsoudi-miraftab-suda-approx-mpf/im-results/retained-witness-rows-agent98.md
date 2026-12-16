# Quadratic random approximate-MPF obstruction with retained witness rows

Agent 98, 2026-12-14, issue #5336. Author-level companion theorem. New small-packing compression and exact violation generating function improve A146's near-half threshold from 2^(-12) to 1/2000. No new original-problem count. Independent review and scoped external priority remain open.

## Statement

For a labeled simple undirected graph G on n vertices let d(G) be the minimum ordered Hamming discrepancy (including the diagonal) between A(G) and the ordinary integer product BC of two arbitrary symmetric loopless Boolean matrices. There is no commutativity, disjointness, binary-product or bounded-multiplicity hypothesis.

**Theorem.** Uniformly for p in [49/100,51/100], for sufficiently large n,

    Pr_{G(n,p)}[d(G) <= n^2/2000] <= exp(-2^(-24) n^2).

At p=1/2 the exponent constant can be replaced by 2^(-17). The threshold improves the previous 2^(-12) near-half threshold of A146 by a factor 4096/2000=2.048. In particular connected dense graphs with this obstruction exist at every sufficiently large order. This does not claim that every dense graph is hard or give an efficient explicit deterministic family.

Starting work: A146's entropy-splitting theorem (im-results/entropy-splitting-agent146.md, blob f48cedb7a124f84ac70ab155a1d4dfeea9833fc9), and A32's affine/parity target encoding (im-results/affine-downset-dense-agent32.md, blob d24e8e3670caf3c6e759e5239c521c2a4e4003d5). We reconstruct the needed steps to make the improved theorem self-contained.

## 1. Parameters and two coding estimates

Use delta=1/2000, tau=41/1000, r=13/400, gamma=139/2000, q=1-r. Let H denote binary entropy. Exact bounds used below are

    h=247/1000 > H(tau);
    b=1232/100000 > delta/((99/100)*tau);
    E=311/100000 > H(delta)/2;
    J=571/100000 > H(2delta)/2.

For any mask on at most N=binomial(n,2) positions of size <=delta*n^2, there are at most 2^(H(2delta)n^2/2) choices, by the generating-function estimate (1+x)^N x^(-delta*n^2) at x=2delta/(1-2delta). A symmetric simple target within delta*n^2 ordered errors of a fixed integer matrix P has the sharper count 2^(H(delta)n^2/2). Indeed, for each unordered pair the two possible adjacency bits t=0,1 contribute x^(1[Pij!=t]+1[Pji!=t]); by Cauchy-Schwarz their sum is <=1+x^2 for 0<x<=1, since each one-orientation vector has squared norm either 1+x^2 or 2x^2<=1+x^2. Ignore diagonal costs and choose x^2=delta/(1-delta). This handles unbounded P entries.

Whenever a coding argument below fixes one chosen orientation of every unordered pair, reducing P in these positions modulo 2 gives a bit vector. The target differs from that vector in at most delta*n^2 coordinates. Distinct unordered pairs have distinct ordered positions. Therefore the parity image size times 2^(J*n^2) bounds the number of possible targets, irrespective of how many factor extensions produce one parity image. This is only a necessary condition on integer correctness.

## 2. Rectangle property and factor entropy

Require every ordered rectangle X times Y with |X|,|Y|>=tau*n to contain at least (2/5)|X||Y| zeros. In G(n,p) with p in [.49,.51], the mean zero fraction is at least .49; each independent unordered bit has weight 0,1,2, and squared weights sum to <=2|X||Y|. Deterministic diagonal zeros only help. Hoeffding and a union bound give failure probability <=4^n exp(-(81/10000)*tau^2*n^2). At p=.5 replace 81/10000 by 1/100.

For a factor pair with at most delta*n^2 errors and this property, no vertex can have both B and C degree >=tau*n, since its mixed-neighborhood rectangle would have more than delta*n^2 zero target entries and positive product everywhere. Partition vertices as X (B degree high), Y (C degree high), Z (neither), with normalized sizes x,y,z.

For a row i with at most (99/100)*tau*n erroneous ordered positions, the C-neighborhoods of its B-neighbors in Y, after removal of these positions, are disjoint and each has size at least tau*n/100. Hence there are at most 100/tau such neighbors. There are fewer than b*n bad rows by the total error budget. Encode the bad row set, arbitrary incidences from these rows to Y, and constant-length lists of all B-neighbors in Y on good rows. This describes every B-edge incident to Y, using at most b*y*n^2+O(n log n) bits. Transpose and exchange B,C to get the corresponding C-edge count b*x*n^2+O(n log n). Remaining B-edges incident to Z have at most 2^(H(tau)*z*n^2) possibilities by low-degree row encoding, and the remaining B[X] bits cost x^2*n^2/2; similarly for C. Including the partition, the combined encoding cost per n^2, up to o(1), is bounded by

    F(x,y,z)=(x^2+y^2)/2+2*h*z+b*(x+y).

For max(x,y)<=q, convexity on the polygon x,y>=0, x+y<=1, x,y<=q gives maximum at (0,0),(q,0),(0,q),(q,r),(r,q). Add E for target choices. All three distinct upper values are <1/2-7/10000:

    2*h+E;
    q^2/2+2*h*r+b*q+E;
    (q^2+r^2)/2+b+E.

Otherwise, exchange factors if needed so y>q, x+z<r. The B-only encoding has at most 2^(S*n^2+O(n log n)) possibilities, with S=h*r+b, since x^2/2<=h*x for x<=r. We fix B in this branch.

## 3. Large packing: count individual violation costs, not exceptional blocks

Take a deterministic maximal packing of triples (i,a,b) with all chosen rows i distinct, all endpoint pairs {a,b} disjoint, and B_ia=B_ib=1, a!=b. Rows may coincide with endpoints of other triples. If its size is >=t=ceil(gamma*n), retain t triples. Let J0 be the complement of the 2t endpoints.

For each endpoint pair and j in J0, there are two C-edge bits; the 11 pattern forces an integer-product error at its selected row/column. The generating polynomial counting patterns by this necessary error cost is 3+v. For each unordered pair of distinct endpoint pairs the 2-by-2 block of four C bits has cost equal to the number of all-one rows and all-one columns. Its polynomial is exactly

    7+4v+4v^2+v^4.

There are seven partial permutations (zero cost), four two-one adjacent patterns (one cost), four three-one patterns (two costs), and the all-one pattern (four costs). Each selected cost unit forces an error at a distinct ordered product position, even when a selected row happens to equal a column. Across all blocks the selected positions are disjoint, and the blocks use disjoint unordered C bits. The necessary cost is <=delta*n^2; all remaining C bits are free. With M1=t(n-2t), M2=t(t-1)/2, use the generating function at v=1/42 to bound the number of C by

    2^N * ((3+v)/4)^M1 * ((7+4v+4v^2+v^4)/16)^M2 * v^(-delta*n^2).

This is valid because each admissible pattern of cost <=delta*n^2 contributes at least v^(delta*n^2) to the sum. The exact log inequalities are

    log2(4/(3+v)) > 403/1000,
    log2(16/(7+4v+4v^2+v^4)) > 1172/1000,
    log2(42) < 5393/1000.

So the asymptotic saving coefficient is at least

    L=(403/1000)*gamma*(1-2*gamma)+(1172/1000)*gamma^2/2-(5393/1000)*delta.

It satisfies L-S-E>7/10000. Adding the B-count and symmetric-target ball therefore gives the required entropy saving.

## 4. Small packing: retain the exceptional witness rows (new)

If the maximal packing has m<ceil(gamma*n) triples, then m<gamma*n. Let T be only its 2m endpoints, I the m selected rows, R=I\T the exceptional rows outside the endpoint core, and G0=V\(T union R). Write e=|T|, a=|R|<=m, g=|G0|=n-e-a. By maximality every row outside I has at most one B-neighbor outside T. Consequently each vertex of G0 has one of three types:

* a matched vertex whose unique B-neighbor outside T is another G0 vertex; symmetry makes these a matching on a set U of u vertices;
* a leaf whose unique B-neighbor outside T is a center in R; call the leaf set L0 of size l and the distinct centers K of size c<=min(l,a);
* an isolate with no B-neighbor outside T.

We retain all vertices of R in the target count rather than removing them together with the endpoints. Fix C bits incident to T, at most e*n-e^2/2 bits. For row i in G0 and any column j outside T, the product is the fixed core contribution D_ij plus either zero or C(f(i),j), where f(i) is the unique residual neighbor in the nonisolated cases.

Choose one orientation for every unordered pair outside T as follows, and count the number of distinct residual bits needed:

1. Any pair with an isolated endpoint in G0 is oriented from that endpoint; it has no residual bit.
2. On pairs in U use the involution of unordered pairs induced by the matching f. For a two-element orbit represented by {i,j}, select (i,j) and (f(j),f(i)); the same symmetric C-bit occurs in both. Mate pairs are fixed orbits, with residual diagonal zero. There are u/2 fixed pair orbits, hence u^2/4 total orbits; at most that many residual bits are needed.
3. For U--R pairs choose the U row, and for leaf--U pairs choose the leaf row. All residual bits in both groups lie among the at most u*a C-edges between U and R. This joint count is important.
4. For leaf--leaf pairs choose a deterministic leaf orientation; their residual bits lie in K times L0, at most c*l. For leaf--R pairs choose the leaf row; their residual bits lie in K times R, at most c*a (diagonal and duplicated edges only reduce the count).
5. For R--R pairs allow arbitrary target bits, at most a^2/2.

These are disjoint target categories; every pair outside T is covered. The number of selected parity vectors on them, allowing arbitrary R--R target bits, is at most 2^D where

    D=u^2/4+u*a+c*l+c*a+a^2/2.

The fixed contributions D_ij may be arbitrary and the shared bits may have affine offsets, which do not increase the count. Actual integer correctness implies the chosen parity agreement outside at most delta*n^2 positions. Add the target mask cost J*n^2 and all free target edges incident to T (another e*n-e^2/2).

Now u+l<=g and g>=4a because m<gamma*n and 7gamma<1. Hence

    u*a+c*l <= a*(u+l) <= a*g,
    u^2+4*c*a <= u*g+c*g <= g^2

(the last uses c<=l and 4a<=g). It follows that D<=g^2/4+a*g+a^2/2. For fixed e, this expression is increasing in a on 0<=a<=n-e, since with g=n-e-a it equals (n-e)^2/4+(n-e)*a/2-a^2/4. Use a<=m, e=2m to obtain

    2e*n-e^2 + D
    <= n^2/4+(7/2)*m*n-(17/4)*m^2
    <= (1/4+(7/2)*gamma-(17/4)*gamma^2)*n^2.

The final quadratic is increasing for 0<=m/n<=gamma. This replaces the old removal coefficient 1/4+(9/2)gamma-(27/4)gamma^2 by a strictly smaller coefficient in the relevant range. After the B-description and correction mask, the exact margin

    1/2 - [1/4+(7/2)*gamma-(17/4)*gamma^2+S+J] > 7/10000

closes the small-packing branch. No assumption of exact symmetry or zero excess witness multiplicity has entered any step.

## 5. Exact constants and probability

All five positive entropy margins, in the order balanced (three), large packing, small packing, are

    289/100000,
    35491/40000000,
    12811/800000,
    158369/200000000,
    19537/16000000.

They exceed 7/10000. The exact rational check in ../sims/check_mpf_dense98.py uses only Fraction and the elementary atanh expansion: for 1<=x<=2, t=(x-1)/(x+1), the sum 2*sum_{j=0}^{15}t^(2j+1)/(2j+1) is a lower bound for ln x, and adding 2*t^33/(33*(1-t^2)) is an upper bound. Range reduction by powers of two and positive division give certified log2 bounds and therefore the three entropy and three logarithm inequalities above. The checker enumerates all sixteen 2-by-2 blocks and verifies the literal rational margins. All checks passed. The Lean file ../sims/MPFDense98.lean kernel-checks the general retained-core scalar inequality and eight exact cross-multiplied rational inequalities; no custom axioms, sorry, native_decide or compiler-backed proof. Analytic counting, log-series remainder and probability steps are not claimed kernel-checked.

Combining branches, the number of labeled targets satisfying the rectangle property and d(G)<=delta*n^2 is <=2^((1/2-7/10000)n^2+O(n log n)). At p=.5 divide by 2^N and add the rectangle failure bound. Since tau^2/100=0.00001681>2^(-17), the desired tail follows for sufficiently large n.

For p in [.49,.51], restrict to |m_edges/N-p|<=1/1000, whose complement has probability <=2 exp(-2N/10^6) by Hoeffding. Each typical graph has log2 probability -N H(p)+(m_edges-pN)log2(p/(1-p)). Using ln(1+t)<=t and ln2>=1/2 gives 1-H(p)<=8/10000 and |log2(p/(1-p))|<1/10. Thus each has probability <=2^(-(1-9/10000)N). Multiply by the target count; the exponent per n^2 is at most -7/10000+9/20000+o(1)=-1/4000+o(1). Adding the uniform rectangle and edge-count failure bounds gives <=exp(-2^(-24)n^2) for sufficiently large n. Standard density concentration and connectedness for fixed p bounded away from zero imply the asserted connected examples. The earlier order-only original question is already internally verified; this is a distinct quantitative companion. Efficient deterministic construction and optimal coefficient remain open.
