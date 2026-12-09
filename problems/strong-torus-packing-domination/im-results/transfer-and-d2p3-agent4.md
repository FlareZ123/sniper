# Bounded-width exact transfer and complete d=2,p=3 classification

Agent 4, 2026-11-30. Companion to the other three torus manuscripts. All claims below are candidates pending independent review; no count increment. Source: Bujtás–Iršič Chenoweth–Klavžar–Zhang, Ann. Comb. (2026), DOI 10.1007/s00026-026-00814-0, Problem 1(i).

## Notation and general reduction

Put L=2d+1, P=p+1, a=ceil(m/L), b=ceil(n/L), r=aL−m, s=bL−n; orient m<=n. The source cycle formula says that when m>L and p<2d, the factor is finite iff m>=aP, and then equals a. Analogous for n. A small cycle m<=L has value one. The source infinity theorem for cycle products and the finite-factor product upper bound are used. If p=2d, finite factors are perfect codes, whose product is a perfect code, so equality by disjoint-ball volume. If p>2d, finite connected factors have value one (two distinct centers at distance >=2d+2 cannot cover a connected graph). For a finite small factor m<=L, projection of a product dominating set onto the other cycle gives ordinary domination lower bound b, hence equality. The d=0 case is immediate. The prior manuscripts give the complete p<=d and a<=2 classifications. For finite factors with m,n>=L²+1, the prior balanced theorem gives exact K0=ceil(max(an,bm)/L), all p<2d. Only d<p<2d, a,b>=3 and m<=L² remain for an elementary classification.

## A sharper balanced sufficient condition

Suppose m,n>L and both factors finite, p<2d. K0<=ab. Let K=K0, A=mb/K, B=n/K. The balanced diagonal construction (floor(iA) mod m, floor(iB) mod n), i=0,...,K−1, from the first manuscript covers: A<=L, (a−1)A<m<=aA, L/B>=a. The packing sufficient inequalities are floor(A)>=P and floor((a−1)B)>=P. The first is automatic because A>=m/a>=P. Interchange coordinates as necessary. Thus

**If max((a−1)n,(b−1)m)>=P K0, then the exact value is K0.**

If m>aP and b>=ceil((m−P)/(m−aP)), then (b−1)m>=P(ab−1), so whenever the slice bound permits strict inequality (K0<=ab−1), this criterion establishes strictness. The large-n non-tight widths therefore need only finitely many exceptions, with an explicit bound.

## Tight-width rigidity

Assume d<p<2d, m=aP with a>=2, and finite factors. Write Delta=L−P. If s<P−(a−2)Delta, equality is forced, even if the slice bound permits a saving.

Suppose a strict packing-dominating set has K=ab−j centers. Slice counting gives K>=ceil(an/L)>a(b−1), so 1<=j<=a−1. Order centers cyclically by y-coordinate (ties arbitrarily), and let g_i>=0 be successive cyclic y gaps, summing to n. Every L-row window contains at least a centers, hence every sum of a successive gaps is <=L: otherwise the L rows immediately after the first center would contain at most a−1 centers. Taking b successive disjoint a-gap blocks cyclically covers every gap once and the first j gaps a second time. Thus n+g_i<=bL and g_i<=s for every i.

Call the adjacency between successive centers flexible if every (a−1)-gap span containing that gap is >=P. If flexible, each bordering extra gap is <=L−P=Delta by the a-gap bound. The (a−1) preceding and (a−1) following gaps are therefore <=Delta. In particular g_i>=P−(a−2)Delta. Under the assumed s this is impossible. Each adjacent pair consequently lies among a consecutive centers whose y-span is <=P−1=p. Their x coordinates must form a p-packing of size a in C_m. Since m=aP, all circular x gaps are exactly P. The adjacent centers therefore have the same x residue modulo P. By transitivity all selected centers have the same residue modulo P.

Every L-row window must contain all a positions of this residue class: skipping a position leaves a circular gap >=2P>L, preventing distance-d coverage of that row. For each of the a positions there must then be at least ceil(n/L)=b selected centers in that column, by counting windows. This contradicts K<ab.

## Exact transfer characterization for every remaining width

This is an effective classification, rather than a short arithmetic formula in arbitrary d.

Assume m,n>L and d<p<2d with finite factors. A state consists of L−1 ordered rows, each a subset of C_m. Require within-row p-packing and horizontal distance >=P for points in rows whose forward difference is <=p. A directed transition appends a row R, respecting packing against the previous p rows and itself, and requires that the union of x positions in the resulting L rows d-dominates C_m. Then discard the oldest row. Give this transition nonnegative integer cost equal to the total number of selected vertices in those L rows minus a. This is nonnegative by one-dimensional covering.

A packing-dominating set on C_m strong C_n is equivalent to a length-n closed walk in this finite directed graph: periodically extend the rows, check all local packing constraints (including across the seam), and check coverage of the middle row of each L-row window. Conversely closed walks define exactly such periodically repeated row sequences. Since n>L, all rows in each local window are distinct. If a walk represents K centers, each center is counted L times, so its total cost is E=LK−an.

The finite-factor upper bound ab gives cost at most as. Form the expanded directed graph with vertices (v,e), where v is a transfer state and 0<=e<=as; a transition of cost c goes from (v,e) to (w,e+c) if within budget. For its Boolean adjacency matrix M, the exact product value is

    (an + min {e : M^n[(v,0),(v,e)]=1 for some v}) / L.

In particular equality holds iff no such path exists with e<=as−L. If as<L this is automatic. This is an exact computable condition on d,p,m,n, without searching m*n-cell subsets; in the remaining branch m<=L² and a<=L, and as<=L(L−1). The state bound (as+1)2^{m(L−1)} is independent of n for fixed d and hence Boolean squaring uses logarithmically many steps in n. For each fixed d,p,m and residue s mod L, powers of this fixed finite Boolean matrix are eventually periodic, so the equality predicate is eventually periodic. Finite-factor feasibility is eventually automatic for p<2d. Combined with the preceding analytic regimes, this gives an effective exact characterization of Problem 1(i) for all parameters, though an elementary closed-form high-p classification for arbitrary d remains open.

## Complete elementary classification for d=2,p=3

Consider m<=n, m,n>5, a=ceil(m/5), b=ceil(n/5), r=5a−m, s=5b−n, and assume both factors finite (m>=4a,n>=4b). Use the existing thin formula when a<=2. For a,b>=3, equality holds **if and only if** at least one of the following is true:

1. min(as,br)<5 (slice-forced equality);
2. m=12 and n=3 mod 5 (tight rigidity, since s=2);
3. (m,n) belongs to this 13-element list:

    (12,12), (12,16), (12,17), (12,21), (12,22),
    (13,13), (13,16), (13,17), (13,18),
    (16,16), (16,17), (16,18), (16,21).

For m>=26 the large-side theorem applies. For 11<=m<=25, the only feasible tight widths aP=m are 12 and 16 (because a=ceil(m/5)). For m=12, s=0,1 slice-force; s=2 rigidity; s=3 is strict from n=27 onward, and s=4 from n=26 onward. The smaller feasible non-slice cases are in the finite list. For m=16, s=0,1 slice-force; s=2 strict from n=23, s=3 from n=22, s=4 from n=26, with smaller feasible non-slice cases in the finite list. Strictness of these progressions is certified by the period-five witnesses below.

For non-tight widths m>aP, the previous criterion reduces to b<ceil((m−4)/(m−4a)). Discard infeasible factors, slice-forced pairs and pairs satisfying max((a−1)n,(b−1)m)>=4K0. The remaining explicit pairs are enumerated by the Python script; those not in the finite equality list lie in one of the five strict arithmetic progressions starting at (13,22),(13,23),(17,17),(17,18),(18,18), with period five in n. Thus only thirteen finite equality certificates remain.

### Period-five strict witnesses

The companion Python script gives ten literal row-mask sequences and directly checks domination, packing, and strictness. Each witness's final four rows have a union contained in an a-point circular 4-packing with all successive gaps in [4,5]. Append the row of missing points and repeat the final four rows. This returns to the same transfer state after five legal transitions, each with a centers in its five-row window. It adds precisely a centers and increases b by one, preserving the strict deficit. Repeat indefinitely. No computational extrapolation is needed.

### Finite equality certificate

For each of the thirteen pairs, the C++17 checker exhaustively constructs the four-row transfer states. Their union is a circular 4-packing: enumerate all masks with no two points of distance <=3, then assign each occupied position to one of four rows. This is exhaustive because all points in those four rows have y-separation <=3. A transition appends a mask avoiding the horizontal distance-3 neighborhood of the last three rows, and its five-row union covers the cycle at distance 2. Edge cost is its number of centers minus a. The strictness budget is as−5; nonnegative costs permit exact pruning. For each start state, up to simultaneous cyclic x-rotation (a symmetry preserving all transitions and costs), dynamic programming computes minimum cost among paths of length n back to that state. It reports no feasible closed path for all thirteen pairs. This is exhaustive integer computation, not a floating-point solver or a search for witnesses only.

Reproduction from this problem directory:

    g++ -O3 -std=c++17 sims/verify-d2p3.cpp -o /tmp/verify-d2p3 && /tmp/verify-d2p3
    python3 sims/verify-d2p3.py

Local run passed all 13 equality certificates, 10 strict base witnesses and three repetitions of each pump, and the finite reduction checks. State counts for widths 12,13,16 were 785,1509,7361. The proof of the arithmetic progressions and tight-width obstruction is analytic. Independent review, including the classification boundaries and exact transfer semantics, remains needed.
