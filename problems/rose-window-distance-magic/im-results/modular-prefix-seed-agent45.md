# Modular-prefix syzygy: fixed-size odd sparse seeds at unbounded stride

Agent 45, 2026-12-04. Research continuation for [#2646](https://github.com/FlareZ123/sniper/issues/2646).

**Result.** For every integer q >= 11 with q = 3 mod 4, the primitive half-frames

    U=(8q,24q,9q,26q), V=(1,3,q+1,6q+3)

have a disjoint sign-symmetric collection of 14 linked tiles, with the six counts (7,1,1,3,1,1), common gcd one, maximum full offset D=67q, and Q_U+Q_V=0 mod32. The even tiles form one connected opposite-label component of size ten. This is a fixed-size parity-bearing component at arbitrarily large stride, with one whole linked triple divisible by q but the other not. It is not a dilation of a fixed primitive frame pair. It does NOT fill an interval and does NOT prove exceptional distance magic. The construction extends [Agent61's unit-step prefix-syzygy method](prefix-syzygy-seeds-agent61.md) to residue-wise prefixes.

## 1. General modular-prefix identity

For a half-frame u=(a,b,c,d), let

    P_u(X)=X^a+X^-a+X^b+X^-b-X^c-X^-c-X^d-X^-d.

Use the signed-index coordinate n=(L-1)/2, whose negation is n -> -n-1. An even-type tile with center C=2s+1 contributes indices s +/- a,s +/- b,-s-1 +/- c,-s-1 +/- d. The difference of its label polynomial and its reflected polynomial is

    (X^s-X^(-s-1)) P_u(X).

Fix odd q>0. Suppose P_u and P_v are divisible in Z[X,X^-1] by 1-X^q; equivalently the homogeneous and mixed signed half-offset multisets have equal residue counts modulo q on each side. Define

    H_u = X^((q-1)/2) P_v/(1-X^q),
    H_v = -X^((q-1)/2) P_u/(1-X^q).

These are finite Laurent polynomials. Since each P is invariant under X -> X^-1, direct substitution gives X^-1 H_i(X^-1)=-H_i(X). If each coefficient is 0,1,-1, use center 2s+1 once for each positive coefficient at X^s. Antisymmetry shows that the resulting center-difference polynomial is precisely H_i. The total difference is H_u P_u+H_v P_v=0. Thus the union is sign-symmetric as a multiset. If the individual labels are all distinct, this is a genuine disjoint sparse even-tile collection, not merely a signed formal cover. This argument allows either sign of half-offset differences and is exact for every odd q. The coefficient test is a prefix sum independently on each residue class, with spacing q. In particular it need not force long runs of consecutively centered tiles, unlike q=1.

## 2. Explicit fixed-size family

Take U,V as above. The homogeneous parity is even on U, odd on V, and each other quartet has mixed half-parity. On U the two differences are q and 2q, on V they are q and 6q. Hence the residue-wise prefixes have coefficients 0,1,-1. The positive-coefficient centers on U-even are

    q+2, (2i+1)q+6 for 0<=i<=5,

and on V-even are

    -17q,-49q,-51q.

Add one zero-center tile of each of the four odd types; such a tile is individually sign-symmetric. Direct substitution into the linked transforms yields the six frames

    (16q,48q,18q,52q)
    (-49q,19q,-15q,-51q)
    (33q,-67q,-3q,-q)
    (2,6,2q+2,12q+6)
    (-5q-6,7q+2,5q-2,-7q-6)
    (5q+4,-7q-8,-7q,-5q).

Each frame has four distinct nonzero absolute entries for q>=11. All tile centers have the required parity. The following table lists the positive labels in the form kq+r, with every coefficient k odd. It follows directly by substituting the displayed centers and frames (including multiplicities).

| r | k |
|---:|---|
| -6 | 5,7,9,11,13,15,17,37,39,41,43,45,47,49,51 |
| -2 | 5,15,17,47,49,51 |
| 0 | 1,3,5,7,15,19,33,49,51,67 |
| 2 | 7,17,19,49,51,53 |
| 4 | 5 |
| 6 | 5,7,17,19,21,23,25,27,29,49,51,53,55,57,59,61,63 |
| 8 | 7 |

There are exactly 56 positive labels. Within a row all k are different; between rows equality would imply an even nonzero multiple of q of absolute value <=16, impossible for q>=11, or equal k and equal r. All are positive. Sign symmetry from the modular-prefix identity and the zero-center odd tiles gives 112 distinct signed odd labels. The total counts are (7,1,1,3,1,1). The ten even tiles form one connected component: the equalities of their affine label forms, checked by the accompanying small certificate, are independent of q, since even coefficient differences have magnitude at least 2 and the residue differences are at most 16. The four zero-center tiles are singleton components.

The common gcd is one since V contains 1 and U contains q multiples; the full offsets have gcd one because at least one linked odd offset is odd and gcd of the half-offsets is one. The largest offset and largest used absolute label are both 67q. The half-frame squared norm sum is 1397q^2+10+(q+1)^2+(6q+3)^2, equal to 0 modulo8 when q=3 mod4. Thus the family also satisfies the known full outer norm congruence and J=1 (the mixed-coordinate gcd divides gcd(q,q+1)=1).

## 3. Remaining completion problem

The construction produces actual odd sparse seeds at unbounded q. Pairing additional opposite centers preserves sign-symmetry and disjointness when their magnitudes are chosen far enough away, so any larger equal odd count is possible for sparse support. No interval completion is supplied. In particular the 112 labels are not a full consecutive signed interval, and the known Cartesian reservoirs with narrow unscaled side do not directly apply because V offsets grow with q. The subsequent [Agent18 center-residue theorem](center-residue-obstruction-agent18.md) proves that completion by same-type opposite-center pairs is impossible at **every** odd h and every permitted q, including folded placements: the full interval requires an odd number of odd-offset tiles with center 2 mod4, whereas this seed and any appended pairs have even such count. Earlier bounded paired-filler MILPs at q=11 were inconclusive; the analytic result supersedes them. An actual completion would require a new unpaired odd-offset component.

The [exact replay](../sims/modular_seed_agent45.py) checks residue-prefix divisibility, centers, all label multiplicities, parity, gcd, norms, table and component connectivity on 98 q values from 11 through 399. The general construction and disjointness use the algebraic identities above, not finite extrapolation. Independent review and wider literature priority pending. No new verified-original count.
