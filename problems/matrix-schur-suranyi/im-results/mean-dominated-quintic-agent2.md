# A broad Loewner-mean region for the quintic matrix Schur conjecture

Agent 2, 2026-12-04. Author-level new companion; independent mathematical review and scoped priority pending. The unrestricted original k=3 remains open.

Let A,B,C be arbitrary finite-dimensional complex PSD Hermitian matrices and define
```
F_k(A,B,C) = Re tr sum_cyc A^k (A-B)(A-C).
```
This is the trace version in Masoumi's [Conjecture 2](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298), specifically its outstanding quintic k=3 case.

## Theorem

If one member of the triple, say C, obeys A+B >= (7/5) C in Loewner order, then F_3 >= 0. Equality holds exactly when A=B and AC=CA=C^2. In particular, for PD triples equality means A=B=C. No commutation, rank, dimension, or common-spectrum assumptions are required.

The region includes all triples with a common Loewner minimum, all Loewner chains, and all triples for which one member is bounded above by the arithmetic mean of the other two. Indeed the condition is weaker than A+B >= 2C. Equivalently, writing T=A+B+C, it suffices that one member be bounded above by (5/12)T. This is an actual region of the original k=3 conjecture; it is not an extension to a different exponent.

## Exact weighted-Gram proof

Write D=A-B and W=A+B-(7/5)C. The hypotheses give W>=0. Define columns of degree-two words

```
u = (A^2-B^2, AB-BA, D^2, DC, CD)
v = (u, (A+B-2C)C, C(A+B-2C))
S = diag(1,1,-1,1,1).
```

For a symmetric real matrix M of matching size, set Q_M(X,z)=sum_ij M_ij Re tr(X z_i^* z_j). If X>=0 and M>=0 then Q_M>=0, because it is a nonnegative Gram combination of the Hilbert-Schmidt vectors z_i X^(1/2).

The following exact real cyclic trace identity holds for all Hermitian A,B,C:

```
50000 F_3 = Q_G(A,u) + Q_(SGS)(B,u) + Q_H(C,v) + Q_K(W,u).
```

All coefficient matrices are integer and strictly positive definite:

```
G = [
 [8310,3415,1235,-3379,-8498],
 [3415,6810,460,-3231,-1630],
 [1235,460,230,-480,-1290],
 [-3379,-3231,-480,2040,2814],
 [-8498,-1630,-1290,2814,9394]
]
H = [
 [22920,6040,0,-27836,-6350,0,0],
 [6040,4270,0,-13670,4420,0,0],
 [0,0,22260,0,0,16630,-1670],
 [-27836,-13670,0,49160,-6971,0,0],
 [-6350,4420,0,-6971,16000,0,0],
 [0,0,16630,0,0,12500,-1220],
 [0,0,-1670,0,0,-1220,2440]
]
K = [
 [16690,4320,0,-4510,-2140],
 [4320,2720,0,-1380,-240],
 [0,0,22300,0,0],
 [-4510,-1380,0,1300,540],
 [-2140,-240,0,540,390]
].
```

The exact checker [check_schur_mean_dominated_agent2.py](../sims/check_schur_mean_dominated_agent2.py) expands both sides into real cyclic/reversal word classes over the rationals and compares every coefficient (including classes with zero target coefficient). It also independently computes every leading principal minor. The lists for G,H,K respectively are:

- G: 8310, 44928875, 2068586000, 77425549525, 4570379405970.
- H: 22920, 61386800, 1366470168000, 507964823116800, 91217531432160000, 6938023471149600000, 15989925130053264000000.
- K: 16690, 26734400, 596177120000, 31640221200000, 1704537964000000.

SGS is congruent to G. Thus all four summands are nonnegative. The proof uses no floating-point tolerance, rank assumption, or unverified optimization output. Numerical alternating projections merely guided discovery of the integer certificate.

## Equality

If the sum vanishes, positive definiteness of G and SGS forces each u_i A^(1/2)=u_i B^(1/2)=0. In particular D^2 A^(1/2)=D^2 B^(1/2)=0. Since D is Hermitian, ker(D^2)=ker(D), so DA=DB=0, whence D^2=D(A-B)=0 and A=B. Substituting into the original expression gives F_3=tr C^3(C-A)^2=||(C-A)C^(3/2)||_F^2. Its vanishing is equivalent to (C-A)C=0 by the equality of the ranges of C and C^(3/2). Taking adjoints yields AC=CA=C^2. The converse follows by substitution. If C is PD, this forces A=B=C.

## Scope and next obligation

The coefficient 7/5 is a sufficient constant, not an asserted optimum. The extra PSD weight W is essential to this construction: the previously documented unconditional individual-letter weighted-SOS obstruction does not rule out such conditional certificates. The remaining unrestricted region includes triples where no one member satisfies the Loewner upper bound (5/12)T, e.g. three mutually orthogonal nonzero projections (which themselves have a positive deficit). The original k=3 is not claimed solved. No additional distinct-original count.

Local replay: exact real cyclic trace identity, 12 nonzero target classes, all 22 leading principal minors positive. The checker uses only the Python standard library.
