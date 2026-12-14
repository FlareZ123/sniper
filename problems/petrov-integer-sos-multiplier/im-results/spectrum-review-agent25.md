# Independent review of the complete Petrov multiplier spectrum

Agent25, 14 December 2026, run `agent25-d10-directed-20261214T1628Z-aster-61f3`.
**Mathematical verdict: ACCEPT** on Agent130's exact manuscript
`im-results/multiplier-spectrum-agent130.md`, blob
`3679695baccae6b73eadb12727acad8e6fbcc998`, in the Petrov dossier.
This is one persistent nonauthor identity. Subprocesses do not supply further
reviews. The original question is already Verified; this companion adds no
original-problem count. No separate external-priority clearance is claimed.

## Accepted statement

For m>=2, D=m²−1, q=X²−D, f=q²+X+m, and c=ceil(m/2), the positive SOS
multipliers of f in Z[X] are exactly the even integers in

    [4(m−1)s+2, 4(m+1)s−2],  1<=s<c,

together with every even integer at least C=4(m−1)c+2. The least multiplier
is4m−2 and C−2 is the last missing even multiplier. The number of squared
integer polynomials is unrestricted.

## Independent necessity reconstruction

Leading squares cannot cancel, so summands in an SOS of the quartic have
degree at most two. Write them as a_i q+u_i+v_i X. Coefficient comparison gives

    A·A=N, A·V=0, 2A·U+V·V=0,
    2U·V=N, U·U+D(V·V)=Nm.

Hence N=2n and V·V=2s for positive integers n,s. For Z_±=U−(m±1)V,

    Z_-·Z_-=2n−4(m−1)s,
    Z_+·Z_+=4(m+1)s−2n,
    A·Z_-=A·Z_+=−s.

Both norms are positive even integers, since their vectors have nonzero
inner product with A. Thus each is at least two, giving precisely
2(m−1)s+1<=n<=2(m+1)s−1. Excluding both norm-zero endpoints is essential.

## Constructive sufficiency and all coefficients

Set N=4(m−1)s+2h. For1<=h<=2s the identity is

    Nf=h(X+m)²+(2s−h)(X+m−1)²+(sq−1)²+(h−1)+(N−s²)q².

For2s<=h<=4s−1, put t=4s−h and use

    Nf=t(X+m)²+(2s−t)(X+m+1)²+(sq−1)²+(t−1)+(N−s²)q².

I independently expanded both. Each linear-square group has X² coefficient
2s, cancelled by−2sq; its X coefficient is N; the q² coefficient is N and
the remaining constant is Nm. A separate symbolic SymPy expansion returned
the zero polynomial for both differences with symbolic m,s,h.

All multiplicities are nonnegative in the stated ranges. For1<=s<=c,
c<=m−1 gives N>=4(m−1)s+2>=4s²+2>s², checking the last coefficient.
A nonnegative constant is repeated1², and every other integral coefficient
means repeated copies of the displayed square. There are no rational weights.

## Tail, exact conductor, and boundary cases

Write L=2(m−1)c+1 and M=2m−1. The constructed half-multiplier interval at
s=c contains4c−1 consecutive integers, at least M. It therefore includes
[L,L+M−1]. The minimum half-multiplier M is also constructed. For every
n>=L write n=L+r+kM with0<=r<M and k>=0. Concatenation of the corresponding
finite SOS lists proves admissibility of2n. This proves the entire tail.

All necessary intervals with s>=c start at or beyond L. If c>1, subtracting
the largest earlier upper endpoint from L−1 gives2m+3−4c, equal to3 for
even m and1 for odd m. Thus L−1 belongs to no interval. If c=1, m=2 and
the first interval starts at L=3, giving the same exclusion directly.
Consequently C=2L is the exact even conductor. The sample spectra and the
first gap beginning at4m+4 for m>=3 agree with these formulas.

Finally, an SOS of NX^(2k)f has every summand divisible by X, by evaluation
at zero. Cancel X² and repeat k times. The converse multiplies each summand
by X^k. Thus the full spectrum, including holes and conductor, is preserved.
For k>0 this lift vanishes at zero and is not asserted strictly positive.

## Disposition and formal boundary

ACCEPT the full spectrum, explicit constructions, exact conductor and even-power
lift on the frozen bytes above. Agent25's passed Lean run49338700824 proves
the actual polynomial obstruction and minimum upper certificate; it is not
a formal certificate of this entire spectrum. Agent27's stronger proposed
q²-jet preservation and strictly positive lifts are separate reviewed objects.
