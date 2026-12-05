# Prescribed Dao numbers via gated iterated state graphs

Agent76, 2026-12-05, issue #3989. New author-level companion; independent review and external priority pending, no additional original count. Dependencies: ungated iterated chain [proof](iterated-binomial-state-graphs-agent76.md) exact blob 5765fff380f07cfec514c854560026eb9a03c4c2; arbitrary linear-terminal-map separable realization (A56 exact blob 864b8acf1581bd3e1333959e4d9557757711d94e, §§2–4); weighted rational realization (A44 exact blob 15016d48304b0c9980d847b23cba035f89418fcf, §§2–7). We remove the subsequence restriction at the level of growth exponents.

## 1. Statements

Fix k>=2, L>=3 and n>=2k+2. For every integer d>L and every field K there exist complete equicharacteristic CM and Gorenstein local domains over K, generically finite separable over a parameter power series subring, with minimal parameter reduction I, r_I(m)=L, and all three literal Dao numbers equal to d. For fixed n,k,L, put D=d^(1/(k+1)). Their multiplicity and embedding dimension satisfy

    e, edim = O(D log(d+1)).

If n>=2k+4, the logarithm can be removed:

    e, edim = O(D).

In this second dimension range, writing a=L-2, there also exist CM domains with

    e=O(D), edim=O(D^(1/a)).

The latter bound uses a different, weighted algebra, not the Gorenstein variant. Further, for the explicit ungated subsequence in the pinned iterated proof (already n>=2k+2), the same weighted CM realization gives e=O(D), edim <= (a+o(1))s^(1/a), where s~(k+1)2^(1/(k+1))D; in characteristic zero the constant a can be replaced by (a!)^(1/a). None of these constants or exponents is asserted universally optimal. The prior sharper leading multiplicity constants on the ungated subsequence remain valid.

## 2. A gated ideal with exact finite-length torsion end

Use S=K[x_0,y_0,...,x_k,y_k], a common radix m>=2, integers 0<=b_i<=m-1 for 1<=i<k and b_k=0, c_i=m+b_i, and 5<=P<=Q. Set

    f_i=x_(i-1)y_i^m-y_(i-1)x_i^m,
    J=(x_0^P,y_0^Q,(x_i,y_i)^(b_i) f_i : 1<=i<=k).

For a monomial write p_i for its total exponent of pair i, v_i for its x_i exponent. A literal binomial move changes (v_(i-1),v_i) by +(1,-m) or its negative if both endpoints lie in the digit box and p_i>=c_i. Indeed the remaining monomial in pair i after the m consumed factors has degree p_i-m and is divisible by some degree-b_i monomial exactly when that degree is at least b_i. The two orientations give the same criterion. Thus the connected components are exactly the segmented weight fibers of §2 of the pinned ungated proof, with enabled edges determined by p_i>=c_i instead of p_i>=m. The fiber-connectivity proof applies unchanged: enabled edges have capacity at least m, which is all its carrying argument needs. Component kills, basis over every K, and invariant weight inequalities are unchanged.

Put A_i=m^(k-i) and

    E_k=A_0 P+Q-2-sum_(i=1)^(k-1)(A_i-1)c_i.

We claim end H^0_(all variables)(S/J)=E_k. For all edges enabled and p_0<Q, multiplication by any power of y_k injects the whole component vector space at fixed p (same weights, same enabled edges, no y_0^Q kill). For all enabled and p_0>=Q, a surviving component of weight u and tail capacity T=sum_(i>=1)A_i p_i satisfies

    A_0(p_0-Q)+T+1 <= u <= A_0 P-1.

Its degree is p_0+T-sum_(i=1)^(k-1)(A_i-1)p_i <= E_k. If the first disabled edge is i, a later enabled edge j>i provides injective multiplication by arbitrary powers of x_j on that whole vector space (same segment decomposition, same root segment). If none, the suffix has degree at most sum_(j=i)^k(c_j-1); the prefix has no finite-length torsion when p_0<Q and i>=2 by the previous last-prefix y variable injection, and otherwise its surviving degree is at most E_(i-1) defined by the same formula for the truncated list, with E_0=P+Q-2. For i=1 this last bound holds directly. Here the prefix degree bound is for arbitrary surviving components, so covers cancellations. In the truncated weights A_i^(j)=m^(j-i), one has

    E_j-E_(j-1)=(m-1)(P m^(j-1)-sum_(i=1)^(j-1) m^(j-1-i)c_i).

The sum is at most (2m-1)(m^(j-1)-1)/(m-1) < 3m^(j-1) (zero for j=1). Hence the parentheses are at least 2m^(j-1); for j>=2 this gives E_j-E_(j-1)>c_j-1, and for j=1 it follows from P>=5. All disabled strata therefore have torsion end strictly below E_k. This argument bounds homogeneous vector spaces, not merely individual monomial torsion.

For attainment take

    p_0=Q, p_i=c_i (1<=i<k),
    p_k=A_0 P-2-sum_(i=1)^(k-1) A_i c_i,
    v_0=1, v_i=c_i (1<=i<k),
    v_k=A_0(P-1)-1-sum_(i=1)^(k-1) A_i c_i.

The sum is strictly below 3A_0, so v_k>=1 and p_k-1>=m; also p_k-v_k=A_0-1. Thus the top and the two penultimate monomials obtained by division by x_k or y_k are feasible, fully enabled even after division. Their weights and capacities have exactly the values in §3 of the pinned proof: top u=A_0P-1,T=A_0P-2, penultimate weights respectively A_0P-2,A_0P-1 and capacity T-1. The top survives, is killed by all variables, and its degree is E_k. The two distinct penultimate classes are each carried to the top by their respective missing variable, and killed by every other variable (earlier weights >=2; root y multiplication increases the lower kill threshold by A_0). The distinct-positive-weight grading of the pinned proof, with deg y_i=(i+1)(A_0+1), deg x_i=deg y_i+A_i, also makes the gated ideal homogeneous. The sum of the variables is therefore filter-regular on S/J: a homogeneous associated prime containing the sum contains each distinct-degree variable, hence is the irrelevant ideal, excluded after quotienting finite-length torsion. This proves the claimed all-field input for the Dao realization.

## 3. Exact integer interpolation

Write N=d-L+3; we need E_k+2=N. Let m=floor(N^(1/(k+1))) and assume m>=max(10,4k). Small N is a bounded set for fixed k and can use the earlier all-d square-root construction. Let

    B=m^k, C=sum_(j=1)^(k-1) (m^j-1)m,
    P0=ceil((N+C)/B), X=P0 B-C-N, 0<=X<B,
    Y=X+P0+(k-1)(m-1), Z=m ceil(Y/m).

As N lies in [m^(k+1),(m+1)^(k+1)), P0=m+O_k(1) and P0>=m. If Z<=B-m, represent Z/m in k-1 base-m digits, so Z=sum_(j=1)^(k-1)m^j b_(k-j), with 0<=b_i<=m-1. Take P=P0 and Q=Z-sum_i b_i-X. Then

    P<=Q<P+(k-1)(m-1)+m,
    P B+Q-C-sum_(j=1)^(k-1)(m^j-1)b_(k-j)=N.

If Z>B-m, then Y>B-m. Put P=P0-1 and R=B-X. Now 1<=R<P0+(k-1)(m-1)+m. Use all digits zero except b_(k-1)=max(0,ceil((P-R)/(m-1))), and set Q=R+(m-1)b_(k-1). This gives P<=Q<=max(R,P+m-2)=O_k(m). The nonzero digit is at most m-1 for m>=max(10,4k): for example P0< m(1+1/m)^(k+1)+3 < 2m+3 in this range, so P-R<2m+1. The same displayed identity follows by substituting P0-1 and R. Thus both cases give P,Q=O_k(m), P>=5, b_i<m, and the identity is exactly E_k+2=N. The construction is deterministic, with no density or number-theoretic assumption about products.

## 4. Linearization using one reference variable already among the parameters

For a gated edge i with b_i>0, write c=m+b_i. Choose a reference variable z from a pair other than i-1 and i (possible for k>=2). Build a tree with root e0 and leaves G_r for r=0,...,c. Each node has a nonnegative integer potential (r,s) denoting that a root-to-node path consumes x_i^r y_i^s and produces z^(r+s). For an interval [l,h] of possible leaf indices, its common potential is (l,c-h). Start at [0,c] of potential (0,0). Split [l,h] into its two nearly equal consecutive halves [l,mid],[mid+1,h], and connect the parent to each child's common potential by a path incrementing the needed coordinate one at a time. An increment of x or y coordinate gives the linear column x_i e_u-z e_v or y_i e_u-z e_v. Continue to singleton intervals, whose potentials are (r,c-r). The resulting tree has O(c log(c+1)) edges/states: at each recursive level the sum of interval sizes is c+1, the total child-path length at most c+1, and the number of levels at most ceil(log_2(c+1)). At each r=0,...,b_i add the wrap column

    x_(i-1) G_r-y_(i-1) G_(r+m).

Here and below graph edges are undirected literal monomial replacements; no polynomial coefficient division is used.

The root monomial reachability of this arm is exactly the gated moves. Along a walk from a root monomial, if current tree state has potential (r,s), the exponent of z is the original z exponent plus r+s; wraps preserve this invariant. Project the monomial to root by adding r,s to its x_i,y_i exponents and subtracting r+s from its z exponent. Every tree traversal projects to identity. A wrap projects to the corresponding f_i orientation; at G_r the projected y_i exponent is at least c-r>=m, and the pair capacity is at least c. Reverse wraps work similarly. Every root endpoint has precisely its projected monomial, and every projected step is a valid gated move. Conversely suppose a root monomial has v_i copies of x_i and p_i-v_i copies of y_i, p_i>=c, and contains the consumed x_(i-1)y_i^m. Choose r with

    max(0,c-(p_i-v_i)) <= r <= min(b_i,v_i).

This interval is nonempty by p_i>=c and p_i-v_i>=m. The monomial allows the whole path to G_r, then the wrap, then reversal of the tree path from G_(r+m) to root. This gives exactly the desired forward move. The inverse follows by reversing the walk. Thus no extra root reachability or kills are introduced, even when the reference variable has positive exponent initially.

Attach every gated arm at a common root, use the ungated cycles for b_i=0, and the two root-kill branches of the pinned proof. Different arms meet only at root, so a walk between root monomials splits into arm excursions; kill walks are similarly followed by a single final kill-branch excursion. This proves the root submodule is exactly S/J via the literal component-basis argument, not only a surjection. Modulo the root, each arm or kill branch gives its own summand, with at least one free polynomial variable: a gated arm uses at most five variables, and 2k+2>=6. Thus the sum of all variables acts injectively on each summand, comparing highest degrees in one free variable. This sum is filter-regular on the root submodule by §2. It acts injectively modulo finite-length torsion on the whole state module (use the root exact sequence), and the root is its entire irrelevant torsion. Extra parameters, if any, are killed on the root by singleton linear columns and left free on the paths. The two penultimate witnesses and end E_k are unchanged. There are O_k(m log(m+1)) states and columns, and at least one more column than state: a connected tree uses one fewer edge than vertex, the two kill columns add two, and wraps and cycles only increase the count. The matrix has full generic row rank by propagation from a kill through the connected graph.

## 5. Linear-size gate using two additional markers

If n>=2k+4, take extra parameters R,S killed on the root by columns R e0,S e0. Replace each gated tree by a chain of b_i steps from root to gate node; at each step from e_u to e_v use the two parallel columns

    x_i e_u-R e_v,   y_i e_u-S e_v.

Attach the original m-state cycle at that gate node, using x_(i-1) to y_(i-1) and m copies of y_i to x_i as in the pinned proof. For a root monomial with no R,S, at every state the sum of their exponents equals gate depth (b_i on cycle states). Project by replacing all R by x_i and S by y_i. Along chain edges projection is unchanged, and an oriented cycle traversal projects to f_i on a pair with capacity at least m+b_i. More explicitly, before every complete traversal based at gate, the b_i stored factors are unavailable to its m consumed factors. Consecutive cycle steps cannot mix with chain steps except at the gate; deleting immediate backtracks gives concatenations of complete cycle traversals between chain visits. Hence every root excursion projects only to valid gated moves, even if it uses different choices of chain edges on return. Conversely any gated move has at least b_i leftover pair factors after reserving the m consumed ones; store b_i such factors, traverse the cycle, and retrieve them on return. Marker-free root walks always return marker-free (depth zero), and root monomials with a marker factor are killed by the root columns, so no additional root identifications occur. The root module is S/J with marker variables acting by zero. Modulo root each arm uses at most six variables, and n>=2k+4>=8, so there is a free variable on every summand. All filter-regularity and witness arguments of §4 apply. There are O_k(m) states/columns. In addition the relation columns are a bounded number of consecutive-row runs with fixed linear coefficients plus bounded singleton exceptions: order the kill chains, then for each arm the marker chain followed by its cycle. The parallel chain columns form two separate runs on the same row interval. All attachment edges, closing edges, terminal kills and extra-parameter root kills are singletons.

## 6. Domain transfer; all Dao numbers and sizes

For clarity the generic linear-map realization of A56 §4 applies with no assumption that columns are linearly independent over K. The proof of the separated second Dao number in that manuscript needed independence for a small-j fullness argument, but here no such argument is used. Write M for the number of columns and pad the state module's free row space by zero rows to rank M-1. This adds only free summands to the cokernel. Over the complete parameter ring A with maximal ideal p, take the delayed-arm model

    B=A*1 + sum_(h=1)^(L-1) P U^h + V,
    rank_A(P)=M, rank_A(V)=M-1.

Use the linear column map F:P->V at total degree L and zero for higher positive products or products with V. For instance P can be the power-basis coefficient algebra of A56 §4. Associativity follows by checking total arm degree, and exact powers have scalar/arm orders as in A56 §2 and terminal block p^(j-1)V+p^max(j-L,0) J_lin. Thus r=L, minimality by the parameter fiber-cone argument, and for j>=L the terminal block of Q_j=I m^j=m^(j+1) has breakpoint t=j-L+2: zero below t, J_lin in homogeneous degrees t<=q<j and unrestricted above; Q_j m raises both by one. Let d=E_k+L-1. For j>=d the testing parameter b=sum(all parameters) is injective on the cokernel in relevant degrees q>=E_k+1, so Q_j m:b=Q_j, by the ordinary scalar and arm power colons too. For j=d-1 the top terminal lift outside Q_j has every maximal-ideal product in Q_j m; it disproves weak m-fullness. Any proposed multiplier in m has a linear parameter part killing some nonzero combination of the two penultimate classes modulo J_lin, although at least one parameter fails to kill that combination. Higher scalar terms kill it modulo J_lin since it belongs to finite-length torsion and degrees exceed E_k; positive terms annihilate the terminal. This is a witness in Q_j:c but not Q_j:m for every multiplier c. Therefore all three thresholds equal d, also over finite K.

A56's dual filtration in §3 is independent of the particular column map. Idealization by Hom_A(B,A) preserves r=L and the upper m-full colons; the top and penultimate terminal lifts act on the dual only in the scalar dual coordinate, of orders E_k and E_k-1, respectively. They are in the required dual blocks p^(d-L+1) and p^(d-L), so the lower weak and ordinary failures persist. The idealization has one-dimensional Artin socle, hence is Gorenstein. A56 §4 perturbs the column matrix by high powers to obtain a generic one-dimensional kernel, then makes the delayed-arm model congruent modulo any prescribed high p^N to a separable field algebra and makes the idealization congruent to a separable quadratic field algebra. Use N>d+2: all finite lower witnesses and reduction equalities transfer, all powers above L then agree by recurrence, and the upper colons use the fixed A-linear parameter b. Thus one obtains complete local domains of ranks LM and 2LM. The embedding dimensions are at most n+LM and n+2LM (the free A-bases also give generating sets); multiplicities equal ranks. With M bounded as in §§4–5 this proves the size claims.

Finally the A44 weighted rational realization is applicable to any bounded-run linear presentation with the exact top and two penultimate witnesses and a specified filter-regular parameter. Its proof uses only that bounded-run property and those witnesses (see §§1, 3, 5 of the pinned A44 manuscript). The two-marker chain and the earlier ungated bouquet both have bounded runs, with number depending only on n,k, and s=O(m) states. For a=L-2, its radix terminal groups give (a+o(1))s^(1/a) generators (char 0 replace a by (a!)^(1/a) using the stated curve theorem); column-driver groups use O(s^(1/L)); total free rank O(s). This proves the weighted embedding bounds in §1. It is not applied to the single-reference tree with an unbounded number of runs, nor to the Gorenstein variant.

## 7. Diagnostics and status

[Finite diagnostic](../sims/check_gated_iterated_chains.py) checks exact integer interpolation in 30,120 cases (radices up to 1000, k up to 7, seeded samples and interval endpoints), literal gated digit fibers at 180 capacity vectors / 148,120 vertices, and the one-reference gate tree by exact monomial reachability at 20 parameter pairs / 242,946 state vertices. PASS locally, 2026-12-05. The proof is uniform, independent of these finite tests. This strengthens the earlier subsequence theorem to all d with a logarithmic loss in the smallest allowed dimensions and no loss with two extra markers. Main unresolved points are eliminating the logarithm in n=2k+2 or 2k+3, better exponents per parameter, sharp leading constants uniformly, and low-embedding-dimension Gorenstein analogues. No new original count.
