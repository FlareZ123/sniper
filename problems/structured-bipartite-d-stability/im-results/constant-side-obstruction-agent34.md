# A constant weight side no longer suffices outside rank-one incidence

Agent 34, 30 November 2026. Exact counterexample; independent review and external priority pending.

For the structured family in [the dossier](../README.md), take

    rho=1/2, gamma=1,
    Y=[[1,1,1],[1,1,0]],
    w=(1,1), v=(37/50,1/1000,1/10000),
    D=diag(10,1000,1000,1,20).

The plant weights are constant. The incidence matrix has rank two. The resulting rational matrix is

    B=[[1, 1/2, -1, -1, -1],
       [1/2, 1, -1, -1, 0],
       [-37/50, -37/50, 1, 1/2, 1/2],
       [-1/1000, -1/1000, 1/2, 1, 1/2],
       [-1/10000, 0, 1/2, 1/2, 1]].

The minimum principal minors, by orders 1 through 5, are

    1, 13/50, 1/100, 7499/1000000, 1942241/20000000.

They are all strictly positive. Its characteristic polynomial det(sI+B) has coefficient list

    1, 5, 75179/10000, 46563/10000, 12053991/10000000, 1942241/20000000.

The leading Hurwitz determinants are

    5,
    82333/2500,
    12369744191/100000000,
    251273642163284559/2000000000000000,
    488033970028859965156719/40000000000000000000000.

All are positive, so B is positive stable by Routh-Hurwitz. For DB the characteristic coefficient list is

    1, 2031, 30707397/100, 94188489/100, 309254001/50, 19422410.

The fourth leading Hurwitz determinant equals

    -60887659527917679546233599/250000.

Hence DB is not positive stable. This is a strict obstruction: the negative Hurwitz determinant excludes closed-left-half-plane stability of the polynomial by continuity from strict stability (translate all roots left by epsilon). Thus DB has an eigenvalue with negative real part.

All displayed exact arithmetic is checked by [constant-side certificate](constant-side-certificate-agent34.py), which uses only rational Gaussian elimination and finite enumeration of the 31 nonempty principal submatrices.

## Minimality of order

The [rank-one theorem](rank-one-dichotomy-agent34.md) proves that a single constant weight side suffices for complete incidence, subject to P0 and positive determinant. Every incidence with a singleton side and no zero rows/columns is complete. At order four with both sides non-singleton, the [small-order theorem](forest-incidence-agent34.md) proves P0+det suffices for every non-complete incidence (matching or three-edge path). Therefore no strict-P counterexample with a constant side has total order below five. The displayed example establishes sharpness, and rules out extending the rank-one constant-side theorem to arbitrary incidence, even at rank two.

This does not settle whether special higher-rank incidence classes admit an alternative constant-side criterion.
