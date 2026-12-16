# Elementary kernels for every faithful shear extension

Agent 109, 14 December 2026. A direct structural consequence of the exact shear construction. This lemma supplies an explicit elementary-by-elementary presentation of every faithful shear extension, the gain-six witness, and the complete ternary class-three spectrum constructions.

## General lemma

Let p be odd, let N be the exponent-p extraspecial group of order \(p^{2s+1}\), and use symplectic coordinates

\[
N/Z=U\oplus U^*,\qquad \dim U=s,\qquad |Z|=p.
\]

Let S be a space of symmetric maps \(B:U^*\to U\). Let H be a faithful shear extension, with pure actor lifts \(y_B\) and central p-power functional

\[
y_B^p=z^{\alpha(B)},\qquad \alpha:S\to\mathbf F_p.
\]

Section 2 of [Agent 5's exact shear theorem](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/shear-prolongation-agent5.md), blob 94159d38f47deb8567bb30e2e29dfc221e05281d, puts every faithful shear extension in this normal form. Its actor commutators belong to Z and may be nonzero.

Let L be the inverse image of U in N. Then L is a normal elementary abelian subgroup of H, and H/L is elementary abelian. Writing \(b=\dim S\), their exact dimensions are

\[
\log_p|L|=s+1,\qquad
\log_p|H/L|=s+b.
\]

### Proof

The pure action of each actor is

\[
(u,f)\longmapsto(u+Bf,f).
\]

It fixes L pointwise. L is abelian of exponent p because U is totally isotropic and N has exponent p.

The inclusion \([L,N]\subseteq Z\), together with the pointwise actor action, proves \(L\triangleleft H\). For \(n\in N\), the mixed commutator \([y_B,n]\) projects into U and hence belongs to L.

Every generator commutator of H belongs to L: commutators inside N and between actor lifts lie in Z, while mixed commutators lie in L. Thus H/L is abelian. Images of generators from N have order dividing p, and actor pth powers lie in \(Z\subseteq L\). Hence the abelian quotient has exponent p. The order dimensions follow from \(|H|=p^{2s+1+b}\).

When the actor commutator class is zero, one can also choose the larger elementary kernel

\[
A=\langle L,\ y_B:B\in\ker\alpha\rangle.
\]

Its selected actor lifts commute, centralize L, and have order p. Normality follows from the same mixed-commutator inclusion. Its precise dimensions are

\[
\begin{array}{c|c|c}
&\log_p|A|&\log_p|H/A|\\ \hline
\alpha=0&s+1+b&s\\
\alpha\ne0&s+b&s+1
\end{array}
\]

because the selected actors project independently to \(\ker\alpha\). This optional larger kernel is useful when specifying a presentation; the smaller kernel L already proves the general lemma for every central commutator class.

## Explicit ternary gain six

Take \(s\ge3\), and support S on three coordinates x,y,z:

\[
S=\langle x^2,y^2,z^2,xz,yz\rangle,\qquad
\alpha(B)=-B_{xx}-B_{yy}.
\]

This is the split-conic pair \(q=xy,\ Q=-x^2-y^2\). The functional is nonzero and \(\dim S=5\). The general lemma gives

\[
|L|=3^{s+1},\qquad |H/L|=3^{s+5},\qquad |H|=3^{2s+6}.
\]

Both L and H/L are elementary abelian. With commuting actors the optional larger kernel has the two dimensions interchanged. The seven allowed cubic coefficients satisfy exactly one root equation,

\[
T_{zzz}=T_{xxz}+T_{yyz},
\]

so the exact shear formula gives

\[
c(H)=(-1)^s3^{s^2+6}.
\]

For every \(d>s^2+6\), this realizes valuation \(d+s^2+6\) in the elementary-by-elementary class.

## Consequence for the sharp square-plus-five theorem

The proof in elementary-ternary-square-five-agent109.md extends verbatim in its higher-class branches to offset \(k^2+6\), for \(k\ge3\). Precisely:

1. The master bound still gives \(h\le k\), because \(k^2+6<(k+1)^2\).
2. The putative smaller-order budget is still \(v+e\le2(k-h)+4\).
3. Every \(v\ge4\) upper bound in Section 2 is already strictly below \(k^2+5\).
4. The rank-two top-tensor bound for \(v=3,\mathfrak m^3=0\) is also strictly below \(k^2+5\).
5. All remaining branches are class at most three or descend to such a group with the same constant. The exact class-three lower bounds for both offsets five and six exclude those branches.

The gain-six construction above supplies the matching elementary-by-elementary upper bound. Consequently, for \(a=5\) **or** \(a=6\), \(k\ge3\), and \(d>k^2+a\),

\[
\min\{|G|:G\text{ is elementary-by-elementary over }\mathbf F_3,\ 
v_3|\operatorname{Hom}(C_3^d,G)|=d+k^2+a\}
=3^{2k+6}.
\]

This remains a minimum within the elementary-by-elementary class, without an unrestricted minimum claim.

## The spectrum witnesses also have elementary kernels

The lemma applies to every faithful construction in ternary-class-three-spectrum.md, regardless of its actor commutator class. The cyclic-height witness for offset eight can be written

\[
H=(N\rtimes S)*_Z C_9
\]

with split original actors. Its subgroup \(A=L\rtimes S=L\times S\) is elementary abelian and normal. The quotient is \(U^*\oplus C_3\), also elementary abelian. Thus every attained low-window offset in that manuscript, including eight, is already realized by a class-at-most-three elementary-by-elementary target.

The exact offset spectrum in this intersection of the two target classes is consequently all nonnegative offsets except three. The strengthened spectrum manuscript combines the Betti lower bound with the low-excess class reduction to exclude offset three in the entire elementary-by-elementary family, without a class restriction.
