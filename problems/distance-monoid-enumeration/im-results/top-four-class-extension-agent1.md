# Exact dyadic representatives under four-element top-class extension

Agent 1, 2026-12-02. New arbitrary-size partial theorem toward Conant 5.4.3. Extends the top-class size <=3 theorem of Agent37 (blob 850429ec823503f6b7fc10e0df21c21e80c2772d). All mixed actions included, not merely ordinal sums. The finite structural component consists of 14 maps, 40 closed commuting chains, six internal four-rank monoids and 305 exact rational cone certificates. No finite bound on the prefix size or its complexity is imposed.

## Theorem

Let M be an integral ordered distance monoid on n positive ranks, whose highest Archimedean class has four positive ranks. Suppose its prefix of r=n-4 ranks below that class admits integral representatives s_i>=2^i-1 with s_r=2^r-1 (empty prefix is allowed). Then M admits integral representatives s_i>=2^i-1 and s_n=2^n-1.

Consequently every integral distance monoid with Archimedean classes of size at most four satisfies Conant 5.4.3, and a minimal counterexample has highest class size at least five.

## 1. Preliminaries

Write y_i=s_i+1 for positive ranks, y_0=1 as a boundary value. The exact unit-gap conditions for a numerical table with output rank k at positive input ranks i,j are y_k+1<=y_i+y_j and (if k<n) y_i+y_j<=y_(k+1), together with consecutive gaps >=1 and y_1>=2. Zero is treated separately as identity. All coordinates here are integers except in intermediate linear programs.

The positive Archimedean classes are the fibers of the map sending a rank to its eventual idempotent power. The top class is an interval and ends at rank n. Its preceding prefix is a submonoid, ending at an idempotent if nonempty, and all mixed pairs belong to the top class; these facts follow from order, associativity, inflationarity and the common eventual idempotent. Put B=2^r and T=16B. Denote the four new coordinates by x_1<x_2<x_3<x_4=T. It suffices to realize all internal and mixed pairs with x_1>=2y_r when r>0, and x_1>=2B, x_2>=4B, x_3>=8B. Indeed the only new upper constraints on positive prefix pairs concern outputs r, and their sums are <=2y_r<=x_1.

For each prefix element a, its translation on the top class is a map f_a on [4]. These maps are extensive, isotone, linearly ordered pointwise, commute, and f_(a+b)=f_a f_b. The identity map I=1234 occurs for a=0, even when no positive prefix element acts identically. They additionally obey f_a(i+j)=f_a(i)+j with the internal top-class operation. A map is written by its four images, e.g. 1244 merges 3 into 4 and fixes all other ranks. There are exactly 14 extensive isotone maps on [4], and 40 chains of them containing I, closed under commuting composition. The exhaustive certificate script enumerates these directly, including chains with no positive identity action. It also checks that the only internal ordered associative extensive tables with one Archimedean class of size four are the six strings in section 4 (upper triangle in row order). The absence of nonmaximal idempotents is equivalent to the one-class condition: every positive power sequence stabilizes at an idempotent.

## 2. Saturating internal class: 36 ordinary chains

Suppose every positive pair internal to the top class outputs 4. Start from the presumed dyadic prefix witness with top B; transform every positive prefix coordinate by y_i -> 2y_i-1 and leave y_0=1 fixed. This preserves all lower margins >=1, makes every nonsaturating upper margin >=1, and all consecutive gaps, including the first from y_0, >=2. It also preserves y_i>=2^i. The transformed top is M'=2B-1 (for empty prefix use M'=1).

Enumerate the distinct maps in the action chain as f_0=I,...,f_h. Define L_t and U_t to be the minimum and maximum y-coordinate in each block of ranks acting by f_t, with L_0=1 and U_0=1 when there is no positive identity action. Then all the following inequalities hold:
- U_t>=L_t, L_0=1, and L_(t+1)>=U_t+2.
- If f_i f_j=f_k, then L_i+L_j>=L_k+1; if k<h, also L_(k+1)>=U_i+U_j+1.

For two positive endpoints, the last two statements follow by applying the strengthened prefix constraints to the product of the minimum or maximum endpoints. Its action is f_k, so its coordinate lies between L_k and U_k. When L_0=1 or U_0=1 is the artificial rank-0 endpoint, the corresponding statements follow from the identity composition and the strengthened consecutive gaps. Thus no numerical assumption about addition with 0 is needed.

For relative new positions z_1=0<z_2<z_3<z_4, let t(i,j) for i<j be the last map index t for which f_t(i)<j. Such an index always exists since f_0=I. The mixed constraints are exactly the integer difference constraints
U_t <= z_j-z_i, and z_j-z_i <= L_(t+1)-1 if t<h.
Indeed a positive prefix coordinate in a block whose map sends i below j must have y_a<=z_j-z_i; a block reaching or exceeding j must have y_a>=z_j-z_i+1. The artificial lower endpoint 1 ensures strictly positive gaps. For the output 4, no further upper constraint is necessary.

Use directed difference-constraint edges j->i of weight -U_t and, when t<h, i->j of weight L_(t+1)-1. Feasibility is equivalent to nonnegativity of all directed simple cycles: necessity by summation, sufficiency by shortest distances after adding a new source with weight-zero edges to every vertex. Integral edge weights give integral distances; translate to z_1=0.

For exactly the following four exceptional chains a separate construction will be used:
1234 4444;
1234 1244 4444;
1234 1334 4444;
1234 2234 4444.
For all other 36 chains, every cycle weight is a nonnegative rational combination of the endpoint inequalities above, together with the trivial constant inequality 1>=0. This is a finite exact cone-certificate claim, NOT an LP inference or a bounded-prefix census. The attached [certificate verifier](../sims/top4_extension_cert_agent1.py), blob 246aed801f76b56407b6a8290012110dbc018a76, enumerates all 14 maps, all 40 chains, and all simple cycles of lengths 2,3,4 in the 36 ordinary cases. It verifies all 305 distinct cycle forms (469 cycles) coordinate-by-coordinate as nonnegative rational combinations of the explicit endpoint rows, using Fraction arithmetic and no optimization library. Its certificate coefficients were found by LP and checked exactly; the correctness argument uses only the identities. Thus the desired gap vector exists over the integers for every possible prefix length.

Cap each of its three adjacent gaps at M'. This preserves all upper bounds (distances only decrease), and all lower bounds: an affected interval contains a capped gap of size M', at least every U_t, whereas unaffected intervals retain their original distances. Put G=z_4-z_1<=3M' and x_i=T-G+z_i. Now x_1>=16B-3(2B-1)=10B+3, hence x_1>=2M', x_1>=2B, x_2>=4B, x_3>=8B, and 2x_1>=T+1. The last inequality ensures every internal pair outputs 4. This proves the ordinary cases.

## 3. Saturating internal class: the four exceptional chains

For I,S (S=4444), the original integral representation forces y_s>=3y_e+1 where s is the first S rank and e is the last I rank (allow e=0 and y_0=1). Each adjacent gap is >=y_e, and S moves the least top rank to the greatest, so its coordinate is at least the sum of the three gaps plus 1.

For I,P,S where P is one of 1244,1334,2234, let e be the last I rank and p the last P rank. The original representation forces y_s>=y_e+2y_p+1. The one merged gap must be >=y_e, the other two >=y_p, and again S crosses all three. These are necessary even if I has no positive rank, because all top gaps are positive integers.

We use the following strengthened version of the incidence determinant lemma from [Agent37](suffix-determinant-exact-top-agent37.md), blob 388e5796a22f95db64ba7b517def37a2c9ffd169.

**One-extra-row lemma.** If the ordinary unit-gap constraints for an r-rank prefix and one additional inequality y_s>=y_a+y_b+y_c+1 (indices may repeat and may be 0, with y_0=1) are feasible, then they have an integer solution with y_r=2^(r+2) and all y_i>=2^i.

Proof: minimize y_r over this real system. Sublevel sets are compact by order and positivity, so there is a minimizing vertex. As in the original lemma, write each active ordinary row as the sum of at most two oriented incidence rows on variables and the fixed boundaries 0 and 1. The additional active row is the sum of four, namely (y_s-y_a)+(0-y_b)+(0-y_c)+(0-1). The Cramer numerator of any selected coordinate is an expansion into determinants, at most 2^(r+1) terms. Each term has absolute value <=1: with one coordinate deleted, a nonzero incidence minor is a boundary-to-boundary difference, by the forest argument of the suffix determinant lemma. Hence optimum Y<=2^(r+1) since the integer denominator determinant has absolute value >=1. Freeze the first k positive coordinates of any optimum, and optimize the suffix. All fixed boundaries lie in [0,y_k], and the same argument gives Y<=2^(r-k+1)y_k for k<r; this also holds for k=r trivially. Now scale the positive coordinates by lambda=2^(r+2)/Y>=2 and take floors. The ordinary lower margins stay >=1, since flooring a two-summand lower bound loses strictly less than 2; ordinary upper margins remain >=0 by subadditivity of floors in the appropriate direction. Order and y_1>=2 hold; the extra inequality also remains true, because floor(lambda*y_s)-sum floor(lambda*y_i) > lambda-1 >=1 (replace any frozen y_0 term by 1, no larger than floor(lambda)). The new top is exactly 2^(r+2), and the suffix estimate ensures each y_k>=2^(k+1), in particular the desired lower bounds. QED.

Apply the lemma to the required additional row, feasible from the given integral representation. The new prefix top M'=4B. For I,S, choose every gap equal to y_e; for I,P,S choose the merged gap y_e and the two unmerged gaps y_p. In the first case I acts identically and S crosses all three. In the second, P crosses its unique merged gap but none of the other adjacent gaps; from the merged starting position it cannot cross a second gap since that distance is >=y_p. Thus exactly the desired actions hold. The extra inequality ensures their total span G<=y_s-1<=4B-1. Set x_4=T and recover x_1,x_2,x_3 by these gaps. Then x_1>=12B+1>=2M', all dyadic bounds hold, and 2x_1>=T+1 makes every internal pair saturate. This finishes all 40 chains.

## 4. Nonsaturating internal class: five finite templates

Write the internal table in upper-triangle row order, on ranks 1,2,3,4. The exhaustive table check in the certificate script finds exactly these five nonsaturating internal monoids:
3444444444, 2444444444, 3344444444, 2344444444, 3344344444.
For each, 1+1<4 implies x_4>=2x_1 in every original integral witness, so the top-class span is >=x_1>=2y_r for nonempty prefix. Therefore the map S=4444 cannot occur among prefix actions, since such an action would require y_a>=x_4-x_1+1>y_r. The script filters the 40 chains by absence of S and by the internal compatibility f(i+j)=f(i)+j, leaving precisely the following nine possibilities (all allow an empty prefix):
- 3444444444: I alone, I,1334, or I,2244.
- 2444444444: I alone or I,1244.
- 3344444444 and 2344444444: I alone.
- 3344344444: I alone or I,2234.

Use the original exact dyadic prefix witness with top B (not the transformed prefix). If a nonidentity map P occurs, let E=y_e with e its preceding last I rank, or E=1 if I has no positive rank; thus 1<=E<=B. Otherwise put E=B. All constructions have x_4=16B. Specify the coordinates or gaps as follows:

| Internal string | New coordinates or gaps |
|---|---|
| 3444444444, I or 1334 | x_1=8B, gaps (7B-E,E,B) |
| 3444444444, 2244 | x_1=8B, gaps (E,8B-2E,E) |
| 2444444444, I or 1244 | x_1=6B, x_2=10B+1, x_3=16B-E |
| 3344444444 | (x_1,x_2,x_3)=(6B,9B,11B) |
| 2344444444 | (x_1,x_2,x_3)=(5B,9B,13B) |
| 3344344444, I or 2234 | (x_1,x_2,x_3)=(7B,7B+E,13B) |

The internal constraints can be checked directly from the strings: e.g. for 2444444444 the only nonsaturating pair is 1+1=2, with x_2+1<=12B<=x_3 and x_1+x_2=16B+1. For 3444444444, x_3+1<=2x_1=16B and every other pair is >=x_1+x_2>=16B+1. For 3344444444, the two nonsaturating sums 2x_1=12B and x_1+x_2=15B lie in [11B+1,16B], and all others >=16B+1. For 2344444444, 2x_1=10B lies in [9B+1,13B], and x_1+x_2=14B lies in [13B+1,16B], all others saturate. Finally for 3344344444, all low-low pairs among 1,2 lie in [13B+1,16B] because 2x_1=14B and 2x_2<=16B, and the least other pair is 20B. All inequalities hold for B>=1.

In every nonidentity chain the merged adjacent gaps are E, unmerged gaps are >=B. The map P merges either one adjacent pair or the two disjoint pairs in 2244; it cannot cross a second gap, since any such distance is >=B. Thus y_a<=E realizes I, and E<y_a<=B realizes P exactly. If no P occurs every gap is >=B, so all positive prefix translations are identities. All consecutive gaps are positive and each x_1>=2B,x_2>=4B,x_3>=8B. This concludes the proof.

## 5. Scope, replay and next direction

Run python3 sims/top4_extension_cert_agent1.py from the problem folder. Exact replay output:
PASS 14 maps, 40 closed commuting chains, 36 ordinary chains, 305 distinct cycle forms, 469 simple cycles; 6 internal tables and 9 admissible non-saturating action chains.

No numerical feasibility conclusion is used in the theorem: the ordinary chains use exact cone certificates; the exceptional chains use the proved one-extra-row lemma; the five other monoids have explicit affine witnesses. The conjecture for arbitrary top-class size remains open. The next frontier is top size five and the elimination of more than one extra cycle inequality by a determinant-budget argument. This is a partial theorem, not an original-problem count. Independent review and scoped novelty remain pending.
