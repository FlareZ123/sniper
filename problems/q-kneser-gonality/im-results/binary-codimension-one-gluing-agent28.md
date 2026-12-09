# Codimension-one common DHO graph spans cannot support binary spread extensions

Agent 28, 2026-12-01, Issue #153. Analytic theorem, independent review and external priority pending.

## Statement

Let q=2, k=2d-1, d>=4 even, and consider an unrestricted one-high matching with duplicate k-space D and quotient Q. Suppose its isolates together with D extend to a full spread. By the [local rigidity theorem](binary-local-covector-rigidity-agent28.md), the edge-point correspondence Phi:Q minus E_0 -> D^* minus S_0^perp is linear on each low DHO component E_i. Form the **minimal common graph span**

    W=span{(x,Phi(x)): x in Q minus E_0} subset Q direct sum D^*.

Its two coordinate projections are onto, and the graph of Phi on each E_i is a d-space in W; these form a DHO covering the two original DHOs. Write dim W=k+r. The case r=0 is impossible by the [globally glued DHO theorem](binary-glued-dho-no-spread-agent28.md).

**The case r=1 is also impossible.** Hence any binary spread-extendible one-high matching must have even d, locally linear correspondence and minimal common graph span of dimension at least k+2. The theorem concerns the minimal graph span, not the dimension of an arbitrarily chosen larger universal cover.

## 1. The two projection kernels and the common skew form

Assume dim W=k+1. Write pi:W->Q and sigma:W->D^* for its projections, with distinct kernel lines spanned by p and q respectively. The kernels are distinct because W is a subspace of the direct sum and their intersection is zero. Let Etilde_i be the graph of Phi on E_i. For any two low i!=j their sum has dimension k and projects isomorphically to Q and D^*: both projected component pairs have one-dimensional intersection, and the common nonzero vector is identified by Phi. Thus Etilde_i+Etilde_j is a hyperplane of W containing neither p nor q.

A hypothetical full spread has 2A missing graphs, A=2^d, with maps T:Q->D and pairwise invertible differences. The local rank-one hole theorem and linearity of Phi imply that, for every difference N=T-U, the form Phi(x)(N y) is symmetric on every low E_i (the offsets cancel). Pull it back to W:

    b_N(s,t)=sigma(s)(N pi(t)),
    A_N(s,t)=b_N(s,t)+b_N(t,s).

This alternating skew form vanishes on every Etilde_i. Each nonzero point s in a component belongs to exactly two components i,j. Thus the functional A_N(s,.) vanishes on their hyperplane sum. Over F_2 it is either zero or the unique nonzero functional annihilating that hyperplane. Since p and q lie outside the hyperplane, in either case

    A_N(s,p)=A_N(s,q).

The component points span W, so p+q belongs to the radical of every A_N.

Set v=pi(q)!=0 and u=sigma(p)!=0. If v lay outside E_0, its unique component lift in W would be either q or p+q, and it cannot be q because sigma is injective on components. Thus that lift would be p+q, giving Phi(v)=u. But the radical identity evaluated at p implies u(N v)=0 for all differences of missing graphs. At a low input v the missing graph evaluations occupy exactly the paired-endpoint points in the fibre, which take both values of Phi(v) by endpoint cross-disjointness. Some difference must give value 1, contradiction. Therefore v is in E_0.

Likewise u belongs to S_0^perp: if u lay outside S_0^perp, its unique component lift for sigma would be p+q (not p), forcing v outside E_0. So both kernel differences project to high splitting spaces.

## 2. A rank-one nonlinear correction model

Choose a linear section j:Q->W of pi with j(v)=p+q. Its image is complementary to p and does not contain q, since q=j(v)+p. Hence J=sigma composed with j is a linear isomorphism Q->D^*, with J(v)=u. Every low component lift of x has the form j(x)+f(x)p, where f:Q minus E_0 -> F_2 is linear on each E_i. Consequently

    Phi(x)=J(x+f(x)v).                                    (1)

Since v is in E_0, the map x->x+f(x)v preserves the set Q minus E_0, and it is a bijection there by Phi. Hence J maps Q minus E_0 bijectively to D^* minus S_0^perp, so J(E_0)=S_0^perp.

Use J to write an ordinary bilinear form on Q for each missing difference:

    B_N(x,y)=J(x)(N y),
    C_N(x,y)=B_N(x,y)+B_N(y,x),
    l_N(y)=B_N(v,y).

In the coordinates s=j(x)+t p of W, the pulled-back skew form is

    A_N((x,t),(y,s))=C_N(x,y)+t l_N(y)+s l_N(x).

The radical vector p+q=j(v) now gives C_N(v,y)=0 for all y and l_N(v)=0. In particular

    l_N(y)=B_N(y,v)=J(y)(N v).                            (2)

On every low E_i the symmetry of Phi(x)(N y) and (1) give

    C_N(x,y)=f(x) l_N(y)+f(y) l_N(x),   x,y in E_i.        (3)

If x is a low point with l_N(x)=0, then the functional C_N(x,.)+f(x)l_N vanishes on both low components through x, which sum to Q. It is therefore zero globally. For any nonzero l_N, choose y with l_N(y)=1; we conclude

    f(x)=C_N(x,y) for all x in ker l_N minus E_0.         (4)

Thus f coincides with a linear functional on the low portion of this hyperplane.

## 3. High-fibre evaluations supply every needed hyperplane

As in the earlier theorems, the missing graphs split into two high classes, according to which high endpoint restriction they realize modulo S_0. Each class has A maps. Shear by a missing map T_0 of the first class to make T_0=0; the first high offset is now zero. This does not change the DHO geometry or Phi.

At the fixed nonzero v in E_0, the first high class evaluates bijectively to S_0: every map gives one distinct value there and all A values occur. Taking N=T-T_0 in (2), and using J(E_0)=S_0^perp, we find that l_N exhausts the full d-dimensional space E_0^ann of linear functionals on Q vanishing on E_0.

By (4), for **every** nonzero l in E_0^ann, the function f on ker l minus E_0 is the restriction of a linear functional on that hyperplane.

This forces a global linear extension of f. Indeed, given any two low vectors x,y, there exists nonzero l in E_0^ann annihilating both: in Q/E_0, of dimension d>=4, their span has dimension at most two. If x+y is low, use linearity on that hyperplane to obtain f(x+y)=f(x)+f(y). For z in E_0 define

    fbar(z)=f(x+z)+f(x)

with any low x. This is independent of x, because for any two choices x,y a hyperplane as above contains x,y,E_0, on whose low part f agrees with a linear functional; both differences equal that functional's value at z. Define fbar=f on low vectors. Additivity for two high vectors follows by telescoping the differences using a fixed low x. Additivity for high plus low is the definition, and for two low vectors summing to high it follows from the same definition. Thus fbar is a linear functional on all Q.

Equation (1) now extends Phi to the linear map x->J(x+fbar(x)v) on Q. It is invertible: its image contains the more than 2^(k-1) distinct low covectors. This would give dim W=k, contrary to dim W=k+1 (and the globally glued case is independently excluded). The contradiction proves the theorem.

## Scope

Together with the local rigidity and global-gluing obstructions, this excludes all binary full-spread completions whose two coupled DHOs have a minimal common graph span of dimension k or k+1. In rank four, it excludes every locally linear correspondence whose common span is seven or eight-dimensional, including distinct quotient lines of any common eight-dimensional cover. Common spans of dimension at least k+2 and non-spread-extendible isolated families remain open. No original-problem count increment.
