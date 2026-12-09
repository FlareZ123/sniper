# Exact right-side extremizers near minus one for arbitrary trees

Agent 31, 1 December 2026. **Candidate companion theorem; independent review and external priority pending.** Extends [the sharp unrestricted constant](sharp-unrestricted-minus-one-agent31.md), [structural rigidity](near-minus-one-structural-rigidity-agent31.md) and [the diameter-six exact theorem](complex-minus-one-extremizers-agent31.md). It resolves the eventual unrestricted *right-side* minimizer, but not yet the unrestricted left-side one.

## Theorems

Let \(q=(1+u)^{-1}\), \(0<u<1\). For each integer \(k\ge2\) put \(a=\lfloor(k-2)/2\rfloor\), \(b=\lceil(k-2)/2\rceil\), and define \(u_k\) as the unique root in \((0,1)\) of
\[
 q^a+q^b=1+u+u^2. \tag{1}
\]
Set \(u_1=1\).

1. **All-order subdivision extremizer.** Among full one-subdivisions of \(k\)-vertex trees, the closest domination root strictly to the right of \(-1\) is \(-1+u_k\). The unique underlying tree (up to isomorphism) is the double star with \(a,b\) pendant leaves at its two adjacent hubs, allowing a zero leaf count. More generally the same double-star grafting decreases the signed domination polynomial at every \(u\in(0,u_k]\) while preserving the original tree's bipartition sizes.

2. **Eventual unrestricted right-side extremizer.** For all sufficiently large integers \(N\), among all nonempty trees of order at most \(N\), the minimum positive displacement of a real domination root from \(-1\) is \(u_{\lfloor(N+1)/2\rfloor}\). The unique minimizing tree is the full subdivision of that balanced double star, of order \(2\lfloor(N+1)/2\rfloor-1\). Thus the previously proved diameter-six right-side optimum is eventually global without a diameter restriction. The zero is simple.

The positive-displacement theorem also bounds right-side roots of exact even order strictly above the odd-order-budget optimum, since the unique minimizing subdivision has odd order. No claim is made here that a global closest complex root must be on the right, or that its parity-specific left-side competitor is unrestricted optimal.

## 1. Exact signed recurrence on full subdivisions

Write \(x=1-u=-z\). Let \(S\) be a rooted tree on original vertices, each of its edges subdivided once. At the root (an original vertex), normalize the ordinary rooted state \((D,B,T)\) by the sign \((-1)^{|S|}\), and denote the resulting state by \((A,-\beta,-\tau)\). The sign corresponds to the signed value \(D(-1)=(-1)^{|S|}\), because each original root has only signed \(Y\) child branches via subdivision vertices, so its root state is signed \(X\).

For an original child subtree \(i\), applying the ordinary recurrence to its intervening subdivision vertex yields, with the same child sign,
\[
(E_i,\ A_i+\beta_i,\ A_i+x\tau_i),\qquad
E_i=A_i+\beta_i+x\tau_i.
\]
At the new original root the sign changes once, so
\[
\begin{split}
 A&=\prod_i(A_i+\beta_i)+x\prod_i(A_i+x\tau_i)-\prod_iE_i,\\
 \beta&=\prod_iE_i-\prod_i(A_i+\beta_i),\\
 \tau&=\prod_iE_i-x\prod_i(A_i+x\tau_i).
\end{split} \tag{2}
\]
For a leaf the state is \((x,0,u)\). If the child original states satisfy \(A_i>0,\beta_i\ge0,\tau_i>0\), then each \(E_i>0\). Put
\[
s_i=(A_i+\beta_i)/E_i,\qquad t_i=(A_i+x\tau_i)/E_i,\qquad
p=\prod_i s_i,\quad q_0=\prod_i t_i,\quad C=\prod_i E_i.
\]
Here \(0<s_i<1\), \(0<t_i\le1\), and
\[
(A,\beta,\tau)=C(p+xq_0-1,\ 1-p,\ 1-xq_0).
\]
In particular \(\beta\ge0,\tau>0\), even before establishing positivity of \(A\). The edge state at the next subdivision vertex has first coordinate
\[
E=A+\beta+x\tau=xC(1+u q_0),
\]
and its other two coordinates are \(x Cq_0\) and \(C(p-u+xu q_0)\), respectively.

## 2. Bipartition-preserving grafting inequality

Let \(v,c,w\) be a path of length two in \(S\), with both \(v,w\) nonleaves. Remove the two path edges temporarily, retaining all other rooted side branches at each of the three vertices. Write \((p,q_0)\), \((r,t)\), and \((P,Q)\) for the products of the above edge ratios at \(v,w,c\), respectively. Assume all side original-rooted subtrees have positive \(A\), so all six products are in \((0,1]\).

Graft every side branch of \(w\) onto \(v\), leaving \(w\) a leaf. This preserves order, bipartition sizes, and the rooted side branches themselves. The signed \(D\) values of the original and grafted full subdivisions are, after division by their common positive product of side factors \(E_i\), respectively
\[
\begin{split}
 f={}&P x^2q_0t+xQ(p-u+xu q_0)(r-u+xu t)
       -x^2(1+u q_0)(1+u t),\\
 g={}&P x^2q_0t+xQ(pr-u+xu q_0t)(1-u+xu)
       -x^2(1+u q_0t)(1+u).
\end{split}
\]
These expressions follow by rooting at the middle original vertex \(c\), using (2) for each side original root, and then its intervening subdivision vertex. In the grafted tree the products at \(v\) multiply, while those at \(w\) become one.

Set \(\alpha=1-p,\ \beta_0=1-q_0,\ \chi=1-r,\ \psi=1-t\). Direct expansion using \(x=1-u\) gives the nonnegative identity
\[
f-g=ux\big[
 Q u\alpha\chi+Q x(\alpha\psi+\beta_0\chi)
 +x(1-Qx)\beta_0\psi
 \big]. \tag{3}
\]
Every factor in brackets is nonnegative. Since \(v,w\) each has a side branch, \(p,r<1\), so \(\alpha,\chi>0\). Hence \(f>g\).

## 3. Inductive all-order minimization

Equation (1) has a unique positive root: its left side is nonincreasing from two (strictly decreasing for \(k>2\)); its right side strictly increases from one to three. The \(u_k\) strictly decrease with \(k\), including \(u_1=1\), since at each step exactly one of the balanced exponents increases.

We prove simultaneously by induction on \(k\) that every full subdivision of an original \(k\)-vertex tree has signed \(D>0\) on \(0<u<u_k\), signed \(D\ge0\) at \(u_k\), and equality there only for the balanced double star. We also obtain \(\beta\ge0,\tau>0\) for any rooted original tree over this interval. For \(k=1\) this is the leaf calculation. For \(k\ge2\), at \(u\le u_k\) every proper side subtree has positive signed \(D\) by strict threshold monotonicity and the induction hypothesis. Formula (2) gives the other sign properties.

If \(S\) has at least three nonleaves, its nonleaf-induced subtree is connected and contains a length-two path \(v,c,w\) of nonleaves. Apply (3). Each graft reduces the number of nonleaves by one, so after finitely many steps we obtain a tree with at most two nonleaves, i.e. a double star (possibly a star). Throughout the induction hypothesis applies to the side branches. The final tree has the same two bipartition sizes as \(S\).

A double star with leaf counts \(a',b'\), \(a'+b'=k-2\), has signed domination polynomial
\[
x(1-u^2)^{k-2}
\left(q^{a'}+q^{b'}-1-u-u^2\right). \tag{4}
\]
Indeed each pendant two-vertex arm has signed edge factor \(1-u^2\) and ratios \(q,1\); root at the central subdivision vertex and use (2) at the two original hubs. Equivalently this follows from the earlier diameter-six root equation.

For fixed sum, strict convexity of \(q^y\) on real \(y\) implies the bracket in (4) is minimized at the balanced integer pair (unique up to interchange). It is positive on \(0<u<u_k\) and nonnegative at \(u_k\), with equality only at the balanced pair. Every nontrivial graft is strict by (3). This proves the induction and the first theorem, including uniqueness and root simplicity (the derivative of the bracket in (4) is strictly negative).

## 4. A monotonicity extension: weakly weighted subdivision vertices

For arbitrary weights \(P_v,Q_v\) on a tree, the rooted weighted recurrence \(M_{P_v,Q_v}\) from the weighted-core theorem has root value
\[
W(\mathbf P,\mathbf Q)=
\sum_{U\subseteq V}\left(\prod_{v\in U}(-Q_v)\right)
\left(\prod_{\substack{v\notin U\\N(v)\cap U=\varnothing}}(1-P_v)\right). \tag{5}
\]
This is verified by conditioning on the root selected or omitted. An omitted vertex with no selected tree neighbor contributes \(1-P_v\); if it has a selected neighbor it contributes one. The state \(T\) drops the root requirement/weight of omission when it has no selected neighbor, giving the recurrence \(D=d-P_vb-Q_vt,\ B=d-P_vb,\ T=d-Q_vt\). Thus the partition is independent of the choice of root. In the ordinary domination case \(P=1,Q=x=-z\).

Take a full subdivision of \(S\), keeping original-vertex weights \(P=1,Q=x\), but at each subdivision vertex \(h\) allow \(P_h\in[0,1]\), \(Q_h=xR_h\), \(R_h\in[0,1]\). For \(u\in(0,u_k]\) the signed \(W=(-1)^k W(\mathbf P,\mathbf Q)\) is at least the signed ordinary domination value on that subdivision. Here and below the notation “signed \(W\)” means multiply the value (5) by \((-1)^k\), not change its defining weights.

Proof is by induction on \(k\). At an intervening weighted subdivision vertex with original-child signed state \((A,-\beta,-\tau)\), its state of the child's sign is
\[
(A+P_h\beta+xR_h\tau,\ A+P_h\beta,\ A+xR_h\tau).
\]
If \(A>0,\beta\ge0,\tau>0\) these coordinates are positive, with the latter two at most the first. Consequently at an original parent formula (2), interpreted using these new side coordinates, still gives \(\beta\ge0,\tau>0\). Every proper original subtree is positive by the induction hypothesis and \(u_k<u_j\) for \(j<k\). Reroot the whole tree at any subdivision vertex \(h\), permitted by (5). Its signed partition is
\[
A_1A_2-P_h\beta_1\beta_2-xR_h\tau_1\tau_2,
\]
where the two proper original-rooted sides are independent of \(P_h,R_h\), and satisfy the stated signs. The signed partition is therefore nonincreasing in each \(P_h,R_h\). Increasing all these weights to one can only decrease the signed partition, and the resulting ordinary value is nonnegative by Theorem 1 (strict for \(u<u_k\)). This closes the induction, with the base \(k=1\) unchanged.

## 5. Excluding all outside attachments from an unrestricted minimizer

Suppose, for contradiction, there are arbitrarily large orders \(n\) with a tree having a positive-displacement root \(0<u\le u_{k_*}\), \(k_*=\lfloor(n+1)/2\rfloor\), other than the balanced full subdivision at that threshold. Since \(n u_{k_*}\to4\log2\) by (1), the sharp unrestricted lower bound forces \(nu\to4\log2\). The structural-rigidity theorem, applied to this right-side sequence, supplies a canonical induced connected full subdivision of a tree of order \(k=n/2+o(n)\). Its order is \(n_0=2k-1\), and the number \(K=n-n_0\) of outside vertices is \(o(n)\). Its original vertices are the signed \(Z\)-vertices of the dominant component, its subdivision vertices are \(H\)-vertices with exactly two incoming \(X\) messages, and every outside attached branch is signed \(Y\). If \(K=0\), Theorem 1 already proves the desired claim.

Assume \(K>0\). Every outside branch has order at least two (a singleton is signed \(X\)). Thus \(K\ge2\) and \(k_*-k=\lfloor K/2\rfloor\ge K/3\). All outside branch orders \(m\le K=o(n)\), so their \(D(-1+u)\) are nonzero and \(B/D,T/D\) are positive real numbers near one by the signed coefficient estimate. Use the analytic logarithms chosen zero at \(u=0\). Recall the slope recurrence of the [weighted-core manuscript](two-color-weighted-core-agent31.md): for any rooted signed \(Y\)-branch,
\[
\log(B/D)=b_Ru+O(m^2u^2),\qquad
\log(T/D)=t_Ru+O(m^2u^2).
\]
Both slopes are nonpositive. Indeed they vanish if the root has at least two signed \(X\) children, and otherwise, for its unique \(X\) child \(s\), they are \(-1+\sum t_i\) and \(\sum b_i\), where \(i\) are the signed \(Y\) children of \(s\). Induction gives nonpositivity and \(|b_R|+|t_R|\le m/2\).

Moreover, for every outside branch attached to an original \(Z\)-vertex of the canonical subdivision, its two slopes vanish. If its root had exactly one incoming \(X\) from a child, it would also receive \(X\) from the attaching \(Z\)-vertex. It would then be an \(H\)-vertex with exactly two incoming \(X\)'s; the other child sending \(X\) would receive \(Y\) in return and would be a global \(Z\)-vertex. This length-two path would belong to the same canonical contracted \(Z\)-component, contradicting that the branch is outside the dominant subtree. Hence the root has at least two incoming \(X\) children, proving the claim.

Divide the full domination polynomial by the product of the outside branch \(D\)'s. The normalized core is the exact weighted partition (5) with \(P_v\) the product of the attached \(B/D\)'s, and \(Q_v=xR_v\), \(R_v\) the product of the attached \(T/D\)'s. At original vertices replace \(P_v,R_v\) by one. At subdivision vertices replace each by its minimum with one. The total absolute logarithmic changes are \(O(K^2u^2)\): at original vertices both slopes vanish, at subdivision vertices only positive logs are clipped, bounded above by the quadratic errors because \(u>0\) and the slopes are nonpositive. Sum the errors using \(\sum m^2\le K^2\).

The weighted core and its modified version have bounded total absolute log deviations from the all-one signed maps: the intrinsic \(x\) factor costs \(O(nu)=O(1)\), and the outside logs cost \(O(Ku+K^2u^2)=o(1)\). Hence the usual atomic-norm contraction argument, telescoping one local map at a time, gives an **absolute** difference of their root partitions \(O(K^2u^2)\); the implied constant is universal in the current scaled regime. Explicitly \(M_{P,Q}=M+(P-1)N_P+(Q-1)N_Q\), each of the three maps has atomic operator norm at most one, coordinatewise products are contractive, and the product of all map norm bounds is at most the exponential of the sum of absolute deviations. The sum of the changed \(P,Q\) weights is bounded by the above log-change sum times a universal constant, since all weights are bounded away from zero and infinity.

The modified core is exactly the weakly weighted subdivision of Section 4, so its signed partition is at least that of the ordinary full subdivision, which by the grafting inequality is at least (4) with balanced exponents for \(k\). We now bound this value away from zero on the scale of the omitted vertex cost. At \(u=u_{k_*}\), the balanced exponents \(a,b\) for \(k\) are coordinatewise at most \(a_*,b_*\) for \(k_*\), with total exponent gap \(k_*-k\). Since \(u_{k_*}=O(1/n)\), all powers \(q^j\), \(0\le j\le k_*\), are bounded below by an absolute positive constant. Telescoping
\[
q^j-q^{j+1}=q^j\frac{u}{1+u}
\]
shows that the bracket in (4) at \(u_{k_*}\) is at least \(c(k_*-k)u_{k_*}\ge c' K/n\), with absolute positive constants. For \(u\le u_{k_*}\) the bracket is nonincreasing in \(u\), so this lower bound still holds. The prefactor \(x(1-u^2)^{k-2}\) is bounded away from zero (in fact tends to one). Therefore the modified signed partition is at least \(c''K/n\). The full normalized signed partition differs by only
\[
O(K^2u^2)=O((K/n)^2)=o(K/n).
\]
It cannot vanish, contradiction.

This proves that for all sufficiently large \(n\) any right-side real root with displacement at most \(u_{\lfloor(n+1)/2\rfloor}\) occurs only in the balanced full subdivision of exact odd order, and is exactly its threshold root. To pass to the order budget \(N\), use monotonicity of the thresholds in \(n\). The finitely many trees of bounded small order have no root at \(-1\) and hence have a fixed positive minimum distance, larger than \(u_{\lfloor(N+1)/2\rfloor}\) for large \(N\). The exact odd-order witness is within the budget, giving Theorem 2.

## Evidence and remaining questions

Identity (3) was independently expanded with exact symbolic arithmetic (SymPy). Exploratory evaluation on all unlabeled original trees of orders 4 through 16 (thus full subdivisions of orders 7 through 31) gave the unique balanced double-star winner at the predicted threshold; these floating-point tests are not part of the proof. All-order grafting, the weighted monotonicity argument and the asymptotic attachment-cost comparison establish the stated analytic results. They depend on the previously committed sharp unrestricted and structural-rigidity candidates, which still require independent review.

For the other side, the canonical dominant subtree is a perfect-matching tree with almost all quotient vertices pendant. Its pair-state signs reverse at \(z<-1\), so the subdivision graft identity cannot simply be reused. Eventual unrestricted left-side extremizers, second-order exact global comparison, and explicit effective cutoffs remain open. No additional original-problem count.
