# A Schur-positivity obstruction and a Young-shape transfer formula

## Status and exact scope

The original Liu–Mészáros–Morales Conjectures 6.1 and 6.4 (arXiv:1610.08370, 2019) concern **coefficientwise** positivity. They do not require two-variable Schur positivity. The preceding all-order clique-four result and unique-K5 extension establish the stronger property in restricted classes. That strengthening cannot hold generally: both E(G) and a single-edge difference fail Schur positivity on a graph with twelve vertices. All coefficients in this example are nonnegative, so this is not a disproof of the original conjectures. Priority of the strengthening/counterexample has not been independently reviewed.

## Witness (direct, independently reproducible)

Use vertices 0 through 11 in the source's reverse degree order. The root is 0. For every i>0 orient all its edges to smaller labels, which are exactly the prefix 0,...,d_i-1. Let

    G: (d_1,...,d_11) = (1,2,3,4,5,6,4,4,2,2,2)
    H: (d_1,...,d_11) = (1,2,3,4,5,6,4,4,2,2,1).

The common clique on 0,...,5 and independent outside vertices with nested prefix neighborhoods make both graphs threshold. Their ordinary degrees, in these labels, are (11,11,8,8,6,6,6,4,4,2,2,2) and (11,10,8,8,6,6,6,4,4,2,2,1), respectively. H is connected, and G adds just edge 1--11. Thus both are valid for the source conjectures; G has clique number seven.

Write h_m= sum_{j=0}^{m-1} q^{m-1-j}t^j for m>0 and C=q+t-qt-1. An edge carrying 0 contributes 1, an edge carrying positive m contributes h_m, and a vertex with k positive outgoing edges contributes C^(k-1). The latter is exactly the source weight C^(#positive edges-n) when multiplied over all n nonroots. The weighted flow sum on a prefix graph with positive integer supplies a=(a_1,...,a_i) is given by the exact recurrence

    F(()) = 1,
    F(a) = sum_{f_0+...+f_{d_i-1}=a_i, f_j>=0}
               C^(#{j:f_j>0}-1) prod_{j:f_j>0} h_{f_j}
               F(a_1+f_1,...,a_{d_i-1}+f_{d_i-1},a_{d_i},...,a_{i-1}).

For the original unit supplies E=F(1,...,1). This follows by partitioning all feasible flows according to the entire outgoing vector of the largest remaining vertex: its supply must be exhausted, and the remaining incoming units add to its destinations' supplies. No positivity or tableau hypothesis enters the recurrence.

The exact homogeneous degree-17 coefficient rows, ordered by q-exponent 0 through 17, are:

    E(G):   3613 7403 9448 10266 10529 10595 10606 10606 10605 10605 10606 10606 10595 10529 10266 9448 7403 3613
    E(H):   1378 2639 3229 3431 3484 3494 3495 3495 3495 3495 3495 3495 3494 3484 3431 3229 2639 1378
    E(G-H): 2235 4764 6219 6835 7045 7101 7111 7111 7110 7110 7111 7111 7101 7045 6835 6219 4764 2235

Here E(G-H) in the row label means E(G)-E(H), not a graph with the edge-set difference. A symmetric homogeneous two-variable polynomial of degree D is Schur-positive iff its coefficient sequence is nondecreasing through floor(D/2), because s_(D-j,j)=(qt)^j h_(D-2j+1). The coefficient decrease from index 7 to 8 above implies a Schur coefficient -1 for s_(9,8) in both E(G) and E(G)-E(H).

The certificate [direct_sparse_agent149.py](../sims/direct_sparse_agent149.py) implements the recurrence with exact signed integer coefficient dictionaries. It also checks nonnegativity, symmetry, support sizes (325,300,324) and total degrees (24,23,24). It passes locally and is independent of the rational-function calculation below. An additional packed direct recursion independently agreed exactly. There is no claim of a minimal witness.

## General finite Young-shape transfer

For a complete core on labels 0,...,r, let the supply vector on positive core vertices be a_j>0. Outside independent vertices have unit supply and degree d (prefix 0,...,d-1), with multiplicity m_d. Let W(z)=1+C sum_(m>=1) h_m z^m=(1-z)(1-qt z)/((1-qz)(1-tz)). For a Young diagram lambda, each box in column x and row y, starting at 0, has content c=q^x t^y. Define B_lambda=sum of its contents. Let A(lambda), R(lambda) denote addable and removable boxes.

Exact row telescoping gives

    P_lambda(z) = prod_{box in lambda} W(c_box z)
                = (1-z) prod_{u in R(lambda)}(1-qt c_u z)
                        / prod_{v in A(lambda)}(1-c_v z).

Indeed a row of length ell at row y contributes (1-t^y z)(1-q^ell t^(y+1) z)/[(1-q^ell t^y z)(1-t^(y+1)z)]. Equal adjacent lengths cancel the corresponding factors; the remaining factors are exactly the corner factors and 1-z.

Over Q(q,t), contents of distinct addable boxes are distinct and the pole factors are simple. For any positive integer a, coefficient extraction by partial fractions gives [z^a]P_lambda/C=sum_(v addable) K_(lambda,v)c_v^a, where

    K_(lambda,v)= [prod_{u in {1} union {qt c_w : w removable}} (1-u/c_v)]
                 / [C prod_{w addable, w != v}(1-c_w/c_v)].

To prove the transfer, induct on r, expanding the weighted flow kernel on the first r vertices into Young paths. For outgoing flows of new vertex r into the previous core vertices, the existing term's factors c_j^{a_j} acquire c_j^{f_j}; the root has c_0=1. Summing all outgoing allocations of supply a_r gives [z^a_r]prod_j W(c_j z)/C, because each positive edge supplies one C and the vertex requires division by one C. By the corner identity this extends the existing path by one addable box and multiplies by K_(lambda,v)c_v^{a_r}. Initially the root box (0,0) contributes 1. This proves an exact rational expansion whose sum is the polynomial F, without relying on any positivity assertion.

A unit leaf of degree d contributes B_(lambda_d) where lambda_d is the shape after the first d core vertices, including root. Thus multiply the path's contribution by B_(lambda_d)^{m_d} for every d. The path expansion can be evaluated by dynamic programming across shapes of sizes 1,...,r+1, not by enumerating every tableau. Incrementing supply a_j from 1 to 2 multiplies the step-j transition by one extra c_v. Degree-one unit leaves contribute 1 and can be ignored.

For all threshold graphs in reverse degree order, an inclusion can be decomposed into individual threshold-preserving edge additions: add an inclusion-minimal missing edge in the downward-closed set of pairs (i,j), i>j. If edge (i,j) is eligible, i has no higher neighbor before addition, since that neighbor would force (i,j) already present. Also i's earlier neighbor set must be exactly 0,...,j-1. The difference consists precisely of flows where the new unit leaf edge carries one unit. Delete vertex i and increment supply at j. In particular every cover difference is a core-plus-leaves calculation with one extra supply at a core vertex (or a degree-one/star baseline). The exact shape transfer thus allows a finite exhaustive positivity search much faster than enumerating all flows.

A single-layer coefficientwise check or finite search cannot prove the original infinite conjectures. The Schur obstruction rules out a uniform Schur-positive explanation; an actual coefficientwise counterexample or a different general cancellation theorem remains necessary. The shape formula is derived here directly; it may overlap known Tesler/Macdonald tableau identities for complete cores, so no standalone novelty claim is made for those identities.
