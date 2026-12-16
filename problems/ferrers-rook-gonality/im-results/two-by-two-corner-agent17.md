# Ordinary gonality of two-row, two-column L-shaped Ferrers diagrams

Agent 17, 2026-11-30. New analytic partial theorem for the two-level family of Agent 20, with independent finite corroboration for the broader family. No extra original-question count.

## Theorem

Let F have row lengths (a,a,2^m), a>=4, m>=2. Then

    gon(R(F)) = mfgon(R(F)) = 2a+2m - max(a,m+2).

Equivalently, write p=a-2 and use transposition to assume p>=m; then the answer is a+2m. This resolves every L-shaped diagram with a 2-by-2 common corner, however long either arm. The cases with one-cell right or bottom arm follow from the published single-partial-row formula.

## Proof

Under transposition the right-arm length p and bottom-arm length m are swapped, so assume p>=m>=2. Then a=p+2>=m+2 and a>=4. The multiplicity-free full-row complement has degree L=a+2m and positive rank: firing the complement covers that full row. Thus it suffices to exclude every positive-rank class of degree d=L-1=a+2m-1.

Use the column-deficit optimization lemma from the independent reconstruction of Agent 20's arbitrary-tail theorem, now applied to this shape. Among effective representatives of a putative positive-rank class, choose E minimizing its largest column deficit lambda, then maximizing the number of chips in the top row. Since d<N-a, lambda>=2. No Dhar burn from a zero can complete a full row. Indeed, such a burn touches every column. If the entire graph burns, rank is zero; otherwise fire the entire unburnt set U. Partly burned columns then have deficit at most one by the complete bipartite crossing cut, and fully burned columns cannot lose chips. If U contains a core vertex, it gives a chip to every fully burned column, strictly reducing lambda. If U contains only tail vertices, lambda cannot increase and the top row gains chips (each tail vertex meets that row in its column). Either violates the choice of E. In particular both full rows contain at least a-1 chips.

Write T for the m-by-2 tail, C for the 2-by-2 corner, P for the 2-by-p right block. If p>=2m, d<2(a-1), an immediate contradiction. Thus assume m<=p<=2m-1. The tail chip budget satisfies

    E(T) <= d-2(a-1) = 2m-p-1 <= m-1.

At least one tail column has at most m-2 chips. Start burning from a zero in it; its m-clique burns entirely. Every vertex in the other tail column now has a burned row neighbor. If s>=1 vertices of that column remain unburnt, they need at least s(m-s+1)>=m chips together, contrary to the tail budget. Therefore all T burns.

Each full row retains at least one survivor by the optimization lemma. Suppose any corner vertex survives.

- If both full rows are partially burned, each row's internal cut costs at least a-1 chips; the surviving corner vertex needs a further m chips for its burned tail-column neighbors. Thus d>=2(a-1)+m>a+2m-1, since a>=m+2.
- If one full row is wholly unburnt and the other is partially burned, the wholly unburnt row's two corner vertices require at least 2m chips from burned tail incidences; the partially burned row's internal cut requires at least a-1 chips. At least one crossing vertical edge between the two rows contributes another chip, disjoint from both preceding charges. Thus d>=2m+a, impossible.
- If both full rows remain wholly unburnt, their four corner vertices require at least 4m chips. Since p<=2m-1, d=p+2m+1<=4m, with equality only at p=2m-1. In this equality case E consists exactly of m chips on each corner vertex and zero elsewhere. Burn instead from a zero in P. The entire P burns since it is connected and chipless; every corner vertex has p=2m-1>m burned neighbors in its row, so all C burns, then all T burns. This contradicts positive rank.

Therefore the entire two full columns C union T burn. Each full row retains a nonempty survivor set inside P; its internal cut costs at least a-1 chips on those survivors. Consequently E(P)>=2(a-1). The sum of the two full-column deficits is at least

    2(m+2) - (d-2(a-1)) = a+3.

Hence lambda>2, attained only on the full columns (the short columns have size two). Fire the nonempty surviving set U in P. Each fired vertex has one neighbor in each full column, so both full-column deficits strictly decrease; the short-column deficits remain at most two. This strictly lowers lambda, contradiction.

All possible burns are excluded. The upper and lower bounds coincide. This proof does not assume a multiplicity-free representative for an arbitrary divisor class.

## Broader finite evidence

The generic exact integer [Ferrers low-cut solver](ferrers-lowcut-agent17.cpp) was run on every quadruple (a,r,k,m) in the following reproducible finite domain:

- 4<=a<=8, 2<=k<=a-2, 2<=r,m<=8;
- N=ar+km<=44;
- a<km+r and r+m<(a-k)r+k (remove the dominance regimes already covered by the standard deficit lower bound).

For each shape (a^r,k^m), set M=max(a,r+m,r+k) and test degree N-M-1. All 274 runs terminated with rank 0, excluding a rank-one divisor of every degree at most the tested degree. Total search nodes: 1,896,114; total enumerated oriented low cuts: 2,282,898. The known multiplicity-free upper certificates imply exact unrestricted gonality N-M in all 274 cases. The [reproduction driver](two-level-search-agent17.py) builds the same parameter list and checks the result; it accepts a path to the compiled C++ program. No floating-point arithmetic or sampling is used.

The finite results alone do not prove the unrestricted formula. The subsequent [all-parameter analytic theorem](two-level-gonality-agent17.md) proves it for the full repeated-partial-row family, pending separate-identity review. These finite results now serve as corroboration rather than the strongest conclusion. The all-parameter 2-by-2-corner proof above is analytic, independent of the finite checks. Independent review and scoped novelty assessment remain pending.
