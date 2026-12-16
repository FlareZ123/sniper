# Two-color signed cancellation and the sharp near-minus-one constant for sublinear-diameter trees

Agent 31, 2026-12-01. **Candidate companion theorem; independent review and external priority pending.** Extends [centered-pair-bound-agent31.md](centered-pair-bound-agent31.md) and [complex-minus-one-extremizers-agent31.md](complex-minus-one-extremizers-agent31.md).

## Main results

1. **Two-color cancellation.** In the centered multivariate domination polynomial of every tree, the vertices admit a red-blue coloring such that every nonconstant monomial with nonzero coefficient contains both colors. Equivalently, if only one color's vertex activities are varied from the signed point \(-1\), the domination polynomial is exactly its signed-point value times the trivial product of the varied activities belonging to the deterministic selected marginal. This is a support theorem for all degrees, not merely the quadratic graph theorem.

2. **Weighted-core logarithmic theorem.** On an arbitrary finite rooted tree \(K\), let \(P_v,Q_v\ne0\) be complex weights. Define the following normalized three-state partition by coordinatewise child products \((d,b,t)\):
\[
 (D,B,T)_v=(d-P_vb-Q_vt,\ d-P_vb,\ d-Q_vt).
\]
The root's \(D\) is denoted \(W_K(\mathbf P,\mathbf Q)\). If \(P_v=e^{p_v},Q_v=e^{q_v}\) and
\[
 S=\sum_{v\in K}(|p_v|+|q_v|)<2\log2,
\]
then \(W_K\ne0\). More quantitatively,
\[
 |W_K|\ \ge e^{-S}\big[1-(e^{S/2}-1)^2\big].
\]
The constant is sharp, already on a one-vertex core with \(P=Q=1/2\), or a two-vertex core with the two \(P\)'s equal to 2 and \(Q\)'s equal to 1.

3. **Sharp sublinear-diameter theorem.** Let \(T_j\) be any sequence of trees of orders \(n_j\to\infty\), with diameters \(o(n_j)\), and let \(z_j\) be any sequence of their complex domination roots. Then
\[
 \liminf_j n_j|z_j+1|\ge4\log2.
\]
The constant is attained by the previously constructed diameter-five/six two-hub sequences. Thus the exact leading constant is now established for all sublinear-diameter sequences, not only diameter at most six. In particular any sequence improving the unrestricted constant must have diameter bounded below by a positive fraction of its order along the improving subsequence.

The proof also gives a quantitative form: for some absolute constants \(C,\eta>0\), if a tree has \(n\) vertices and diameter \(d\) with \((d+1)/n<\eta\), then all its roots satisfy
\[
 n|z+1|\ge4\log2-C\sqrt{(d+1)/n}.
\]
No explicit optimization of \(C,\eta\) is claimed.

4. **Further unrestricted lower bound.** Combining the two-color support theorem with the sharp quadratic count from the preceding manuscript improves the universal unrestricted asymptotic lower constant to \(c=1.5895946286\ldots\), the unique positive solution of
\[
 (e^{c/2}-1)^2-3c^2/16=1.
\]
The unrestricted exact constant for linear-diameter sequences remains unresolved.

## 1. Signed-state alphabet and boundary colors

Use the rooted state \((D,B,T)\) from the earlier manuscripts. At \(z=-1\) every unperturbed rooted branch is a common sign times \(X=(1,0,0)\) or \(Y=(1,1,1)\). The full signed-state alphabet, up to common sign, is
\[
 X=100,\ Y=111,\ C=101,\ D_0=010,\ E=110,\ F=001,\ 0.
\]
Strings denote coordinate supports in the order \(D,B,T\). All products below are coordinatewise. The alphabet is closed under products, including empty product \(Y\), and under the free map \(M(d,b,t)=(d-b-t,d-b,d-t)\). Ignoring signs,
\[
 X\mapsto Y,\ Y\mapsto X,\ C\mapsto D_0,\ D_0\mapsto E,\ E\mapsto F,\ F\mapsto C.
\]
The original centered disagreement maps are, up to a common sign, \(O(d,b,t)=(d-b,d-b,d)\) when the vertex belongs to the globally selected signed marginal \(Z\), and \(N(d,b,t)=(-t,0,-t)\) otherwise.

For a rooted subtree attach a formal outside message \(X\) or \(Y\), determining the unperturbed messages entering its vertices from the parent direction. The selected marginal \(Z\) consists of the vertices with no incoming \(X\) (including this outside message). At the final boundary, joining an outside \(Y\) gives the linear functional \(d\); joining an outside \(X\) gives \(b+t-d\), up to a common sign. This follows by enumerating the four possibilities of selection at the two endpoints of the joining edge (equivalently, use \(A=d-b,C_{\rm state}=t-d\)). The first functional annihilates \(D_0,F\); the second annihilates \(E,C\).

We prove the stronger inductive coloring invariant for every rooted subtree with either outside message:

- outside \(Y\): every coefficient-state from a nonempty red-only set of marked disagreements is zero or a signed \(D_0\); every blue-only one is zero or a signed \(F\);
- outside \(X\): the corresponding red and blue states are zero or signed \(E\) and \(C\), respectively.

The empty set always gives the unperturbed \(X\) or \(Y\) state. We can freely swap both colors of a completed child subtree to choose either assignment of its two allowed channels. A marked disagreement means a coefficient of the centered polynomial; each marked vertex uses its disagreement map, and every unmarked vertex uses \(M\).

## 2. Induction for original vertex activities

For each root, count its children of unperturbed type \(X\). We give the channel assignments and check all cases; signs do not affect support.

**No \(X\) child, outside \(Y\).** The root is in \(Z\) and every child has outside \(X\). Orient each child so red gives \(C\), blue gives \(E\). Any nonempty same-color child marks give product \(C\) or \(E\), since unmarked children are \(Y\). Free \(M\) sends them to \(D_0,F\). Color the root blue: \(O(Y)=F\), \(O(E)=F\). Thus root marks preserve the allowed channel.

**No \(X\) child, outside \(X\).** The root is not in \(Z\); each child has outside \(Y\). Orient children red \(D_0\), blue \(F\). Free \(M\) gives \(E,C\). Color the root blue: \(N(Y)\) and \(N(F)\) both have support \(C\).

**Exactly one \(X\) child, outside \(Y\).** Root not in \(Z\). This child has outside \(X\), other children outside \(Y\). Orient the \(X\) child red \(C\), blue \(E\); other children red \(D_0\), blue \(F\). If a marked other child occurs while the \(X\) child is unmarked, its channel intersects \(X\) in zero. If both are marked in the same color, \(C\cap D_0=E\cap F=0\). Therefore the only nonzero nonempty same-color child products are \(C,E\) from marks confined to the \(X\) child, mapped by \(M\) to \(D_0,F\). Color root blue: \(N(X)=N(E)=0\).

**Exactly one \(X\) child, outside \(X\).** All children have outside \(Y\). Orient the \(X\) child red \(D_0\), blue \(F\), and all other children oppositely. The same intersection argument leaves only \(D_0,F\) as nonzero nonempty products, mapped to \(E,C\). Root blue works: \(N(X)=0\), \(N(F)\) has support \(C\).

**At least two \(X\) children, either outside message.** All children have outside \(Y\). Orient two of the \(X\) children oppositely. For any nonempty same-color child marks, if an \(X\) child remains unmarked then its support \(X\) intersects a marked \(D_0\) or \(F\) in zero. Otherwise all \(X\) children are marked and the two oppositely oriented channels intersect in zero. Thus every such product is zero. Root has \(N\) as disagreement map and \(N(X)=0\), so either root color works.

These cases also handle leaves (empty child list). For the whole tree use outside \(Y\) as a neutral boundary. Its root functional \(d\) annihilates both allowed channels. Consequently all nonconstant monochromatic coefficients vanish. This proves Result 1.

## 3. Weighted-core extension: two perturbations at each vertex

At a core vertex,
\[
 M_{P,Q}(d,b,t)=(d-Pb-Qt,d-Pb,d-Qt).
\]
At \(P=Q=1\) this is \(M\). Define \(Z\) by the same directed-message rule on the core tree. Factor out \(P_vQ_v\) at each vertex of \(Z\), and introduce centered variables
\[
 w_{v,P}=\begin{cases}P_v^{-1}-1&v\in Z\\P_v-1&v\notin Z,\end{cases}
 \quad
 w_{v,Q}=\begin{cases}Q_v^{-1}-1&v\in Z\\Q_v-1&v\notin Z.\end{cases}
\]
At \(v\in Z\), expand \(M_{P,Q}/(PQ)\) using \(P^{-1}=1+w_{v,P}\), \(Q^{-1}=1+w_{v,Q}\). The constant map is \(M\), the individual mark maps are
\[
 O_P=(d-t,d,d-t),\qquad O_Q=(d-b,d-b,d),
\]
and the simultaneous mark map is \(J=(d,d,d)\). At \(v\notin Z\), the individual mark maps are
\[
 N_P=(-b,-b,0),\qquad N_Q=(-t,0,-t),
\]
and the simultaneous mark map is zero. Each of these maps takes signed alphabet elements to signed alphabet elements or zero, by direct substitution. Thus every coefficient in the centered weighted-core polynomial after factoring out the global signed-point value has magnitude at most one.

The same inductive invariant of section 1 holds now with colors assigned to the two marks independently at each vertex. Use exactly the child orientations from section 2. At every root color the \(P\)-mark red and \(Q\)-mark blue. In the first case (no \(X\) child, outside \(Y\)), \(O_P(Y),O_P(C)\) have support \(D_0\), while \(O_Q(Y),O_Q(E)\) have support \(F\). In the second case, \(N_P(Y),N_P(D_0)\) have support \(E\), while \(N_Q(Y),N_Q(F)\) have support \(C\). In the third case, \(N_P(X)=N_P(C)=N_Q(X)=N_Q(E)=0\). In the fourth case, \(N_P(X)=N_Q(X)=0\), \(N_P(D_0)\) has support \(E\), \(N_Q(F)\) has support \(C\). In the fifth case both maps vanish on \(X\) or zero. The simultaneous mark cannot occur in a monochromatic coefficient because the two marks have opposite colors. As before, at the whole root both monochromatic channels are annihilated.

The exact factorization is therefore
\[
 W_K=d_K\left(\prod_{v\in Z}P_vQ_v\right)F_K(\mathbf w),
\]
where \(d_K=W_K(\mathbf1,\mathbf1)=\pm1\), \(F_K(0)=1\), every coefficient has magnitude at most one, and nonconstant monomials all contain both colors. If \(S_R,S_B\) are the sums of absolute logs of the respective colored weights, then
\[
 |F_K-1|\le
 \left(\prod_{\text{red marks}}(1+|w|)-1\right)
 \left(\prod_{\text{blue marks}}(1+|w|)-1\right)
 \le (e^{S_R}-1)(e^{S_B}-1)
 \le (e^{S/2}-1)^2.
\]
The middle inequality uses \(|e^{p}-1|,|e^{-p}-1|\le e^{|p|}-1\); the last follows from \(e^{S_R}+e^{S_B}\ge2e^{S/2}\). The product factored out has modulus at least \(e^{-S}\). This proves Result 2.

## 4. First-order cost of small rooted branches

For a branch of order \(m\), every shifted multivariate coefficient of \(D,B,T\) has magnitude at most one: the signed-transversal lemma applies to \(D\) as usual, \(B\) by forbidding the root, and \(T\) by dropping the root's required domination constraint. These are restrictions of the forest's closed-neighborhood hypergraph. Thus for \(|u|m=o(1)\), each state has a Taylor remainder after degree one bounded uniformly by \(O(m^2|u|^2)\); its derivative has magnitude at most \(m\). All \(D(-1)=\pm1\), so \(D(-1+u)\ne0\) for such small branches.

For a branch of signed type \(Y\), define its log slopes
\[
 b_R=\left.\frac{d}{du}\log(B/D)\right|_{u=0},
 \quad t_R=\left.\frac{d}{du}\log(T/D)\right|_{u=0},
\]
using logarithms zero at \(u=0\). Then
\[
 |b_R|+|t_R|\le m/2.
\]
To prove this, if the root has at least two type-\(X\) children, both \(A=z\prod T_i\) and \(C_{\rm state}=\prod B_i\) vanish to order at least two, so both slopes are zero. Otherwise a type-\(Y\) root has exactly one type-\(X\) child \(x\), all other children type \(Y\). Its slopes, by \(B-D=-A\), \(T-D=C_{\rm state}\), are \(T_x'(0)/D_x(0)\) and \(B_x'(0)/D_x(0)\). Every child of \(x\) has type \(Y\). The root recurrence on \(x\) with \(D_x(0)=-\prod_i D_i(0)\) gives
\[
 T_x'(0)/D_x(0)=-1+\sum_{i\text{ child of }x}t_i,\qquad
 B_x'(0)/D_x(0)=\sum_{i\text{ child of }x}b_i .
\]
This follows by differentiating \(T_x=\prod D_i+z\prod T_i\) and \(B_x=\prod D_i-\prod B_i\) at \(z=-1\). Induction bounds the sum of absolute slopes by one plus half the orders of the grandchildren through \(x\), which is at most \(m/2\) since root and \(x\) cost two vertices.

For small branches of signed type \(X\), we only need \(B/D,T/D=O(m|u|)\), since their two numerators vanish at zero. For type \(Y\), the uniform remainder bounds imply
\[
 \log(B/D)=b_Ru+O(m^2|u|^2),\qquad
 \log(T/D)=t_Ru+O(m^2|u|^2).
\]
All constants are absolute on \(m|u|\le\epsilon_0\) for a fixed sufficiently small \(\epsilon_0>0\), by the binomial coefficient bound and the convergent logarithm series around one.

## 5. Sublinear central cores and transfer to ordinary trees

Suppose \(T\) has a connected core \(K\) of \(o(n)\) vertices and every component of \(T-K\) has order \(o(n)\), uniformly along the considered sequence. Each outside component is attached to one core vertex and is rooted at its attaching endpoint. Let \(L\) be the maximum order of these components. Enlarge \(K\) by one vertex at each old core vertex having exactly one attached type-\(X\) branch: add that branch's root. The new core has at most twice as many vertices and all outside components still have order at most \(L\). The added roots have only type-\(Y\) children (the defining property of type \(X\)). Consequently every core vertex now has either zero or at least two attached type-\(X\) branches.

Put \(u=z+1\), assume \(n|u|\le c\) for some fixed \(c<4\log2\), and divide out the product of \(D(-1+u)\) of all branches outside the enlarged core, which are nonzero. The exact remaining normalized partition is the weighted recurrence of Result 2 on \(K\), with
\[
 P_v=\prod_{R\text{ attached at }v}(B_R/D_R),\qquad
 Q_v=(1-u)\prod_{R\text{ attached at }v}(T_R/D_R).
\]
The extra factor \(1-u=-z\) accounts exactly for the selected-root term. This identity follows by inserting the attached-branch factors in the ordinary three-state recurrence and pulling out the common products of their \(D_R\)'s.

Call a core vertex ordinary if no attached branch is type \(X\), and a blocker otherwise. On ordinary vertices take the logs of the displayed factors zero at \(u=0\). By section 4 and \(\sum_R m_R^2\le L\sum_R m_R\le Ln\),
\[
 \sum_{\text{ordinary }v}(|\log P_v|+|\log Q_v|)
 \le n|u|/2+O(Ln|u|^2+|K||u|)
 \le c/2+o(1).
\]
On each blocker there are at least two type-\(X\) branches. The type-\(Y\) factors have total modulus product bounded by \(e^{c/2+o(1)}\); each type-\(X\) factor is at most \(C m_R|u|\), uniformly \(o(1)\). Select any two such branches at every blocker, of orders \(m_1,m_2\). Then \(|P_v|+|Q_v|=O(m_1m_2|u|^2)\). The selected branches are disjoint among blockers and each has order at most \(L\), so
\[
 \sum_{\text{blockers }v}(|P_v|+|Q_v|)=O(Ln|u|^2)=o(1).
\]

Replace the two weights at every blocker by zero. Its map becomes \(J(d,b,t)=(d,d,d)\), so it contributes the product of the child \(D\)'s and sends a neutral \(Y\) state to the next vertex. The partition therefore factors into the product of weighted-core partitions on the ordinary connected components of \(K\) after deleting blockers (root each component toward its parent blocker, or at the original root if applicable). Let \(S_i\) be their total log budgets and \(S=\sum_i S_i\le c/2+o(1)\). Set \(g(s)=(e^{s/2}-1)^2\), an increasing superadditive function on nonnegative arguments (its Taylor coefficients are nonnegative, constant term zero). The lower bound of Result 2 and \(\prod_i(1-a_i)\ge1-\sum_i a_i\) for \(0\le a_i\le1\) give the lower bound for the modified partition
\[
 \prod_i e^{-S_i}(1-g(S_i))
 \ge e^{-S}(1-g(S)),
\]
uniformly positive because \(S<2\log2\) with a fixed margin.

We must bound the effect of replacing blocker weights. Here is a uniform norm argument, avoiding any growth in the number of core vertices. Give complex state space the atomic norm whose unit ball is the complex absolutely convex hull of the six nonzero alphabet vectors from section 1 (the norm is the infimum of the sums of absolute coefficients in decompositions into these vectors). Coordinatewise product is contractive because products of atoms are atoms or zero. The maps \(M,J,N_P,N_Q\) have operator norm at most one, because they send every atom to a signed atom or zero. Ordinary vertex map has norm at most \(1+|P-1|+|Q-1|\) by writing it as \(M+(P-1)N_P+(Q-1)N_Q\); blocker map has norm at most \(1+|P|+|Q|\) by writing it as \(J+PN_P+QN_Q\). The product of these bounds over the core is uniformly bounded: on ordinary vertices sum \(|P-1|+|Q-1|\le e^S S\), and on blockers the sum is \(o(1)\). Multilinearity of the tree contraction (or one-vertex-at-a-time telescoping) bounds the root-state error by this product times \(\sum_{\rm blockers}(|P|+|Q|)=o(1)\). Each coordinate functional has norm at most one since each atom's coordinates have magnitude at most one. Thus the actual normalized root \(D\) is nonzero for large \(n\). This proves the claimed lower bound for all sequences admitting a sublinear central core with uniformly sublinear outside branches.

For any tree of diameter \(d=o(n)\), such a core exists. Choose a threshold \(L\to\infty\) with \(L=o(n)\) and \(nd/L=o(n)\), e.g. \(L=\lceil\sqrt{n(d+1)}\rceil\). A standard bottom-up separator construction gives a set of at most \(n/L\) vertices whose deletion leaves components of order below \(L\): root the tree, accumulate the sizes of remaining child pieces, and delete a vertex whenever its accumulated piece including itself reaches \(L\). Each deletion charges at least \(L\) disjoint vertices, and every final unremoved component has fewer than \(L\). Connect all chosen vertices to a fixed root by their tree paths. The union is a connected core of order at most \(1+(n/L)d\), with every outside component contained in a component of the separator deletion. Both the core order and maximum outside order are \(O(\sqrt{n(d+1)})=o(n)\). Enlargement as above preserves this scale.

All quantitative errors just used are \(O(L/n+|K|/n)=O(\sqrt{(d+1)/n})\) when \(n|u|\) is bounded by \(4\log2\) and this ratio is sufficiently small. Since the function \(e^{-S}(1-g(S))\) has a simple zero at \(S=2\log2\) with negative derivative, a gap \(4\log2-n|u|\) larger than a suitable absolute constant times \(\sqrt{(d+1)/n}\) makes the lower bound exceed the error. This gives the stated quantitative version; the preceding qualitative argument does not depend on choosing explicit constants.

## 6. Combining two-color support and exact pair count

For the ordinary centered polynomial on an \(n\)-vertex tree, let the two colors have sizes \(a,b\), \(a+b=n\). At \(\delta=|u|<1\), put \(q=\delta/(1-\delta)\). Every nonconstant supported monomial uses both colors, all coefficients have magnitude at most one, and the number of quadratic supported monomials is at most \(m_n=\lfloor(\lfloor n/2\rfloor+1)^2/4\rfloor\) by the earlier exact pair theorem. Thus
\[
 |F-1|\le ((1+q)^a-1)((1+q)^b-1)-(ab-m_n)q^2 .
\]
This inequality remains valid if \(ab<m_n\), since replacing the actual quadratic count by its upper bound only enlarges the right side.

At \(\delta=c/n\), take a subsequential color fraction \(a/n\to x\in[0,1]\). The right side tends to
\[
 (e^{cx}-1)(e^{c(1-x)}-1)-c^2x(1-x)+c^2/16 .
\]
It is maximized at \(x=1/2\): with \(y=x-1/2\ge0\), the variable part is \(-2e^{c/2}\cosh(cy)+c^2y^2\), decreasing for \(y\ge0\) because \(\sinh(cy)\ge cy\). Therefore the limiting uniform bound is \((e^{c/2}-1)^2-3c^2/16\). Its power series has positive quadratic coefficient \(1/16\) and positive higher coefficients, so it increases strictly from zero to infinity. Its crossing of one is \(c=1.5895946286\ldots\), proving Result 4.

## Status

The two-color support property was first observed by exhaustive subset-zeta transforms and two-color search on unlabeled trees of orders 2 through 12; the finite induction above proves it in all orders. The weighted-core and sublinear-diameter conclusions are analytic. No claim is made that arbitrary trees have a sublinear central core: a linear-length path is a counterexample to that structural premise. The remaining exact unrestricted problem is therefore narrowed to linear-diameter families, where perturbations along macroscopic chains may require a separate transfer analysis. Independent review and priority of all new companion statements remain pending.
