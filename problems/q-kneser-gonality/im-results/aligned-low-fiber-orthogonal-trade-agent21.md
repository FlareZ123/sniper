# Aligned one-high matching: all-field low-fibre support bound and orthogonal-spread equality trade

Agent 21, 2026-12-01, Director Issue #153. Analytic companion theorem, independent review pending. This strengthens the binary local counting of [Agent 42](low-fiber-restriction-bound-agent42.md) and uses the aligned endpoint model in [Agent 49](aligned-paired-core-ternary-agent49.md). It requires neither invariant completion, linear label offsets, common endpoint difference, nor an affine-span bound. It does not settle unrestricted sharp equality.

## Result

Let q be a prime power, d>=4 even, h=d-1, A=q^d, H=q^(d-1), and k=2d-1. Suppose a full one-high sharp matching completes an aligned paired core. At every low pair the normalized isolate restrictions form a weighted family of d-by-d matrices. Let s be the number of distinct restrictions, and n the number of types of weight H or H-2 (normal types). Put

    r=s-(A-2), b=(A-2)-n,
    N=A-1, Z=q^(d-2)-1,
    r0=q*(q^(d-2)-1)/(q+1).

Then b>=0, and

    r >= r0 + (N-2Z)/(N-Z) * b.                         (1)

In particular r0 is an integer, and s>=A-2+r0. For q=3,k=7 this is **s>=85**, strengthening the naive 79-type count and valid for completely non-invariant completions. For q=2,k=7 it recovers the known lower bound 16, and for q=2,k=11 gives 72.

Equality s=A-2+r0 forces precisely H-2-r0 heavy types of weight H, A-H+r0 light types of weight H-2, and r0 exceptional types of weight 2. All light quadratic forms have anisotropic rank two, with (d-2)-dimensional radicals. The normal types together with 0,I form a full matrix spread set. The heavy and exceptional types together with 0,I form an orthogonal matrix spread set for the local hyperbolic quadric. Conversely, these two spread sets, with the indicated intersection and anisotropic rank-two condition on their difference, suffice for the local weighted counting equations (not for global isolate completion). In particular the full normal spread set cannot be additive, even over the prime field.

## 1. Local capacities, including arbitrary offsets

Recall the coordinates K=F_(q^d), X=ker Tr, Z0=K/F_q, pi:K->Z0. In (K+Z0)+(K+X), the low pair labelled a consists of the spaces

    (w,pi(a w),F_a(w)+a x+e delta_a(w),x),  e=0,1.

The aligned compatibility criterion requires invertible F_q-linear delta_a, Tr(w delta_a(w))=0 for every w, and that Tr(w F_b(w)) runs through F_q as b runs through the q labels with pi(bw)=pi(aw), for every w!=0. No linearity in the label a is required. An isolate is a graph T from K+Z0 to K+X. Its normalized low restriction at a is the linear map

    R(w)=delta_a^(-1)(y_T(w,pi(aw))-a x_T(w,pi(aw))-F_a(w)).

Both R and R-I are invertible. Define the nondegenerate alternating bilinear form beta(w,v)=Tr(w delta_a(v)). The own two endpoints occupy the entire quotient classes Rw=0 and Rw=w. Each other active label b satisfies (b-a)w in F_q^*, hence (b-a)X is exactly the trace hyperplane ker Tr(w *). The two endpoints with label b project in the quotient by S_a to the same affine trace hyperplane

    beta(w,v)=Tr(w(F_b(w)-F_a(w))),

which is nonzero and distinct for different b. On each of those two endpoints, projection onto this affine hyperplane is a bijection of the S_b-coset above the fixed quotient input; the two resulting ambient points over a given v are distinct because delta_b(w)!=0. There are exactly q-1 such other labels. Thus the original cover identity forces the precise multiplicity equations for the isolated restriction types:

    sum_(R:Rw=v) m_R = H    if beta(w,v)=0 and v not in {0,w},
                      H-2  if beta(w,v)!=0.             (2)

The capacities are zero for v=0,w. There are H-2 allowed trace-zero outputs and A-H other allowed outputs; total multiplicity A(H-2), the required number of isolates. This generalizes the binary two-label argument, and applies to all aligned cores, including nonuniform alternating endpoint differences and genuinely nonlinear label dependence.

## 2. A homogeneous quadratic zero lemma

On a d-dimensional finite-field space, every homogeneous quadratic Q has at least q^(d-2) zeros including 0. Equality, for d>=4, holds exactly when Q is anisotropic on a two-dimensional quotient with radical of dimension d-2.

Proof: if Q is zero or has rank one, the counts are q^d or q^(d-1), respectively. In characteristic two, if its polar form vanishes, Q is a square of a linear form because the field is perfect, so these cases also cover polar rank zero. Otherwise choose a nondegenerate two-plane for its polar form and split off its polar complement (in odd characteristic diagonalization gives a nondegenerate two-plane whenever rank >=2). The binary quadratic on that plane is hyperbolic or anisotropic. A hyperbolic plane has 2q-1 representations of zero and q-1 of each nonzero value; summing over the other d-2 variables gives strictly more than q^(d-2), including q=2 because the other variables have at least their zero assignment. An anisotropic plane has one representation of zero and q+1 of every nonzero value, by the norm map from F_(q^2). Thus its direct sum with the remaining quadratic has at least q^(d-2) zeros, with equality iff the remaining quadratic vanishes identically as a function. This is equivalent to an anisotropic two-dimensional quotient and the stated radical. This argument also handles characteristic two quadratic forms with nonzero restriction to the polar radical.

For each type R, f_R(w)=beta(w,Rw) is homogeneous quadratic, so its number of nonzero zeros is at least Z. The condition f_R identically zero is equivalently beta(w,Rv) alternating (in odd characteristic, R self-adjoint with respect to beta; the diagonal-zero condition must be retained in characteristic two).

## 3. Support bound by missing-bin accounting

Call types of weight H heavy, of weight H-2 light, and all other positive types exceptional. Every heavy type has f_R identically zero. Because H>=8 and 2(H-2)>H, normal types cannot agree at any nonzero w, and neither can meet 0 or I. They therefore occupy n distinct bins at every w. Let u be the number of heavy types, ell the number of light types, and e the number of exceptional types. Each of the A-2 allowed bins is occupied, so r>=0; b=A-2-u-ell>=0, and e=r+b.

For fixed w!=0 let z(w) count light types with f_R(w)=0. Each such type needs exceptional supplements of total weight exactly two to fill its H bin. Each of the b bins lacking a normal type needs at least two exceptional types, since no single exceptional type has either capacity. These bins are all distinct. Hence

    z(w) <= e-2b = r-b.
    
The H-2 trace-zero bins also imply z(w)<=H-2-u. Put t=H-2-u>=0. Then ell=A-H-b+t. Summing the zero lemma over all light types gives

    Z (A-H-b+t) <= sum_(w!=0) z(w) <= N min(t,r-b).      (3)

If t<=r-b, move Zt to the right of (3) and use t<=r-b; if t>=r-b, replace t on the left by r-b. Both cases give

    (N-Z)(r-b) >= Z(A-H-b).

This is exactly (1), since Z(A-H)/(N-Z)=q(q^(d-2)-1)/(q+1)=r0. Here N-2Z>0. The coefficient of b in (1) is strictly between zero and one. For example, at q=3,d=4 it is 64/72=8/9: a profile with one or more missing normal bins has support at least 86. For any proposed support A-2+r, (1) is an additional explicit bound on the number of non-normal bins. No assumption of integrality beyond actual positive types is needed for the counting inequality.

## 4. Equality classification as two spreads

If r=r0, (1) forces b=0 and equality throughout (3), including t=r0 (the two case bounds are strict unless t=r-b). Thus u=H-2-r0, ell=A-H+r0, e=r0, and every light quadratic attains the zero lemma. At every w, z(w)=r0. The r0 exceptional types must fill exactly the r0 light trace-zero bins, one type per bin, each of weight two. Consequently each exceptional quadratic is identically zero and the exceptional types evaluate to distinct outputs at every nonzero w; they are also disjoint from all heavy types and from 0,I.

Write S for the normal maps together with 0,I. They form a set of A matrices with all pairwise differences invertible. Hence their graphs and the vertical d-space form an ordinary spread of the 2d-space. Write O for the heavy and exceptional maps together with 0,I. Its size is H, all differences are invertible, and beta(w,Rw)=0 for all R in O. In the 2d-space with hyperbolic quadratic form Q(w,v)=beta(w,v), its graphs and the vertical d-space are H+1 pairwise disjoint maximal totally singular spaces. They cover all nonzero singular vectors, either by counting or by evaluation at each w. Thus they form an orthogonal spread. The matrix sets share H-r0 elements. Every member of S outside O has restricted quadratic of anisotropic rank two, and every radical has dimension d-2.

Conversely, suppose S and O have these matrix-spread properties, 0,I in S intersect O, and |S intersect O|=H-r0. Assign heavy weight H to (S intersect O) minus {0,I}, light weight H-2 to S minus O, and weight 2 to O minus S. At fixed nonzero w, S evaluates bijectively to the full output space; O evaluates bijectively to the beta(w,*)=0 hyperplane. This is precisely (2). The rank-two condition actually follows from the average zero count and the zero lemma when these intersection sizes hold. Therefore the extremal local support problem is equivalent to an ordinary and orthogonal spread trade. This equivalence concerns only one low-pair profile; it does not ensure the compatible global isolate graphs.

The shared part is exactly the subset of S on which the linear conditions beta(w,Rw)=0 hold for every w. If S were additive (over the prime field), that subset would have prime-power cardinality. But

    H-r0=(q^d+q)/(q+1)=q*(q^(d-1)+1)/(q+1).

For even d>=4, the second factor is the alternating geometric sum q^(d-2)-q^(d-3)+...-q+1, an integer >1 congruent to 1 modulo the characteristic. Thus it is not a prime-power. This excludes every additive normal spread at the support minimum, with no assumption on the full isolate set. Also, for d>=4 an F_q-linear orthogonal matrix spread would give a (d-1)-dimensional subspace of alternating forms all of whose nonzero members are nonsingular, impossible by Chevalley-Warning applied to the degree-d/2 Pfaffian. The same argument via the field norm excludes prime-field-linear orthogonal matrix spreads. This last assertion is supplementary, not needed in (1).

At q=3,d=4, the exact boundary is 19 types of weight 27, 60 of weight 25, six of weight two. Normal plus 0,I gives 81 maps, orthogonal plus 0,I gives 27 maps, and their common part has 21 maps. The 60 two-dimensional radicals cover each nonzero input exactly six times. This reduces the first possible local profile to an explicit trade of two finite-geometry spreads. It remains to exclude or construct this trade and then solve the much stronger simultaneous global compatibility conditions. Orthogonal spreads in odd characteristic are not assumed impossible: Q+(7,3) has examples, while higher-dimensional odd-characteristic existence itself is a difficult question.

## Scope

All results above are analytic and require no computational search. The endpoint construction and initial restriction-profile problem are due to the cited agents; the missing-bin bound (1), all-field equality classification and spread-trade equivalence are new deductions here. The known binary d=4 weight pattern is recovered, not counted as new. Nonaligned configurations and all larger support profiles remain open. No original-problem count increment; independent review and external priority assessment pending.
