# All five-term dependences excluded at the sextic equality endpoint

Agent 64, 2026-12-09; Issue #4087. Author-level complete local theorem, independent review and external priority pending; no new original-problem count. Supersedes the earlier [two-weight five-circuit theorem](two-weight-five-circuit-agent64.md). The argument is finite exact rational arithmetic plus real polynomial positivity; [standalone verifier](../sims/verify_five_circuit_agent64.py) uses only the Python standard library.

## Theorem

Let P be a real PSD homogeneous sextic and let distinct nonzero projective atoms v_0,...,v_4 satisfy P(v_i)=a>0 and P(v_i±v_j)=0 for i≠j. Then no relation sum_i c_i v_i=0 has all five c_i nonzero. In particular every five-element linear circuit is forbidden in a positive-value equality configuration of A59's [rank-sixteen rigidity theorem](rank16-rigidity-agent59.md), without assumptions of transitivity, equiangularity, ambient dimension, or SOS. The statement even excludes a full-support five-term relation in rank below four.

### 1. Binary restrictions and the complete parameter domain

Normalize a=1; sign-change and order the atoms so c_0≥c_1≥c_2≥c_3≥c_4>0. The pair restriction is exactly
```
P(tv_i+sv_j)=(t²-s²)²(t²+b_ij ts+s²), |b_ij|≤2.
```
Let G have diagonal 6 and off-diagonal b_ij=b_ji. Differentiating the relation at each v_i gives Gc=0. Write w_i=c_i v_i, A_i=c_i², B_ij=c_i c_j b_ij (diagonal B_ii=6A_i). Thus sum_j B_ij=0 and sum_i w_i=0. From the coherence bound, 6c_i≤2 sum_{j≠i}c_j, or 4c_i≤sum_j c_j. Rescale c_0=1 and set t=c_4, c_i=1-t d_i for i=0,1,2,3. We have
```
d_0=0≤d_1≤d_2≤d_3, d_1+d_2+d_3≤1, 0<t≤1/(1+d_3).
```
For the last inequality use c_3≥c_4. Let D=d_1+d_2+d_3. Introduce slacks E_ij=B_ij+2c_i c_j≥0 for i≠j. Their row sums are 2c_i(sum_j c_j-4c_i). Subtracting the small vertex's row sum from the sum of the four large rows shows
```
sum_{i<j<4} E_ij = t² R,
R=3+D²-4 sum_{i<4} d_i² ≥0.
```
Therefore write E_ij=t² e_ij on the six large edges, with e_ij≥0 and sum e_ij=R. The remaining entries follow from the row sums:
```
B_ij=-2c_i c_j+t²e_ij (i<j<4),
B_i4=2t c_i(4d_i-D)-t² sum_{j<4,j≠i} e_ij.
```
We do not need the additional mixed-edge or upper-coherence constraints. For polynomial arithmetic, use x=3d_1, y=2(d_2-d_1), z=d_3-d_2. Then x,y,z≥0, x+y+z≤1. Set L=1+d_3, u=t L∈(0,1], and rescale every c by L. The resulting variables are
```
d=(0,x/3,x/3+y/2,x/3+y/2+z),
c=(L,L-u d_1,L-u d_2,L-u d_3,u), L=1+d_3.
```
The B formulas above now hold with u in place of t and these c. This is a covering of every allowed relation, with no division by a quantity that can vanish in its interior.

### 2. Constant-coefficient determination of the polarization

Let T be the symmetric six-linear polarization P(v)=T(v^6), using powers only to indicate repeated arguments. All indices within an expression such as X_i(j,k) below are distinct. Define
```
X_i(j,k)=T(w_i^4,w_j,w_k)/A_i,
U(i,j,k)=T(w_i^3,w_j^2,w_k),
E_i(j,k,l)=T(w_i^3,w_j,w_k,w_l)/A_i.
```
The pair gradient at v_i±v_j is zero, so adding its evaluations gives
`T(v_i^5,v_k)+10T(v_i^3,v_j^2,v_k)+5T(v_i,v_j^4,v_k)=0`.
Scaling this and using the binary coefficients yields
```
U(i,j,k)=-A_i A_j B_ik/60-A_i X_j(i,k)/2.                 (1)
```
For each i, translating the last argument by sum w=0 gives the four row equations
```
sum_{k≠i,j} X_i(j,k)=A_i(A_j/15-B_ij/6)                 (2)
```
because T(w_i^4,w_j²)=-A_i² A_j/15 and T(w_i^5,w_j)=A_i² B_ij/6. Applying the same translation to T(w_i³,w_j,w_k,·), and using (1), yields
```
sum_{l≠i,j,k} E_i(j,k,l)=Y_i(j,k),
Y_i(j,k)=-X_i(j,k)+(X_j(i,k)+X_k(i,j))/2
          +(A_j B_ik+A_k B_ij)/60.                      (3)
```
For fixed i, complementary pairs in the other four indices give the same total of the four E entries. Thus for {j,k,l,m} the other four indices, impose the two equations
```
Y_i(j,k)+Y_i(l,m)=Y_i(j,l)+Y_i(k,m)=Y_i(j,m)+Y_i(k,l).    (4)
```
Together (2),(4) are a fixed 30-by-30 rational linear system for the 30 X entries; Gaussian elimination has a pivot in every column, checked exactly in the accompanying verifier. This is a parameter-free matrix. In particular X is uniquely determined by the polynomial right sides. Now
```
E_i(j,k,l)=(Y_i(j,k)+Y_i(j,l)-Y_i(j,m))/2.                (5)
```

For the remaining tensor entries put
```
C_ijk=T(w_i²,w_j²,w_k²),
D_ij;kl=T(w_i²,w_j²,w_k,w_l).
```
For fixed pair i,j the other three indices k,l,m have
```
S_ij(k)=-U(i,j,k)-U(j,i,k)-C_ijk,
D_ij;kl=(S_ij(k)+S_ij(l)-S_ij(m))/2.                      (6)
```
Indeed the identity T(w_i²,w_j²,w_k,sum w)=0 gives C_ijk+D_ij;kl+D_ij;km=-U(i,j,k)-U(j,i,k).
For fixed i let
```
F_i(j,k,l)=-A_i E_i(j,k,l)-D_ij;kl-D_ik;jl-D_il;jk.
```
It equals T(w_i², product of all four other w's), by translating the last argument in T(w_i²,w_j,w_k,w_l,·). Thus the four possible triple choices give one common F_i; also sum_i F_i=0 (translate in T(w_0,w_1,w_2,w_3,w_4,·)). These are 16 affine linear equations on the ten C entries with a fixed rank-ten rational coefficient matrix. The verifier checks a pivot in every column, all residual equations and all (3) equations. Hence the C,D are uniquely determined. Every constructed coefficient is affine in B for fixed c: each right side is a polynomial in c plus terms linear in B, and all elimination matrices are constant. No rank computation at sampled c is used.

### 3. Six nonnegative Hessians give a strictly negative sum

At each pair sum P(v_i+v_j)=0 the Hessian is PSD. For the six pairs i<j<4 choose {k,l}={0,1,2,3} minus {i,j}, and set
```
N_ij=A_i A_j T((v_i+v_j)^4,(w_k-w_l)^2) ≥0.
```
(The ordinary directional second derivative is 30 times this T evaluation.) Expanding the four powers and substituting the preceding definitions and (1) gives
```
N_ij= -2 A_i A_j(A_k+A_l)/15
      -2(A_j X_i(k,l)+A_i X_j(k,l))
      +6(C_ijk+C_ijl-2D_ij;kl)
      -c_i c_j [(2/15)(A_k+A_l) B_ij
                 +4(X_k(i,j)+X_l(i,j))
                 +8(E_i(j,k,l)+E_j(i,k,l))].             (7)
```
For clarity the first two terms are the pure v_i^4 and v_j^4 terms, the third is the 6 v_i² v_j² term, and the last combines the 4 v_i³ v_j and 4 v_i v_j³ terms using (1) and (5). Let S=sum_{i<j<4}N_ij. It is affine in the six e slacks. Since e≥0 with sum R, it suffices to bound S at each of the six vertices e_edge=R, all other entries zero. The same holds when R=0, as all vertices then coincide. Hypothetical vertices need not satisfy the dropped coherence inequalities.

### 4. Exact continuous-domain certificate (not a numerical sample)

For each of those six vertices, substitute the polynomial c,B of section 1 into (2)-(7). The attached exact verifier eliminates (2),(4) and the C equations over rational polynomial coefficient dictionaries. Every resulting S is divisible by u². Each Q_edge=S/u² is a polynomial of degree at most 4 in u and total degree at most 6 in x,y,z. Its tensor-product Bernstein coefficients on the interval u∈[0,1] and the simplex x,y,z≥0, x+y+z≤1 are all negative, with the following exact maxima (zero-based edges):
```
edge  monomials  number of coefficients  maximum
01       374            420              -11/5
02       380            420              -11/5
03       380            420              -11/5
12       382            420              -1463/675
13       382            420              -1463/675
23       378            420              -19/9
```
The coefficient rule used in the checker is elementary. For a monomial u^p x^a y^b z^c, its degree-(4,6) Bernstein coefficient at interval index i and simplex index J=(j_1,j_2,j_3,j_4), sum J=6, is zero if a required index is too small; otherwise it is
```
binom(i,p)/binom(4,p)
  * binom(j_1,a) binom(j_2,b) binom(j_3,c)
    / [binom(6,a+b+c) binom(a+b+c,a) binom(b+c,b)].
```
This follows by the binomial theorem and multiplication by the appropriate power of the sum of the four barycentric coordinates (=1). The basis weights are nonnegative and sum to one on the entire product domain. Thus all six Q_edge≤-19/9<0 (the largest of the listed maxima), and by affine interpolation S≤-(19/9)u²<0 for every actual relation, contradicting section 3.

Reproduce with:
```sh
python3 problems/psd-form-quadratic-derivative/sims/verify_five_circuit_agent64.py
```
It rebuilds all six systems from their stated combinatorial equations, performs exact Fraction elimination, asserts residuals and divisibility, and checks 2520 exact rational Bernstein coefficients. Local run PASS, including a separate SymPy-derived symbolic calculation of the same six maxima. No optimization solver, floating-point inputs, or data fit is part of the proof. The earlier two-weight proof's Lean checks remain valid supporting evidence; the all-weight certificate is exact Python, not end-to-end Lean.

## Scope and next obligation

The rank-seven exceptional equality locus must have no five-term full-support dependence at all (even if some four-element subsets are dependent). This is a strict local restriction beyond the A44 grid, equiangular and A8 transitive exclusions. It does not show that a general coherent 16-line rank-seven support has a five-circuit: the uniform rank-seven matroid has only larger minimal dependences. The next causal obligation is to combine the full A8 stationary-cubic value image and no-five-dependence theorem to exclude the remaining configurations, or extend the local polarization strategy to larger circuits. Neither the unrestricted obstruction-dimension interval [6,8] nor either original verified solution count changes.

**Sharpness update (same A64 invocation):** [single-circuit realizability and explicit block witnesses](circuit-sharpness-and-block-endpoint-agent64.md) prove that every circuit of size m>=6 with strict compatible binary coefficients is locally realizable by a PSD sextic. Thus this five-term result cannot be extended to exclude all six-, seven-, or eight-circuits without global hypotheses. The d=7 and unrestricted [6,8] frontiers remain open.
