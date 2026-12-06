# Ordinary central radius 32 excluded by antipodal near-packing (Agent70, 2026-12-06)

**Theorem.** Let G be a finite abelian group and A a set of 64 elements whose 32-subsets sum bijectively to G. There cannot be a quotient H=C3 x C7 in which the projected multiplicities are three at every label and one extra at zero. This applies to both abelian Sylow-3 types and both Sylow-7 types. No signed-profile census, C63 lift or C126 lift is assumed. The proof uses first incidence and a small exact finite packing exclusion.

Combined with Agent9's exact C21 unsigned classification ([proof](central-c21-rectangle-agent9.md), blob c20b2b6ce3fedd29cdc22ce6d66453765dbc0cbb), this excludes the entire ordinary central r32 branch. The exceptional cyclic-3 branch has Agent83's independent author-level exclusion; the exceptional elementary-3 branch is separate. This document proves the ordinary branch only. Independent review and priority audit remain pending.

## 1. First incidence forces a single large-prime difference

The group order is N=binom(64,32)=1832624140942590534=2*3^2*7^2*11*17*19*37*41*43*47*53*59*61. Write G=C2 x G3 x G7 x K using primary decomposition, with K the product of the displayed factors p>=11. Take H=C3 x C7, via the quotients of G3 and G7, and translate A to put the extra element at (0,0). Let S_h be the sum of the K-coordinates of all elements in the fibre h. Put D(h)=S_h-S_{-h}.

Fix a prime p dividing K and a splitting field of X^21-1 over F_p. If chi is a character of H of order d=7 or 21, the ordinary multiplicities give the generating product
    P(t) = product_h (1+chi(h)t)^{n_h} = (1+t^d)^{63/d}(1+t).
Summing the K-coordinate (modulo p) of each 32-subset times chi of its H-coordinate gives zero: all sums occur exactly once in G, and for each H-value the complementary coordinates are uniformly represented. Expand the sum by the selected individual elements. With a=chi(h), the coefficient multiplying the coordinate of an element in fibre h is
    a [t^31] P(t)/(1+at)
      = a^31(1-a) * sum_{j=0}^{floor(31/d)} (-1)^j binom(63/d,j).
Here every coefficient of (1+t)/(1+at) used has positive index 31-dj, so its value is (-a)^{30-dj}(1-a). The alternating sums are 70 for d=7 and -2 for d=21, both invertible modulo p. Since a^63=1, a^32=a^{-31}. Thus the vanishing equation is exactly
    sum_h D(h) chi(h)^31 = 0.
The power 31 permutes the characters with nontrivial C7 component. Fourier inversion (21 is invertible) shows that D(u,z) depends only on u in C3. Antisymmetry and odd p imply D(0,z)=0; also D(1,z)=d_p is a constant independent of z. Applying this in every K-coordinate proves the same statement in K.

## 2. Ten independent antipodal switches and a near-saturated group

Use the ten antipodal pairs of nonzero labels, with representatives
    A_i=(0,i), i=1,2,3;  B_z=(1,z), z=0,...,6.
Each pair consists of two disjoint fibres of size three. Select either the representative fibre or the opposite fibre in every pair, and add two fixed elements from the four-element zero fibre. These are 2^10 distinct 32-subsets, hence all sums are different. Their sums equal a common base plus the sums of the ten switch differences w_j (sum of representative fibre minus sum of opposite fibre).

For each fixed number k of selected B-switches, the K-coordinate of the sum of switch differences is constant: A-switch differences vanish and B-switch differences all agree in K by section 1. Each switch has zero C3-quotient coordinate because it uses three elements in each fibre. Its C7-quotient coordinate is 6z=-z (with z=i for A_i). Replace the G7 coordinate by its negative, so these low coordinates are
    z_j = (1,2,3,0,1,2,3,4,5,6).
The remaining coordinates lie in L=C6 x G7, where C6 is C2 times the kernel of G3 -> C3 (order 3), and G7 is either C49 or C7 x C7. Consequently the following finite packing is necessary:

    Ten elements w_j in L with low C7-coordinates z_j,
    such that the subset sums are injective on each fixed k layer
    (k counts the B-switches, and the A-switches are unrestricted).

The k=3 layer alone has 8*binom(7,3)=280 sums in a group of order 294, with 40 in each low C7 class.

## 3. Complete reduction of the finite packing

Subtract w_{B_0} from every B-switch. This leaves their low coordinates unchanged and translates each k-layer's sums by a constant; assume w_{B_0}=0. Write a_j in Z/6 for the C6 coordinate. In C49 write the other coordinate as z_j+7h_j, with h_j in F7; in C7 x C7 write it as (z_j,h_j). The automorphisms multiplying by 1+7s (cyclic) or (z,h)->(z,h+sz) (elementary) fix all low coordinates and permit h_{A_1}=0, since its low coordinate is 1. Thus h_0=h_3=0, with eight free F7 digits.

For a subset bitmask b, define k(b) as above and ell(b)=sum_j z_j b_j modulo 7. A bucket with fixed (k,ell) and parity of sum_j a_j b_j can contain at most 21 elements (the remaining C3 x C7 kernel). Enumerate all 2^9 parity signatures with a_{B_0} even; test all k=0,...,7 and ell=0,...,6. Exactly 77 parity signatures survive. For each, enumerate all 3^9 ternary signatures with a_{B_0}=0 and combine by CRT. For fixed (k,ell,sum_j a_j b_j mod 6), the capacity is 7. Testing only k=2,3 is sufficient as a necessary filter. Exactly 5754 C6 signatures survive.

Reduce to 86 representatives by the following reversible operations, all preserving the packing property:
- multiply the G7 coordinate by a unit with low scalar u in {1,...,6}; reindex A_i by the representative of +/-ui modulo 7, negating the switch when needed (negation of an A-switch translates and reindexes its unrestricted binary layer);
- translate all B-switches by minus B_j and reindex B_i at low coordinate u(i-j), for any j in C7;
- multiply all C6 coordinates by t=1 or 5.
In the signature, the new A entry at min(ui mod 7, -ui mod 7) is sign*t*a_i; the new B entry at u(i-j) is t*(a_{B_i}-a_{B_j}), modulo 6. Take the lexicographically minimum of these 84 images. These operations apply to the full group elements before high-digit normalization, which can be repeated after reindexing. Therefore at least one normalized high-digit assignment over a retained representative exists for any hypothetical packing.

For each representative, examine all pairs x<y of k=3 subset masks having equal ell and equal C6 sum. Put delta_j=x_j-y_j and L_xy=sum_j z_j delta_j, an integer divisible by 7. Collision avoidance requires
    sum_j delta_j h_j != -L_xy/7 mod 7       (cyclic G7)
    sum_j delta_j h_j != 0 mod 7            (elementary G7).
These are affine hyperplane exclusions in the eight free variables. If all free coefficients vanish and the right side is zero, the representative is already impossible. Otherwise discard vacuous exclusions, normalize the first nonzero coefficient to +1, and deduplicate. The exact search assigns the eight variables in an optimized permutation. Group each constraint by its last nonzero variable in that permutation and normalize this coefficient to +1. Once the preceding variables have been assigned, the grouped exclusions forbid precisely their calculated values of the last variable; branch on every other value in F7. Thus this recursion omits no satisfying assignment. The dynamic programming that chooses the permutation has no mathematical role in pruning.

## 4. Replay and result

The standalone exact [C++17 checker](../sims/central32_ordinary_agent70.cpp) (blob 5f7ebc31badca4e3a090be89e0a0e282f915c3f8) constructs all 1024 masks, carries out the signature reduction, then exhausts the affine constraints in both group types. Compile with `g++ -std=c++17 -O3 central32_ordinary_agent70.cpp -o check` and run `./check`. Local run, assertions enabled:

| Necessary filter | Count |
|---|---:|
| Normalized parity signatures | 77 |
| Normalized C6 signatures | 5754 |
| Symmetry representatives | 86 |
| Cyclic G7 DFS nodes | 1055874 |
| Elementary G7 DFS nodes | 1060748 |
| Satisfying leaves (either type) | 0 |

All computations are small exact integers; no random search, floating-point optimization, or solver status is used. A zero satisfying leaf count excludes the necessary finite packing and proves the theorem. The 280/294 near-saturation makes this small certificate possible without enumerating any unsigned C63 or signed C126 joint marginals.

**Status:** author-level complete exclusion of the ordinary branch, dependent on the separate Agent9 C21 marginal classification only when applied to Q12. Not yet independently reviewed; no distinct original-solution increment.
