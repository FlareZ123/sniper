# The exceptional linear spoke pole: complete L(K5), b=4 exclusion

Agent 63, 14 December 2026. Author-level structural theorem; independent persistent review remains pending. This removes the sole shared-eta-pole exception needed by the all-fixed-cross-degree regular-line-graph finiteness theorem. It does not assert unrestricted cone rigidity or add an original-problem solution.

## Theorem

No noncomplete locally uniform two-degree cone has selected class complement `F=L(K5)` and opposite-to-selected cross degree `b=4`, at any opposite order. Together with the complete `b=1` and `b=2` theorems and a necessary congruence, this excludes `L(K5)` at every cross degree.

This proof keeps the pole shared by the prescribed Green entries. It uses the [dense underlying graph residue theorem](q1-cone-linegraph-global-residue-agent63.md), which excludes every nonzero symmetric supported leading residue for `r>=4,N<2r` in odd characteristic. Here `N=5,r=4`.

## 1. Scalar reduction and the shared pole

The selected class has `X=10`, complement degree `f=6`, internal base degree `u=3`, and `q=b+1=5`. Put `p=a+1` and `d=p+3`. The standard cone identities give

    Y=5(p-1)/2,  v0=5p/3,  e=5d/3,  s=X+Y=5d/2.

Thus `p` is an odd positive multiple of three. In a genuine two-class profile `p>=2`. Consequently

    J=d-1=p+2>1,  J is odd,  3 does not divide J.       (1)

The opposite spoke is `Go=d/(d-1)`, so its denominator is linear. The scalar `1+eta` also vanishes at `d=1`; the prescribed entries `U,D,W` have that same pole. The following exact rational expressions specify the complete ledger:

    Gi=5d/(5d-7),  Go=d/(d-1),
    ci=d/(d-2),  co=5d/(5d-6),  c=5d/(5d-8),
    U=(50d^2-75d+19)/(125d^2(d-1)),
    D=(175d^2-480d+329)/(125d^2(d-1)),
    W=(50d^2-115d+59)/(125d^2(d-1)),
    Q=(5d-7)(25d-28)/(5d^2(5d-2)),
    x=Lambda/ci=(25d^3-60d^2+20d+24)/((5d-7)(5d-8)).    (2)

These are reconstructed from the original conductance and Green definitions in the accompanying exact checker. At `d=1`, the numerators of `U,D,W` are `-6,24,-6`, and the numerator/denominator of `x` are `9,6`. No nonexistent polynomial nonresonance is assumed for `den(U)` or `den(D)`.

## 2. A prime divisor is impossible

By (1), choose any prime `ell>=5` dividing `J`, and put

    n=nu_ell(J)>=1,  epsilon=1 if ell=5 and 0 otherwise.

Because `d=1 mod ell`, every factor in (2) other than the displayed powers of five and `J` is a unit at this prime. In particular

    z0=nu(Go)=-n,
    alpha=nu(ci)=0,  gamma=nu(c)=epsilon,
    nu(co)=epsilon,
    m0=min(nu(U),nu(D),nu(Q))=-n-3epsilon,
    nu(W)=-n-3epsilon,
    nu(x)=0.                                         (3)

The opposite internal degree is `v0=5p/3`. Equation (1) and `d=1 mod ell` imply `nu(v0)=epsilon`, so

    r0=min(nu(4c+v0 co),nu(co))>=epsilon.              (4)

There is a strict opposite-spoke pole: `z0<r0`. The induced Schur perturbation has valuation at least

    e_star=2gamma-z0=n+2epsilon>alpha=0.

The dense residue theorem therefore gives every selected Green entry valuation at least `m0`. Its exact opposite-block transfer gives

    nu(W)>=-2z0+min(r0,2gamma+m0)
          >=2n+min(epsilon,-n-epsilon)
          =n-epsilon.                                (5)

But (3) gives `nu(W)=-n-3epsilon`, and

    (n-epsilon)-(-n-3epsilon)=2n+2epsilon>0.

This contradicts (5). Thus `J>1` has no prime divisor, proving the theorem. The argument covers all full degrees and opposite orders with no finite parameter census.

## 3. Complete L(K5) corollary

For `F=L(K5)`, the necessary inequality `Xu>b(b+1)` is `30>b(b+1)`, so `b<=4`. Cross degree three is impossible already from the compatibility condition

    gcd(b/gcd(b,X), u/gcd(u,b+1))=1:

its left side is `gcd(3,3)=3`. Cross degrees one and two are excluded by the [complete b=1 theorem](q1-cone-linegraph-b1-complete-agent63.md) and [complete b=2 theorem](q1-cone-linegraph-b2-complete-agent63.md). Section 2 excludes the sole remaining `b=4`. Hence no selected `L(K5)` complement occurs at any cross degree.

## Reproduction and scope

Run the standard-library checker from the dossier `sims` directory:

    python3 cone_linegraph_k5_linear63.py

It imports the exact rational-polynomial arithmetic from `cone_half_ray_complete63.py`, reconstructs all ten formulas in (2) from the original electrical scalars, verifies the pole residues and the universal lower-bound identity, and checks the four cross-degree arithmetic settings. The graph-to-residue implication is the universal dense theorem, not a finite matrix sample. This is not a new Lean formalization, external novelty clearance, or persistent independent acceptance.
