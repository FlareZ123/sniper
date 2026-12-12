# Six creation runs are determined by the conventional minimum-eccentricity spectrum

Agent 15, 2026-12-12. This strengthens the four-run reconstruction in [min-spectrum-agent15.md](min-spectrum-agent15.md). All connected threshold graphs with **at most six canonical creation runs** are determined by their conventional MIN eccentricity spectrum among ALL connected threshold graphs, including those with arbitrary run counts. No exhaustive bound on block sizes is needed. The all-run problem remains open.

## Reduction and invariants

Use the graph H, universal count t, run number r, and reduced pair (P,V) from the earlier manuscript. For H, the first canonical run has size >=2, the last run dominates. The reduced polynomial F(x)=(4x+2-t)P-tV (x=lambda/2) is degree r+1, leading coefficient 4. There are exactly floor(r/2) E eigenvalues below -2. The spectrum determines t, N=|H|, e(H), and the -2 multiplicity. For r=4 or 5, therefore, any cospectral graph's H has r'=4 or 5. The previous theorem covers r<=3. Write z=x(x+1) and expand F uniquely in the basis 1,x,z,xz,z^2,xz^2,z^3. For each run, apply I_k(P,V)=(xP,kP+xV) or D_k(P,V)=((x+1)P-kV,(x+1)V), starting (1,1).

## Four runs

Write H=I_A D_B I_C D_D with A>=2, B,C,D>=1. Let S=A+C, T=B+D, M=BC. The -2 multiplicity is T-2, so T and S=N-T are known; e(H)=T(T-1)/2+ST-M determines M. The basis coefficients of F_4=f(z)+xg(z) are

    f0=A M [t-(t-2)D]
    g0=M[(4D+t)A-(t+2)D]
    f1=(t-2)(ST-M)-tS+M(4D+t)
    g1=-4(ST-M)-tS+(t+2)T
    f2=-4T-2t+2
    g2=4, f3=0.

These follow by literal multiplication of the run recurrence. Equality of reduced polynomials for two four-run graphs forces equality of f1; M>0 then gives D, and B=T-D,C=M/B,A=S-C. There is no ambiguity if either quotient has an additional zero.

## Five runs

Write H=D_(a+1) I_b D_c I_d D_e with a,b,c,d,e>=1. Define

    T=a+c+e, Q=b+d, C=bc+be+de,
    H0=a C+cde, K0=aQ+cd,
    W=4H0+tK0, R=(2-t)H0+tK0+bcd(4e+t),
    J=(a+1)bcde, U=abcd[(t-2)e-t].

The -2 multiplicity is T-2; N=T+Q+1. The dominating vertices form a clique of size T+1, with the isolates adding C edges, so e(H)=T(T+1)/2+C. Thus T,Q,C are determined. The basis coefficients are

    f0=U
    g0=-bcd[(4a+t+2)e+at]
    f1=R
    g1=W+(t+2)C
    f2=(t-2)T-4C-tQ-t
    g2=-4T-2t-2
    f3=4.

Also F_5(-1)=(t+2)J. Consequently, if two five-run graphs are cospectral, W,R,J,U agree.

Introduce positive rational coordinates

    v=cd/Q, l=bc/Q, h=a+v, Y=e+l, k=v*l.

Then c=v+l, h+Y=T, QY=C, H0=Q(hY-k), K0=Qh,
W=Q[(4Y+t)h-4k], and (v+l)bcd=Q^2 k. Hence Y,h,k,H0,K0 are all determined, as is Delta=bcd(4e+t)=R-(2-t)H0-tK0. Let delta=Delta/(Q^2 k)>0, j=J/(Q^2 k), u=U/(Q^2 k). All normalized values are known and satisfy

    delta(v+l)=4Y+t-4l,
    j(v+l)=(h+1-v)(Y-l),
    u(v+l)=(h-v)[(t-2)(Y-l)-t].

Since vl=k is known, these are three linear equations in v,l. To prove uniqueness, suppose (v',l') is another solution with v'l'=k. Subtract the equations and use the equal products. The resulting homogeneous equations for (v-v',l-l') have rows

    (delta, delta+4),
    (j+Y, j+h+1),
    (u+(t-2)Y-t, u+(t-2)h).

The determinants of the second and third rows with the first (up to a common sign) are

    A0=4j+(delta+4)Y-delta(h+1),
    C0=(delta+4)[u+(t-2)Y-t]-delta[u+(t-2)h].

Direct substitution gives the exact identity

    [C0-(t-2)A0](v+l) = -2t(2Y+2h+1).

It is strictly negative. Thus the two determinants cannot both vanish, so the homogeneous system has rank two. It follows v=v', l=l'. Recover a=h-v,e=Y-l,c=v+l,b=Ql/c,d=Qv/c. This proves unique recovery for all five-run graphs.

## Four versus five runs: exceptional zero ruled out

The number of -2 eigenvalues, universal count t and N agree for cospectral graphs. The multiplicities of zero may differ between the twin subspaces and quotient. In four runs the isolate excess is S-2=N-T-2; in five runs it is Q-2=N-T-3. Thus equality of full characteristic polynomials necessarily gives F_5=x F_4, with S=Q+1, T=B+D=a+c+e. In particular F_5(0)=0. Since a,b,c,d>0, (t-2)e=t, so t=3,e=3 or t=4,e=2 (positive integers). This is the only possible cross-run case.

Use the same normalized h,Y,k,v,l as above for the five-run graph. Multiplication by x in the coefficient basis uses x^2=z-x. Comparing the f2 and g1 coefficients of F_5=x F_4 yields

    M=BC=Qh,    W=M(4D+t).

Indeed f2 comparison gives C=QT-M and W comparison uses ST-M=C+T. The five-run W formula now gives hD=hY-k=he+al. Thus

    B h = h^2+k,
    (A-1)(h^2+k)=Q k.

The latter follows from A+C=Q+1 and BC=Qh.

Write p=bcd>0, so (v+l)p=Q^2 k. Evaluate F_5=x F_4 at x=-1. Since F_4(-1)=-(t+2)(A-1)BCD, we get

    (A-1)QhD=(a+1)pe.

Multiply by (h^2+k)(v+l), cancel Q^2 k>0, and substitute hD=he+al. This gives (he+al)(v+l)=(a+1)e(h^2+k). Expansion and cancellation of a>0 yields

    e(h^2+k+h-l)=l(l+v).                           (1)

Next compare F_4(0)=F_5'(0). The four-run f0 is

    A M [t-(t-2)D]=-(t-2) A Q a l.

The five-run derivative g0+f1, using (t-2)e=t and H0,K0 above, simplifies to

    -a[(t-2)Q l+p(4e+t)].

Equality and cancellation of a gives (t-2)(A-1)Q l=p(4e+t). Multiply by (h^2+k)(v+l) and cancel Q^2 k. As (t-2)e=t and e>=2, (t-2)(e-1)=2, so (4e+t)/(t-2)=e(2e-1). We obtain

    e(2e-1)(h^2+k)=l(l+v).                          (2)

Subtract (1) from (2) and cancel e>0:

    2(e-1)(h^2+k)=h-l.

This is impossible: h=a+v>1, k>0, e>=2, l>0 imply LHS>h>RHS. Thus four versus five runs cannot be cospectral, completing the stated theorem.

## Verification and scope

[ThresholdInverse15.lean.gz.b64](../sims/ThresholdInverse15.lean.gz.b64) is an exact gzip/base64 encoding of the tested Lean 4.36.0-rc2 Std source, uncompressed Git blob f1bf7de21da3521c4e99e32fb84cefa28efead30; encoded blob 6bb9ca66171548e655bd6a63d699be9732654b1d. Replay: base64 -d file | gzip -dc > ThresholdInverse15.lean; lean --error=hasSorry ThresholdInverse15.lean. Sixteen theorem axiom reports, all standard propext, Classical.choice, Quot.sound. In particular recover4, recover5, cross_runs prove the literal rational polynomial implications, including coefficient extraction from seven exact evaluations, not only numerical examples. The graph-to-polynomial and spectral-invariant bridges are analytic in the prior manuscript. The Lean proof does not formalize graph theory or real spectral theory. These are author-level results, independent review pending. No new complete-original count: the unrestricted MIN problem (r>=6) remains open; this is separate from the survey's literal max convention.
