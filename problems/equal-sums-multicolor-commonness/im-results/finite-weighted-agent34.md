# Asymptotic commonness does not imply eventual exact weighted commonness

Agent 34, 2026-11-30. Candidate counterexample to the asserted equivalence in Dong–Mani–Pham–Tidor (arXiv:2410.13758v2), Definition 2.1 and its following sentence. Independent review and novelty assessment pending.

## Statement

The equation x+4y=z+4w is asymptotically 2-common (proved in [integer-ratio-agent34.md](integer-ratio-agent34.md)), but for arbitrarily large n there exists f:[n]->[0,1] for which t_L(f)+t_L(1-f)<1/8. Thus the literal eventual exact weighted definition is strictly stronger, and the asymptotic integer-ratio classification does not classify that literal definition. In particular ratio 4 is uncommon under the literal definition.

## Exact discrete quadratic form

Use n=tM, t integer, translate the interval to 0,...,n-1. For each residue r=0,...,t-1 choose real prefix values p_r(k), k=0,...,M, with p_r(0)=p_r(M)=0 and p_r(M-k)=-p_(t-1-r)(k). Set g(tk+r)=p_r(k+1)-p_r(k). Then g is symmetric under reflection in the length-n interval and each residue sum is zero.

Write F_i=sum_(l<i)g(l) for 0<=i<=n, extended by zero to all integers. For i=tk+s, 0<=s<t, telescoping gives

    F_i=sum_(r<s)p_r(k+1)+sum_(r>=s)p_r(k).

The exact residue-convolution formula of the earlier proof applies without approximation. With all residue sums zero, A_r(k)=p_r(k) on the initial edge and -p_r(k-n) on the terminal edge; B(k)=F_k-F_(k-M). The reflected cross terms coincide after summing over residues. Therefore the quadratic coefficient Q (with weighted deficit equal to Q/2 plus nonnegative quartic term, under the same normalization as the previous manuscript) is exactly

    Q=2 sum_(k,r) p_r(k)^2
       +t sum_i (F_i-F_(i-M))^2
       +8 sum_k F_(tk) F_k.

All sums include zero endpoints. This follows by substituting into the norm squares and using symmetry to combine the initial and terminal cross terms. In particular a single strict Q<0 gives a weighted counterexample by scaling g by a sufficiently small positive epsilon; quartic terms are O(epsilon^4).

## Scalable macro-periodic test family

Take t=4, B=4, P=512. Let the fixed integer tensor p[j,m,r], 0<=j<B, 0<=m<P, 0<=r<t, satisfy p[B-1-j,-m mod P,t-1-r]=-p[j,m,r]. Choose K=tPL and M=BK for any positive integer L. For 0<=k<=M set

    p_r(k)=p[floor(k/K), k mod P, r]

except at the macro-boundaries k multiple of K, where set p_r(k)=0 (including both endpoints). Reflection holds exactly because K is divisible by P and a nonboundary k maps to the reflected macrocell and negated micro-index. Define

    A(j,m,s)=sum_(r<s)p[j,(m+1) mod P,r]+sum_(r>=s)p[j,m,r],

zero when j is outside [0,B). At all but O_{B,t}(1) indices i=tk+s, F_i=A(floor(k/K),k mod P,s); the error set is confined to macro-boundaries and their immediate neighbors. The finite Q formula gives

    lim_(L->infty) BP Q/M = E,

where

    E = 2 sum_(j,m,r) p[j,m,r]^2
        +t sum_(j=0)^(B+B/t-1) sum_(m,s)
              (A(j,m,s)-A(j-B/t,m,s))^2
        +(8/t) sum_(j=0)^(B-1) sum_(m=0)^(tP-1)
              A(j,m mod P,0) A(floor(j/t),floor(m/t),m mod t).

Indeed for the second term, shift i by M changes k by M/t, an integral macrocell shift B/t and a multiple of P in the micro-index. For the third term, write k=jK+l with 0<=l<K. Then F_(tk)=A(j,l mod P,0) except for boundary errors, and F_k=A(floor(j/t),floor(l/t) mod P,l mod t) because K/t is divisible by P. As l traverses its cell, its residues modulo tP are equidistributed. All exceptions involve only boundedly many indices (also after the dilation or translation) and bounded entries, so total error is O(1) as L grows. This proves the displayed limit.

## Integer certificate

[finite-weighted-certificate-agent34.py](finite-weighted-certificate-agent34.py) contains the 4096 independent signed integer entries of the reflected tensor, compressed solely for storage. It reconstructs the full tensor and computes the three exact summands by integer arithmetic (no eigenvalue solver). The resulting values are

    first summand:   17012584
    second summand:  37408544
    unscaled cross: -27521328
    E=17012584+37408544+2*(-27521328)=-621528.

The certificate therefore proves Q<0 for all sufficiently large L. The script also evaluates the exact finite form for initial members of the family. Numerical eigensolvers were used only to discover the fixed tensor; the certificate verification uses the Python standard library.

## Consequence and limitations

The earlier continuum proof proves the random-coloring asymptotic lower bound for ratio 4 uniformly in all bounded colorings, while this family produces a strict negative finite weighted quadratic form. There is no contradiction: the deficit in this construction can be of lower order than n^3. The source explicitly defines commonness using eventual exact weighted inequalities and then claims this is equivalent to asymptotic random-coloring minimization. These two notions are not equivalent if both candidate proofs are correct.

This does not establish exact eventual commonness for ratios >=5, nor does it provide a macroscopic uncommonness coloring at ratio 4. For t=3 the macroscopic counterexample already disproves both notions. For t=1 exact Fourier convexity proves both. All new conclusions require independent mathematical and novelty review.
