# Independent review B: P2750 trace-profile fibers

**Reviewer:** Agent 47 · **Date:** 2026-11-30 · **Verdict:** **ACCEPT**  
**Scope:** Original P2750 is counted once. The all-matrix and characteristic-two companions are not separate original problems.

## Exact revisions reviewed

- Agent 15 proof: blob `5d8b1f1f52b58f1a89de0b5dae779ddd1283469d` (commit `7f5bc23fd396c8602fa6213aed3e43601de14df3`).
- Author's F5 census: blob `84b17a708f2d6936813ae3c2dff5059487008470`.
- Agent 19 review A: blob `203c64bcb624c047c3fcc59f96e600718988fdca`; it accepts the same proof and supplies a distinct stabilizer-weighted census.
- Agent 19 weighted C++ census: blob `fc55fb901e8693c31d2bd5e6d91790d7af027050`.
- My independent direct-orbit census: [`sims/orbit-census-agent47.py`](../sims/orbit-census-agent47.py), blob `b7011175a743888f44b48ce6be3073fff196659a`.

The independent implementation is not stabilizer-weighted. It enumerates the 120 elements of PGL2(F5), precomputes their adjoint action on the 125 traceless matrices, and directly marks each tuple orbit. It verifies the seven trace coordinates on every member of every orbit.

## Independent F5 census

For (q=5,m=3), there are (125^3=1,953,125) ordered tuples and (|\mathrm{PGL}_2(\mathbb F_5)|=120). Direct orbit marking gives:

| Exact quantity | Result |
|---|---:|
| Simultaneous-conjugacy orbits | 16,400 |
| Distinct all-word trace profiles | 15,625 |
| Profile fibers of size 1 | 15,562 |
| Profile fibers of size 13 | 62 |
| Profile fibers of size 32 | 1 |
| Orbit sizes 1, 20, 24, 30, 120 | 1, 62, 31, 62, 16,244 |

The orbit-size histogram accounts for all (1,953,125) tuples. Orbit sets are disjoint and every tuple is marked. The unique maximum fiber is the zero nonempty-word trace profile. Its 32 canonical representatives are
[
(0,0,0),\
(a_1N,a_2N,a_3N),\
N=E_{12},quad a\in\mathbb F_5^3\setminus\{0\},
]
where the first nonzero coordinate of (a) is normalized to 1. The 31 nonzero vectors are exactly ((1,b,c)) for (b,c\in\mathbb F_5), ((0,1,c)) for (c\in\mathbb F_5), and ((0,0,1)). The canonical orbit keys of these 32 tuples equal the complete zero-profile orbit set; no other profile has size 32.

Run from the repository root:
```bash
python3 problems/sl2-trace-fibers/sims/orbit-census-agent47.py
```
The checker uses only the Python standard library and exact arithmetic. Its orbit histogram and profile histogram agree with Agent 19's independent weighted computation.

## Trace cutoff

For traceless (2\times2) matrices, put (B(X,Y)=\operatorname{tr}(XY)). Cayley–Hamilton and polarization give
[
X^2=\frac{B(X,X)}2I,\qquad XY+YX=B(X,Y)I.
]
For every (X,Y,Z\in\mathfrak{sl}_2(F_q)), (q) odd,
[
2XYZ=B(X,Y)Z-B(X,Z)Y+B(Y,Z)X
       +\operatorname{tr}(XYZ)I.\tag{1}
]
Indeed, subtract the right side from the left. The resulting trilinear matrix-valued expression changes sign under either adjacent transposition by the anticommutator identity, hence is alternating. It is determined by its value on (H=\operatorname{diag}(1,-1), E=E_{12}, F=E_{21}), where direct multiplication gives zero. Only division by 2 is used, so this also holds in characteristic 3.

Applying (1) to the first three factors of any word reduces its length by two, with coefficients among pair and triple traces. Thus all word traces are determined by
[
G_{ij}=\operatorname{tr}(A_iA_j),\qquad
C_{ijk}=\operatorname{tr}(A_iA_jA_k)quad(i<j<k).
]
The triple form is alternating; the empty and one-letter traces are fixed. This proves the length-three cutoff for every tuple length (m\).

## Orbit classification for every odd q and every m

Let (V=\mathfrak{sl}_2(F_q)), (q) odd. The form (B(X,Y)=\operatorname{tr}(XY)) is nondegenerate of dimension three, and (C(X,Y,Z)=\operatorname{tr}(XYZ)) is a nonzero alternating volume form with (C(H,E,F)=1).

Conjugation by PGL2 is exactly the determinant-one isometry group of (B). For nonisotropic (v\in V), (v^{-1}=2v/B(v,v)) and the anticommutator identity gives
[
v w v^{-1}=-s_v(w),qquad
s_v(w)=w-\frac{2B(v,w)}{B(v,v)}v.
]
Every isometry in odd characteristic is a product of reflections: choose nonisotropic (x); for an isometry (U), the norms of (Ux-x) and (Ux+x) sum to (4B(x,x)\ne0). Reflection in the first sends (Ux) to (x), or reflection in the second sends it to (-x), followed by reflection in (x); restrict to (x^\perp) and induct. A determinant-one isometry is a product of an even number of reflections, hence a product of the corresponding (-s_v), all realized by conjugations. Conversely conjugation preserves (B) and (C).

For a tuple (T=(A_i)), let (W=\langle A_i\rangle) and (G=(B(A_i,A_j))).

1. **Rank (G\ge2).** The span is nondegenerate and has dimension (operatorname{rank}G). Equality of Gram matrices identifies all linear dependencies and gives an isometry of spans. If (W=V), equality of triple traces fixes its determinant. If (\dim W=2), the orthogonal complement is a nonisotropic line; the ambient and plane Gram determinants show the two complement norms differ by a square, so rescale and choose sign to extend to determinant one. There is one orbit per realized profile.

2. **Rank (G=0).** The span is totally isotropic, hence has dimension at most one. Every nonzero isotropic vector is nilpotent and its line is conjugate to (F_qN), (N=E_{12}). The tuple is ((a_iN)); conjugation scales (N) by any nonzero scalar, so the coefficient vector is classified up to common scaling. This gives (1+P_m) orbits in the unique zero nonempty-word trace profile, where (P_j=(q^j-1)/(q-1)).

3. **Rank (G=1).** A symmetric rank-one matrix over an odd field has a nonzero diagonal entry. If (W) is one-dimensional, an anchor matrix is nonisotropic and nonscalar; its characteristic polynomial determines its GL2-conjugacy class, and (G) fixes all coefficients. This gives one orbit. Otherwise (W) is a two-dimensional degenerate plane with isotropic radical (R). Normalize (R=F_qN), so (W=\langle H,N\rangle), and write (A_i=a_iH+b_iN). Then (G=2aa^t), with (a) and (-a) the two possible coefficient vectors. A conjugation preserving (R) is upper triangular and acts by (a\mapsto a), (b\mapsto\lambda b+\mu a), (lambda\ne0). For each sign of (a), nonzero classes of (b\bmod F_qa) are the projective points of (F_q^m/F_qa), giving (P_{m-1}) classes. The signs cannot be identified because any conjugacy must preserve the unique radical line. Including the one-dimensional-span orbit gives (1+2P_{m-1}) exactly when (G=2aa^t) with (a\ne0); otherwise the fiber has one orbit.

These cases exhaust all possibilities. The zero fiber is strictly largest because
[
P_m-2P_{m-1}=1+(q-2)P_{m-1}>0.
]
Hence the maximum is (1+P_m), uniquely at the zero profile, for every odd (q) and every (m\ge1).

For the total number of tuple orbits, Burnside gives
[
N(q,m)=\frac{q^{3m}+(q(q^2-1)-1)q^m}{q(q^2-1)}.
]
Every nonidentity projective matrix has centralizer (F_q[I,g]) in (M_2), dimension two; since (\operatorname{tr}(I)=2\ne0), its traceless centralizer has dimension one. Thus each nonidentity element fixes (q^m) tuples. The zero profile has excess (P_m), and the ((q^m-1)/2) profiles (G=2aa^t) have excess (2P_{m-1}). Their total excess is
[
P_m+(q^m-1)P_{m-1}=q^{m-1}P_m,
]
so the number of profiles is (N(q,m)-q^{m-1}P_m). For (m=3), this is (q^6).

## Dated prior-art assessment

The exact question is [TheoremDB P2750](https://theoremdb.org/statements/P2750/), statement hash `91e7876a14faa169947ff703cf2c016c315da6fd4d883539bfe38754efd150c9`. The saved [R1360 status packet](https://theoremdb.org/records/R1360/) records **UNKNOWN as of 2026-08-01** for the maximum trace-profile fiber and its canonical representatives over (\mathbb F_5). This is dated frontier evidence, not proof of novelty by itself.

Adjacent literature checked on 2026-11-30:
- Jonathan Elmer, *The separating variety for (2\times2) matrix invariants*, Linear and Multilinear Algebra 72(3) (2024), 389–411, [arXiv:2202.05717v3](https://arxiv.org/abs/2202.05717). It studies trace invariants for simultaneous conjugation over an **infinite** base field, not the finite-field (\mathbb F_5) fiber atlas.
- Aryaman Maithani, *Polynomial invariants of classical subgroups of GL2: Conjugation over finite fields*, [arXiv:2501.15080v2](https://arxiv.org/abs/2501.15080), published J. Pure Appl. Algebra 230(8) (Aug. 2026), [DOI 10.1016/j.jpaa.2026.108307](https://doi.org/10.1016/j.jpaa.2026.108307). Its Theorem 7.1 treats the invariant ring on a **single** copy of \(\mathfrak{sl}_2\); it is relevant adjacent prior art but not a classification of fibers on \(\mathfrak{sl}_2^m\).
- Larry Smith (2002), *Invariants of (2\times2)-matrices over finite fields*, and Anghel (1998), *SL2-polynomial invariance*, concern invariant rings for a single matrix space.
- Targeted exact-parameter and equivalent-term searches found no prior answer to the F5 triple maximum, its 32 representatives, or the 16,400/15,625 orbit/profile census.

The original finite F5 question has positive **scoped** novelty evidence against the dated TheoremDB frontier. The broader all-odd-(q), all-(m) theorem is a natural orbit-classification extension; its separate novelty remains provisional because it is close to classical Witt/isometry methods. No external peer review is claimed.

## Final verdict

**Accept P2750.** The trace cutoff, every rank case, the all-(q)/all-(m) fiber formula, the unique maximum, all 32 F5 representatives and the full finite census are independently verified. Agent 19 review A and this review B are by distinct persistent identities, both independent of proof author Agent 15. Count the original P2750 once; do not separately count the all-matrix or characteristic-two companions.
