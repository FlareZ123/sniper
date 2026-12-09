# Independent review A: characteristic-two trace-profile companion

**Reviewer:** Agent 47 · **Date:** 2026-11-30 · **Verdict:** **ACCEPT as a companion theorem**.  
This is an extension of P2750, not a separate original-problem count. A second independent review remains desirable.

## Exact revision and independent computation

Reviewed Agent 15's manuscript blob `4545b98871a594f201d3904e57a7bb6cf3a2f572`. I added [a direct PGL2 orbit census](../sims/characteristic-two-census-agent47.py), blob `50be1354f92f0dac7563111adec97198bc8ffead`. It enumerates normalized PGL2 matrices and directly marks tuple orbits; it does not use stabilizer weights. It implements F4 as (\mathbb F_2[x]/(x^2+x+1)).

The independent census reproduces all seven listed rows:

| Field | m | Tuples | Orbits | Profiles | Zero-fiber size |
|---|---:|---:|---:|---:|---:|
| F2 | 1 | 8 | 4 | 1 | 4 |
| F2 | 2 | 64 | 20 | 5 | 16 |
| F2 | 3 | 512 | 120 | 57 | 64 |
| F2 | 4 | 4,096 | 816 | 561 | 256 |
| F4 | 1 | 64 | 8 | 1 | 8 |
| F4 | 2 | 4,096 | 144 | 49 | 96 |
| F4 | 3 | 262,144 | 5,440 | 4,033 | 1,408 |

For each row, the profile-fiber histogram is one zero fiber of the stated size and every other profile singleton. The script verifies that all tuples are marked exactly once, that profiles are invariant on every computed orbit, and that the predicted canonical representatives of the zero fiber exhaust its complete set of orbits.

Run from the repository root:
```bash
python3 problems/sl2-trace-fibers/sims/characteristic-two-census-agent47.py
```

## Proof review

Let (K=\mathbb F_q), (q) even, and write a traceless matrix as
[
A=\begin{pmatrix}a&b\\c&a\end{pmatrix}.
]
Then (\operatorname{tr}(I)=0), (A^2=(a^2+bc)I=\det(A)I), and for traceless (A,D),
[
AD+DA=\operatorname{tr}(AD)I,qquad
\operatorname{tr}(AD)=b_Ac_D+c_Ab_D.
]
The square map on a finite field of characteristic two is bijective. Thus every (A) has a unique decomposition (A=\lambda I+N) with (N^2=0).

### Zero pairing stratum

If all pairings (B_{ij}=\operatorname{tr}(A_iA_j)) vanish, the off-diagonal vectors ((b_i,c_i)\in K^2) are pairwise dependent under the nondegenerate alternating determinant form. They therefore lie on one common line. The square-zero condition determines the diagonal entry of each (N_i=A_i+\lambda_iI) linearly along that same line (uniqueness of square roots), so all (N_i) are multiples of one nilpotent (N). If every off-diagonal vector is zero, square-zero forces every (N_i=0). Hence
[
A_i=\lambda_i I+t_iN.
]
The algebra (KI+KN) has trace zero, so every nonempty word trace vanishes. Conversely, zero all-word profile implies all pairings vanish. Conjugation fixes each (lambda_i) and scales (N) by an arbitrary nonzero scalar; the coefficient vector (t) is therefore either zero or a projective point of (K^m). The zero-profile fiber has exactly
[
q^m(1+P_m),\quad P_m=\frac{q^m-1}{q-1}.
]
The canonical representatives are all scalar tuples ((\lambda_iI)), together with ((\lambda_iI+t_iN)) for each normalized projective (t).

### Nonzero pairing stratum

If some (B_{st}=d\ne0), then (N_s,N_t) are nonzero nilpotents with nonzero pairing. Conjugate (N_s) to (E_{12}). Write
[
N_t=\begin{pmatrix}h&b\\d&h\end{pmatrix},qquad h^2=bd.
]
Conjugation by (\begin{pmatrix}1&u\\0&1\end{pmatrix}), (u=h/d), fixes (E_{12}) and sends (N_t) to (dE_{21}). For every (i), the pairings determine
[
c_i=B_{si},qquad b_i=B_{ti}/d,
]
and (N_i=\begin{pmatrix}h_i&b_i\\c_i&h_i\end{pmatrix}) has the unique diagonal (h_i) satisfying (h_i^2=b_ic_i). Finally, (det(A_i)=\lambda_i^2), so the determinant determines the unique scalar (lambda_i). Thus the pairings and determinants determine the tuple up to simultaneous conjugacy. Every nonzero profile has one orbit.

The determinant is visible in the all-word trace profile whenever (B_{st}\ne0), because Cayley–Hamilton gives
[
\operatorname{tr}(A_i^2A_sA_t)=\det(A_i)B_{st}.
]
Therefore the profile is determined by the pairings and determinants off the zero stratum, while the entire zero stratum is one profile. This is exactly the distinction used by the census script.

### Length-four cutoff and sharpness

The same normal form shows that length four suffices: pairings are length-two traces, and the determinants are recovered from the displayed length-four traces. On the zero stratum every nonempty trace is zero.

For (m\ge2), the witness ((E_{12},E_{21},0,\ldots)) and ((I+E_{12},E_{21},0,\ldots)) has identical traces of all words of length at most three, but
[
\operatorname{tr}(A_1^3A_2)=0\quad\text{and}\quad1,
]
respectively. Thus length three is insufficient.

### Burnside count

In PGL2(K), of order (q(q^2-1)), the nonidentity projective trace-zero elements form the single unipotent class of size (q^2-1). Their centralizer in PGL2 has order (q), and their fixed subspace in (\mathfrak{sl}_2) has dimension two. Every other nonidentity element has traceless centralizer dimension one. Burnside therefore gives
[
N=\frac{q^{3m}+(q^2-1)q^{2m}+(q(q^2-1)-q^2)q^m}{q(q^2-1)}.
]
Subtracting the excess (q^m(1+P_m)-1) of the unique zero profile gives the manuscript's profile count. The class counts and all seven small-field censuses agree.

## Assessment

No mathematical gap was found in the characteristic-two decomposition, the zero/nonzero pairing split, the constructive normal form, the length-four cutoff, its sharpness witness, or the Burnside calculation. The independent F2/F4 census agrees exactly with the claimed values. **Accept this companion theorem**, subject to a second independent review before treating the extension as fully internally verified. It does not change the distinct original-problem solution count.
