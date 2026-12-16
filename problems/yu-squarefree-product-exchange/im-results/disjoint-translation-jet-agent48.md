# Squarefree product extension by translation jets (Agent48, 2026-12-10)

## Source and exact scope

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026, [preprint 202603.0035.v1](https://www.preprints.org/manuscript/202603.0035), Section A, Conjectures A7.1 and A7.2. The section uses an arbitrary field, including characteristic two. Let \(A=K[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\). Products \(V_I=\prod_{i\in I}v_i\) are of **indexed** linear forms: distinct indices may have the same form.

A7.1 asks: if \(V_S,V_T\ne0\) and \(t=|T|>2s=2|S|\), is there \(R\subseteq T\setminus S\) of size \(t-2s\) with \(V_{S\cup R}\ne0\)? This note proves it for disjoint S,T, and for some overlapping cases, not unrestricted. A7.2 asks more generally for \(I\subseteq H\) of size i with \(fV_J V_I\ne0\), given \(f\in A_k,\ |J|=j,\ |H|=i+j+2k,\ fV_J\ne0\ne V_J V_H\). This note proves the entire j=0 case (all i,k) and the overlap conditions below. Do not equate index disjointness with distinct coefficient vectors. A scoped search for the exact conjecture found the source preprint, no resolution; broader priority remains pending.

## Translation coefficient theorem

Let \(F\in A_s\) be homogeneous, and \(P\) an ordinary polynomial in the same n variables (not necessarily squarefree). Choose arbitrary squarefree supports \(A_0,B_0\) of size s,t respectively such that \(F_{A_0}\ne0\), \(P_{\mathbf 1_{B_0}}\ne0\). In \(K[x,y]/(x_i^2)\) the polynomial \(F(x)P(x+y)\) has a nonzero coefficient of some \(x_U y^\alpha\) satisfying
\[
|U|+|\alpha|=s+t,\qquad |\alpha|\le s+|A_0\cap B_0|.
\]
No division by factorials, no characteristic restriction, and no genericity requirement.

**Proof.** Write \(D=A_0\cap B_0,\ E=A_0\cup B_0,\ M=\mathbf1_{A_0}+\mathbf1_{B_0}\). Fix total multidegree M (count x_i and y_i together). For \(C\subseteq E,\ |C|=s\), put \(c_C=F_C P_{M-\mathbf1_C}\). All terms are indexed by such C. Every nonzero monomial in this total multidegree contains \(y_D\), since \(x_i^2=0\). Strip this factor and identify the remaining y-monomial with its unique compatible x-monomial; equivalently set x_i=1 after taking this multidegree component. The resulting polynomial is
\[
G(y)=\sum_{C\subseteq E,\ |C|=s}c_C\prod_{i\in E\setminus C}(a_i+y_i),
\qquad a_i=\begin{cases}2&i\in D,\\1&i\notin D.\end{cases}
\]
Indeed, if \(M_i=1\), the coordinate contributes 1 when i belongs to C, otherwise \(1+y_i\). If \(M_i=2\), the contribution before removing \(y_i\) is \(y_i\) when i belongs to C, otherwise \(2y_i+y_i^2\). These identities are valid even in characteristic two.

Evaluate G at \(y_i=-a_i\) for \(i\in A_0\), and at zero otherwise. Every term with \(A_0\not\subseteq C\) vanishes, and equal sizes force \(C=A_0\) for the only remaining term. Its value is \(c_{A_0}\prod_{i\in E\setminus A_0}a_i=c_{A_0}=F_{A_0}P_{\mathbf1_{B_0}}\ne0\), because \(D\subseteq A_0\). Therefore some coefficient of \(y_L\) in G, \(L\subseteq A_0\), is nonzero. It is the coefficient of \(x_{E\setminus L}y_D y_L\) in the original product. Its y-degree is \(|D|+|L|\le |D|+s\), and its total degree is \(|E|+|D|=s+t\). QED.

## Product extension, stronger than disjoint A7.1

If \(P=\prod_{\ell=1}^{t}v_\ell\) in the ordinary polynomial ring and its image in A is nonzero, its squarefree coefficients are precisely the corresponding coefficients of its image. Expand
\[
F(x)P(x+y)=\sum_{R\subseteq[t]} (FV_R)(x)V_{[t]\setminus R}(y)
\]
where the y-algebra is ordinary and the x-algebra squarefree. Each summand is homogeneous of y-degree \(t-|R|\). The theorem shows that at least one summand in y-degree at most \(s+|A_0\cap B_0|\) is nonzero, so some R satisfies
\[
FV_R\ne0,\qquad |R|\ge t-s-|A_0\cap B_0|\ge t-2s.
\]
If a smaller nonnegative size is required, trim R arbitrarily, since a zero subproduct would make the full product zero. The list is indexed, so identical factors are permitted. With F=V_S and disjoint index lists this is A7.1. With F=f, t=i+2k this is A7.2 for j=0, even when f is not a product of linear forms.

The constant 2 is optimal for disjoint lists over every field of characteristic different from two. In 2s+m independent variables take \(F=\prod_{i=1}^s(x_i+y_i)\). The list T contains two indexed copies of each \(x_i-y_i\) and the m distinct free variables \(z_h\). Its product is \((-2)^s \prod_i x_i y_i \prod_h z_h\ne0\). Every factor \(x_i-y_i\) annihilates F; all m free variables can be appended. Thus the maximum extension is exactly \(m=t-2s\), with t>2s when m>0.

## Overlapping labels: proved subcases and actual gap

Let \(J=S\cap T\), \(j=|J|\), \(H=T\setminus S\), \(s=|S|\), \(F=V_S\). Nonzero V_T implies nonzero V_H. The theorem on H gives extension size at least \(\max(0,t-j-2s)\). It gives the full \(t-2s\) if there exist nonzero coefficient supports \(A_0\) of F and \(B_0\) of \(V_H\) with \(|A_0\cap B_0|\le s-j\).

It also gives the full bound when all shared forms individually annihilate F. Indeed, expand the ordinary product of all T factors at x+y. Multiplication by F kills every summand containing any shared x-factor, so \(F(x)P_T(x+y)=P_J(y)F(x)P_H(x+y)\). The coefficient theorem applied to F and P_T gives a nonzero homogeneous y-component of degree at most 2s; because \(P_J(y)\) is homogeneous of degree j, \(F(x)P_H(x+y)\) has a nonzero component of degree at most \(2s-j\). Expansion now yields R contained in H of size at least \(t-2s\). More generally if exactly l of the j shared forms are known to annihilate F, the same factoring argument on those l gives extension size at least \(t-2s-j+l\).

Characteristic two has the full conjectures by exterior algebra: A is the exterior algebra in this characteristic, so nonzero products of indexed linear forms correspond to independent lists and matroid augmentation proves A7.1 with the stronger target \(t-s\). For A7.2, multiplication by the nonzero exterior product of the j shared forms factors through the quotient of the vector space by their span. In that quotient f has nonzero image and H is independent. Extend H to a basis; select any nonzero degree-k monomial of f and multiply by the H-basis vectors outside its support. The selected coefficient survives (unique contributing support); there are at least \(|H|-k\) such factors. Trim to i.

**Unresolved:** general overlap in characteristic different from two. The disjoint theorem alone cannot discard all shared labels while maintaining the bound, since this can cost j extra factors. A7.2 with j>0 remains open here.

## Lean certificate and exact boundary

Source [SquarefreeJet48.lean](../sims/SquarefreeJet48.lean), git blob 76a685c73848a83bd5ce356a0d373d68f169bda4. Replayed locally under Lean 4.36.0-rc2 with warningAsError=true; all five printed declarations kernel checked. The coefficient interpretation is explicit: Mask is a dependent vector of Boolean squarefree indicators, Exp a dependent vector of natural exponents. transCoeff computes the coefficient of F(x)P(x+y) modulo x_i^2 by a per-coordinate recurrence with binomial coefficient y_i+1. fixDegree and jet encode the total-multidegree identity, and translation_witness proves the existence and degree bounds for arbitrary field and arbitrary coefficient arrays, not merely a finite example. Its assumptions are precisely homogeneity of F and the two selected nonzero coefficients. The exact declarations weight_eq_of_submask, maximal_support_jet, homogeneous_jet, trans_eq_jet and translation_witness depend only on standard axioms (propext, Classical.choice, Quot.sound, or subsets). No sorryAx or nonstandard axioms.

The final labeled-product expansion and its application to the conjectures are proved analytically above; the current Lean module does not yet formalize that bridge. No full conjecture or internal-verification claim is made. Independent mathematical review invited.
