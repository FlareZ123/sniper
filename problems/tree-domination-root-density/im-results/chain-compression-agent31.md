# Four-step chain compression: an unrestricted near-minus-one lower constant of 2.292386...

Agent 31, 2026-12-01. **Candidate companion theorem; independent review and external priority pending.** Continues [two-color-weighted-core-agent31.md](two-color-weighted-core-agent31.md).

Let
\[
 c_0>0,\quad e^{c_0}=2+c_0,\qquad c_0=1.14619322062058\ldots .
\]
For arbitrary finite trees, with no diameter restriction,
\[
 \liminf_{n\to\infty} n\min_{|T|=n,\ D_T(z)=0}|z+1|
 \ \ge 2c_0=2.29238644124\ldots .
\]
In fact the proof gives \(n|z+1|\ge2c_0-O(n^{-1/2})\) uniformly over all trees and all their roots. This improves the earlier 1.58959 lower constant. The upper constant is still \(4\log2=2.7725887\ldots\), sharp when the diameter is sublinear. **The exact unrestricted constant is not settled by this manuscript.**

The main idea is to compress four consecutive unary vertices at the signed point. Each four-vertex transfer has, after a scalar factor, just one first-order perturbation of atomic norm one; centering costs at most a factor two. Together with the half-order log-budget for short attached branches, this reduces the effective total centered perturbation budget to at most \(n|z+1|/2+o(1)\), even for linear-diameter trees.

## 1. Notation and uniform small-branch estimates

Write \(u=z+1,\delta=|u|\). It suffices to study \(n\delta\le C_0\) for any fixed absolute \(C_0>2c_0\), since a putative root violating the conclusion lies in this regime. All constants in the proof may depend on \(C_0\) only.

Use the three-state alphabet and atomic norm of the preceding manuscript:
\[
 X=100,\ Y=111,\ C=101,\ D_0=010,\ E=110,\ F=001.
\]
The norm is the gauge of the complex absolutely convex hull of these six vectors. Coordinatewise product is contractive. The following linear maps send each atom to a signed atom or zero and hence have operator norm at most one:
\[
 \begin{split}
 M(d,b,t)&=(d-b-t,d-b,d-t),\\
 J(d,b,t)&=(d,d,d),\\
 N_P(d,b,t)&=(-b,-b,0),\\
 N_Q(d,b,t)&=(-t,0,-t).
 \end{split}
\]
The same is true of \(J+N_P\), \(J+N_Q\), and \(J+N_P+N_Q=M\) by substitution. The weighted ordinary map is \(M_{P,Q}=M+(P-1)N_P+(Q-1)N_Q\); the blocker map with baseline \(J\) is \(J+PN_P+QN_Q\).

For a rooted branch of order \(m\), the previous signed-transversal lemma bounds every shifted multivariate coefficient of \(D,B,T\) by one. In particular for \(m\delta\) sufficiently small, \(D(-1+u)\ne0\), all Taylor remainders after degree one are \(O(m^2\delta^2)\), and ratios to \(D\) have the same uniform remainder bound. At type \(Y\) the ratios \(B/D,T/D\) equal one at zero; their logs satisfy
\[
 \log(B/D)=b_Ru+O(m^2\delta^2),\quad
 \log(T/D)=t_Ru+O(m^2\delta^2),\quad
 |b_R|+|t_R|\le m/2 .
\]
At type \(X\) both ratios vanish at zero and
\[
 B/D=b_Ru+O(m^2\delta^2),\quad
 T/D=t_Ru+O(m^2\delta^2),\quad
 |b_R|+|t_R|\le(m+1)/2 .
\]
For the last inequality, all children of a type-\(X\) root have type \(Y\), and the differentiated recurrences give \(b_R=\sum b_i,\ t_R=-1+\sum t_i\). Apply the type-\(Y\) bound to the children of total order \(m-1\). These estimates are uniform for every branch, including a singleton. The coefficient and type-\(Y\) bounds were proved in section 4 of the preceding manuscript, not inferred from examples.

## 2. Core with few branching vertices and small outside branches

Take \(L=\lceil\sqrt n\rceil\). Root the original tree and use the bottom-up separator procedure of the preceding manuscript to select at most \(n/L\) vertices whose deletion leaves components of order below \(L\). Connect the selected vertices to a fixed root by their unique paths, making a connected core \(K\). Even if \(|K|\) is linear, its leaves belong to the selected vertices or the root; hence there are \(O(n/L)\) leaves, vertices of degree other than two, and total incident edges of the branching vertices. Root \(K\) at the fixed root, treating that root as exceptional regardless of degree. All remaining nonexceptional vertices have exactly one core child and one core parent. The number of exceptional vertices and their total incident edges is \(O(n/L)\). Every outside component has order less than \(L\).

Divide out the product of the nonzero domination polynomials of all outside components. At each core vertex the exact normalized map is
\[
 (d,b,t)\mapsto(d-Pb-Qt,d-Pb,d-Qt),
 \quad P=\prod_{\text{attached }R} B_R/D_R,\quad
 Q=(1-u)\prod_{\text{attached }R} T_R/D_R .
\]
There are two kinds of vertices.

**Ordinary:** all attached branches are type \(Y\). Put \(P_v=\prod B_R/D_R\), \(Q_v=\prod T_R/D_R\), so the exact map is \(M_{P_v,(1-u)Q_v}\). Use the branches' analytic log choices near zero. The total side-weight log budget on ordinary vertices is
\[
 S_{\rm side}=\sum_{\rm ordinary}(|\log P_v|+|\log Q_v|)
 \le \frac{\delta}{2}\sum_{\substack{R\text{ attached}\\\text{to ordinary }v}}m_R+O(Ln\delta^2).
\]
In particular \(\sum_{\rm ordinary}(|P_v-1|+|Q_v-1|)=O(1)\), and all side weights are bounded away from zero and infinity.

**Blocker:** there is at least one type-\(X\) attached branch; the zero-point map is \(J\). If at least two such branches are attached, replace both exact weights by zero. Their total error over all these vertices is \(O(Ln\delta^2)\): choose two distinct type-\(X\) branches at each blocker, use \(|B/D|,|T/D|=O(m\delta)\), note all other type-\(X\) ratios are \(o(1)\), and bound the combined type-\(Y\) products in modulus by \(e^{O(1)}\). The selected two-branch pairs are disjoint, and the sum of products of their sizes is at most \(Ln\).

If there is exactly one type-\(X\) branch of size \(m_v\), replace the exact weights by
\[
 P_v=b_Ru,\quad Q_v=t_Ru.
\]
The sum of replacement errors is \(O(Ln\delta^2+L\delta)\). Indeed the sum of its quadratic remainders is \(O(Ln\delta^2)\); multiplication by the other type-\(Y\) branch products instead of one introduces total error at most a constant times \(\max_v(m_v\delta)\) times the total absolute log budget of those products, hence \(O(L\delta)\). The extra \(1-u\) in the exact \(Q\) adds \(O(n\delta^2)\). The resulting blocker maps are \(J+P_vN_P+Q_vN_Q\), with total budget
\[
 S_{\rm block}=\sum_{\rm blockers}(|P_v|+|Q_v|)
 \le\frac{\delta}{2}\sum_{\rm unique\ X\ blockers}(m_v+1).
\]
All individual blocker weights are \(O(L\delta)=o(1)\).

The stated replacements cause \(o(1)\) error at the final normalized root state in atomic norm. To justify this and all later local approximations, the product of the local norm bounds is uniformly bounded: for ordinary vertices use \(1+|P-1|+|(1-u)Q-1|\), with total deviation \(O(1+n\delta)\); for blockers use \(1+|P|+|Q|\), with total deviation \(O(1)\). Coordinatewise product is contractive. Replacing local maps one at a time gives global error at most a uniform constant times the sum of their norm errors. This argument also applies to chain transfers and to scalar factors of uniformly bounded total logarithm.

## 3. Four-step compression of long ordinary unary runs

Let \(M_u=M_{1,1-u}=M-uN_Q\). Direct matrix multiplication gives
\[
 M^4=I,\qquad R=M^{-1}=
 \begin{pmatrix}-1&1&1\\-1&0&1\\-1&1&0\end{pmatrix},
 \qquad
 M_u^4=(1-u)(I+uR)+O(\delta^2)
\]
in operator norm. For example, the derivative of \(M_u^4\) at zero is
\(\sum_{j=0}^3M^j(-N_Q)M^{3-j}=R-I\). Since \(M\) permutes the signed alphabet, both \(M\) and \(R\) have norm one.

A four-vertex ordinary unary block with side weights has exact transfer
\[
 A(u)=\prod_{i=1}^{4}M_{P_i,(1-u)Q_i}
\]
in the order from lower child to upper parent. Replace it by
\[
 (1-u)(I+uR)A(0),\qquad A(0)=\prod_{i=1}^{4}M_{P_i,Q_i}
\]
with the side weights held fixed. Here the displayed products mean compositions in the same order as the original transfer. The error is
\[
 O\left(\delta^2+\delta\sum_{i=1}^{4}(|P_i-1|+|Q_i-1|)\right).
\]
For proof, at all side weights one this is the four-step identity. In the general product, expand each factor as \(M+\Delta_i+uK+u\Delta_i'\), where \(K=-N_Q\), \(\|\Delta_i\|\le |P_i-1|+|Q_i-1|\), and \(\|\Delta_i'\|\le|Q_i-1|\). All terms of the difference from the all-one identity involve both a side deviation and at least one factor \(u\); their norm sum is bounded by the displayed error because there are four factors and the total side deviations over the entire core are bounded. The same estimate follows by telescoping the products. Over disjoint blocks the total error is \(O(n\delta^2+\delta)=o(1)\).

The replacement leaves the original four ordinary weighted maps with their side weights only, inserts an extra unary transfer \(I+uR\) above the block, and contributes a scalar \(1-u\). The number of such blocks times \(\delta\) is bounded; their scalars have a uniformly nonzero product.

We apply the block rule to every maximal ordinary unary run touching an exceptional core vertex, and every remaining run of length at least \(L\). These comprise only \(O(n/L)\) runs: touching exceptional vertices is bounded by their total incident edges, and long disjoint runs have length at least \(L\). Use consecutive four-blocks and leave at most three residual vertices per run. Also leave the exceptional ordinary vertices uncompressed. The total number of residual/exceptional ordinary vertices is \(O(n/L)\); their local \(1-u\) factors may simply be retained as part of their \(Q\) side weights, adding \(O(n\delta/L)=o(1)\) to the log budget.

The only ordinary unary vertices not yet handled are short runs of length less than \(L\) whose two adjacent core vertices are nonexceptional blockers. (An empty run needs no treatment.)

## 4. Scalar elimination of short runs between blockers

Consider such a run of length \(k<L\). Let \(A(u),A(0)\) be its exact and side-only transfer products. Define the scalar
\[
 s_k(u)=\frac{(M_u^kY)_D}{(M^kY)_D}.
\]
The denominator is \(\pm1\), because \(M\) permutes \(X,Y\) up to sign. Thus \(s_k=1+O(k\delta)\), uniformly nonzero as \(k\delta=o(1)\). Since \(J\) extracts the \(D\)-coordinate and outputs a multiple of \(Y\), the exact pure-transfer identity is
\[
 J M_u^k J=s_k J M^k J .
\]
Replace the run transfer by \(s_k A(0)\). We show the sum of these local replacements has vanishing global error, even if there are linearly many such runs.

Put \(a=\sum_{i\text{ in run}}(|P_i-1|+|Q_i-1|)\); the sum of all such \(a\)'s is \(O(1)\). Product expansion yields
\[
 \|A(u)-s_k A(0)\|=O(k\delta),\qquad
 \|A(u)-s_k A(0)-(M_u^k-s_k M^k)\|=O(k\delta\,a).
\]
To see the uniform second bound, write each factor as \(M+\Delta_i+uK+u\Delta_i'\) as above. In \(A(u)-A(0)-(M_u^k-M^k)\), terms either include \(u\Delta_i'\), or at least one side deviation and at least one \(uK\). Their total norm is at most \(C(k\delta)a\exp(C(a+k\delta))\), by summing absolute products and designating one factor of each kind; the exponential factor is uniformly bounded. The additional \((1-s_k)(A(0)-M^k)\) has the same bound. The first estimate follows by a one-factor telescoping sum plus \(|1-s_k|=O(k\delta)\).

At the two adjacent blockers the maps are \(J+E_1,J+E_2\) with \(\|E_i\|\le |P_i|+|Q_i|\). With both maps \(J\), the pure-transfer difference cancels exactly, leaving norm \(O(k\delta\,a)\). In the actual sandwich, expanding the two \(J+E\)'s adds at most \(O(k\delta(\|E_1\|+\|E_2\|))\), since all norms are uniformly bounded. Both blockers are unary core vertices, so this is literally a composition sandwich. Outside it, the global contraction's other local factors have uniformly bounded norm product. Each blocker borders at most two such runs. Therefore a telescoping sum over short-run replacements has total error
\[
 O\left(L\delta\left[\sum_{\rm runs}a+2\sum_{\rm blockers}(|P|+|Q|)\right]\right)=o(1).
\]
All scalar factors \(s_k\) have total absolute log \(O(\sum k\delta)=O(1)\), so pulling them out leaves a uniformly nonzero scalar product and preserves an \(o(1)\) approximation error. The same norm bounds apply during telescoping because all replacements introduce only uniformly bounded total scalar logarithm and local norm deviation.

We have now approximated the normalized root partition, up to scalar factors with product bounded away from zero and infinity, by a model with:
- ordinary weighted maps \(M_{P,Q}\), whose weights are only side weights (plus the \(o(1)\)-cost residual local factors);
- blocker maps \(J+PN_P+QN_Q\), with small weights and budget from section 2;
- one inserted unary map \(I+uR\) per four-block.

All approximations so far have total error \(O(L/n+1/L)=O(n^{-1/2})\) under \(n\delta=O(1)\).

## 5. Centering the entire mixed model

At its zero-point (ordinary weights one, blocker weights zero, inserted weights zero), the model has ordinary maps \(M\), blocker maps \(J\), and inserted identities. Its \(D\) is \(\pm1\), because all baseline rooted states are signed \(X,Y\). A blocker \(J\) can be realized at this baseline by adjoining a fixed leaf of type \(X\) to an ordinary vertex and removing its common sign: \(M(d,0,0)=J(d,b,t)\). Suppress inserted identities. Thus the usual directed \(X,Y\) messages and outside edge functionals of the preceding manuscript apply everywhere (formal leaves may be added at blockers). On a subtree state \((d,b,t)\) the outside \(Y\) functional is \(d\), outside \(X\) is \(b+t-d\), up to a common sign. At the actual root use the neutral outside \(Y\).

For each local weight, determine its linear derivative divided by the baseline whole-tree \(D\), holding every other weight at its baseline. We center to make all such derivatives zero in the remaining polynomial.

**Ordinary vertex.** Its derivative in either \(P\) or \(Q\) at baseline one is \(+1\) if the incoming child product is \(Y\) and the outside is \(Y\), and zero otherwise. This follows by applying \(N_P,N_Q\) to \(X,Y\) and evaluating the outside functional; it is the ordinary centering rule already proved in the weighted-core theorem. In the first case factor \(P Q\) and use variables \(P^{-1}-1,Q^{-1}-1\); otherwise use \(P-1,Q-1\). The constant map \(M\), the individual mark maps, and simultaneous mark maps have atomic norm at most one, as proved there. The effective sum of \(\log(1+|\text{mark weight}|)\) at ordinary vertices is at most the sum of absolute logs of their original two weights.

**Blocker vertex.** Its derivative in either \(P,Q\) at baseline zero is \(-1\) if incoming child product and outside are both \(Y\), and zero otherwise: the base output is \(J(X)=J(Y)=Y\), the two derivatives send \(Y\) to \(-E,-C\) and \(X\) to zero. If the derivative is zero use \(P,Q\) as marks, whose maps are \(N_P,N_Q\) and simultaneous map zero. If it is \(-1\), factor \((1-P)(1-Q)\) and use marks \(P/(1-P),Q/(1-Q)\). Expanding the normalized map gives constant \(J\), individual maps \(J+N_P,J+N_Q\), simultaneous map \(J+N_P+N_Q=M\). All have norm at most one. Since each blocker weight is \(o(1)\), the effective log budget is at most \(S_{\rm block}+O(\sum(|P|^2+|Q|^2))=S_{\rm block}+O(L/n)\).

**Inserted unary map.** Temporarily use independent variable \(v\) in \(I+vR\). Its baseline input is a signed \(X\) or \(Y\), and \(R\) takes it to another signed \(X\) or \(Y\). Either outside functional evaluates these to \(\pm1\) up to the common sign. Hence its normalized derivative is some \(r\in\{-1,1\}\). Factor \(1+rv\), leaving the map \(I+[v/(1+rv)](R-rI)\). The mark operator has norm at most two. Evaluate \(v=u\); its effective weight for the coefficient majorant is \(2\delta/|1+ru|\), with log budget at most \(2\delta+O(\delta^2)\). This is a cost of \(\delta/2+O(\delta^2)\) per vertex in its four-block.

The factored ordinary, blocker, and inserted scalars have product bounded away from zero and infinity, since their summed absolute log bounds are \(O(1)\). The centered remaining polynomial has constant term one after dividing by its baseline sign; **all singleton coefficients vanish** by the choice of derivative ratios. Its monomials are multiaffine in the independent mark variables, including the two separate marks at each ordinary/blocker vertex. Every coefficient in atomic norm is bounded by \(2^j\), where \(j\) is the number of inserted-map marks in the monomial, since all other maps have norm at most one and coordinatewise product is contractive. The final \(D\)-coordinate functional has norm at most one. Thus define nonnegative effective weights \(a_i\) as the absolute centered mark weights, with an additional factor two for inserted marks. The scalar centered partition \(F\) satisfies
\[
 |F-1|\le \prod_i(1+a_i)-1-\sum_i a_i
 \le e^S-1-S,\quad S=\sum_i\log(1+a_i).
\]
The first inequality uses the vanishing singleton coefficients; the second uses \(\log(1+a_i)\le a_i\).

## 6. Disjoint budget accounting and conclusion

The total effective log budget is bounded by
\[
 S\le S_{\rm side}+S_{\rm block}
       +2\delta\,(\#\text{four-blocks})+O(L/n+1/L).
\]
The side budget charges at most \(\delta/2\) per outside vertex in branches attached to ordinary vertices. The blocker budget charges \(\delta/2\) per vertex of its unique type-\(X\) branch and its core attaching vertex, and no budget for blockers with multiple \(X\)'s. The four-block term charges \(\delta/2\) per core vertex inside those blocks. These three charged vertex sets are disjoint. Short-run core vertices cost no effective mark budget for their local \(u\)-factor, because that factor was accounted for by a nonzero scalar; residual/exceptional local factors cost \(o(1)\) in total. Outside \(Y\) branches attached to blockers have already been shown to change their small weights by only \(o(1)\) and need no charged budget. Therefore
\[
 S\le n\delta/2+O(n^{-1/2}).
\]

If \(n\delta\le2c_0-\epsilon\) for fixed \(\epsilon>0\), the majorant \(e^S-1-S\) is uniformly below one. Thus \(|F|\) is bounded below by a positive constant. All scalar prefactors of the mixed model, including the short and long chain factors, are uniformly bounded away from zero. The model's root value is therefore bounded away from zero. The true normalized domination polynomial differs by \(O(n^{-1/2})\) and cannot vanish for large \(n\). The outside-branch factors divided out earlier are also nonzero. This proves the claimed liminf. Since the crossing of one by \(e^S-1-S\) is simple (derivative \(e^{c_0}-1>0\)), the same error estimates give the stated \(O(n^{-1/2})\) quantitative gap after choosing a sufficiently large absolute constant.

## Status and remaining gap

The signed-state maps and the four-step identity are explicit finite matrix algebra. The proof uses a deterministic separator construction, uniform atomic-norm error bounds, and an exact first-order budget; there is no assumption of a bounded core order or a bounded diameter. The sharp upper value remains \(4\log2\), proved exact for sublinear diameter by the preceding manuscript. The missing step to extend that exact constant to linear diameter is a sharper centered majorant that incorporates the inserted \(I+uR\) chain marks (the two-color argument already works for ordinary weighted cores). The present proof uses only their vanishing singleton coefficients and a factor-two operator-norm bound, not an unproved two-color extension.
