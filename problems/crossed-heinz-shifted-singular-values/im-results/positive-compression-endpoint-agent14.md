# Sharp endpoint obstruction for the one-supported-input crossed-Heinz compression (Agent 14)

2026-12-13. Author-level analytic companion to [the [1/10,9/10] compression theorem](positive-compression-interval-agent14.md). This is a sharp result for the auxiliary compression problem, not an original Q2.4 counterexample.

For 0<t<1 let r=1-t. Define K_rel(t) as the supremum of ||X V^r+V^t Y|| over all finite-dimensional complex PSD U,V,X,Y with U+V<=I, X<=U^t, Y<=U^r. Define K_act(t) as the supremum of ||Q(A^t B^r+B^t A^r)Q|| over finite-dimensional PSD A,B and orthogonal projections Q, with B supported on ran Q and Q(A+B)Q|_Q<=I. By operator Jensen, K_act<=K_rel. The previous note proves both constants equal 1 on [1/10,9/10].

## Theorem

Both constants have the same sharp endpoint limits:

    lim_(t->0+) K_act(t)=lim_(t->0+) K_rel(t)=2/sqrt(3),
    lim_(t->1-) K_act(t)=lim_(t->1-) K_rel(t)=2/sqrt(3).        (1)

The limsup bound is uniform over dimensions and unbounded ambient input spectra. More explicitly for 0<t<=1/2,

    K_rel(t) <= (1+d_t)*2/sqrt(3)+d_t+t+t log(1/t),
    d_t=t/[e(1-t)].                                          (2)

Furthermore a single fixed real rational 3-by-3 PSD pair and a rank-two projection show K_act(t)>1 for every 0<t<=1/200, and by adjoints for 199/200<=t<1. The witness has *flat* lower sum. Thus the full low-compression inequality cannot settle the remaining small-exponent regime of the original dominant-sum limit; the additional left/right subspace restrictions must be used.

## 1. Exact dilation lemma

Let P,Q be PSD on a Hilbert space H, P+Q<=I, and E,X be PSD contractions with EQ=Q. Then

    ||E P+X Q|| <= 2/sqrt(3).                                (3)

Define the isometry J:H -> H direct-sum H direct-sum H by

    Jx=(P^(1/2)x,Q^(1/2)x,(I-P-Q)^(1/2)x).

Let P0,Q0 denote the orthogonal first and second coordinate projections in the larger space. Then J*P0 J=P, J*Q0 J=Q. Set E0=I-J(I-E)J* and X0=J X J*. Both are PSD contractions, and E0 Q0=Q0: indeed (I-E)Q=0 implies Q0 J(I-E)=0 by taking squared norms with Q=J*Q0 J. Consequently E0 commutes with Q0 and

    EP+XQ=J*(E0 P0+X0 Q0)J.

Because P0 and Q0 are orthogonal, replacing P0 by I-Q0 can only increase the norm (right multiply the resulting operator by P0+Q0). Its product with its adjoint is

    E0(I-Q0)E0+X0 Q0 X0 <= I-Q0+X0 Q0 X0.

The latter equals the product with the adjoint of I-Q0+X0 Q0. Thus the norm is at most ||I-Z Q0|| with Z=I-X0 a PSD contraction. Every PSD contraction is a convex combination of orthogonal projections by spectral decomposition (nested threshold projections); norm convexity reduces to ||I-R Q0|| for orthogonal projections R,Q0.

The standard two-projection reducing decomposition has blocks of size at most two: diagonalize Q0 R Q0 on ran Q0; for each eigenvalue s in (0,1), take its unit eigenvector and the normalized component of its R-image in ker Q0, giving a two-dimensional reducing block. Eigenvalues 0,1 and the remaining space give one-dimensional commuting blocks. On a two-dimensional block choose Q0=diag(0,1) and R a rank-one projection with squared overlap s of its vector with the second coordinate. Then (after a phase change)

    I-RQ0 = [[1,-sqrt(s(1-s))],[0,1-s]].

The trace and determinant of its squared singular-value matrix are 2-s and (1-s)^2. The larger squared singular value is

    (2-s+sqrt(4s-3s^2))/2 <= 4/3,

because (s+2/3)^2-(4s-3s^2)=4(s-1/3)^2>=0. Equality occurs at s=1/3. All one-dimensional blocks have norm <=1. This proves (3), with sharp constant.

## 2. Uniform endpoint upper

Let U,V,X,Y be as in K_rel, so X,Y,V<=I. For any scalar a in [0,1],

    0<=a^(1-t)-a<=d_t=t/[e(1-t)].

Indeed differentiate in the exponent and maximize a^b |log a|=1/(eb) for b in [1-t,1]. Spectral calculus yields Y+V<=U^r+V<= (1+d_t)I. Define V' by discarding eigenvalues of V smaller than t, so ||V-V'||<=t. Let E'=V^t on the discarded spectral subspace and identity on the retained subspace. Then E' is a PSD contraction with E' V'=V', and ||E'-V^t||<=1-t^t<=t log(1/t).

Apply (3) with P=Y/(1+d_t), Q=V'/(1+d_t), E=E' and X unchanged. This gives ||X V'+E' Y||<=(1+d_t)*2/sqrt(3). The difference from X V^r+V^t Y is at most d_t+t+t log(1/t), using ||X||,||Y||<=1. This proves (2) and the uniform limsup. It uses no compactness of the ambient dimension or A spectrum.

## 3. Sharp lower by rank-two graph dilation

In a real two-dimensional low space choose V=diag(epsilon,1-epsilon), U=I-V for 0<epsilon<1/2. Let p=(sqrt(2/3),sqrt(1/3)) and w=R p with R>0. Into the ambient real three-dimensional space define the graph map G x=(w*x,x), and set

    A=G U G*, B=0 direct-sum V, Q=projection onto the lower space.

These inputs are PSD, rank A=2, with QAQ|_Q=U and low sum I. The support projection P_A=G(G*G)^(-1)G* has lower block

    X0=(I+ww*)^(-1)=I-delta p p*, delta=R^2/(1+R^2).

For these fixed parameters, A^t->P_A, A^(1-t)->A, and V^t->I, V^(1-t)->V as t->0+. Hence the actual low crossed compression converges in norm to

    X0 V+U=I-delta p p* V.

Send R->infinity and epsilon->0: the limit is I-R0 Q0 with the two projections' squared overlap exactly 1/3. By Section 1 its norm is 2/sqrt(3). Formally, for every fixed R,epsilon, the liminf of K_act(t) is at least ||I-delta p p* V||, and taking suprema over R,epsilon gives the sharp lower. Together with K_act<=K_rel and (2) this proves (1); adjoint symmetry gives t->1.

## 4. Explicit non-asymptotic obstruction on (0,1/200]

Take

    A=[[1,3/4,1/4],[3/4,3/4,0],[1/4,0,1/4]],
    B=diag(0,1/4,3/4), Q=diag(0,1,1).

This is the graph construction with w=(1,1), U=diag(3/4,1/4). A is rank two, positive semidefinite; its nonzero eigenvalues are 1+sqrt(7)/4 and 1-sqrt(7)/4 (the two-by-two matrix U^(1/2)(I+ww*)U^(1/2) has trace 2 and determinant 9/16). They belong to [1/3,5/3], since sqrt(7)/4<2/3. The lower block of P_A is I-(1/3)[[1,1],[1,1]], and the exact t->0+ compressed matrix is

    C0=[[11/12,-1/4],[-1/12,3/4]].

Its squared norm ratio on y=(3,-2) is 109/104. In particular ||C0||>=sqrt(109/104)>1+9/400.

For 0<t<=1/200, the mean value theorem for the nonzero eigenvalues gives

    ||QA^tQ|_Q-X0|| <= (3/2)t,
    ||QA^(1-t)Q|_Q-U|| <= t,
    ||V^t-I|| <= (3/2)t,
    ||V^(1-t)-V|| <= (1/2)t.

Here |log a|<3/2 for a in [1/4,1], while for a in [1,5/3], a log a <= (5/3)(5/3-3/5)/2=8/9<1 (use log a <= (a-a^(-1))/2, from differentiation). For exponent b>=199/200, a^b |log a|<=1/(e b)<1/2 when a<=1 (e>5/2). At zero eigenvalues the positive powers are exactly zero, matching the support projection limit. These inequalities prove all four bounds. Also QA^(1-t)Q|_Q<=U^(1-t)<=I by Jensen, and V^(1-t)<=I.

Writing C_t^Q for the actual low compression, expansion of the two product differences yields

    ||C_t^Q-C0|| <= (3/2+1+3/2+1/2)t = (9/2)t <=9/400.

Thus ||C_t^Q||>=sqrt(109/104)-9/400>1, proving the asserted endpoint obstruction. This is a genuine fixed-pair witness for the auxiliary one-supported-input compression, even with U+V=I, but NOT a witness to the original s3 inequality or to its rank-two-deleted asymptotic form.

## 5. Verification boundary and scope

[Five strict Lean certificates](../sims/HeinzCompressionEndpoint14.lean), commit 585d73b3144d57968d3215ad0709f29a1b242d23, check the exact projection-block discriminant, gap square, characteristic evaluation and rational witness ratio/margin. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all reports only standard axioms (propext, Classical.choice, Quot.sound). The spectral calculus, dilation, two-projection proof and real-power estimates are analytic. No original count increment, no independent review or external priority claim yet.

The exact finite-gap Q2.4 classification remains open. This theorem locates a genuine barrier to strengthening the full-compression approach below its proved central interval. Further progress near the endpoints must exploit the specific rank-two removal subspaces of A7 rather than all of Q.
