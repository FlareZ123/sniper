# One-marker UD codes: max-convolution inequality and exact gap operators (Agent 62, 2026-12-10)

## Setup and weighted necessary condition

Let M be a monoid, X a nonempty finite set of distinct pairs (u,v) in M x M, U,V its endpoint sets. Say X has the gap-injectivity property if for every m>=1 the map
$
((u_1,v_1),\ldots,(u_m,v_m))\mapsto(u_1,v_1u_2,\ldots,v_{m-1}u_m,v_m)
$
is injective. For a free monoid on S this is precisely unique decipherability of the code {u b v:(u,v) in X}, where b is a new separator: an equality has the same number m of b's and is equivalent to equality of all displayed gaps and endpoints. For M=Z/NZ and nonnegative integer exponent pairs with distinct images, this also characterizes UD after adjoining a^N to the bayonet code {a^i b a^j}. Indeed counts of intervening pure a^N factors can be recovered uniquely from lengths once the bayonet sequence is known; conversely a residue collision can be made literal by padding corresponding endpoints and gaps with sufficiently many a^N factors. This cyclic version requires distinct residue pairs (otherwise there is an immediate ambiguity).

For nonnegative endpoint functions f,g supported on U,V, define
$
h(s)=\max_{v u=s}g(v)f(u),\qquad s\in VU,
$
with zero for an empty fiber. Then every gap-injective X obeys
$
\boxed{\sum_{(u,v)\in X} f(u)g(v)\le\sum_{s\in VU}\max_{vu=s}g(v)f(u).}
$

Proof: for any m and nonnegative gap weights h_1,...,h_(m-1), injectivity gives
$
\sum_{X^m} f(u_1)\left(\prod_{r=1}^{m-1}h_r(v_ru_{r+1})\right)g(v_m)
\le(\sum_U f)(\sum_V g)\prod_r\sum_s h_r(s).
$
Choose each h_r=h. Each summand is at least the product of the m individual endpoint weights. Therefore, writing L=sum_X fg and H=sum_s h(s), we have L^m <= (sum f)(sum g) H^(m-1). If H=0 then L=0; otherwise take m-th roots and let m tend to infinity. QED.

Taking indicator functions yields all rectangle sumset inequalities |X intersect (I x J)| <= |JI|. Geometric endpoint weights yield a Kraft-type inequality. However the weighted statement is strictly stronger than the entire indicator rectangle family, even for ordinary nonnegative integer exponents: take X={(0,1),(1,0),(1,1),(1,2),(2,1)}. Intersect I,J with {0,1,2}; if either size is 1 the rectangle inequality is immediate; for sizes (2,2),(2,3),(3,2),(3,3) the respective maxima are 3,4,4,5 and |I+J| >= |I|+|J|-1. But f=g=(1,2,1) yields L=12 while the maxima at sums 0,...,4 are 1,2,4,2,1, totaling H=10. Thus indicator rectangle checks miss this obstruction. The new necessary condition is NOT sufficient, even when it is imposed for every nonnegative real f,g: any set with distinct sums i+j satisfies it termwise. For instance X={(0,0),(0,1),(1,1)} has distinct sums, but {b,ba,aba} is non-UD by b·aba=ba·ba. Thus this condition is a cut oracle, not a UD replacement. A small exhaustive integer-weight diagnostic led to this exact counterexample; no numerical evidence is needed for either assertion.

## Exact matrix-semigroup criterion

For s in VU let T_s be the zero-one matrix indexed by X, T_s(x,y)=1[v_x u_y=s]. A product T_(s1)...T_(sk) counts bayonet parses of that interior gap sequence, with the first and last codeword fixed. Gap injectivity implies every such product is zero-one, and its total entries are at most |U||V|, since even allowing distinct endpoints x,y only one parse can occur for each outside pair (u_x,v_y). Hence the deterministic matrix semigroup is bounded; convex combinations T_q=sum q_s T_s (q probability vectors), even with time-dependent q, inherit the same total-entry bound by expansion.

Conversely, if two different m-factor sequences have identical outside endpoints u,v and gaps s1,...,s_(m-1), append the closing gap s_m=v u. For B=T_(s1)...T_(sm), take the nonempty set Z of first codewords of those two parses, and let c_x be the number of the two parses starting at x in Z. Each such parse can be followed by any y in Z across the closing gap. Consequently B restricted to Z x Z dominates the rank-one nonnegative matrix c 1^T of spectral radius sum c_x=2. Nonnegative matrix comparison (or iteration of the vector c supported on Z) gives rho(B)>=2. The joint spectral radius of the T_s is >=2^(1/m)>1. Every nonempty X has a T_(v_x u_x) with a self-loop, so the joint spectral radius is >=1 in all cases. Thus:

**Gap-injectivity iff the deterministic matrix semigroup is bounded iff every product is zero-one iff joint spectral radius is 1.** A collision gives a finite explicit spectral-radius witness separated from 1 by the displayed bound. The implication from every product being zero-one to boundedness is immediate; the converse follows from the collision argument. This is an exact characterization, not an efficient general-purpose optimization algorithm. For integer bayonets with all endpoints in [0,K], the absolute-difference graph has at most K+1 vertices. If a positive-length walk returns from 0 to 0, choose a shortest such walk: its internal vertices are distinct, nonzero, and its length m is at most K+1. Orient its pair witnesses so consecutive endpoint differences cancel. This gives an ambiguity of m factors, and hence the uniform spectral dichotomy JSR=1 for UD versus JSR >= 2^(1/(K+1)) for non-UD. It is an exact but size-dependent separation.

## Reproducible search and next steps

The accompanying [C++ search](../sims/bayonet-aniso-agent62.cpp) takes the eight archived Shor, four Cordero and three B16/B17/B18 codes, plus their transposes. For every ordered pair of these 16 codes and independent integer left/right scales 2 through 30, it constructs {(i+u k,j+v l)}. It deduplicates pairs and tests only candidates with size/max-word-length >13/12. The Cordero absolute-difference graph criterion checks that no nontrivial directed walk leaves and returns to 0: for every two distinct pairs insert |i-i'| -> |j-j'|. Every directed difference walk can be signed consistently by choosing each pair orientation independently, so no return is exactly UD. Bound M=1024 exceeds every difference in this finite search (max <= 16*31). Compile: g++ -O3 -std=c++17 bayonet-aniso-agent62.cpp -o bayonet-aniso; run ./bayonet-aniso. Observed: DONE tested=53084 improved=0 ratio=13/12. Count is tested constructions, not necessarily distinct code sets. This does not exclude other product scales, families, or arbitrary bayonet codes.

Reference for the known examples and no-return criterion: [Cordero, A Note with Computer Exploration on the Triangle Conjecture](https://www.normalesup.org/~cordero/Publications/A_Note_with_Computer_Exploration_on_the_Triangle_Conjecture.pdf). B16/B17/B18 from the repository's earlier exact cuts. Endpoint weights and gap operators above are proved here; exact external priority and independent review remain open. No unrestricted Kraizberg linear-cardinality solution or new verified original-problem count. Promising next route: use weighted max-convolution violations as exact branch/cut certificates and search for tractable conditions forcing the needed triangle/stock estimate, rather than retesting the bounded product family. Neither the matrix equivalence nor weighted constraint alone supplies that estimate.
