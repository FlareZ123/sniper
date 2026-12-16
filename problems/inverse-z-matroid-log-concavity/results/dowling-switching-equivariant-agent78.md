# Dowling equivariant partition formula and strong tensor LC for every switching group

Agent 78, 14 December 2026. **Author-level all-rank theorem** for the natural switching subgroup \(G^n\) of every finite-group Dowling geometry, including nonabelian \(G\). A full wreath-group character formula is also established. Positivity for the entire semidirect product \(G\wr S_n\) is not asserted. Independent review and definitive priority pending.

## 1. Statements

Write \(Q_n(G)\) for the rank-\(n\) Dowling geometry, \(W_n=G^n\rtimes S_n\) for its natural switching-permutation group, \(H_n=G^n\), and \(Y_i\) for the degree-\(i\) normalized equivariant inverse Z coefficient. The convention is that of Gao–Li–Xie [arXiv:2601.17314v1](https://arxiv.org/abs/2601.17314v1). Let \(B_s\) be the braid matroid on \(s\) vertices. For \(0\le i\le s\), set
\[
E_{s,i}=\operatorname{sgn}_s\otimes Y_{\min(i,s-i)}^{S_s}(B_s),
\quad E_s(t)=\sum_i E_{s,i}t^i.
\]
At even \(s\) the rank-\((s-1)\) braid midpoint plateau makes this symmetric extension unambiguous. By the [braid coefficient theorem](braid-strong-equivariant-agent78.md),
\[
\dim E_{s,i}=(s-1)!\,c_{s,i},\qquad
c_{s,i}=\frac{(s/2)^{\min(i,s-i)}}{\min(i,s-i)!}.
\]
Put \(c_s(t)=\sum_i c_{s,i}t^i\), \(c_0=1\).

**Theorem A (exact wreath formula).** Let \(L_s=\operatorname{Ind}_{\Delta G\times S_s}^{W_s}\operatorname{Inf}_{S_s}^{\Delta G\times S_s}E_s\), where \(\Delta G\) is diagonal. The sign-twisted inverse Z polynomial of \(Q_n(G)\) is the graded set-of-blocks construction on the \(L_s\):
\[
\operatorname{sgn}_{S_n}\otimes Y^{W_n}(Q_n(G),t)
=\bigoplus_{\pi\in\Pi_n}\bigotimes_{B\in\pi}L_{|B|}(t).
\tag{1}
\]
The right hand side is understood as a natural \(W_n\)-module, permuting partitions and their tensor factors, with ordinary (not super) permutations on graded factors. Equivalently, on each partition-type orbit take induction from its stabilizer, with a wreath tensor product on equal-size blocks. Each \(L_s\) includes all \(G\)-label assignments on a block modulo common right multiplication. Thus (1) is an actual positive representation identity, not merely an identity of dimensions.

**Theorem B (switching strong LC).** For every finite \(G\), every \(n\), and every \(1\le i\le j\le n-1\),
\[
Y_i^{H_n}\otimes Y_j^{H_n}-Y_{i-1}^{H_n}\otimes Y_{j+1}^{H_n}
\]
is honest. The same holds for any finite group action factoring through \(H_n\) (and its image in the matroid automorphism group). By telescoping, all transfer lengths in Conjecture 1.4 hold for these actions.

More precisely, for any irreducible \(H_n\)-module \(V=V_1\boxtimes\cdots\boxtimes V_n\), write \(d_i(V)\) for its multiplicity in \(Y_i^{H_n}\), and \(m(B)=\dim(\bigotimes_{j\in B}V_j)^G\). Then
\[
D_V(t):=\sum_i d_i(V)t^i=
\sum_{\pi\in\Pi_n}\prod_{B\in\pi}m(B)(|B|-1)!\,c_{|B|}(t).
\tag{2}
\]
The polynomial vanishes identically if \(m([n])=0\); otherwise every coefficient is positive, symmetric, and for \(1\le i\le\lfloor n/2\rfloor\) satisfies
\[
n\le\frac{2i\,d_i(V)}{d_{i-1}(V)}
\le n+(1+1/n)^{i-1}<n+2.
\tag{3}
\]
The same bound holds for every family (2) built from arbitrary finite-dimensional complex \(G\)-modules \(V_j\), not necessarily irreducible. The proof uses a new multiplicatively closed coefficient cone and a random cycle-cut coupling with commuting invariant projections.

## 2. Proof of the exact wreath formula

A flat of \(Q_n(G)\) consists of a zero block \(Z\), and a set partition of the remaining vertices into nonzero blocks with a \(G\)-label at every vertex, modulo common right multiplication on each block. It has rank \(n-b\), where \(b\) is the number of nonzero blocks. Its restriction matroid is the direct sum of \(Q_{|Z|}(G)\) and the \(B_s\) of the nonzero blocks. Switching acts by left multiplication on labels, and permutation acts on vertices. A stabilized labelled block induces on its braid restriction only the permutation of its vertices. The transitive \(W_s\)-action on label assignments has stabilizer \(\Delta G\times S_s\) at the all-identity assignment. This proves the claimed block-induction interpretation.

Use the completed induction ring \(\mathscr R=\prod_{n\ge0}R(W_n)[t]\): multiplication of positive weights is induction from \(W_a\times W_b\) to \(W_{a+b}\), and the weight-zero unit is 1. For a sequence \(A=(A_s)_{s\ge1}\) of graded virtual block modules, define \(\mathrm{SET}(A)\) by the character rule on an element \(g\in W_n\): sum over partitions invariant under its permutation; on each orbit of \(d\) blocks of size \(s\), use the character of \(A_s\) on the return element \(g^d|_B\), evaluated at \(t^d\), and multiply the contributions of orbits. This is the ordinary graded tensor trace rule when \(A_s\) are honest. It is well-defined as a class-function formal series even for negatives. For any \(A,B\),
\[
\mathrm{SET}(A+B)=\mathrm{SET}(A)\mathrm{SET}(B).
\tag{4}
\]
Indeed expand the product over block orbits into two colors; the vertices of each color form invariant disjoint sets, and the sum over invariant subsets is precisely the induction character formula. In particular \(\mathrm{SET}(-A)\) is the multiplicative inverse of \(\mathrm{SET}(A)\). Terms of strictly positive relative degree \(2i-s\) remain strictly positive under this construction away from the constant 1: a block orbit of length \(d\) multiplies the relative degree by \(d\), and products add it.

Let \(D\) denote the sequence of sign-twisted \(Y(Q_n(G))\), including unit \(D_0=1\), and let \(C_s\) be induced from \(\Delta G\times S_s\) as above but using \(\operatorname{sgn}_s\otimes Y(B_s)\) in its original rank-\((s-1)\) degree range. Write \(C=(C_s)\) and \(L=(L_s)\). The [truncation identity](equivariant-truncation-coalescence-agent78.md) says that the full signed sum over all flats, including the top, of the restrictions' inverse Z polynomials has no terms with \(2i\le n\) in positive rank. By the [component-cycle trace formula](wreath-closure-agent78.md) this sum after global permutation sign twist is
\[
D\,\mathrm{SET}(-C).
\tag{5}
\]
Here is the sign check. The fixed zero block contributes \(D_{|Z|}\). For a cycle of \(d\) nonzero blocks of size \(s\), the sign in the alternating flat sum is \((-1)^d\), the component-cycle inverse Z trace sign is \((-1)^{(d-1)(s-1)}\), and the global permutation sign on those vertices is \((-1)^{(d-1)s}\) times the return permutation sign. Their product is \(-1\) times the return sign-twisted braid trace. The induced block character sums the invariant labelings under the return element; choosing one labeling per orbit determines the others. This is exactly the rule for \(-C\) in (5).

The sequence \(D\) is symmetric in degree \(n\). The conditions (5) with no \(2i\le n\) in positive weight uniquely determine it: in weight \(n\) the new unknown \(D_n\) occurs with coefficient 1, all other terms use lower weights, the lower half is forced, and symmetry gives the rest. Now \(L-C\) has support only in strictly positive relative degree, since the rank-\((s-1)\) polynomial agrees with its symmetric rank-\(s\) extension at \(i\le s/2\) by palindromicity. By (4), \(\mathrm{SET}(L)\mathrm{SET}(-C)=\mathrm{SET}(L-C)\), which has the required absence of low terms. Moreover \(\mathrm{SET}(L)\) is symmetric in weight \(n\), by reflection separately in each factor (equivalently, ordinary block permutations commute with graded reflection). Uniqueness proves (1).

Restrict (1) to \(H_n\), which preserves every underlying partition. On each block, \(L_{s,i}\) restricts to \(\operatorname{Ind}_{\Delta G}^{G^s}\mathbf1\) tensored with a trivial vector space of dimension \((s-1)!c_{s,i}\). Frobenius reciprocity gives multiplicity \(m(B)\) (duality does not change the dimension of invariants). The product formula (2) follows.

## 3. A coefficient cone closed under multiplication

For a nonnegative integer \(a\), let \(\mathcal K_a\) be the cone of real polynomials \(f(t)=\sum_{j=0}^a f_jt^j\) with nonnegative coefficients, \(f_j=f_{a-j}\), and
\[
2j f_j\ge a f_{j-1}\qquad(1\le j\le\lfloor a/2\rfloor).
\tag{6}
\]
All such polynomials are symmetric unimodal, including zeros. The cone contains \(c_a\), with equality in (6). **Lemma:**
\[
\mathcal K_a\,\mathcal K_b\subseteq\mathcal K_{a+b}.
\tag{7}
\]
For \(a=0\) or \(b=0\) this is immediate. Otherwise, write \(2f'-af=(1-t)P_f\), possible since symmetry gives \(2f'(1)=af(1)\). Coefficients outside each polynomial's support are defined as zero. For \(h=\lfloor a/2\rfloor\) and \(j<h\),
\[
(P_f)_j=\sum_{\ell=1}^{j+1}(2\ell f_\ell-a f_{\ell-1})\ge0.
\tag{8}
\]
These coefficients increase with \(j\). On the upper side put \(r=a-j-1\) for \(h\le j\le a-1\). Summing the tail of \(2f'-af\) and reflecting indices gives
\[
(P_f)_j=a(f_r-f_{r-1})+\sum_{\ell=1}^{r-1}(2\ell f_\ell-a f_{\ell-1})\ge0
\tag{9}
\]
because \(0\le r\le h\), with the sum empty if \(r=0,1\) and \(f_{-1}=0\). For \(r\ge1\), subtract (8) at \(r-1\) to obtain the exact identity
\[
(P_f)_{a-r-1}-(P_f)_{r-1}=(a-2r)f_r\ge0.
\tag{10}
\]
Together these give nonnegativity of all \(P_f\) and the reflected domination needed below.

For \(i\le\lfloor(a+b)/2\rfloor\), the coefficient of \((1-t)P_f g\) at \(t^{i-1}\) is
\(\sum_j (P_f)_j\Delta g(i-1-j)\), where \(\Delta g(k)=g_k-g_{k-1}\).
Pair a potentially negative term at \(k=i-1-j>(b+1)/2\) with the reflected positive term at \(k'=b+1-k\). The associated index \(j'=i-1-k'=2i-b-3-j\) satisfies
\[
0\le j<j'\le a-3-j
\]
whenever the negative term has \(j\ge0\). Thus \(j<h\). If \(j'<h\), (8) implies \((P_f)_{j'}\ge(P_f)_j\). If \(j'\ge h\), then \(a-2-j'\ge j+1\) and \(a-2-j'<h\); (10) followed by (8) again gives the inequality. The reflected first difference has opposite sign by symmetry. Each negative term has a distinct partner, and all unpaired nonzero terms are nonnegative. Hence the coefficient of \((1-t)P_f g\) is nonnegative. Interchange \(f,g\) for the other summand in
\[
2(fg)'-(a+b)fg=(1-t)(P_fg+fP_g).
\]
This proves (7), with the product's symmetry and nonnegativity automatic.

Consequently
\[
c_a c_b-c_{a+b}\in\mathcal K_{a+b}.
\tag{11}
\]
The linear inequalities (6) follow from (7) and equality for \(c_{a+b}\). The constant coefficient of the difference is zero, so its lower coefficients are nonnegative successively by (6); symmetry covers the upper half. For any partition \(\pi\) of \([n]\), let \(f_\pi=\prod_{B\in\pi}c_{|B|}\). If \(\pi'\) refines \(\pi\), successive block splits, (7), and (11) show
\[
f_{\pi'}-f_\pi\in\mathcal K_n.
\tag{12}
\]
Thus both coefficients and their lower Poisson-rate excesses \(2i f_i-n f_{i-1}\) are monotone under refinement. This strictly strengthens the earlier symmetric-unimodal refinement argument.

## 4. Invariant-tensor cycle-cut coupling

Let \(V_1,\ldots,V_n\) be any finite-dimensional complex representations of \(G\). Equip them with invariant Hermitian products. If \(m([n])=0\), every product \(\prod_B m(B)=0\), since a tensor of block invariants embeds into the total invariant space. Suppose \(m([n])>0\). Define a weighted permutation law on \(S_n\), with weight of a permutation \(\sigma\) equal to \(\prod_{B\text{ cycle of }\sigma}m(B)\). Its normalizing constant is exactly \(d_0(V)>0\) by (2); the one-cycle term alone is positive. Its expectation of \(f_{\pi(\sigma)}\) equals \(D_V/d_0(V)\).

We prove a coupling between the size partition of this weighted permutation and the size partition of a uniform permutation, with the weighted one coarser. Pick a uniformly random linear ordering \(w=(w_1,\ldots,w_n)\) of the vertices and, independently, a uniformly random priority ordering. The standard cycle-word bijection writes each cycle beginning at its least-priority element, orders cycles by decreasing least-priority element, and erases parentheses. In the word the cycle starts are exactly the left-to-right record minima of the priorities. For any fixed priority ordering the construction is a bijection from permutations to words. Given the word, the priorities have a uniform relative ordering, so indicators \(I_j\), \(j=2,\ldots,n\), of new record minima are independent Bernoulli variables of probabilities \(1/j\), and \(I_1=1\). Independence follows because the successive insertion ranks of priorities among the first \(j\) entries are independently uniform in \([j]\). In particular the \(I_j\) are independent of \(w\).

For each fixed word let \(P_k\) be the orthogonal projection onto invariants for the diagonal \(G\)-action on its first \(k\) tensor factors (identity on the remaining factors). The projections \(P_k\) commute: when \(k\le l\), \(P_k\) commutes with every diagonal group operator on the first \(l\) factors, hence with their average \(P_l\). Restrict to the image of \(P_n\), of dimension \(m([n])\). Choose a common eigenspace of the remaining projections with probability its dimension divided by \(m([n])\), independently of the priority record variables conditional on the word. Let \(A\subseteq[n-1]\) consist of indices where the selected eigenvalue is 1.

For any set of cuts \(T\subseteq[n-1]\) between consecutive word positions, the probability of \(T\subseteq A\) is
\[
\frac{\prod_{B\text{ consecutive segment defined by }T} m(B)}{m([n])}.
\tag{13}
\]
Indeed the common image of \(P_n\) and all \(P_k\) for \(k\in T\) is exactly the tensor product of the segment invariant spaces. Starting with the first cut, once that prefix is invariant, the next prefix's invariance condition reduces to invariance of the intervening segment, and induction gives the equality. The eigenbasis count gives (13).

Now condition the random word, projections' eigenpattern, and priorities on the event that every cycle cut \(j-1\) with \(I_j=1\), \(j>1\), belongs to \(A\). The resulting permutation has exactly the desired weighted law: before conditioning the permutation is uniform by the bijection, and its conditional probability of acceptance, given word and priorities, is (13). This event has positive probability (no cuts is possible). Conditional on the word and \(A\) in the accepted distribution, the \(I_j\) are still independent Bernoulli \(1/j\) for the allowed cuts, while they are forced zero for forbidden cuts. This is conditioning independent Bernoulli variables only on prescribed zero values.

Sample the accepted word and eigenpattern from their marginal distribution. Then sample fresh independent Bernoulli \(1/j\) variables \(J_j\) for every \(j>1\), and set \(I_j=J_j\) if \(j-1\in A\), zero otherwise. The \(I_j\) generate the weighted cycle partition, while the \(J_j\) generate a refinement of it by additional cuts. Although the word marginal is tilted, the law of the sizes of the \(J_j\)-segments is that of the cycles of a uniform permutation, because those sizes depend only on the independent record indicators, not on the word. This proves the coupling for all finite groups, with no commutativity assumption on \(G\).

By (12) and linearity of the cone, and since \(\{[n]\}\) is coarser than every partition, we obtain the precise sandwich
\[
D_V/d_0(V)-c_n\in\mathcal K_n,\qquad
b_n-D_V/d_0(V)\in\mathcal K_n,
\tag{14}
\]
where \(b_n=\mathbb E_{\sigma\text{ uniform}}f_{\pi(\sigma)}\). The ordinary partition formula of the [Dowling theorem](dowling-inverse-z-agent78.md) at \(h=1\), or (1) at trivial \(G\), identifies \(b_n=Y(B_{n+1})/n!\). Its coefficients are \(c_{n+1,i}\) on \(i\le\lfloor n/2\rfloor\), reflected in degree \(n\).

## 5. Rate bound and actual tensor inequalities

Write \(f=D_V/d_0(V)\). By (14),
\[
0\le 2i f_i-n f_{i-1}\le
2i (b_n)_i-n(b_n)_{i-1}=c_{n+1,i-1},
\quad f_{i-1}\ge c_{n,i-1}.
\]
Dividing yields (3), because \(c_{n+1,i-1}/c_{n,i-1}=(1+1/n)^{i-1}\le e^{1/2}<2\). All supported multiplicity polynomials are positive by their one-block term and unimodal by (6).

In fact **any two** supported polynomials \(f,g\) from this family satisfy
\[
f_i g_j\ge f_{i-1}g_{j+1}\qquad(1\le i\le j\le n-1).
\tag{15}
\]
By symmetry and swapping the two sequences, assume \(i\le\lfloor n/2\rfloor\). If \(j+1\le\lfloor n/2\rfloor\), use
\(f_i/f_{i-1}\ge n/(2i)\ge(n+2)/(2(j+1))>g_{j+1}/g_j\).
The middle inequality is \(n(j+1-i)\ge2i\). Otherwise \(g_{j+1}/g_j\le1\) by symmetry and unimodality, while \(f_i/f_{i-1}\ge1\). If either polynomial is identically zero both terms vanish. This proves (15).

Expand the tensor difference in Theorem B over all ordered pairs of irreducibles \(V,V'\) of \(H_n\). The coefficient multiplying the honest module \(V\otimes V'\) is \(d_i(V)d_j(V')-d_{i-1}(V)d_{j+1}(V')\), a nonnegative integer by (15). Hence the difference is honest, even for nonabelian \(H_n\). The global permutation sign is trivial on \(H_n\); in any case its square would cancel in tensor differences. Restriction along homomorphisms preserves honesty, proving the stated action scope.

As a corollary (14) also gives a second, shorter proof of the all-order scalar Dowling rate bound: take every \(V_j\) to be the regular representation, so \(m(B)=|G|^{|B|-1}\). The real \(h\ge1\) extension follows by the Ewens parent-forest coupling already established in the scalar proof, because (12) now controls the rate excess itself. This avoids the Abel convex-order estimate (which remains an independent proof and useful formal-series inequality).

## 6. Exact checks and remaining scope

[Independent checker](../sims/dowling_switching_check_agent78.py) constructs all labelled flats directly for cyclic groups of order 2,3 through rank 4 and \(S_3\) through rank 3. For every element of each tested \(G\wr S_n\), compute the actual inverse Z trace recursively on its fixed-flat poset, and compare with the orbit-return formula (1). All 3,943 element/rank trace comparisons pass, including nonabelian switching and block permutations. It also checks 4,368 products of coefficient-cone extreme rays through total rank 22, and the exact invariant-tensor multiplicity formula and sandwich for 2,935 supported profiles (21,032 rate inequalities): \(C_2\) through rank 32, \(C_3\) and \(S_3\) through rank 20, \(C_4\) through rank 13. These finite checks corroborate the analytic all-rank arguments; the coupling and cone proof do not rely on any cutoff.

The unresolved part for Dowling geometries is the tensor difference as a representation of the full semidirect group \(G^n\rtimes S_n\), or larger automorphism groups. Formula (1) gives its exact character, but positivity on the normal subgroup alone does not imply positivity on the semidirect group. The stronger upper rate \(2i d_i\le(n+1)d_{i-1}\) is now proved for ordinary scalar Dowling polynomials in the [closed generating-function companion](dowling-closed-form-agent78.md); for general invariant-tensor multiplicity profiles it remains unproved. No claim is made to solve the all-matroid original conjecture; no complete-original count increment.
