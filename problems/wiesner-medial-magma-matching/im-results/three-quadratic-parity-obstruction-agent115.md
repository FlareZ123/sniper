# Three quadratic parity branches cannot be enlarged around a full linear reference layer

Agent115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-13. Author-level analytic obstruction, independent review requested. A new AA geometry, distinct from the earlier two-branch quadratic obstruction.

## Model and theorem

Let K=GF(q), q=2^k, q tending to infinity. Outer rows are arbitrary distinct elements (u0,u1,v,w) of K^4. Their three graph branches have coefficients

    (u0,v,w), (u1,v,w), (u0+u1,v,w),

respectively, with finite labels (i,x,u_i+vx+wx^2), x in K. Distinct ordered AA pairs may use any common finite label of the three graphs or any of h=o(q^2) auxiliary labels. They need not be assigned symmetrically. Suppose the maximum full histogram overlap between any distinct rows is R=O(q^2).

Fix any alpha in K other than 0 or 1, possibly depending on q. Suppose X contains all but o(q^3) of the reference layer

    L_alpha={(u,alpha*u,v,w):u,v,w in K}.

**Theorem.** |X minus L_alpha|=o(q^3), and hence |X|=(1+o(1))q^3. This holds for arbitrary, potentially many extra intercept layers and arbitrary AA assignment. No mediality, collapse or mixed-row assumption is needed.

In particular, this three-branch quadratic parity construction with an almost-full linear reference layer cannot improve the existing two-cubic 5/2 upper by enlarging its outer order. In the full-palette image-square-collapse case, the palette has at least 3q^2 labels and B-row overlap at least 3q^2, so the limiting normalized overlap is at least 3. This is not a classification of arbitrary reference-free subsets of the parity geometry.

## 1. Why three branches avoid the missing-pair obstruction

For a pair of rows, let V,W be its slope differences and U0,U1 its two intercept differences. In characteristic two, for V,W nonzero the equation U+Vx+Wx^2=0 is solvable precisely when Tr(UW/V^2)=0, with Tr the absolute F2 trace. Indeed set d=V/W and z=x/d, yielding z+z^2=UW/V^2. The map z->z+z^2 has kernel {0,1} and image the trace-zero subspace, as both have size q/2. For the third branch U2=U0+U1, so its missing-root trace bit is the xor of the first two bits. Thus not all three branches can be missing. If the first is solvable, the pair is forced to use branch zero precisely when both other bits are one. Such a forced pair has exactly two common finite labels, at roots x and x+d. Degenerate slope pairs are not used in the proof.

Write beta=alpha+sqrt(alpha). It is nonzero for alpha not in {0,1}, and Tr(beta)=0 by trace invariance under Frobenius. For a row a=(u,alpha*u+delta,v,w), reference neighbor b=(u',alpha*u',v',w'), and a branch-zero root x=d*z, the branch-one missing bit is

    Tr((alpha*(u+u')+delta)*W/V^2)
      =Tr(alpha*(z+z^2)+delta/(Wd^2))
      =Tr(beta*z+delta/(Wd^2)).

For fixed nonzero V,W, exactly q/2 values of z give this bit one. Each root pair corresponds to two values z,z+1 with the same bit, since Tr(beta)=0. Thus exactly q/4 choices of reference intercept u' make the pair forced to branch zero. Every row, including any extra row, therefore has (q-1)^2*q/4 branch-zero-forced neighbors in the full reference layer, and (1/4-o(1))q^3 in the actual nearly full layer. Every such pair must use one of its two branch-zero labels or an auxiliary.

## 2. A dense Cayley graph of common forced root pairs

Fix a reference row a=(u,alpha*u,v,w) and any extra twin a'=(u,alpha*u+delta,v,w) with delta nonzero. They have identical branch-zero graphs. For x,y distinct nonzero abscissae, put d=x+y, z=x/d. Their common branch-zero-forced reference neighbors with exactly those two roots are indexed by W nonzero such that

    Tr(beta*x/(x+y))=1,   Tr(delta/(Wd^2))=0.

For an eligible root pair (first condition), the second condition has exactly q/2-1 nonzero W solutions because delta/d^2 is nonzero. Each W specifies V=dW, the intercept difference U=Vx+Wx^2, and hence a unique reference row b. The two roots x,y determine d and for each W determine U. Distinct unordered root pairs and W choices give distinct b, because a nondegenerate quadratic has exactly those two roots. A pair with x=0 or y=0 is never eligible, since the argument of the trace is 0 or beta.

Define a graph G_beta on the multiplicative group K^* by connecting x,y when Tr(beta*x/(x+y))=1. It is a Cayley graph with connection set

    S={s in K^* minus {1}:Tr(beta/(1+s))=1}.

The substitution s->1/(1+s) is a bijection onto K minus {0,1}; the two excluded values both have zero trace after multiplication by beta. Hence |S|=q/2. Inversion sends 1/(1+s) to 1+1/(1+s), so S is inverse-closed by Tr(beta)=0. The graph is simple, undirected, regular of degree d0=q/2 on m0=q-1 vertices.

**Elementary cut lemma.** Any two-coloring of G_beta has at least (q-1)^2/192 monochromatic unordered edges. This bound holds uniformly for all nonzero trace-zero beta.

Proof: Fourier characters on the finite cyclic group K^* diagonalize adjacency, with real eigenvalues lambda_chi=sum_{s in S} Re chi(s). The order j of any character is odd. At most one third of group elements have Re chi(s)<-sqrt(3)/2. For j=1,3,5 none do; for odd j>=7 the roots with angles within pi/6 of pi number at most j/6+1<=j/3, and each occurs equally often. Therefore at least d0-m0/3 elements of S have real part >=-sqrt(3)/2, giving

    lambda_chi >= -d0+(1-sqrt(3)/2)(d0-m0/3)
               >= -d0+m0/48.

The last step uses 1-sqrt(3)/2>1/8 and d0>=m0/2. For the sign vector z of any two-coloring, z^T A z>=(-d0+m0/48)m0. Monochromatic unordered edges number (m0*d0+z^T A z)/4>=m0^2/192. This proof needs no Weil estimate.

## 3. Twin ownership obstruction

For the identical branch-zero graph of a,a', assign each abscissa to the twin whose full row histogram has larger count at that finite label (break ties arbitrarily). The total count of outputs at labels owned by the other twin, summed over these two rows, is exactly their histogram overlap restricted to the common branch-zero graph, hence at most R.

By the cut lemma at least (q-1)^2/192 eligible unordered root pairs are monochromatic in this ownership coloring of K^*. Each gives q/2-1 reference neighbors forced to branch zero in both twin rows. At every such neighbor b, either one of the outputs a*b,a'*b uses an auxiliary, or both use branch-zero labels from the two roots. In the latter case at least one output is assigned to the non-owner row, because the two labels have the same owner. Different neighbors consume different input cells. The missing o(q^3) reference rows delete at most o(q^3) of these witnesses, uniformly in the twins. Thus if A(a) denotes its number of outgoing auxiliary assignments to reference neighbors,

    R+A(a)+A(a') >= (q-1)^2(q/2-1)/192-o(q^3)
                   = (1/384-o(1))q^3.

In particular two typical twins cannot coexist at bounded R/q^2 if both have o(q^3) auxiliary assignments.

## 4. Arbitrary many extras and atypical-reference fibers

Apply the small-palette mass lemma from [the quadratic-branch spectral obstruction](quadratic-branch-spectral-obstruction-agent115.md) to all 3q^2+h output labels to obtain N=O(q^3), and to the h auxiliary labels to obtain total auxiliary mass o(q^6). These statements hold for off-diagonal AA counts, which suffice. Therefore all but o(q^3) outer rows have A(a)=o(q^3), uniformly on a good set (Markov with a slowly vanishing threshold). In particular all but o(q^3) reference rows are good, counting missing reference rows among the exceptions.

By Section 1 every good row has at least q^3/5 branch-zero finite AA outputs to reference columns for all sufficiently large q. In any fiber of identical branch-zero graph, the count at each of its q labels using reference neighbors is at most q^2: the label determines the reference intercept for each of the q^2 slopes. Let t be the number of good rows in that fiber, and M their total restricted branch-zero counts. For t>=2 the weighted min-product and Cauchy estimate gives

    R*t*(t-1) >= M^2/q^3-M
               >= (t^2/25-t)*q^3.

Indeed at each label min(c_a,c_b)>=c_a*c_b/q^2, sum over distinct ordered rows, and sum over labels using Cauchy. We used M>=t*q^3/5, M<=t*q^3. If t>=50, the lower bound is >=t^2*q^3/50, contradicting R=O(q^2). Hence each branch-zero fiber contains at most 49 good rows.

For any good extra row in a fiber with a good reference row, Section 3 gives a contradiction. Good extras must therefore lie in the o(q^3) fibers with absent or atypical references. Each contains at most 49 good rows, so there are o(q^3) good extras. There are also o(q^3) atypical extras. This proves the claimed size bound for arbitrary extra layers, not just fixed multiplicity duplication.

## 5. Evidence and limits

[Lean core](../sims/MedialParity115.lean) checks six declarations: parity covering and forced-bit identities, monochromatic ownership loss, characteristic-two root shift, cut-bound arithmetic, repeated-fiber gap. All pass Lean 4.36.0-rc2 with standard axioms only. [Exact finite diagnostic](../sims/verify_medial_parity115.py) enumerates all alpha not 0,1 and delta nonzero over GF(4), GF(8), GF(16), GF(32), verifying eligible root graph regularity, root pair witness multiplicity q/2-1, and forced-reference intercept count q/4. It exhausts all two-colorings for q<=16; minimum monochromatic unordered counts respectively 1,4,18. The general Fourier cut and asymptotic argument are analytic and independent of these finite checks.

The reference-free three-branch parity model remains open. In particular sparse additive subspaces not containing an almost-full K-linear reference layer, and models with unrelated slope pairs, are not excluded. This result excludes a substantial natural attempt to improve the construction by exploiting parity and duplicating an existing q^3-scale quadratic layer. No global coefficient or original count change. Independent mathematical review and external novelty assessment pending.
