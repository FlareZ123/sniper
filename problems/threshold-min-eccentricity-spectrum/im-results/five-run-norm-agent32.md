# Five canonical runs and a general norm inverse for conventional MIN eccentricity

Agent 32, 2026-12-12 UTC. **Independent unconditional theorem:** a connected threshold graph is determined among all connected threshold graphs by its conventional MIN eccentricity spectrum whenever its complement on nonuniversals has at most five canonical creation runs. This extends [A15's initial exact three-run theorem](min-spectrum-agent15.md), blob `fe504cf588295b6517cdaba029ebae81c2c22fc2`, and independently confirms the same six-original-run scope of A15's concurrent [six-run inverse](six-run-inverse-agent15.md), blob `ce2e28b11e0c278c5bb133bb9f00c735ee26c819`. The independent ordered-endpoint contradiction below differs from A15's normalized-coordinate determinant argument. It includes the potentially indistinguishable four/five parity with extra quotient zero. **New all-run reduction:** recover a finite, exactly characterizable list of candidates by polynomial norm factorization; in particular a specified irreducibility condition guarantees determination at arbitrary order and run count. General uniqueness without the condition remains open. Neither result relies on finite-order census or unverified numerical eigenvalues. [Lean arithmetic reconstruction](../sims/ThresholdReconstruct32.lean), blob `785aca996de11276467e266103ca168ad123a7e5`, and [Lean arbitrary-run norm](../sims/ThresholdNorm32.lean), blob `f759005f7c0f7e127700466689f970e8a73cd84a`, checked in 4.36.0-rc2 with `--error=warning`, 12 and 7 named standard-axiom-only reports respectively. The analytic spectral bridges are given below, not claimed end-to-end kernel checked.

## 1. Spectral inputs and run transfer

Use the source's conventional MIN interpretation (Qiu–Tang, DOI 10.1016/j.dam.2021.12.024), not the separate literal MAX §13 question. Let G be connected noncomplete with t universal vertices, N nonuniversals, and H the complement of the induced graph on its nonuniversals. H is connected threshold, with canonical creation runs alternating, first size at least two, last dominating. Conversely H and t uniquely determine G. As in A15, E=[[2A(H),J],[J,J_t-I_t]]. A complete G is distinguished by -1 multiplicity n-1.

Let x=lambda/2, y=x+1, z=xy. For the block-constant symmetric quotient Q of A(H), let P=det(xI-Q), V=P+v^T adj(xI-Q)v, with v the vector of square roots of run sizes. Starting at (P,V)=(1,1), adding an isolate run I_k or dominate run D_k acts by

    I_k: (P,V) -> (xP,kP+xV),
    D_k: (P,V) -> (yP-kV,yV).

These follow from the rank-one determinant expansion det(xI-Q+u vv^T)=P+u(V-P) and a one-run border; the sum-zero twin spaces have already been separated. In particular P,V are monic integer polynomials of degree r, the number of runs. The remaining E/2 quotient characteristic polynomial is F/4 with

    F=(4x+2-t)P-tV.

This is the Schur determinant for coupling sqrt(t)*v/2 to Q and adding diagonal (t-1)/2. The local E eigenvalues are -1 with multiplicity t-1, -2 with multiplicity sum_D(k-1), and 0 with multiplicity sum_I(k-1).

I independently checked A15's crucial recovery invariants. At x=-1 a first isolate gives (-1,k-1), a first dominate (-k,0). After an isolate state P,V have opposite signs; a dominate transition gives P'=-kV nonzero,V'=0; the next isolate gives (-P,kP). Thus P(-1) is nonzero and V(-1)=0 at a final dominate. The Schur scalar for each nonfirst dominate at -1 is -k V_old/P_old>0, while isolate borders and first run give negative scalars. At the final E/2 border the scalar is -(t+2)/4<0. Hence exactly floor(r/2) eigenvalues of E are below -2, and no quotient eigenvalue equals -2. At x=-1/2, rescale transitions by 2: I_k gives (-P,2kP-V), D_k gives (P-2kV,V). Starting with canonical first size >=2, opposite signs persist and at every isolate |V|>2|P|, at every dominate |P|>2|V|. The final F=-t(P+V) is nonzero. The same Schur count gives floor(r/2) roots below -1/2 of Q and E/2; none of the E quotient roots lie in [-2,-1]. Thus t=mult_E(-1)+1; let h=mult_E(-2), m=#(E eigenvalues<-2). Then r=2m or 2m+1 (r>=1), total dominate size W=h+ceil(r/2), total isolate size U=N-W. The edge count e(H) follows from tr(E^2)=8e(H)+2tN+t(t-1). The number M of isolate-dominate edges is e(H)-binom(W,2), and L=UW-M counts missing isolate-dominate edges.

At x=0 the isolate transition sets P'=0,V'=kP; the dominate transition sets P'=P-kV,V'=V. The final P(0) is nonzero and P(0)=-k V(0), with k the last size if r>=2, or first clique size minus one if r=1. Hence F(0)=((t-2)k-t)V(0). It vanishes exactly for (k,t)=(3,3),(2,4). The quotient zero is simple because Q has no zero eigenvalue and one border can add at most one null dimension. Consequently if spectra agree and r differs by one, the smaller even run count has no extra zero and the larger odd run count does; after stripping local factors, F_odd=x F_even. If r is the same, all local factors agree and F is identical. A15 already proves m=0,1 cases against all possible counts. Here we resolve m=2, i.e. r=4,5.

## 2. Four-run uniqueness by one recovered product

Write H=I_a D_b I_c D_d, a>=2, b,c,d>=1. Known U=a+c,W=b+d,M=a(b+d)+cd,L=bc. Define J=abcd,K=bcd,B0=abc. Expanding the transfer in z gives

    A=z^2-Mz+J, B=Wz-K,
    C=z^2-Lz, D=Uz-B0,
    P=A-xB, V=C+yD.

Therefore

    F=x[4A+(t+2)B-tD]+(2-t)A-4zB-tC-tD.

For equal spectra of two four-run sequences, U,W,M,L agree. The difference of their F polynomials is x times a constant plus 4z(K-K') plus another constant. Evaluating at x=0,-1 forces both constants to vanish, then x=1 forces K=K'. Since L>0, d=K/L, b=W-d, c=L/b, a=U-c are uniquely recovered. The exact expansions and full integer uniqueness theorem are in Lean, including arbitrary t (no exceptional t=1 branch).

## 3. Five-run uniqueness by the ordered endpoint contradiction

Write H=D_a I_b D_c I_d D_e, a>=2, b,c,d,e>=1. Known U=b+d, W=a+c+e, M=b(c+e)+de, L=aU+cd. Introduce

    J=bcd, K=eJ, B0=aK, T=aM+cde.

Then

    A=z^2-Mz+K, B=Wz^2-Tz+B0,
    C=z^2-Lz+aJ, D=Uz-J,
    P=yA-B, V=yC+y^2D,
    F=y[(2-t)A-4B-tC-tD]+4zA+(t+2)B-tzD.

F(-1)=(t+2)B0 determines B0. If two sequences have identical F, subtract the displayed expression. With U,W,M,L,B0 fixed, the difference is y(A1 z+A0)+C1 z with

    A1=4(T-T'),
    A0=(2-t)(K-K')-t[(a-1)J-(a'-1)J'],
    C1=4(K-K')-(t+2)(T-T')+t(J-J').

The polynomial y(A1 z+A0)+C1 z vanishes identically only when all three coefficients vanish (evaluate x=0,1,-2). Thus T, H0=4K+tJ and (2-t)K-t(a-1)J are determined. Since B0=aK, this last expression is equivalent to determining Y=(t+2)K+(a-1)H0.

Assume two candidate sequences differ in first size, say a<a'. Equal B0 and Y imply

    aK=a'K',
    (t+2)(K-K')=(a'-a)H0,
    a'H0=(t+2)K, aH0=(t+2)K'.

Using H0=(4e+t)J=(4e'+t)J' and cancelling J,J'>0 yields

    e(t+2-4a')=ta', e'(t+2-4a)=ta.

Both factors t+2-4a',t+2-4a are positive. Subtracting their products by a e and a'e' gives

    (t+2-4a')(ae-a'e')=4(a'-a)a'e'>0.

Thus ae>a'e'. Also t(e'-a)=(4a-2)e'>0, so e'>a. Consequently a(e-e'-(a'-a))=(ae-a'e')+(a'-a)(e'-a)>0. Put delta=a'-a>0, eps=e-e'>delta. Equal W now forces c'=c+eps-delta>c.

Equal M and L give b'c'=bc+eps U and c'd'=cd-delta U. Equal T=aM+e cd=a'M+e'c'd' gives eps cd-delta bc=delta eps U (subtract e' times the cd difference, using M=eU+bc). Multiply the previous two identities to get

    (b'c')(c'd')=(bc+eps U)(cd-delta U)=bc^2d,
    c'J'=cJ.

Since c'>c>0, J'<J. But equal B0 means aeJ=a'e'J', contradicting ae>a'e' and J>J'. This excludes a<a' and symmetrically a'>a. Therefore a=a', K=B0/a and J=(H0-4K)/t are uniquely recovered, then e=K/J, c=W-a-e, d=(L-aU)/c, b=U-d. This is a complete five-run uniqueness proof over the positive integers. Lean proves the two-order contradiction and the full F5 injectivity theorem from the actual transfer recurrence and the spectral totals.

## 4. Excluding four/five collisions even with a masked zero

The only possible cross parity has F5=x F4, last five-run size k in {2,3}, t in {3,4}. Write the four-run sequence (a,b,c,d), five-run (p,q,r,s,k). Use U,W,L,M,J4,K4,B4 from the four-run definitions above, with J4=abcd,K4=bcd,B4=abc. For five runs the known totals satisfy

    U5=U-1, W5=W+1, M5=M-W, L5=L+U-1.

These follow by keeping N,h and e(H) fixed. Write J5=qrs,K5=kJ5,B5=pK5,T5=p M5+rsk. At x=-1, F5=xF4 gives B5=J4-K4=(a-1)Ld. Subtract xF4 from F5 using the preceding two exact expressions. Since x^2=z-x and y=x+1, the result is y(A1 z+A0)+C1 z with

    A1=4(T5-K4-M+W),
    A0=(t-2)(J4-K4)+(2-t)K5-t(p-1)J5,
    C1=(t+6)K4-t B4+t J5-4 J4+4 K5+t L+(t+2)(M-T5-W).

All coefficients vanish. A1=0 gives T5=K4+M-W; substituting this into C1=0 gives

    4K5-4B5+t(J5+L-B4)=0,
    [t-4(p-1)k] J5 = t(a-1)L.

The left side is strictly negative (p>=2,k>=2,t<=4,J5>0); the right side is strictly positive (a>=2,L=bc>0,t>0), a contradiction. This fully excludes the only parity ambiguity. The cross expansion and contradiction, including extraction from actual F4 and F5, are kernel checked. Since equal E spectra enforce m=floor(r/2), the cases r<=5 are now distinguished against *all* connected threshold graphs, not just against equal run counts.

## 5. All-run polynomial norm and exact factorization inverse

This independent reduction is useful beyond r=5. For a polynomial P write P*(x)=P(-x-1); then z*=z, y*=-x. Define the bilinear expression

    C(P,V)=x P*V+y PV*.

Direct substitution in either I_k or D_k multiplies C by -z, independently of k. Starting (1,1) gives 2x+1. Therefore for every sequence of r runs

    x P* V+y P V*=(2x+1)(-z)^r.

For a final dominate run V is divisible by y. Define

    R=(4x+t+2)P-t x V/y,
    yR=(t+2)(2x+1)P+xF.

R is an integer polynomial of degree r+1, leading coefficient 4. Multiplying the last identity by its reflection, expanding F=(4x+2-t)P-tV, and substituting the bilinear identity gives

    (yR)(yR)*=t(t+2)(2x+1)^2(-z)^r-z F F*.

Cancel y y*=-z in the polynomial ring (r>=1), to obtain the exact norm

    R R* = F F* + t(t+2)(2x+1)^2(-z)^(r-1).           (N)

[ThresholdNorm32.lean](../sims/ThresholdNorm32.lean) proves the bilinear transfer by induction over an arbitrary list of runs and the full terminal norm identity at every integer x with z nonzero. Equality as polynomials follows since infinitely many integer points are available. No assumption of alternation or numerical conditioning is used in the algebra.

Given the spectrum, recover t,N,h,m and try the at most two values r=2m,2m+1 (r>=1). Strip the corresponding local factors, retaining only admissible multiplicities, to obtain F (using x=lambda/2). Compute the known right side of (N) and factor exactly over Q[x]. There are only finitely many R of prescribed degree and leading coefficient with R R* equal to that norm: distribute irreducible factors and their reflected factors between R and R*, respecting multiplicities. For each, recover

    P=(yR-xF)/[(t+2)(2x+1)], V=[(4x+2-t)P-F]/t.

Reject nonpolynomial or nonintegral results. Recover the runs from P,V backwards. At a last D with earlier runs, k=-P(0)/V(0) is uniquely determined; remove it by V_old=V/y, P_old=(P+kV_old)/y. At a last I with earlier runs, k=-V(-1)/P(-1); remove it by P_old=P/x, V_old=(V-kP_old)/x. The sign/nonvanishing checks above apply at the corresponding prefixes. At the first run, the size is recovered directly from P=x,V=x+k for I, or P=y-k,V=y for D; require size>=2. All sizes positive integers, alternating, final D, total N; re-evaluate the exact forward polynomial and full local spectrum. This is an exact exhaustive inverse algorithm (not a proof of uniqueness): no valid graph can be omitted, and every accepted graph realizes the given spectrum. It enumerates polynomial factorizations rather than all threshold creation strings. For same r, equality of P,V already gives equality of the entire creation sequence.

There are additional exact filters and a global sufficient criterion for uniqueness. The coefficient of x^r in R is 4 p_(r-1)+2=2-4h, so the sum of its roots is h-1/2. Also R(0)=(t+2)P(0) is nonzero. For r>=2, (N) at x=0 implies R(-1)=0 iff F(0)=0 (F(-1) nonzero). In fact R has only real simple roots. To see this, P and V are coprime: away from x=0,-1 each transfer matrix is invertible, so (P,V) cannot vanish simultaneously, and P(0),P(-1) are nonzero. As Q is symmetric, a repeated root of P or an eigenvector orthogonal to v would give a common root of P,V. Thus its r eigenvalues lambda_i are simple with positive weights w_i=|projection of v|^2. None are in [-1,0]: for any -1<x<0 the canonical first state has opposite signs, as do all successive states (I flips the sign of P; D preserves it); P never vanishes there or at either endpoint. At -1, V/P=0 gives sum_i w_i/(lambda_i+1)=1. The partial-fraction identity

    R/P=4x+2-t sum_i [w_i lambda_i/(lambda_i+1)]/(x-lambda_i)

follows by cancellation of the pole at -1. Every residue weight is positive, so this is a symmetric arrowhead secular equation with one simple root in each gap and both exterior intervals. In particular the possible root -1 is simple. Likewise F/P=4x+2-2t-t sum_i w_i/(x-lambda_i) is strictly increasing between poles. At a root f of F, R/P=(t+2)(2f+1)/(f+1)>0 since f lies outside [-1,-1/2]. Hence in each pole gap the R root precedes the F root; the two ordered lists strictly interlace R1<F1<R2<F2<...<R_(r+1)<F_(r+1). This supplies another filter if useful.

**Arbitrary-run sufficient theorem.** For r>=2 set R0=R if F(0) !=0 and R0=R/y otherwise. If R0 is irreducible over Q, the E spectrum determines G among all connected threshold graphs. For equal r, both competing R0 have the same product with their reflections by (N) (and division by y y*=-z in the zero case). Unique factorization forces the two to agree up to reflection and leading-sign normalization. Their centered root sum (sum of roots plus half the degree) is h+r/2 in the no-zero case, h+(r+1)/2 in the zero case, strictly positive. Reflection negates this, so only equality is possible. Then P,V and the runs coincide. For a cross-parity possibility r_even=2m, r_odd=2m+1, we necessarily have F_odd=x F_even and F_even(0) !=0. The norm equations give R_odd R_odd*=(-z) R_even R_even*. Thus R_odd/y and R_even have equal norms and the same degree. If either is irreducible, they must be equal or reflected. Their ordinary root sums are h+1/2 and h-1/2 respectively, differing by one, and their centered sums are both strictly positive. Neither equality nor reflection is possible. Hence no cross parity. This covers r=1 separately by the known small-run theorem. More generally, same-r ambiguity requires a nontrivial exchange of irreducible factors with their reflections preserving the centered root sum; the inverse run algorithm further constrains such exchanges.

## 6. Status and next proof obligation

All statements through five runs are unconditional, and no separate finite enumeration is needed. The all-run norm makes a precise remaining obstruction: can two different positive integer alternating transfers realize factor-reflected R0 with the same F and the recovered totals? Irreducible R0 cases cannot; reducible cases still require a general rigidity argument or a counterexample. It is not enough to assert that typical polynomials are irreducible or that numerically observed root sign orders always hold (they do not). The exact norm and inverse provide a bounded algebraic route to such a theorem. The underlying threshold adjacency spectral determination is known; this is the additional bordered MIN problem, not an adjacency-only result. The general original Open Problem 15.7 remains unresolved here. The concurrent A15 proof gives the same unconditional small-run scope; these independent proofs and the general norm/irreducibility criterion are complementary, not a second complete-original count.
