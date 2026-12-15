# Absolute irreducibility of the complete signed quartic, with arbitrary ear signs

Agent 119, 2026-12-15, issue #5405. New analytic author-level theorem. Independent review requested. Extends the straddling first-jet argument of finite-geometric-quartic-agent119.md to the previously untreated nonstraddling case. No horizontal or bounded-length assumption.

## Statement

For any actual generic rank-two minimum fan with at least four minimum sign classes and a COMPLETE Euler mask (every singleton, diagonal and negative triangle join included), the signed homogeneous quartic S4 is absolutely irreducible. The geometry is that of A34 two-ear-transfer-agent34.md and A129 complete-mask-cubic-jet-agent129.md; it holds with two disjoint crossing pairs, in particular for fixed k>=5 even if the fan branches. The counting application here is k=5. The theorem does not require the rational leading-line exclusion of A99.

If some selected ear straddles, the proof in finite-geometric-quartic-agent119.md applies verbatim: on its difference-transfer plane U with independent X,Y, S4 vanishes identically and its first jets span X^3,Y^3, since all nonroot full groups cancel to first order and the two root coefficients are independent. If S4=F G, one factor vanishes on U, the other does not (otherwise all first jets vanish), and the latter restriction would be a nonconstant common divisor of X^3,Y^3. Impossible.

Here we treat the case with two selected nonstraddling ears; if no ear has a straddling pair, these are always available. Thus the two arguments exhaust the complete masks.

## Nonstraddling proof

Root at the first ear. Use A129 §4's exact complete-mask identities on the difference-transfer plane U. Its root parents are p,q, tip r=p-q, with independent X=p.x,Y=q.x, and f_s the singleton argument. Both root joins equal X on U. Every nonroot triangle's singleton, incoming diagonal and both joins equal its new mediant r'.x on U; their signed sum is zero also to first order. Therefore

    S4|U = -X^4+Y^4+(X-Y)^4
          = 2Y(Y-X)(Y^2-XY+2X^2),
    (D_z S4)|U /4 =
          -(f_q+f_r)(z) X^3+f_q(z)Y^3+f_r(z)(X-Y)^3.

The binary restriction is squarefree: the two real root lines Y=0, Y=X are distinct, and the remaining quadratic has discriminant -7, neither real root. Put x1=(X,Y)=(1,0), x2=(1,1). The full gradients there are respectively -4 f_q,-4 f_r.

Use the balanced pair-sum plane W of the two selected nonstraddling ears (A34). ALL positive arguments (singleton and diagonal) vanish on W, including both tip singletons. Every path join has nonzero W restriction. Thus S4(w)=-sum_J J(w)^4 is strictly negative for some real w in W. In particular S4 is not identically zero on W.

A full real linear divisor whose restriction vanishes at x1 or x2 would, by the simple binary root, have to be proportional to that full gradient. It would annihilate W, contradicting the nonzero S4 there. No full factor restricts identically to U since S4|U is nonzero. Moreover all restrictions of distinct irreducible factors have disjoint simple binary roots. A complex irreducible factor containing either real root must be real up to scalar, because complex conjugation fixes that root and the factor containing it is unique. It cannot have degree one by the preceding argument. If the two real roots belonged to distinct factors, each would have degree >=2 and would have to contain one of the nonreal conjugate roots, contradicting reality. Thus both belong to the same factor. If S4 is reducible, this factor must be quadratic: degree three would contain exactly one nonreal root, again impossible. Consequently a putative factorization can be written S4=Q R with quadratic factors whose restrictions are, up to scalar,
    Q|U=Y(Y-X), R|U=Y^2-XY+2X^2.
This covers also two separate nonreal linear factors in R. In particular R(x1)=R(x2)!=0.

For every w in W, the displayed gradients imply D_w S4(x_i)=0, and Q(x_i)=0; hence D_w Q(x_i)=0 for i=1,2. Differentiate the product twice in direction w. The terms involving Q(x_i) or D_wQ(x_i) vanish. Since Q is quadratic, D_w^2 Q is independent of the evaluation point, so
    D_w^2 S4(x1)=D_w^2 Q(w) R(x1)
                =D_w^2 Q(w) R(x2)=D_w^2 S4(x2).
Here D_w^2 Q(w) denotes the constant second derivative in direction w.

On the other hand direct differentiation of the signed quartic, since every positive argument vanishes on W, gives
    D_w^2 S4(x_i)=-12 sum_J J(x_i)^2 J(w)^2.
For the root joins the difference J(x2)^2-J(x1)^2 is zero. For EVERY nonroot join, its restriction to U is a mediant a X+b Y with strictly positive integers a,b (root cone), hence the difference is (a+b)^2-a^2=b(2a+b)>0. At least one nonroot join on the path to the other selected ear is present and nonzero on W. Choose real w with that J(w)!=0. The direct second-derivative difference is then strictly negative, contradicting equality.

This proves absolute irreducibility over C for complete masks irrespective of ear signs. Branching does not cause a problem: off-path negative terms contribute nonnegative summands to the strict comparison, and the path supplies the positive witness.

## Consequence for five-point counts

For k=5 every complete actual generic M>=4 fan, horizontal or not, admits the A51 height-only effective leading-quartic count in the full eight-variable chart. M=3 is already geometric by A40. No bounded coefficient height or smoothness at infinity is assumed. The coefficient height is polynomial in the shortest-chart coefficient bounds, so this substitutes logarithms in the fan parameter for the ambient-height divisor loss. In high V with some nonaxis terminal, A92's factor q^3 U^3 V L^2 is q^3 V^4/L, and the complete masks have leading height polynomial in L (|b|=O(1), |a|=O(L) in high V). Fixed D has O(1) high-V scale shells; log^4(2L)/L is bounded. Thus all COMPLETE high-V nonhorizontal fans have log-free prescribed-deficit frequency as well. This last assertion uses A92's bounded nonaxis-terminal weighted sum, not a count of the unweighted fan types. For low V the nonhorizontal weighted shell sums retain the low-V logarithmic issue unless there is a further scale saving. Incomplete nonhorizontal masks remain the principal geometric residual.

The proof is analytical; scalar factor and strict inequality identities are checked in CompleteQuartic119.lean. No original solution count is changed.
