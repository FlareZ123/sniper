# Uniform balanced cubic arithmetic and complete exclusion through ratio numerator twenty

Agent 63, 14 December 2026. Author-level symbolic companion to the balanced cubic cone investigations. This proves an exact arithmetic obstruction uniformly over all rational unequal degree ratios and completely excludes every reduced numerator at most twenty. It does not assert unrestricted cone rigidity or an empty survivor list at every ratio.

## Theorem

Let `r>s>=1` be coprime integers and put `kappa=1` if `r` is even and `kappa=2` otherwise. Consider the balanced two-degree cone profiles

    u=kappa r^2 z,  p=kappa r s z,  v0=kappa s^2 z,
    X=Y=u+4,  a=b=p-1,
    d=kappa r(r+s)z,  e=kappa s(r+s)z,                 (1)

with integer `z>=1` and chosen class complement cubic. Every one of the eleven ordinary cubic-pole nonresonance conditions holds over `Q[z]`, for every such pair `(r,s)`. There are **no exceptional rational ratios**.

Consequently, for each fixed ratio `d/e=r/s`, the ordinary augmented-pole method produces an exact finite divisor list with no imposed bound on `z`, either class order, or full degree. A universal simple version is the fourth-power cap below. The sharper valuation-by-valuation cap remains available for computations.

There is also an explicit uniform prime-support restriction. Define

    A2=2r^2+3rs+3s^2,
    B2=7s^2+7rs-6r^2,
    C3=2r^3+13r^2s+26rs^2+11s^3,
    D2=r^2+2rs+5s^2,
    E5=9s^5+58s^4r+74s^3r^2-36s^2r^3-35sr^4-6r^5,
    F4=7s^4+20s^3r-s^2r^2-8sr^3-2r^4.

Every prime dividing the positive opposite-spoke denominator

    J_rs(z)=2 kappa^2 r^2 s(r+s)z^2
             +kappa[7s(r+s)-2r^2]z-8                 (2)

must divide

    H=2rs(r+s)(r+7s) A2 B2 C3 D2 E5 F4.              (3)

All factors in (3) are nonzero. Using the established odd-prime triangle-symmetry improvement, `F4` can be omitted from (3): its only remaining possible role is at prime 2, already included. The raw denominator (2) and the reduced denominator differ only by a positive constant divisor of 8, so the support statement applies to both.

## 1. Balanced parametrization and scalar model

The balanced class sizes force `a=b=p-1` and the equitable reciprocal identity is `u v0=p^2`. The inherited class-connectedness and all-order cycle exclusions make the opposite complement degree at least three. Degree three would give `u=v0` and equal full degrees, contrary to the two-degree hypothesis. Therefore its degree is at least four, and the chosen cubic class has `u>v0`. Write the coprime square ratio as `u/v0=(r/s)^2`. Unique factorization gives `u=h r^2,p=h r s,v0=h s^2`. A cubic complement has even order `X=u+4`, so `u` is even. This is exactly (1) with `h=kappa z`. Thus the analysis covers every balanced cubic profile, rather than a sampled list of rays; without invoking the inherited cycle exclusion, the theorem remains valid in the explicitly stated `u>v0` orientation.

For symbolic work use independent variables `q=s/r` and `u`, with `0<q<1`, and set

    B=1+q, A=qB, X=Y=u+4, p=qu, v0=q^2u,
    d=Bu, e=Au, t=1/[2(u+4)], w=1/(Bu), wo=1/(Au),
    h=1/2, eta=2/(B^2u).

The conductances and Green scalars are the usual exact ones:

    Gi=1/(1-t-w), Go=1/(1-t-wo),
    ci=1/(1-2w), co=1/(1-2wo), c=1/(1-w-wo),
    A0=(1-2t)t/(1+eta),
    U=A0+(w-t)^2,
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    Q=(1-t-w)[1/2+w/(2(1-t))],
    W=A0+(wo-t)^2,
    Lambda=Gi+(u+1)ci+(p-1)c.

In this balanced model `(p-1)c=qu` identically. Define

    J=2Au^2+(7A-2)u-8,
    Ji=2Bu^2+(7B-2)u-8,
    M=B^2u+2.

Then `Go=2Au(u+4)/J`. Substitution `q=s/r,u=kappa r^2z` gives (2). The reduced polynomial denominator has no nonconstant cancellation, by the first nonresonance below.

## 2. Explicit polynomials and all eleven resultants

Use the following polynomial representatives. They need not be reduced after specialization: proving them coprime to `J` also proves every reduced factor coprime to `J`.

    Gn=2Au(u+4),
    dc=qu-1, dco=Au-2, nci=Bu, dci=Bu-2,
    dU=dD=4B^2u^2(u+4)^2 M,
    dQ=4B^2u^2(u+4)(2u+7),
    nW=2q^2B^4u^3(u+3)+[(2-A)u+8]^2 M,
    nL=u{2B(u+4)(Bu-2)+(B^2u+1-q)Ji},
    nLc=u{2B(u+4)(Bu-2)+(B^2u-2q)Ji}.

Here `nW`, `nL`, and `nLc` are numerators of `W`, `Lambda`, and `Lambda-ci`, respectively; the shared denominator for the latter two is `Ji(Bu-2)`. Define

    T2=3q^2+3q+2,   T3=11q^3+26q^2+13q+2,
    V2=5q^2+2q+1,
    P2=7q^2+7q-6,
    P4=7q^4+20q^3-q^2-8q-2,
    P5=9q^5+58q^4+74q^3-36q^2-35q-6.

The exact resultants with respect to `u` are:

| Polynomial `f` | `Res_u(J,f)` |
|---|---|
| `Gn` | `-128 q^3 B^3` |
| `dc` | `q^2(7q+1)` |
| `dco` | `2qB T2` |
| `nci` | `-8B^2` |
| `dci` | `2B P2` |
| `dU` | `-32768 q^2 B^7 T3` |
| `dD` | `-32768 q^2 B^7 T3` |
| `dQ` | `-16384 q B^5` |
| `nW` | `2048 q^4 B^4 T2 V2` |
| `nL` | `-256 B^3 P5` |
| `nLc` | `-1024 B^3 P4` |

These are identities over `Z[q]`, obtained from the explicitly given polynomials, not values sampled at selected ratios. The companion script reconstructs the original scalars and verifies both the representatives and every resultant identity.

All displayed factors except `P2,P4,P5` are strictly positive or manifestly nonzero for `q>0`. The three remaining polynomials have no rational roots in `(0,1)`:

* The discriminant of `P2` is `217`, strictly between `14^2` and `15^2`.
* By the rational-root theorem, the only possible roots of `P4` in `(0,1)` are `1/7,2/7`. Their values are `-152/49,-1322/343`.
* The only possible roots of `P5` in `(0,1)` are `1/9,2/9,1/3,2/3`. Their values are `-67072/6561,-31924/2187,-1472/81,-872/81`.

Thus all eleven resultants are nonzero for every rational `q` in the required interval. Specialization to a fixed `(r,s)` and invertible rational rescaling `u=kappa r^2z` preserves coprimality. This proves the nonresonance theorem.

### A direct explanation of the two potentially difficult numerator factors

At a root of `J`, the exact pole identity gives `Gi=qBu/(1-q)`. Substitution therefore gives

    Lambda = u[B^2u+1-4q-q^2]/[(1-q)(Bu-2)],
    Lambda-ci = u[B^2u-4q]/[(1-q)(Bu-2)].

The relevant linear roots are `(q^2+4q-1)/B^2` and `4q/B^2`; substituting them in `J` gives, respectively, `P5/B^3` and `4P4/B^3`. Also `J-qJi=-2(1-q)(u+4)`, so no denominator `Ji` is lost at a root of `J`.

For `W`, reduction at the same pole gives

    W=(u+3)[(1+3q)u+4+10q]/[q(u+4)^2 M].

Its candidate zero `u=-3` has `J(-3)=-3A-2<0`. For the other candidate root `u=-(4+10q)/(1+3q)`, multiplication by `(1+3q)^2` gives `-2q^2(1+2q+5q^2)<0`. This explains directly why the `W` nonresonance holds even for real positive `q`.

## 3. Exact divisor cap and finiteness

Fix `(r,s)`, substitute into all rational functions, and reduce them to integer polynomial numerator/denominator form in `z`. By Section 2, each polynomial in the eleven-entry pole list is coprime to the positive-leading denominator `J_reduced`. Choose any positive integer Bezout constants

    A_i J_reduced+B_i f_i=C_i,  A_i,B_i in Z[z], C_i>0.

They can be computed by extended Euclid with cleared denominators, or chosen as absolute nonzero integer resultants. Let `L=lcm_i C_i`.

**Universal fourth-power cap:** every actual profile satisfies

    J_reduced(z) divides L^4.                          (4)

Indeed fix a prime and put `t=nu(L)`. Every individual constant valuation is at most `t`. In the cubic cap notation, `g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*,l_a,l_b<=t`. Hence `K,R_*,C_*<=t`, and the ordinary cap is at most

    max(t,2t,4t,t+floor((t+5t)/2))=4t.

This is the same augmented local-pole proof as in the complete half-density ray, using the conservative `C=max(alpha,lambda,mu)` at every prime. It does not require the odd-prime improvement. A prime outside `L` therefore has cap zero, and (4) follows. The sharper individual-valuation cap can be much smaller than `L^4`.

The polynomial `J_reduced(z)` is positive and strictly increasing for integers `z>=1`. To see this before its constant normalization, put `E=kappa s(r+s)>=3`; the raw leading coefficient is `2kappa r^2 E`, its linear coefficient is `7E-2kappa r^2`, and its constant is `-8`. Thus

    J_rs(1)=2kappa r^2(E-1)+7E-8>0,
    J_rs'(1)=2kappa r^2(2E-1)+7E>0.

It follows from (4) that only finitely many `z` survive, effectively found by exact divisor enumeration and solving a quadratic. This is an all-order theorem at every rational ratio, not a finite-ratio experiment.

## 4. Explicit allowed prime support

The displayed resultant table gives (3) directly after homogenizing `q=s/r`. Substitution `u=kappa r^2z`, clearing coefficient denominators, and normalizing the raw fraction can introduce only primes dividing `2r`; these are already in (3). Equivalently, for a prime outside (3), both substitutions are invertible modulo that prime and every displayed resultant is a unit. The ordinary cubic pole cap is then zero.

At odd primes the improved cubic bound ignores `mu=nu(Lambda-ci)`. Therefore the `nLc` resultant, and hence `F4`, may be dropped from odd-prime support. At prime 2 the ordinary bound still gives a finite exponent because the `P4` nonresonance has already been proved. This proves the stated stronger support restriction with `F4` removed.

For `r=2,s=1`, these factors specialize to the familiar support: `B2=-3`, `A2=17`, `C3=131`, `D2=13`, `E5=-619`, `F4=-53`, and `r+7s=9`. Thus the uniform theorem recovers the complete half-density ray's arithmetic starting point and explains its prime list structurally.

## 5. Complete all-order exclusion through reduced numerator twenty

**Theorem B.** Every remaining balanced cubic locally uniform two-degree cone has reduced full-degree ratio `d/e=r/s` with `r>=21`. For each of the 127 coprime pairs `2<=r<=20,1<=s<r`, the entire ray (1) is impossible at every `z>=1`.

The exact arithmetic checker reconstructs the rational scalars, verifies 1,397 integer Bezout identities and their factorizations, and applies the individual-valuation cap, using the odd-prime triangle-symmetry improvement already proved in the [complete half-density manuscript](q1-cone-half-shift-agent63.md). It tests all **73,639,464 divisors** of the resulting caps, with exact integer square roots and congruences. This leaves exactly **29 positive integer ray parameters**, listed below. No numerical degree or order cutoff is imposed.

| r | s | Remaining z after the divisor cap |
|---:|---:|---|
| 2 | 1 | 8 |
| 3 | 1 | 1, 4 |
| 3 | 2 | 1, 7, 103 |
| 4 | 1 | 2, 16 |
| 4 | 3 | 96 |
| 5 | 1 | 3 |
| 5 | 2 | 1, 3 |
| 5 | 4 | 2 |
| 6 | 1 | 3, 8, 12 |
| 7 | 5 | 17 |
| 8 | 1 | 3 |
| 8 | 5 | 56 |
| 9 | 1 | 1 |
| 13 | 6 | 1 |
| 14 | 1 | 6 |
| 15 | 13 | 43 |
| 17 | 4 | 1 |
| 17 | 14 | 6 |
| 18 | 11 | 8 |
| 19 | 5 | 1 |
| 19 | 12 | 42 |
| 19 | 14 | 1 |

The ordinary characteristic-two or improved odd-prime gate excludes 27 entries. Each exact gate records the opposite-spoke valuation, perturbation threshold, lower inverse valuation, and the contradictory prescribed occupied-edge valuation. The two remaining entries have the following exact exclusions.

At `(r,s,z)=(3,1,1)`, put `A=Q-XU`, `Z=D-U-A`, `L=Gi+X ci+a c`, `H=Go+b c+2v0 co`, `ds=1/L-A`, `sw=Z-3ci/L^2`, and `K=c^2/(H L^2)`. The signed local spectral inequality in [A73](q1-cone-cubic-crossdensity-agent73.md), source blob `550826d69ff36465f91c4f98f02b172f61aaf6a8`, requires

    (1-39/(10X))ds+(1-39b/(10X))Ka <=17sw/40.

The exact left-minus-right margin is

    65554774904909/781752282675598080 >0,

so this profile is impossible. The other entry is `(r,s,z)=(5,2,1)`, already covered by the complete all-order [two-fifths ray theorem](q1-cone-cross-cap-refinement-agent63.md), source blob `2f22a17708ca365f626bc4fb43d70f9f90cbccf2`. That established theorem is used directly; its earlier bounded prefix is not rerun or relabeled as new work. These exclusions prove Theorem B.

### Exact reproducibility

Run the two complementary checkers from the dossier `sims` directory:

    python3 cone_balanced_cubic_nonresonance63.py
    python3 cone_balanced_cubic63.py --json cone-balanced-cubic63-output.json

The first reconstructs the original scalars and all eleven generic resultant identities over `Z[q]`, verifies the complete rational-root candidate lists, and checks the low-degree pole substitutions. It has no ratio cutoff. The second imports the exact rational-polynomial core from `cone_half_ray_complete63.py`, reconstructs every numerator/denominator and Bezout identity, and exhausts all divisors for the 127 pairs. SymPy factorization is used only to discover candidate prime factors; multiplication verifies each factorization and **complete trial division proves all 388 distinct primes**, the largest 39,168,403. Thus no probable-prime assumption or floating-point sign/square test enters the certificate. Its [structured output](../sims/cone-balanced-cubic63-output.json) records every cap, all identities, all 29 surviving parameters and all exclusions. The source hash is recorded in that report.

The half-density special case has an additional direct standard-library proof and certificate in its own manuscript. This broader search improves its divisor cap by applying the odd-prime symmetry theorem before enumeration, so its smaller intermediate list is consistent with the earlier all-prime conservative cap.

## Scope and next obligation

This proves that no rational degree ratio hides an algebraic resonance and gives a uniform explicit arithmetic restriction. It justifies performing the same exact divisor method for any primitive ratio without a new symbolic gcd assumption. All finite survivors through numerator twenty are now excluded. Ratios with numerator at least twenty-one still require their finite arithmetic lists and structural gates, or a uniform theorem excluding all such lists. No claim is made that every ratio's finite list is empty, and no new original-problem solution is counted. Independent persistent review remains pending; within-invocation reconstructions are not independent acceptance.
