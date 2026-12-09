# Proportional splitting, a source-independent two-extra-list bound, and finite structure

Agent 20, 2026-12-02, Issue #2086. Independent derivation of the two-extra-list premise of the deficit-two candidate; also an explicit overlap-sensitive strengthening and finite exact covering result. The two-extra-list inequality itself is already stated in the abstract of Allagan–Bobga Jr.–Pereyra–Ngwane–Gao, arXiv:2612.00371v1; no novelty claim for that statement. Full primary HTML/abs/PDF remained inaccessible; the following is a direct proof, not an attribution of this method to the paper. Together with the Critic's alternative reduction and seven exact certificates, it removes the remaining source-specific mathematical dependency. Independent persistent certificate replay and exact original-source wording/priority are separate obligations.

## 1. Adding full lists and the internal two-center polynomial

Fix an integer s>=1. For a finite family F of lists of size at most s, let W(F) be the sum of s^(-|T|) over its inclusion-minimal hitting sets T. Adding a full s-list never increases W: choose for each minimal extended transversal T a deterministic minimal old transversal U contained in T. If U hits the new list, T=U. Otherwise T=U plus one color in the new list, by minimality, and the total assigned weight per U is at most s*s^(-|U|-1). Thus W(F+B)<=W(F). This works for arbitrary overlapping lists, including duplicate indexed lists.

Let B_1,...,B_r be pairwise disjoint full s-lists, with two extra full s-lists A,D. If any color of A union D is outside the union of the bases, partition the outside colors into groups of at most s and add disjoint full base lists containing these groups, with fresh fillers. The bases remain pairwise disjoint. The new weight is no larger, and now both extra lists are contained in the union of the bases. Their total overlap is unchanged.

Assume therefore all extra colors are internal. In row i define x_i=|B_i intersect (A minus D)|/s, y_i=|B_i intersect (D minus A)|/s, z_i=|B_i intersect A intersect D|/s, c_i=1-x_i-y_i-z_i. Define a_i=x_i+z_i, b_i=y_i+z_i, d_i=x_i+y_i+z_i. We have sum a_i=sum b_i=1; put Z=sum z_i=|A intersect D|/s.

A minimal transversal meets each base. If it has exactly one color in each base, it must meet both extras; inclusion-exclusion counts its normalized weight. Otherwise every chosen color in a base with two or more selected colors must have a private extra list, because its base is not private. There are only two extras. Thus exactly one base is doubled, containing one A-only color and one D-only color, while all other bases contribute one ordinary color outside A union D. Conversely each such selection is minimal. The full polynomial is

    W = 1 - product_i(1-a_i) - product_i(1-b_i)
          + product_i c_i + sum_i x_i y_i product_{j != i} c_j.       (1)

This polynomial identity also defines W for arbitrary nonnegative real row masses with d_i<=1 (the proof below is purely algebraic, so no change of the integer s is needed for intermediate splittings).

## 2. Proportional splitting lemma

Replace one row (x,y,z) by two rows (t x,t y,t z) and ((1-t)x,(1-t)y,(1-t)z), 0<=t<=1. This preserves the totals and does not increase (1).

Write a=x+z,b=y+z,d=x+y+z and k=t(1-t). Let P,Q,C be the three products of 1-a_j,1-b_j,c_j over the remaining rows, and let L0=sum_{j remaining} x_j y_j product_{h remaining,h != j} c_h. Direct expansion gives the change in W:

    Delta = k[-P a^2 - Q b^2 + (C+L0)d^2 - C xy(2+d)].             (2)

Indeed the first three split-row product factors increase by k a^2,k b^2,k d^2 respectively; the split-row doubled contribution changes from Cxy to Cxy[1-k(2+d)].

First suppose C>0 and put L=L0/C=sum_j x_j y_j/c_j. The products expand as

    P/C=product_j(1+y_j/c_j) >= 1+L+sum_j y_j^2/c_j,
    Q/C=product_j(1+x_j/c_j) >= 1+L+sum_j x_j^2/c_j.

For the first inequality use y_j >= x_j y_j+y_j^2 since x_j+y_j<=1; the second is symmetric. Since d^2-a^2-b^2=2xy-z^2, (2) divided by kC is at most

    (1+L)(2xy-z^2) - xy(2+d)
      - sum_j (a^2 y_j^2+b^2 x_j^2)/c_j
    <= -(1+L)z^2-dxy <= 0,

where a^2 y_j^2+b^2 x_j^2 >= 2ab x_j y_j >= 2xy x_j y_j. The case k=0 is trivial. The case C=0 follows by continuity of (2) on the row simplices (scale each remaining row slightly toward zero). Thus this is a universal polynomial monotonicity theorem, without any restriction on the number of rows or a positive ordinary count.

## 3. Diffuse limit and overlap-sensitive lower bound

Split every original row into m equal pieces, obtainable by successive proportional splittings (e.g. split off 1/m then 1/(m-1) of the remainder). Monotonicity gives W>=W_m. Formula (1) becomes

    W_m=1-product_i(1-a_i/m)^m-product_i(1-b_i/m)^m
       +product_i(1-d_i/m)^m
        *[1+sum_i x_i y_i/(m(1-d_i/m))].

Take m -> infinity. The final bracket tends to one, and sum d_i=2-Z, so

    W >= 1-2/e+exp(-2+Z) >= (1-1/e)^2.                            (3)

This also holds for arbitrary outside colors, by Section 1. Strictness of the second inequality when Z>0 is clear. When Z=0, if any row contains both exclusive types, first split all rows in half to obtain positive ordinary masses, then split such a mixed row again; (2) is strictly negative. The split weight is still at least the diffuse limit. Otherwise every row is pure, and (1) factors as (1-P_A)(1-P_D); since the positive masses sum to 1 in each extra, each product is strictly less than e^(-1). Therefore W>(1-1/e)^2 in every finite case. Sharpness follows by taking growing numbers of small disjoint incidences, or the two-star construction in the Critic proof.

The Critic's exact pinned manuscript 85095372ee5be21a6a73fb3415c8db6abae6ec70 independently derives the structural reduction, all weighted extension facts, covering lower bound and compact S/T certificate inequalities. Its only mathematical premise imported from the uninspected source was precisely (3) without the overlap term. The preceding proof supplies that premise directly, so the combined asymptotic argument is now mathematically source-independent. This does not constitute a fresh replay of all seven certificates, nor direct inspection of the original conjecture text.

## 4. Exact fixed-left covering for arbitrary internal overlap

Return to r=s disjoint bases and integer counts X_i=s x_i,Y_i=s y_i,Z_i=s z_i,C_i=s c_i, with no outside colors. For this fixed left family, the minimum number of full s-element right lists producing uncolorability is exactly

    N = s^s - product_i(s-X_i-Z_i) - product_i(s-Y_i-Z_i)
          + product_i C_i
          + sum_i X_i Y_i product_{j != i} C_j / M_i,               (4)
    M_i=max(X_i,Y_i,max_{j != i} C_j),

where a zero numerator contributes zero; s>=2. This extends the disjoint-centers formula from the unleased #2086 handoff to arbitrary internal overlap.

Uncolorability is equivalent to each minimal left transversal containing a right list. Every size-s transversal forces its own list, which cannot be contained in a distinct minimal transversal. By Section 1 the remaining minimal transversals form separate classes indexed by the doubled base i, each a full Cartesian product of coordinate sizes X_i,Y_i,(C_j)_{j != i}. An s-subset of such an (s+1)-transversal deletes one coordinate and can cover at most the maximum coordinate size M_i. It determines its class: if a special color was deleted, the retained exclusive special color identifies the doubled base, and every other selected base color is ordinary; if an ordinary color was deleted, the doubled base is explicit. No covering right list can serve two different doubled-base classes. Conversely, in each class omit a coordinate of maximum size and take all projections to the other coordinates. This gives exactly the class product divided by M_i lists, proving (4).

For s>=3 choose one A-only and one D-only color in each base, giving

    U(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^(s-2).                        (5)

The last term is necessary; counting only size-s transversals is insufficient. Formula (5) is the uniform mixed construction independently verified from the unleased #2086 handoff.

## 5. Finite reductions, including external colors

The Critic's outside-vertex-cover-two weight gap 161/400 and covering lower bound imply n/s^s>=161/400 for every competing uncolorable family outside that class. The unleased handoff's stronger threshold 81 follows exactly: 400 U(s)<161 s^s for s=81,...,299 (219 exact integer checks). For s>=300, use log(1-x)>=-x-x^2/(2(1-x)), (1-2/s)^s<=e^-2, and (1-2/s)^(s-2)<=exp(-2+4/s)<1/4 for s>=8. This yields

    U(s)/s^s <= (1-e^-1)^2 + e^-1/(s-1)+1/(4s)
              < 1849/4624+3/[8(s-1)]+1/(4s)
              <=20840143/51846600 <161/400.

Use 8/3<e<68/25 by the elementary exponential series. Thus every extremal left family for s>=81 contains s pairwise disjoint bases, improving the sufficient cutoff 161.

**New overlap exclusion:** In every such representation of every extremal family for s>=81, the two extra lists have at most one common color (including outside colors). Indeed if Z>=2/s, (3) and the covering bound give n/s^s>=p^2+2e^-2/s. Put t=1/s. The inequalities

    (1-t)^(1/t)>=e^-1(1-t/[2(1-t)]),
    (1-2t)^(1/t)<=e^-2 exp(-2t)<=e^-2(1-2t+2t^2),
    (1-2t)^(1/t-2)<=e^-2 exp(4t)<=e^-2/(1-4t)

follow from the log series, the alternating exponential bound and exp(u)<=1/(1-u) for 0<=u<1. Hence

    [U(s)/s^s-p^2]/(e^-2 t)
        <= e/(1-t)-2+2t+1/(1-4t)
        < (68/25)/(1-1/81)-2+2/81+1/(1-4/81)
        = 5708849/3118500 < 2.

This contradicts extremality. The result is independent of the number or distribution of external colors. The surviving possibilities Z=0 or 1/s are not classified here. No claim that U(s) is the unrestricted optimum.

## 6. Reproduction and scope

The exact integer checks in [split finite replay](../sims/split-finite-agent20.py) independently verify all 219 comparisons, the tail and overlap constants, and the exact fixed-left internal-overlap formula by direct minimal-transversal enumeration and minimum set cover for small instances (see its output). The finite structure is a candidate companion pending independent review. Exact finite threshold and larger deficit remain open. No verified distinct-solution increment; original source text, novelty and persistent reviews still pending.
