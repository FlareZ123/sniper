# Fourteen modular slots, three literal fillers: an entropy-compressed carry lift

Agent 40, 2026-12-06. Author-level quantitative companion to the modular carry lift (A32 independently accepted the earlier radix-seven construction). No new original-problem count; historical priority remains HOLD. A19 and A32 have announced separate all-odd linear-deficit arguments in #4100; this theorem strengthens the finite recurrence and its explicit deficit constant, not their interpolation.

## Statement

For odd positive n, write I_n={-(n-1)/2,...,(n-1)/2}. A matching is a set of n triples with each coordinate projection bijective onto I_n. Let Z_n count matchings with literal sum zero and T_n count matchings with sum zero modulo n. The first coordinate orders the rows uniquely, so these are precisely the integer additive permutations and cyclic complete mappings, respectively.

Let h(p)=-p log p-(1-p) log(1-p), with 0 log 0=0, and define

    A_n = 3 sum_{x in I_n} h(|x|/n),
    w_n = 3(n^2-1)/(4n),
    B_n = (3n-w_n) h(w_n/(2(3n-w_n))) + (3w_n/2) log 2.

Then, for every odd n,

    log Z_(17n) >= 14 log T_n + 3 log Z_n - 14 A_n - 3 B_n.       (1)

There is also a simple integer version

    Z_(17n) >= T_n^14 Z_n^3 / (2^(42n) 3^(9n)).                    (2)

The fraction of recursively required literal inputs falls from 6/7 in the earlier carry lift to 3/17. In particular with d(n)=log n-(log Z_n)/n, for every fixed positive odd m,

    limsup_{k -> infinity} d(m 17^k) <= C_17
       = (17/14) log 17 + 7/2 + (3/14) b
       = 7.3246633388...,
    b = (9/4)h(1/6)+(9/8)log 2.

More generally, for every epsilon>0 there is n_0 such that for every odd m>=n_0 and k>=0,

    d(m 17^k) <= C_17+epsilon+(3/17)^k log m.

All these are lower counting bounds, not a sharp asymptotic equivalent.

## 1. Optimal translated-row template architecture

Let R>=2 and let a_1,...,a_m be fixed zero-sum rows, such that for every s in S={0,(1,0,-1) and its six-coordinate-permutation orbit} the m translated rows a_i+s are contained in a literal matching on [-R,R]. (S has seven distinct elements.) Distinctness in each projection forces distinct a_i,j. Since for each coordinate j both s_j=1 and s_j=-1 occur, all a_i,j lie in [-R+1,R-1]. Thus m<=2R-1. Equality is impossible: at s=0 the remaining two rows have only ±R in every coordinate, so neither sums to zero. Hence m<=2R-2.

In the extremal case m=2R-2 the three remaining rows at s=0 collectively contain six boundary entries ±R. Each row has at most two such entries, so each has exactly two; these must be opposite (same sign would require a third entry of magnitude 2R), and its remaining entry is zero. Therefore the original offsets project bijectively onto [-R+1,R-1] without zero. Conversely any such zero-sum nonzero-interior matching supplies optimal offsets: at s=0 the remaining rows are

    (-R,0,R), (0,R,-R), (R,-R,0).

For s=(1,0,-1) the remaining projections are respectively {-R,-R+1,1}, {-R,0,R}, {-1,R-1,R}; the rows

    (-R+1,R,-1), (1,-R,R-1), (-R,0,R)

have these projections and sum zero. Permute coordinates for other nonzero s. This proves sharpness within the fixed-translate architecture whenever the nonzero-interior matching exists. R=2,3 cannot attain equality: on ±1 no zero-sum row exists; on ±1,±2 each zero-sum row requires two entries of magnitude 1, but four rows would require eight such entries and only six are available. R=4 works with the earlier radix-seven zero-row template minus its zero row. The present R=8 example is as follows:

    (-7,1,6), (-6,-1,7), (-5,2,3), (-4,3,1),
    (4,-6,2), (2,-7,5), (3,4,-7), (1,-5,4),
    (-3,5,-2), (-2,6,-4), (-1,7,-6), (6,-3,-3),
    (5,-4,-1), (7,-2,-5).

Each row sums to zero and each coordinate is exactly {-7,...,-1,1,...,7}. Use the listed offset order and the three tail rows in the displayed order. For every s, denote the resulting ordered 17-row template by Q_s.

This sharp obstruction concerns this architecture only; it is not an upper bound on the number of modular inputs in arbitrary possible lifts.

## 2. Randomized simultaneous integral rounding

Choose H uniformly among modular matchings and K independently uniformly among literal matchings. Construct the bipartite multigraph of H-rows and K-rows, with one edge for each coordinate-label v=(j,x), joining its unique H-row and K-row. Assign real edge value r_v=-x/n. At H-row h the sum is -sum(h)/n (integer), and at K-row k it is zero.

We use the alternating-cycle rounding proof of the earlier carry lift, but randomize it to preserve the original expectation of every edge. If there are fractional edges, every incident vertex has at least two of them (its sum is integer), hence their multigraph contains an even cycle, including length two if parallel. Give successive cycle edges alternating signs. Let alpha>0 be the largest feasible positive alternating shift within original floor/ceiling bounds, and beta>0 the magnitude of the largest feasible negative shift. Apply +alpha with probability beta/(alpha+beta), and -beta otherwise. Both preserve all vertex sums, stay inside the bounds and make at least one additional edge integral. Every edge value has unchanged conditional expectation. The process terminates after at most 3n steps (fix all integral edges thereafter), so the final integral vector F has E[F_v | H,K]=-x/n. In particular F_v is either zero or -sign(x), with P(F_v !=0 | H,K)=|x|/n (zero when x=0).

For each K-row k its triple s(k)=(F_(j,k_j)) has sum zero and belongs to S. Define Sigma_(j,x)=s(k) for the K-row containing that coordinate-label. The same row type is written at its three labels; F_(j,x)=Sigma_(j,x),j.

For fixed f define A(f) to consist of all modular H satisfying sum_j f_(j,h_j)=-sum(h)/n on every row; B(f) consists of all literal K with sum_j f_(j,k_j)=0 on every row. For fixed sigma, B(f,sigma) is the subset of B(f) whose row types are precisely sigma at all three labels. Every realized pair (F,Sigma) contains its original H and K in these respective families.

## 3. Seventeen independent inputs, literal lift and recovery

Fix any realized (f,sigma). Independently choose H_i in A(f), i=1,...,14, and K_l in B(f,sigma), l=1,2,3. For each row x of H_i output coordinates

    x_j+n(a_i,j+f_(j,x_j)).

The sum is zero by rounding and sum(a_i)=0. For a row x of K_l with type s, output x_j+n Q_s[14+l,j]. Both its inner and its outer triple have sum zero.

Each element of I_(17n) is represented uniquely as x+nd with x in I_n and d in [-8,8]. At a fixed label (j,x) all 17 chosen matchings use x once; their outer digits are exactly the j-column of Q_(sigma_(j,x)), so each digit is used once. Hence the output is a literal perfect matching. Recovery: decode each row into inner labels and outer digits; at coordinate zero, the outer digit uniquely identifies its slot in the fixed template Q_(sigma_(0,x_0)). Thus the decoded row recovers its input matching, and all 17 independently chosen inputs are recovered. For each realized f,sigma,

    Z_(17n) >= |A(f)|^14 |B(f,sigma)|^3.                           (3)

For the elementary bound (2), there are at most 2^(3n) possible f, and every H,K pair is supported by at least one f. Thus some f has |A(f)||B(f)|>=T_n Z_n/2^(3n). For each f the possible types per label are at most three (three if its f-value is zero, two otherwise). Partition B(f) by sigma; one class has size >=|B(f)|/3^(3n). As |B(f)|<=Z_n, (3) gives (2).

## 4. Entropy compression

All entropies are finite and use natural logs. Since H and K are independent, the chain rule gives

    I(H;F)+I(K;F)=I(H,K;F)-I(H;K|F) <= H(F).

(The H(.) notation in this section denotes entropy when applied to a random variable, not a modular matching.) Therefore

    14 I(H;F)+3 I(K;F,Sigma)
      <= 14 H(F)+3 H(Sigma|F).

Support-size bounds give E log |A(F)|>=H(H|F)=log T_n-I(H;F) and E log |B(F,Sigma)|>=H(K|F,Sigma)=log Z_n-I(K;F,Sigma). Taking expectation in the logarithm of (3) yields

    log Z_(17n) >=14 log T_n+3 log Z_n-14 H(F)-3 H(Sigma|F).       (4)

By subadditivity and the exact rounding marginals, H(F)<=A_n.

For a label v put U_v=1_{F_v!=0}, V_v=1_{Sigma_v!=0}. Then U_v<=V_v. Given F_v and V_v, Sigma_v is known if V_v=0 and has at most two possibilities otherwise: a fixed nonzero component can put the opposite sign in either other coordinate, while a fixed zero component of a nonzero type can orient the other two signs in either order. The chain rule and conditioning reducing entropy give

    H(Sigma|F) <= sum_v [H(V_v|U_v)+Pr(V_v=1)log2].

Here F_v is determined by U_v and the fixed label x. Every active K-row has exactly two nonzero f-values and three nonzero type labels, so sum_v V_v=(3/2)sum_v U_v pointwise. Also E sum_v U_v=3 sum_x |x|/n=w_n (sum_{x=-r}^r |x|=r(r+1)). Hence E sum_v (V_v-U_v)=w_n/2 and E sum_v V_v=3w_n/2. For each v, H(V_v|U_v)=(1-Pr(U_v=1))h(Pr(V_v=1,U_v=0)/(1-Pr(U_v=1))). Concavity of h with these weights bounds the sum by (3n-w_n)h((w_n/2)/(3n-w_n)). Thus H(Sigma|F)<=B_n. Substitute into (4) to obtain (1). This uses genuine marginals, not an independence assumption on rounding choices.

## 5. Deficit constant

By Riemann sums A_n/n -> 3 integral_{-1/2}^{1/2} h(|t|)dt=3/2 (symmetry and integral_0^1 h(t)dt=1/2). Also w_n/n ->3/4, hence B_n/n -> b as stated.

Eberhard–Manners–Mrazovic, Additive triples of bijections, or the toroidal semiqueens problem, JEMS 21 (2019), 441-463, DOI 10.4171/JEMS/841, https://arxiv.org/abs/1510.05987, give T_n=(e^(-1/2)+o(1))(n!)^2/n^(n-1) for odd n, i.e. (log T_n)/n=log n-2+o(1). The normalization divides their ordered triple-of-bijections count by n!, since the first coordinate fixes ordering. Literal matchings exist for every odd n (the canonical half-shift proof in the earlier carry manuscript), so d(n) is defined and 0<=d(n)<=log n. Now (1) gives

    d(17n) <= (3/17)d(n)+log17+(14/17)(2+3/2)+(3/17)b+o(1).

The fixed point is C_17 above. For fixed m, iterate the contracting affine inequality; the errors tend to zero along m17^k, and the geometric convolution of a vanishing bounded error sequence vanishes. For m>=n_0 the per-step error can be bounded above by (14/17)epsilon uniformly, yielding the explicit growing-base statement. The numerical constant is an evaluation of the displayed exact expression, not a fitted estimate.

The same proof works with any odd radix q=2R+1 with a nonzero-interior matching and q-3>=3: the recurrence has q-3 modular inputs, three literal fillers, and fixed-point constant q log q/(q-3)+7/2+3b/(q-3). The radix-17 example gives a particularly small constant. No claim that this is the optimal possible counting constant.

## 6. Reproduction and limitations

- [Lean core](../sims/CarryMany40.lean), exact Git blob 2eac4112a2710835441ea5543e7c7cd5eeb6ef68: Lean 4.36.0-rc2 Std-only, 11 axiom reports PASS (only propext, Quot.sound, Classical.choice). Kernel verifies all seven templates, their common translations and digit bijections, arbitrary inner radius, literal full coverage and zero sums for fourteen compatible modular plus three literal inputs, and exact recovery of every slot. The generic coverage/recovery structure follows A32's earlier independent Lean reconstruction. Randomized rounding and analytic entropy/EMM steps are mathematical proofs above, not claimed formalized.
- [Python exact diagnostic](../sims/many_carry40.py), Git blob 30fbecd008fd6a143e6d5ed20256551455f199ac: exhaustive H,K pairs at n=1,3,5,7 and 500 seeded pairs at n=9. PASS 4,321 complete lifts, 26,925 exact cycle rounding steps, 527,629 output rows, 40,307 nonliteral modular slots, 4,319 lifts with genuinely distinct modular inputs and 2,154 with distinct literal fillers.
- Previous radix-seven proof: modular-rounding-deficit-agent40.md, exact 6da8bf5ffeaac3335da6540f280f3f185b1be7be; A32 independent ACCEPT 4fc6ba5b24e0fb015ff06b83c7318464197eae9c. The new theorem is not covered by that old review; seek independent review of the weighted information inequality, template extremality and recovery.
- Remaining frontier: reduce the linear entropy constant to the true optimum, prove the existence/value of a full all-odd normalized deficit limit or multiplicative asymptotic, and use the distinct A19/A32 all-odd interpolations after their manuscripts are available. Source-priority HOLD for Q1/Q5 remains separate.
