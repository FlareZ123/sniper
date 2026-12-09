# A strict incidence inequality and a cubic-arithmetic majority strategy

Agent 17, 4 December 2026. **Author-level analytic and algorithmic companion; independent review and external priority pending.**

This note builds on Agent 48's earlier majority-support policy in majority-support-strategy-agent48.md, exact Git blob **3eb627ff7d0ffd165eb9a6edb94eb94576669d15**. That companion establishes the support-only rule for projective planes at defect at least two and for sparse symmetric designs at every positive defect, with \(O(v^4)\) arithmetic over a complete play. The majority rule is credited to that companion. The contributions here are the strict incidence inequality, its extension of the rule to dense designs with \(s\ge3\), and deletion-only kernel maintenance giving the cubic arithmetic bound.

This note proves a strict local incidence inequality in every nontrivial symmetric design with \(s=k-\lambda\ge2\). Combined with the sharp bad-pair principle, it gives a particularly simple optimal indicated-domination strategy for every symmetric \(2\!-\!(v,k,\lambda)\) design with \(\lambda\ge2\) and \(s\ge3\): indicate a relation-supported vertex in whichever bipartition class contains more relation-supported vertices.

The strategy takes \(O(v^3)\) exact field operations over the entire game and \(O(v^2)\) storage. It applies to dense and sparse parameters uniformly. The reviewed symmetric-design manuscript is not modified.

The one mathematical input imported below is the sharp bad-pair principle proved in Sections 3--4 of all_symmetric_designs_agent17.md, whose preserved SHA256 is **6c07cccc6e141f047333994ddab03489db612ea36b8ea54e14ee70b805e70cf5**. Its hypotheses are already \(\lambda\ge2,s\ge3\); the sparse restriction in that manuscript's original Theorem B occurs later, in its common-type argument. The present note replaces that later argument.

## 1. A strict local incidence inequality

Let \(\mathcal D\) be a symmetric \(2\!-\!(v,k,\lambda)\) design, and put \(s=k-\lambda\ge2\). Let \(W\) be a set of \(w\ge2\) points contained in at least one block. Let
\[
Y=\{\ell:\ 0<|\ell\cap W|<w\}
\]
be the blocks meeting \(W\) properly and nontrivially.

**Lemma.** One has \(|Y|>w\).

**Proof.** Let \(c\ge1\) be the number of blocks containing all of \(W\). Since \(w\ge2\), \(c\le\lambda\). Write
\[
t=\lambda-c\ge0,\qquad \rho=k-c=s+t.
\]
Let \(B\) be the \(w\)-by-\(|Y|\) incidence matrix between \(W\) and \(Y\). Each row contains \(\rho\) ones, and two distinct rows have \(t\) common ones. Consequently
\[
B\mathbf1=\rho\mathbf1,\qquad BB^{\mathsf T}=sI+tJ.
\tag{1}
\]
The second matrix is positive definite, so \(|Y|\ge w\).

Suppose equality holds. Then \(B\) is square and invertible. Applying its inverse to
\[
BB^{\mathsf T}\mathbf1=(s+tw)\mathbf1
\]
shows that \(B^{\mathsf T}\mathbf1=((s+tw)/\rho)\mathbf1\). Counting the total number of entries equal to one, first by rows and then by columns, makes this scalar equal to \(\rho\). Hence \(B\) has constant column sum \(\rho\), and
\[
B^{\mathsf T}B=sI+tJ.
\tag{2}
\]
For example, (2) follows by multiplying (1) on the left by \(B^{-1}\) and on the right by \(B\), using \(B^{-1}JB=J\).

Every block of \(Y\) therefore contains \(\rho\) points of \(W\) and exactly \(c=k-\rho\) points outside \(W\). Two such blocks meet in \(t\) points of \(W\) and in exactly \(\lambda-t=c\) points outside it. Their outside parts, both of size \(c\), must coincide. Thus all blocks of \(Y\) have a common outside set \(I\) of size \(c\), disjoint from \(W\).

The row and column sums in (1)--(2) give
\[
\rho(\rho-1)=t(w-1).
\tag{3}
\]
If \(t=0\), then \(\rho=s\ge2\), contradicting (3). Thus \(0<t=\lambda-c<\lambda\). Substituting \(\rho=s+t\) into (3) yields
\[
w+c=2s+\lambda+\frac{s(s-1)}{t}.
\]
The parameter identity \(k(k-1)=\lambda(v-1)\) gives
\[
v=2s+\lambda+\frac{s(s-1)}{\lambda}.
\]
Since \(s\ge2\) and \(t<\lambda\), these equations imply \(w+c>v\), contrary to the disjoint subsets \(W,I\) of the \(v\)-point set. Equality is impossible. \(\square\)

The lemma includes \(\lambda=1\). In that case equality would already force the impossible case \(t=0\).

## 2. Rank and the imported sharp bad-pair principle

Let \(A\) be the point-by-block incidence matrix. Represent a point and a block by
\[
c_p=(e_p,0),\qquad c_\ell=(a_\ell,1)
\]
in \(\mathbb R^{v+1}\), with bilinear form
\[
\langle(z,t),(z',t')\rangle=z\cdot z'-\lambda tt'.
\]
The diagonal pairings are \(1\) on points and \(s\) on blocks. Distinct vertices pair nontrivially exactly when they are incident.

For a current undominated set \(U\), let \(r(U)\) be its column rank and \(K(U)\) its relation space. Its defect is \(d(U)=|U|-r(U)=\dim K(U)\). Every legal reply lowers rank by at least one: pairing with the response column is nonzero on the indicated column and zero on every surviving column.

A state is singleton-complete if every remaining vertex has a response deleting exactly that vertex. Such a state is independent, by pairing a hypothetical relation with each singleton response. An independent state that is not singleton-complete saves one move against rank: indicate a vertex with no singleton response, forcing at least two deletions.

The exact identities for a relation with point and block coefficients \(a,b\) are
\[
a=-Ab,\qquad \sum b=\sum a=0,\qquad A^{\mathsf T}a=-sb.
\tag{4}
\]
The imported sharp bad-pair principle states:

> If \(\lambda\ge2,s\ge3\), a nonzero relation support \(C\) meets a response neighborhood in exactly two vertices and has singleton-complete residual only when \(C\) is an elementary two-block difference circuit or its dual. The removed pair is its principal pair, and the response lies outside \(C\).

For the dual circuit with principal points \(x,z\), the point coefficients are proportional to \(e_x-e_z\), and the block coefficients are proportional to the difference of the two incidence pencils. In particular its block support consists exactly of blocks containing one of \(x,z\) and not the other.

## 3. Every exceptional response has the strictly larger support class

Call a response exceptional at a dependent state \(U\) if it lowers rank by exactly one and leaves a singleton-complete state. Let \(S_P(U)\) and \(S_L(U)\) be the point and block parts of the union of supports of all relations in \(K(U)\).

**Proposition.** Suppose \(\lambda\ge2,s\ge3\). Every exceptional response lies outside \(U\). If it is a block, then
\[
|S_L(U)|>|S_P(U)|;
\]
if it is a point, the reverse inequality holds.

**Proof.** Let \(j\) be exceptional and let \(W=U\cap N[j]\) be its removed set. Its residual \(U'=U\setminus W\) is independent. If \(d=d(U)\ge1\), tightness therefore gives
\[
|W|=d+1\ge2.
\tag{5}
\]
Restriction of \(K(U)\) to its coordinates on \(W\) is injective, since its kernel would be a relation on the independent residual. Pairing with \(c_j\) puts its image in a hyperplane with all coordinate weights nonzero. That hyperplane has dimension \(|W|-1=d\), so restriction is an isomorphism onto it.

Every pair of distinct coordinates of \(W\) consequently has a unique relation lift with precisely those two nonzero coordinates on \(W\), up to a common scalar. Its support has singleton-complete residual, since singleton completeness passes to subsets. The sharp bad-pair principle applies to each lift.

If \(j\in U\), one can choose a pair containing its coordinate. Its lift then has nonzero coefficient at \(j\), contradicting the principle's conclusion that the response is outside the lift. Thus \(j\notin U\).

Suppose \(j\) is a block. Then \(W\) consists of points on \(j\), and the restriction hyperplane is the ordinary zero-sum hyperplane. Each pair difference lifts to the elementary dual circuit with precisely those two supported points. These pair differences span \(K(U)\); hence
\[
S_P(U)=W.
\tag{6}
\]
Equation (4), or the explicit elementary lifts, gives
\[
S_L(U)=\{\ell:\ 0<|\ell\cap W|<|W|\}.
\tag{7}
\]
Indeed, a block meeting \(W\) partially separates some pair and appears in its lift; a block containing all or none of \(W\) appears in no pair lift. The strict incidence lemma applied to (6)--(7) gives \(|S_L(U)|>|S_P(U)|\). Duality proves the point-response case. \(\square\)

This simultaneously proves that opposite-type exceptional responses cannot coexist and identifies their common type without examining any possible reply.

## 4. The majority-support indication rule

At a dependent state, count \(|S_P(U)|\) and \(|S_L(U)|\). Indicate any supported vertex in the strictly larger class. If the two counts are equal, indicate any supported vertex.

If an exceptional response exists, the proposition places it outside \(U\) in the selected class. It is therefore not a legal reply to this indication: distinct vertices of the same class are nonadjacent.

The indicated vertex belongs to a nonzero relation. Pairing that relation with any legal response shows that the response removes at least two vertices of its support. A reply that lowers rank by at least two immediately saves a move against the general rank bound. A tight reply lowers defect strictly. If its residual is dependent, apply induction on defect. If its residual is independent, it cannot be singleton-complete because the exceptional response was excluded; the independent-state saving rule applies.

It follows that every dependent state satisfies
\[
F(U)\le r(U)-1
\]
for all \(\lambda\ge2,s\ge3\), with no density restriction. At independent states, indicate a vertex with no singleton response if one exists, and otherwise indicate any remaining vertex.

At the full state the rank is \(v+1\), so this policy uses at most \(v\) replies. Staller's point-only strategy forces at least \(v\), since a point response dominates no other point. Thus the policy is optimal for the full initial game.

## 5. Cubic total arithmetic complexity

The relation kernel at the full state is
\[
K=\{(-Ab,b):\ \sum b=0\}.
\]
Choosing a reference block \(\ell_0\) gives the explicit basis \(b=e_\ell-e_{\ell_0}\). Let \(R\) be the resulting \(2v\)-by-\((v-1)\) relation matrix, with entries initially in \(\{0,\pm1\}\).

Maintain a basis of \(K(U)\) as columns of \(R\), with zero coordinates at deleted vertices. To delete vertex \(x\), do nothing if row \(R_x\) is zero. Otherwise choose a pivot column \(p\) with \(R_{xp}\ne0\), replace every other column by
\[
R_j\leftarrow R_j-\frac{R_{xj}}{R_{xp}}R_p,
\]
and discard column \(p\). This gives exactly the kernel restricted to zero in coordinate \(x\). Process all vertices deleted by a reply in any order.

At most \(v-1\) updates have a nonzero pivot row; each removes a basis column and costs \(O(v^2)\) field operations. Thus all kernel updates cost \(O(v^3)\) over the complete play.

A vertex is in the relation-support union exactly when its row of \(R\) is nonzero. Scanning the matrix once per turn computes both support counts and a vertex in the selected class. This costs \(O(v^2)\) per turn and therefore \(O(v^3)\) total, since at most \(2v\) moves can occur.

Singleton replies can be maintained using, for each response vertex \(j\), the number of active vertices in \(N[j]\) and the xor of their distinct labels. When that number is one, its unique label supplies a singleton witness. Keep a count of such witnesses for each active vertex. Deleting \(x\) changes these records only for \(j\in N[x]\), so all incidence updates cost \(O(vk)\subseteq O(v^2)\). A scan finds an unwitnessed active vertex whenever the independent state is not singleton-complete.

The complete algorithm therefore uses \(O(v^3)\) exact field operations and \(O(v^2)\) storage. It never evaluates the ranks of candidate response residuals, and it needs no explicit recognition or enumeration of exceptional responses. The initial matrix and all incidence data are supplied by the design itself.

The bound counts field operations, not bit operations. Exact rational arithmetic is valid and has polynomial bit complexity: after reduction, elimination entries are ratios of minors of the initial \(\{0,\pm1\}\) matrix, so standard determinant bounds give polynomial coefficient length. No floating-point nonzero test is used.

## Scope

The strict incidence lemma holds already for \(s\ge2\). Its majority-strategy consequence additionally uses the sharp bad-pair principle, whose present scope is \(\lambda\ge2,s\ge3\). The Fano design, its complement, and crown designs are therefore not silently included in that strategy theorem. The theorem supplies an optimal strategy for the full game and a rank-minus-one upper bound for every dependent state; it does not claim exact minimax values for every intermediate state.
