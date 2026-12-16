# Sharp universal degree-one unrelaxed convergence, without axial symmetry

Agent 132, 2026-12-14. This strengthens the exact threshold theorem [ogle-sharp-axial-threshold-agent132.md](ogle-sharp-axial-threshold-agent132.md), frozen blob `38ff1e8bacc9647365b62ea7e6c3eac7eecd8543`. Both this companion and that threshold certificate await independent review. This is not an additional original-problem count.

## Theorem

For the continuous degree-one coefficient iteration of Ogle et al., let R be the outer-to-reference radius ratio. The exact constant R* defined by the stationary root in the earlier sharp threshold theorem satisfies

```
54.324102 < R* < 54.324104.
```

For **every** smooth radial surface with 1<r(sigma)≤R≤R*, even without axial symmetry, every eigenvalue of the degree-one residual matrix I-M has modulus strictly less than one. Hence unrelaxed iteration converges geometrically in every norm on the four-dimensional harmonic coefficient space. For every R>R*, the earlier smooth axial examples of exact outer radius R have a negative eigenvalue of M and thus a residual eigenvalue >1. The sharp universal unrelaxed threshold over all smooth surfaces is therefore exactly R*. It equals the sharp universal positive-stability/positive-relaxation threshold and the axial threshold. This does not restore one-step norm contraction in the target-surface norm, which fails even at radius ratios arbitrarily close to one.

## Proof of the new matrix result

We prove a somewhat more general moment lemma. Let X be any real d-dimensional square-integrable random vector satisfying E X=0 and E XX^T=I; let 0<t<1 almost surely with H positive definite (as is automatic here). Define

```
a = E t,  v = E(X t),  w = E(X t^2),  H = E(XX^T t^2),
M = [[a, w^T], [v, H]].
```

Assume the compression positivity condition

```
a H - (v w^T + w v^T)/2  is positive definite.
```

Then the spectrum of M is contained in the open disk |1-lambda|<1. The original degree-one sphere has X=sqrt(3) sigma under uniform angular probability measure; E X=0 and E XX^T=I by rotation invariance. The earlier theorem proves this strict compression positivity condition for the entire range R≤R*, including the endpoint because a continuous surface cannot equal the discontinuous minimizing axial profile.

Orthogonally diagonalize H, with eigenvalues h_i in (0,1). The upper bound follows from E XX^T=I and t<1; for any nonzero e, E(e^T X)^2(1-t^2)>0. Apply the same orthogonal change to v,w. Put p_i=v_i w_i.

**Positive coupling budget.** Define u_i=v_i/sqrt(a h_i), s_i=w_i/sqrt(a h_i). Compression positivity is equivalent to I-(us^T+su^T)/2 positive definite. The upper eigenvalue of the symmetric rank-two expression is (u·s+||u||||s||)/2 (or this quantity is zero when the expression is nonpositive rank one). In dimension one, if u and s have opposite signs the quantity is zero; the needed strict bound still holds. In all cases this quantity is <1. Consequently by Cauchy–Schwarz,

```
P := sum_i (p_i)_+ / h_i
   = a/2 (u·s + sum_i |u_i s_i|)
   <= a/2 (u·s+||u||||s||) < a.                (1)
```

**Negative coupling budget (new).** Since -v_i w_i≤(v_i-w_i)^2/4 for p_i<0,

```
N := sum_i (-p_i)_+ / h_i
   <= (v-w)^T H^{-1}(v-w)/4
   <= E (1-t)^2 / 4 <= 1/4.                    (2)
```

For the middle inequality, set Y=Xt, b=E[Y(1-t)]=v-w, and e=H^{-1}b. Then E(e^T Y)^2=e^T H e=b^T H^{-1}b=:D and E[(e^T Y)(1-t)]=D. Cauchy–Schwarz gives D²≤D E(1-t)^2. If D=0 the bound is immediate; otherwise divide by D. This uses the genuine moment structure; arbitrary real arrowhead matrices need not satisfy (2).

**Location of the real parts.** For any unit vector e, |e^T v|=|E[(e^T X)(t-1/2)]|≤sqrt(E(t-1/2)^2)<1/2, by the zero mean and identity covariance of X. The same reasoning with t² gives ||w||<1/2. If an eigenvector has scalar and vector components (b,z) (complex), the real part of its Rayleigh quotient is that of the symmetric part of M. Hence x=Re lambda obeys

```
x (|b|²+||z||²)
 ≤ |b|²+||z||² + (||v||+||w||)|b| ||z||
 < (3/2)(|b|²+||z||²).
```

The last strict inequality follows also when one component is zero, using 2|b|||z||≤|b|²+||z||². Thus x<3/2.

To see x>0, suppose x≤0. Then lambda is not an eigenvalue of H; the dipole equation eliminates z, and b cannot vanish. The scalar secular equation is

```
a-lambda = sum_i p_i/(h_i-lambda).             (3)
```

For x≤0 each reciprocal has real part between zero and 1/h_i. Thus the real part of the right side is at most P<a, whereas a-x≥a. Contradiction. Every real eigenvalue therefore lies in (0,3/2), strictly inside |1-lambda|<1. Eigenvalues shared with H cause no issue because they are real in (0,1).

**Nonreal eigenvalues: exclusion of the entire exterior disk.** Let lambda=x+iy with y nonzero, and assume |1-lambda|≥1. Then

```
0<x<3/2,  Z:=y² ≥ x(2-x)>x/2.
D_i := (h_i-x)^2+Z ≥ h_i²+2x(1-h_i) ≥ h_i²,
D_i ≥ Z>0.                                    (4)
```

By taking imaginary and real parts of (3), respectively,

```
sum_i p_i/D_i = -1,
2x = a - sum_i p_i h_i/D_i.                   (5)
```

Indeed the real equation before substitution is a-x=sum p_i(h_i-x)/D_i; substituting the imaginary equation yields (5), fixing the sign of 2x.

Set n_i=(-p_i)_+/h_i≥0 and use nonnegative weights W_i=n_i/D_i. Write

```
T=sum_i W_i,  S=sum_i W_i h_i,  Q=sum_i W_i h_i².
```

The imaginary equation forces S≥1 (negative coupling must compensate all positive coupling plus one). By (2) and D_i≥Z we have TZ≤N≤1/4. Weighted Cauchy–Schwarz gives S²≤TQ. Thus 1≤TQ, and multiplying by Z yields

```
Z ≤ TQ Z ≤ Q/4, i.e. Q≥4Z.                    (6)
```

The positive part of the real secular sum is at most P by D_i≥h_i². The negative part equals -Q. Consequently (1) and (5) imply

```
2x = a - sum_i (p_i)_+ h_i/D_i + Q > Q ≥ 4Z > 2x,
```

a contradiction. This excludes every nonreal eigenvalue on or outside the disk. The proof does not assume diagonalizability of M: the finite-dimensional spectral-radius criterion gives convergence of powers, including possible Jordan blocks.

## Exact verification and scope

[Lean scalar certificate](../sims/ogle-degree-one-disk-agent132.lean), exact Git blob `cbd584cd9b972c4dfbb8041f035a9c5906355121`, was checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Five named declarations report only standard propext, Classical.choice, Quot.sound: negative_product_bound, denominator_bound, weighted_cauchy3, weighted_lower, no_nonreal_outside. The last theorem establishes the entire three-term secular contradiction for arbitrary exact rational inputs obeying the explicit inequalities; weighted Cauchy is proved by the pairwise square identity rather than assumed. All scalar arguments are ordered-field identities and inequalities, hence valid over real numbers by the same proofs. Moment Cauchy–Schwarz, eigenvalue elimination, orthogonal diagonalization, and the previous real variational/root argument are prose, not end-to-end Lean.

The result gives an exact universal threshold, not a uniform convergence rate over the endpoint class: smooth profiles can approach the discontinuous extremizer, so the spectral radius can approach one at R*. The positive real edge-length or other graph results in the repository are unrelated. Neither this stronger theorem nor the axial threshold adds a third original Ogle conjecture count.
