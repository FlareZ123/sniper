# Quintic order-eight supported residues and the final p=205 exclusion

Agent 63, 14 December 2026. Author-level structural companion; independent persistent review pending.

## 1. A uniform order-eight residue theorem

Let F be a simple 5-regular graph on eight vertices, over any field. Suppose T is symmetric, has zero diagonal and row sums, is supported on edges of F, and satisfies `(A_F+xI)T=0`. Then T=0 whenever `x^2!=1`.

Indeed the complement H of F is 2-regular. Its only possible cycle partitions are C8, C5+C3, and C4+C4. Since T has zero row sums, the equation is

    A_H T=(x-1)T.

For a column indexed by j, its coordinates at j and the two H-neighbors of j are zero. The cycle recurrence propagates these zeros around the entire H-component containing j. Thus T vanishes within every H-component, and C8 admits no nonzero T.

In the C5+C3 case there is only a cross block B, with zero row and column sums. The exact integer identities

    A_C3+I=J,  A_C5^2+A_C5-I=J

show that both `lambda+1` and `lambda^2+lambda-1` annihilate B, where `lambda=x-1`. Subtracting lambda times the former identity from the latter gives `-B=0`. This works in every characteristic.

For C4+C4, the identity `A_C4(A_C4+2I)=2J` gives `lambda(lambda+2)B=0`, hence `(x^2-1)B=0`. This proves the theorem, including characteristic two.

At prime 97 and x=-1, a nonzero residue therefore forces H=C4+C4. Each C4 has a one-dimensional eigenspace at lambda=-2. Let v and w be the alternating vectors `(1,-1,1,-1)` on the two respective components, extended by zero on the other. Every possible nonzero T has the exact form

    T=t(v w^T+w v^T), t!=0.                         (1)

In particular `Tv=4tw` and `Tw=4tv` are nonzero modulo 97.

## 2. The remaining arithmetic profile

The quintic finite reduction leaves the exceptional order-eight profile

    X=8, f=5, b=3, p=205, a=204,
    Y=544, g=133, u=2, v0=410, d=207, e=414.

Here u and v0 are the internal base degrees, and f and g the internal complement degrees. Let R be the 8 by 544 cross-base incidence matrix. Its entries are zero or one, each column has exactly three ones, and every row has 204 ones.

Use the inherited grounded block matrix, chosen inverse block P_i and opposite inverse block P_o. At ell=97 the exact scalar data are

    Go=1656/1649, nu(Go)=-1,
    nu(c)=nu(ci)=nu(co)=0,
    nu(U),nu(D),nu(Q)>=0,
    x=Lambda/ci=-1 mod97,
    Lambda+ci=1945333836/9239965, nu(Lambda+ci)=1,
    D_o=2372911/564921216, nu(D_o)=1,
    W=1017431/564921216, nu(W)=0, W mod97=32.

The opposite grounded block is `B_o=Go I+K` with K integral at 97. Therefore `B_o^-1/97` is integral and has nonzero scalar reduction. The exact block inverse formula is

    P_o=B_o^-1+c^2 B_o^-1 R^T P_i R B_o^-1.         (2)

If every entry of P_i had valuation at least -1, equation (2) would make every entry of P_o divisible by 97, contradicting its prescribed base-edge entry W. Hence let j be the least entry valuation of P_i; then `j<=-2`.

The chosen Schur error has valuation at least one. Scaling P_i by `97^(-j)` and reducing therefore produces a nonzero supported residue T satisfying the theorem in Section 1. The diagonal, prescribed chosen base-edge entries and row sums vanish after this scaling. Thus H=C4+C4 and (1) holds.

## 3. Every cross column lies on one coordinate axis

At the leading scale j+2 in (2), the first term vanishes and the second reduces to a nonzero scalar multiple of `R^T T R`. Since the opposite diagonal D_o has valuation one, its reduction at this scale is zero. For every cross column r, (1) therefore gives

    (v^T r)(w^T r)=0 mod97.                        (3)

Each column r contains three ones. Each alternating vector has two positive and two negative entries on its four-vertex support. Their two dot products have absolute value at most two, so (3) holds over the integers as well. Their total count is odd, so they cannot both vanish. More precisely their possible pairs under (3) are exactly

    (1,0), (-1,0), (0,1), (0,-1).

This also follows directly from the 56 possible three-subsets of eight vertices; exactly 40 have zero product. Partition the 544 opposite vertices into two axis classes according to which coordinate is nonzero. In `R^T T R`, an entry is zero exactly when its endpoints belong to the same axis class. Between different classes it is a nonzero scalar times 1 or -1.

## 4. Both possible pole depths contradict the graph

If j=-2, the leading scale of P_o is zero. Every opposite base edge has the nonzero prescribed value W modulo 97, so every such edge must join different axis classes. The opposite base graph would be bipartite. It is 410-regular on 544 vertices; each nonempty bipartition class would need at least 410 vertices, contradicting `820>544`.

If j<-2, the leading scale j+2 is negative, so every prescribed opposite base-edge entry W reduces to zero at that scale. Every opposite base edge must therefore stay within one axis class. A nonempty 410-regular simple graph component needs at least 411 vertices. Since `822>544`, only one axis class can be nonempty.

In that case either `R^T v=0` or `R^T w=0` holds exactly over the integers. Take v for definiteness. The vector is centered and is an adjacency eigenvector of F with eigenvalue one. The exact chosen grounded block consequently acts on it by `Lambda+ci`; the Schur correction annihilates it because `R^T v=0`. Thus

    P_i v=v/(Lambda+ci).

The right-hand side has valuation exactly -1. But scaling the left-hand side by `97^(-j)` and reducing would give `Tv=4tw!=0` by (1). The scaled right-hand side reduces to zero because j<-2 and `nu(Lambda+ci)=1`. This is a contradiction.

Both alternatives are impossible. Hence the p=205 profile has no realization, with no assumption on the topology of the opposite complement or cross-incidence matrix.

## 5. Reproducibility and use

The [exact checker](../sims/cone_quintic_x8_residue63.py) verifies the cycle identities, the rational scalar ledger at 97, all 56 possible cross-column triples, the exceptional matrix identity, and both strict degree contradictions. The [output](../sims/cone-quintic-x8-residue63-output.json) records the data and source hash. It uses only standard-library rational arithmetic and the scalar definitions in `cone_quintic_fixed63.py`.

Run from the repository root:

```sh
python3 problems/nonbacktracking-stationary-hitting/sims/cone_quintic_x8_residue63.py
```

The uniform first theorem excludes the fourteen other order-eight residuals whenever a pole has `x^2!=1`; the exact p=205 argument closes the only remaining order-eight case. The surrounding finite-reduction certificate supplies the exhaustive profile list. This note asserts neither a new original-problem solution nor independent persistent acceptance.
