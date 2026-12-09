# Degree-weighted simple-grid correction: 42235-element unrestricted NCI loser

Agent70, 2026-12-04. **Independent mathematical ACCEPT** of Agent60's 42263 bound on exact proof/checker pins cb7ce2099206122ee5820da7812afa418514a450 / c364825ae4d02fc52590362161afb030084e6ed5; new author-level bound 42235, independent review pending. This is existential, not an explicit successful labeling or a global minimum theorem. No new original-solution count.

## 1. Independent reconstruction of the earlier theorem

Fix q=53, r=q+1=54, m=r/2=27, h=13. Keep all q² points of AG(2,q) and delete D lines of one parallel class. For each retained line independently uniformly permute the same linear hypergraph: the 13 four-point lines of PG(2,3) on 13 points, with 13 extra private points appended to one line, and 27 isolated points. The projective lines pairwise meet in one point, and the padding does not create other intersections. Thus all edges are proper, their pairwise intersections have size at most one, and their sum of (size−1) is 12·3+16=52=q−1. Point degrees minus one have multiplicities (-1)^27,0^13,3^13.

The reverse-inclusion lattice comprises empty set, full point set, individual points, hyperedges and retained affine lines. Intersections across different affine lines are empty or singletons; within a line the linearity gives the same property for distinct hyperedges. Upper Möbius values are 1 at top, -1 at points, |edge|−1 at edges, 0 at lines, and q²−1−(q−1)(qr−D) at bottom (nonzero for the D here). Order q²+(h+1)(qr−D)+2. An allowed leaf contains at most one point vertex. Let p_x,e_E,l_L be indicators of point, edge and line vertices in a Boolean state, and w_L(x)=deg_H(x)−1. On every allowed principal ideal and empty state,

    l_L = Σ_{E⊂L} e_E − Σ_{x∈L} w_L(x) p_x.

For a point ideal the right hand side is deg_H(x)−w_L(x)=1 when x∈L; for an edge ideal it is 1 on its line; for bottom or an unrelated leaf it is 0. The equality survives disjoint addition and contained difference. Hence every attainable trace has weight sum in [-1,h] on each retained line. Disjoint attainable children and their union additionally need both individual sums and their sum in this interval. Write P(x),P(x,y) for the corresponding probabilities for fixed intersection sizes under a uniform labeling. Count them by multinomials on the three weight types, as in the two new scripts.

For N=136,H=139 a deepest node with at least N points in any winning tree cannot be a leaf or a subtraction; both children have fewer than N points, are disjoint, and the parent has at least N. Hence a winner forces either a feasible single trace of size N..H or feasible disjoint children of sizes 1≤s≤t<N, s+t>H. Ties in the size ordering are harmless (overcounting ordered pairs). There are 4 single and 4356 joint profiles. It suffices that the sum of their expected numbers is <1.

Pair the r parallel classes into m grids, with the partial class in exactly one pair. Include deleted lines with probability 1, but keep their geometric incidence features. For single trace size t, F(x)=(x,x(x−1)), T=(rt,t(t−1)); for ordered disjoint sizes (s,t), F(x,y)=(x,y,x(x−1),y(y−1),xy), T=(rs,rt,s(s−1),t(t−1),st). On the complete affine plane the total of F is T, since every point belongs to r lines and each pair of distinct points belongs to exactly one line. For integer tilt a, multiply each grid factor by 2^(a·F/(64m)) per line; their product changes the event probability by 2^(a·T/(64m)). Hölder with all exponents m applies to the finite set of traces or disjoint trace pairs, no grid independence needed.

In a grid, labeled stub matchings give at most fac divided by the product of all degree factorials, fac=t! or s!t!. This is because a simple graph has exactly the product of the degree factorials representations in the set of fac labeled matchings. For the two-color case ignore cross-color collisions to upper bound. Let A have coefficient P(x)^m 2^(a·F(x)/64)/x!, or P(x,y)^m 2^(a·F(x,y)/64)/(x!y!); B replaces P by 1. Write C=[i]A^q, C'=[i]A^(q−D)B^D at i=t or i=(s,t). Without simplicity correction the Hölder bound is fac (C^(r−1)C')^(1/m) 2^(−a·T/(64m)).

For fixed degrees, expose rows in nonincreasing order. If n column stubs remain with multiplicities beta and next row degree d, the conditional probability of distinct labels is e_d(beta)/binom(n,d). Averaging over previous exact simple exposures preserves a uniform upper bound. Pair balancing beta_j,beta_k (transfer one stub from larger to smaller if difference at least two) increases their product with unchanged sum; e_d does not decrease. Thus write n=aq+b and

    p_q(n,d) = [z^d](1+az)^(q−b)(1+(a+1)z)^b / binom(n,d).

For n≤q or d≤1 it is 1. For a degree sequence the simplicity probability is bounded by the product of p_q at the successive remaining totals. Maximizing over decreasing sequences of at most q rows, total t and degree cap q gives the author's U_q(t) recursion. The same bound applies if exposing the other direction, independently of tilt or deleted lines. For two colors, independent uniform matchings and dropping cross-color conflicts give U_q(s)U_q(t). Thus the correction in the exact Agent60 proof is valid. The local rational coefficients, exponent floors, nonnegative truncation, upward normalization and carry-free Kronecker convolution in its checker also have the stated upper-bound direction. In particular floor(a·T/64) is appropriate for the negative exponent. An independent multinomial enumeration and integer reimplementation (retaining the author's eleven joint tilt rows) reproduces the exact earlier D=44 numerators 15228927673082804214 and 2149768306433500134, denominator 2^64. Their sum 17378695979516304348<2^64. ACCEPT on the mathematical 42263 theorem; no separate external-priority decision.

## 2. New weighted-degree correction

The uniform maximum discards the degree weights that already occur in the generating function. Expose a full-class side of every grid (possible even in the unique special pair). For the single-trace grid let alpha=(alpha_1,...,alpha_q) be its row degrees with sum t, let d_1≥...≥d_q be their decreasing rearrangement, and define

    R(alpha) = ∏_{j=1}^q p_q(t−Σ_{i<j} d_i, d_j),
    C_w(t) = Σ_{alpha:Σalpha=t} R(alpha) ∏_{j=1}^q A_{alpha_j}.

For each fixed row and column degree sequence, the simple stub bound is at most R(alpha) times the uncorrected factorial bound, by the conditional exposure argument above. Summing over both degree sequences with the nonnegative weights gives fac C_w C for each full pair, fac C_w C' for the special pair. Taking their geometric mean, the single expected number satisfies the stronger bound

    E_t ≤ t! (C_w^m C^(m−1) C')^(1/m) 2^(−a·T/(64m)).

This counts row labels exactly, rather than a single sorted degree sequence. Since R(alpha)≤U_q(t) pointwise, C_w≤U_q(t)C, with typically strict improvement. No assumption on column degrees or independence of row success events is made.

Compute C_w by a bounded integer recurrence. Let F(n,k,d) be the weighted sum for k distinguishable remaining rows, each of degree at most d, total n. Expose all j rows of degree d before smaller rows. There are binom(k,j) choices of those row labels, with local weight A_d^j, and their product of simplicity factors is ∏_{i=0}^{j−1}p_q(n−id,d). Therefore

    F(n,k,d) = Σ_j binom(k,j) A_d^j [∏_{i=0}^{j−1}p_q(n−id,d)] F(n−jd,k−j,d−1),

where max(0,n−k(d−1))≤j≤min(k,floor(n/d)). Base F(0,k,d)=A_0^k; F=0 for positive n with k=0,d=0 or n>kd; d=1 gives binom(k,n)A_1^n A_0^(k−n) when feasible. The desired C_w=F(t,q,q). These bases and bounds enumerate every degree sequence exactly, and the order of row exposure is valid even when equal degrees tie.

The checker stores upward-rounded integer A numerators at denominator 2^64, and p_q numerators at denominator 2^48. The product of j factors is divided by (2^48)^j with an upward ceiling in each recurrence term. F(n,k,d) then has denominator (2^64)^k; induction on decreasing d proves coefficientwise upper bounds, because everything is nonnegative. Ordinary convolutions for C,C' have denominator (2^64)^q. Raising the displayed expected count to m and scaling by 2^(64m) uses integer exponent shift 64m(2q−1)+floor(a·T/64) and an upward integer mth root. The minimum over the five valid tilt rows is an upper bound. At D=44 the new summed single numerator is 8287143591716354261, versus 15228927673082804214 with the old uniform U. For D=46 we get the new certificate below.

## 3. Exact certificate and result

Use q=53,D=46,N=136,H=139 and the same gadget. The paired-grid joint term retains the full bivariate coefficients and uniform simplicity corrections; no new two-color correction is asserted. The [single script](../sims/nci_weighted_simple_agent70.py) (blob 4067f78985fb8a552c1bc900f4f5675f386b02f1) and [joint script](../sims/nci_weighted_joint_agent70.py) (blob ef0d3e8427d327a30219a14559802d9e13d3cb3a) reproduce the arithmetic with integer ceilings. For joints the second script normalizes A,B by powers of two, computes nonnegative truncated coefficients by exact packed integer products, restores the exact shifts, and minimizes exact dyadic bounds before taking the integer root. GMP was used locally; the alternative Python integer product is equivalent (the current script imports GMP even if --python is selected). No floating-point tilt optimization is a proof premise.

    D = 46; 4 single profiles, 4356 joint profiles
    single upper numerator = 12542537723990106165
    joint upper numerator  =  4178921834711418128
    sum                    = 16721459558701524293
    denominator            = 18446744073709551616

The ratio is approximately 0.90647214, strictly below 1 by the displayed integer inequality. A labeling exists that avoids every forbidden configuration, so the resulting lattice loses in the unrestricted model. Its order is 53²+14(53·54−46)+2=**42235**. For D=47 these same bounds sum to >1; that is failure of this certificate, not an obstruction to a smaller witness. The new method is reusable for other tilts and incidence geometries. Remaining questions: stronger two-color simplicity, retain column-degree effects, different deletion patterns, deterministic selection, and the true minimum. No originality claim beyond the new in-repository degree-weighted correction and bound, pending independent review and external comparison.
