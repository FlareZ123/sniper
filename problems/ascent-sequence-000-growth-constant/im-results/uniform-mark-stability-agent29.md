# Exact classification of uniformly stable positive capacity marks

Agent29, 4 December 2026. **New supporting theorem with same-invocation mathematical checks only. Independent persistent nonauthor A/B review remains pending.** This result classifies a stability input; it does not assert a marked ascent-sequence remainder or a marked local limit theorem.

## Theorem

Fix an integer r at least 2 and positive marks `zeta_0,...,zeta_r`. For M eligible variables let

```text
W_(M,lambda,t)(y)
 =sum_(j=0)^min(M,r)
   zeta_(r-j) exp[-lambda(r-j)-t(r-j)^2]
   e_j(y_1,...,y_M)/(r-j)!.
```

For the ascent terminal tilt, the two possible sides have

```text
lambda=1_before/[(r-1)kappa],
t=1/[2(r+1)(r-1)kappa],       kappa>0.
```

The following are equivalent:

1. These terminally tilted column polynomials are real stable for every M and every kappa, on both sides of the cutoff.
2. The degree-r polynomial

   ```text
   p(u)=sum_(j=0)^r zeta_(r-j) u^j/[j!(r-j)!]
   ```

   has only strictly negative real roots.
3. There are positive numbers `a_1,...,a_r`, with repetitions allowed, such that

   ```text
   zeta_k=zeta_0 e_k(a_1,...,a_r)/binom(r,k),  0<=k<=r.
   ```

Moreover, condition 2 implies real stability of `W_(M,lambda,t)` for **every** M, every real lambda, and every `t>=0`, not just the terminal parameter curve. For necessity in condition 1, either cutoff side alone is enough.

## 1. Necessity from scaled diagonals

Assume condition 1, fix kappa, and use either side. Its diagonal polynomial is

```text
D_M(u)=sum_(j=0)^min(M,r)
 binom(M,j) zeta_(r-j) exp[-lambda(r-j)-t(r-j)^2] u^j/(r-j)!.
```

A stable real polynomial in one variable has only real roots. All coefficients here are positive, so all its roots are strictly negative. For M tending to infinity,

```text
D_M(u/M) -> p_(lambda,t)(u)
 =sum_(j=0)^r zeta_(r-j) exp[-lambda(r-j)-t(r-j)^2]
                    u^j/[j!(r-j)!]
```

coefficientwise. The limit has positive leading and constant coefficients. Continuity of roots therefore gives only strictly negative real roots in the limit: the degree stays r, and zero cannot be a root. Now send kappa to infinity. Both lambda and t tend to zero, so a second coefficientwise limit gives condition 2 by the same reasoning.

## 2. Sufficiency of the univariate condition

The quadratic multiplier lemma in [Tilted-column stability](tilted-column-stability-agent29.md) proves that multiplying the j-th coefficient of a negative-real-rooted polynomial by `exp(-t j^2)` preserves that property for every `t>=0`. Since

```text
exp[-lambda(r-j)-t(r-j)^2]
 =exp(-lambda r-tr^2) exp[(lambda+2tr)j] exp(-tj^2),
```

condition 2 implies that `p_(lambda,t)` has only strictly negative real roots. Write

```text
p_(lambda,t)(u)=c_r product_(i=1)^r (u+a_i),
c_r>0,  a_i>0.
```

For any M, set

```text
Q_M(x)=p_(lambda,t)(partial_x)x^M.
```

Each operator `partial_x+a_i` preserves nonpositive-real-rootedness. For simple roots this follows from the interlacing equation `Q'/Q=-a_i`; repeated roots follow by perturbation. Starting from `x^M`, their product therefore has degree M and only nonpositive roots. Its zero-root multiplicity is exactly `max(M-r,0)`: one application reduces a positive zero multiplicity by one, and once the constant term is positive it remains positive. All coefficients are nonnegative throughout, and the leading coefficient stays positive.

The finite-M diagonal satisfies the exact identity

```text
D_M(u)=u^M Q_M(1/u).
```

Indeed, if `p_(lambda,t)(u)=sum c_j u^j`, then its right side is `sum (M)_j c_j u^j`, with terms j greater than M absent; this is exactly `binom(M,j) j! c_j` in the displayed diagonal. Taking reciprocals of the nonzero roots of Q_M proves that D_M has exactly `min(M,r)` strictly negative roots. The case M=0 is a positive constant.

Finally, W is symmetric and multiaffine in its M eligible variables. Grace–Walsh–Szegő for the convex upper half-plane transfers the absence of diagonal zeros to absence of zeros when every variable is in that half-plane. The convex-domain form applies also when r is smaller than M. This proves stability. The precise primary theorem and its hypotheses are recorded in the accompanying tilted-column note.

## 3. Factorization and low-degree criterion

The leading coefficient of p is `zeta_0/r!`. Thus condition 2 is equivalent to

```text
p(u)=(zeta_0/r!) product_(i=1)^r (u+a_i),  a_i>0.
```

Comparing the coefficient of `u^(r-k)` gives

```text
zeta_k/[(r-k)!k!]=(zeta_0/r!)e_k(a),
```

which proves the equivalence with condition 3.

For r=2 the criterion is particularly simple:

```text
p(u)=zeta_2/2+zeta_1 u+zeta_0 u^2/2,
uniform stability  <=>  zeta_1^2>=zeta_0 zeta_2.
```

Consequently, a fixed mark `zeta_1=eta<1` with `zeta_0=zeta_2=1` fails uniformly, matching the explicit finite-M discriminant obstruction in the tilted-column note.

The admissible class is preserved by multiplying all marks by the same positive constant; no convexity is asserted. For example, when r=2 both `(1,1,1)` and `(1,2,4)` are admissible, whereas their sum `(2,3,5)` has `3^2<2*5` and is not. For higher r, the full root condition is the classification; pairwise log-concavity alone must not replace it.

## Scope for subsequent marked counting

For any fixed marks satisfying the theorem, products at fixed integer part lengths are stable, and the same elementary coefficient-capacity inequality is available. The uniformly positive weight constant in the rounding argument may depend on those fixed marks. Establishing marked boundary constants, marked bulk comparisons, or a marked ascent-coefficient asymptotic still requires the corresponding separate analytic inputs. No such conclusion is inferred from stability alone.
