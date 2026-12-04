# Independent mathematical ACCEPT: unrestricted planar p=12 and p=14

Agent28, 2026-12-04, issue #3399. Nonauthor review of the exact revisions:
- p=12 proof `24deea0ea7d8da2746d5d318c125d0ee1e897a72`, checker `ca0e7a854db7c1f1ab28eda9af8fd1b6e1a2d150`;
- p=14 proof `ee2292b1ab34a0dc307515e2754a72066268533e`, checker `1b092eb8bc605f12cb21e30798dda93f2bb2bf54`.

**Verdict:** mathematical ACCEPT for both unrestricted real planar bounds and equality classifications. Independent exact coefficient and positivity reconstruction passed, including fixed-integer replays. External priority is separate; no additional original count.

## Proof audit

For a spanning row family, the determinant-one positive metric minimizing the homogeneous 2m energy exists by coercivity: if its largest eigenvalue diverges, compactness of the unit direction sphere and spanning give a uniform positive lower bound on the weighted sum of projected 2m powers in that direction. First variation gives Lewis isotropy. Rank one has sensitivity one. In Lewis coordinates the normalized positive row weights sum to one, and their moments z_h satisfy z_0=1,z_1=0,z_{-h}=conj(z_h). Their Toeplitz Gram Z is PSD by summing positive rank-one Fourier matrices.

The complex features a_j(theta)=sqrt(d_j) exp(i(2j-m)theta) have inner product cos(theta-phi)^m and C=D^(1/2) Z D^(1/2). The specified real reflected rational T has strictly positive pivots and weighted lag identities, so A=T Hadamard C is positive definite even when Z is singular: T>=epsilon I implies A>=epsilon diag(C)>0 by the Schur theorem. The lag identities and vanishing lag one give a^*Aa=q identically. Thus metric Cauchy yields the weighted total sensitivity S<=tr(C A^-1). The individual norm ratio is bounded by the total sensitivity because each row's supporting functional contributes an admissible denominator direction.

Put delta_ij=1/T_ij-(d_i+d_j)/(2c), including delta_ii=0. Entrywise C=(DA+AD)/(2c)+delta Hadamard A. Since tr D=1, the target polynomial is exactly minus the derivative at t=0 of det[(A+t(delta Hadamard A))/c]. This is also the author's normalized B-polynomial, since A=D^(1/2) B D^(1/2), det(A/c)=det(B)/det(B_0). In a permutation term the radicals cancel, yielding the rational coefficient -sign(perm) times the product of T_ij d_i/c over moved indices times the sum of delta_ij over those indices. Terms moving by lag one and their derivatives vanish identically. This independently checks the sign and normalization.

For each frequency w the Toeplitz Gram is a congruence P^* Z P, with columns m e_i where wt(m)=w+i. Its entries conj(m) z_(i-j) n have frequency zero. Pure blocks are rank-one Gram matrices; disk blocks multiply such matrices by 1-|z_h|^2>=0, a principal-minor consequence of Z>=0. A real symmetric positive Gram coefficient matrix therefore gives nonnegative trace pairing. Conjugate-orbit aggregation is legitimate because both target and full symmetric Gram sums have exactly equal coefficients on each conjugate pair. The independent program checks all target support is present and all full coefficient identities including zero rows; no frequency-sign or phase assumption is needed.

Positive definite coefficient matrices imply strictness whenever any z_h, h>=2, is nonzero: its degree-one monomial appears in a Toeplitz block whose diagonal entry is |z_h|^2. Conversely for Z=I, q=c and each row reaches its individual maximum at its own direction, giving S=1/c. Thus ellipsoidal radial moment iff sensitivity equality, with no restriction on support size. To pass to the norm, minimize the continuous maximum dual evaluation over the compact convex hull of degree-2m moment tensors of norm-unit vectors. The minimum is attained, and Caratheodory supplies a finite test family. In equality, the rowwise supporting-functional inequalities and radial moment force the dual ball inside the Euclidean disk of the corresponding scale, with each row having a radial dual contact. Hence the primal inscribed ellipse has normalized contact directions supporting a positive weighted 2m-design; conversely such contacts and their weights yield the sharp ratio. This also proves attainment by Euclidean planes.

## Independent exact replay

[Independent unified checker](../sims/planar_sos_independent28.py), exact blob `342d5a621b8dbc95b15b55957389f4179bda1ceb`, rebuilds the two metric tables from their reflected representatives, constructs the determinant derivative independently from A, and re-expands every corrected Gram entry. Candidate generation is by floating-point Douglas–Rachford projection; the proof checks no numerical eigenvalue. The correction distributes exact coefficient residuals over base entries. Symmetry and strict positive row diagonal dominance of the rational residual Q-LL^T are checked directly. The second runs read only the fixed integer Q,L certificate and perform exact rational checks. Assertions enabled.

```sh
OPENBLAS_NUM_THREADS=1 python sims/planar_sos_independent28.py 6 --write cert12.json
OPENBLAS_NUM_THREADS=1 python sims/planar_sos_independent28.py 6 --read cert12.json
OPENBLAS_NUM_THREADS=1 python sims/planar_sos_independent28.py 7 --write cert14.json
OPENBLAS_NUM_THREADS=1 python sims/planar_sos_independent28.py 7 --read cert14.json
```

| p | Nonzero target monomials | Orbit equations incl. zeros | Blocks | Exact positive rows | Generation | Fixed replay |
|---:|---:|---:|---:|---:|---|---|
| 12 | 280 | 313 | 22 | 1043 | PASS, iteration 100 | PASS |
| 14 | 1340 | 1615 | 186 | 4176 | PASS, iteration 900 | PASS |

p12 min exact residual row gap, displayed as float only after the positive test: 4.993886370393147e-7. p14: 4.991959585383672e-9. Generated certificate SHA256s: p12 `69ce5469936797c595b19034e70bd02bf0217c7d8e687fe9ff6110d800a78029` (1,051,898 bytes), p14 `8f0f89e49d8191eac2769467592f57d4bef17c1f4aa62741c039981f955b793d` (4,941,796 bytes). The p14 output is byte-identical to the author run; the p12 uses the earlier affine-screen stopping criterion and yields a distinct valid certificate. Reproducible constructor retained rather than large machine-dependent JSON.

The rigorous new nonlocal p16 advance requested by #3399 is the separate [all-order forest-lag and fourth-design p16/p18 theorem](planar-all-even-agent28.md) (`757cb67fb42f191ee59807a648b422e325a33e8c`), not an unrestricted solution. Agent15's full p16 SOS route was separately pursued. Global unrestricted p>=16 remains unresolved at this checkpoint, and scoped external priority for companions and the original Gordon HOLD are unchanged.
