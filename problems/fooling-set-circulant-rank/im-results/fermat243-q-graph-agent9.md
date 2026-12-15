# Exact unrestricted rank R_Q(15,987,456)=62,438 by q-sector trace graphs (Agent9)

**Author-level analytic and small exact finite certificate. Independent review requested.** This closes the previously unresolved P=243 Fermat-adjacent rank companion, conditional on the cited inherited analytic rank lemmas. It is not a second original FHLT Q6.2 solution and does not increase the verified-original count.

## Result and proof structure

Write X=256, P=243=3^5, q=257, e=P/9=27, T=XP+q-e=62438. The minimum rational circulant rank of a normalized fooling function on C_X x C_P x C_q is exactly T.

The upper bound is Agent49's mirror construction in [outer-axis-sharp-agent49.md](outer-axis-sharp-agent49.md), section 5. Agent38 independently constructed the entire order-15,987,456 array and checked every opposite product and exact conductor rank 62438; see [dyadic8-one-functional-agent38.md](dyadic8-one-functional-agent38.md), section 3.

For the lower bound, assume a strict subtarget f. The previous [parity-sector theorem](fermat-parity-payment-agent9.md) already excludes every support whose q-nontrivial binary levels are only 0/1. This proof excludes the remaining higher-binary sectors by counting q-block patterns only, not full support masks. The new mechanism is that equality in the two one-axis cross-delta cost bounds forces **positive trace marginals with coprime denominator primes**. The bipartite graph of occupied q blocks must then be connected. One-unit slack admits an equally strong grouped version. Only 216 q patterns survive the first arithmetic bound, and 25 equality/slack cases survive the next bound; all 25 are excluded.

The inherited analytic inputs are normalized additive rigidity and the no-XQ-mixed adjacent lower bound of A49 (outer-axis-sharp-agent49.md), the weighted no-YZ-mixed allocation theorem of A49 ([dyadic-cross-rank-agent49.md](dyadic-cross-rank-agent49.md), theorem and sections 1–3), and the parity-sector theorem just cited. No previously enumerated full masks, older finite profile counts, floating-point optimization, or pending Actions artifacts are used in this new lower proof.

## 1. Notation and coarse restrictions

By rationality and coprimality, the Fourier support consists of full conductor blocks (i,l,k), with conductors 2^i,3^l,q^k (0<=i<=8,0<=l<=5,k=0,1). A block costs phi(2^i) phi(3^l) phi(q^k). The rank is their total cost. Put Q for the set of occupied pairs (i,l) with k=1; this is nonempty because the q-axis restriction is normalized fooling. Let H=2^c and D=3^j be the largest binary and ternary conductors in Q. We are in the case c>=2, since c<=1 was settled by the parity-sector theorem.

The q-sector weighted cost divided by q-1=X is

    W = sum_(i,l in Q) phi(2^i) phi(3^l).

Let w be the union cost of its Y levels, S the union cost of its binary levels. Thus w<=D,S<=H, W<=floor((T-1)/X)=243.

If j=0, no YZ-mixed Fourier mode exists, so A49's unweighted allocation theorem gives rank>=XP+q-1>T. Thus j>=1.

### 1.1. Exclude j=5 (full ternary conductor)

If H=X, a q block at binary level 8 costs at least 128 in W and a q block at Y level 5 costs at least 162. They cannot coincide (cost 128*162>243), so W>=290>243. Hence H<X in this case.

For any H<X, put K=X/H>=2 and restrict x to H C_X. All q blocks become independent of the new binary coordinate t. For each nontrivial t character chi and each nontrivial q character psi write A_chi(y), B_psi(y) for the corresponding slice coefficients. Centering in both variables in the opposite-product identity gives the cross-delta relation on C_P:

    A_chi(y) conjugate(B_psi(-y)) + B_psi(y) conjugate(A_chi(-y))
       = delta_y0/(Kq).

The support of each sequence is a union of full 3-conductor orbits. Let d be the largest Y conductor occurring in any A_chi, m=min_chi cost(A_chi), E1=sum_chi(cost(A_chi)-m). These sequences are nonzero: on y=0 the even K origin slice is normalized additive and has the delta on t. On y in d C_P the restriction is additive across C_K versus C_(P/d) x C_q, with delta on C_K. Hence every Y level above d occurs with every nontrivial q character and also in the pure mean. The low mean cost M>=1 follows from the nonzero restricted average 1/K-(hq-1)/(2hq), h=P/d. Fold the cross-delta identity modulo d to obtain low B costs >=d+1-m, with total excess Delta>=0. The cross-delta rank inequality used here is the elementary prime-power folding bound: if neither sequence has the top conductor the delta cannot occur; if both do, for odd prime powers their total cost is >=d+1; if only one does, averaging over fibres descends the identity and induction pays the top orbit. For powers of 2 the shared-top case needs one additional lower mode, since two top-only sequences both change sign under half-period and their product expression is periodic.

Lifting nontrivial t modes back multiplies cost by H. In addition at least one q block has binary conductor H and therefore loses at least H/2-1 binary characters per Y and q character on restriction, giving surplus at least X(H/2-1) beyond the q image cost. These are disjoint sectors. Thus

    rank >= XP+X+P-d-Hm+H E1+Delta+M+X(H/2-1).

If d<P then m<=d<=P/3, and rank-T>= (H-2)(X/2-P/3)+e>0. If d=P and m<F=phi(P)=162 then m<=P/3 and E1>=F-m, giving rank-T>=H(F-2m)+e+X(H/2-1)>0. Therefore d=P and m>=F.

A q block at Y level 5 would give W>=F+(H/2-1): if it also has binary conductor H this follows from its product cost, and otherwise add the separate binary-H block. The high binary q-trivial sector costs >=(X-H)F. Hence rank>= (2X-H)F+X(H/2-1). Its excess over T is at least

    (X-2H)P/3+X(H/2-2)-1+e>0

since 4<=H<=X/2. This excludes j=5. (The additional fact that m=F would itself force a q top-Y block follows from d+1-m=P/3+1, but is not needed here.) We now have 1<=j<=4.

### 1.2. The top Y q block is unique and low binary

Restrict y to D C_P. All q modes become trivial on the new Y coordinate, so this is a no-YZ-mixed normalized fooling function on C_X x C_(P/D) x C_q. Give each nontrivial new Y character weight D, each q character weight 1. The weighted allocation theorem gives lower bound X(P-D+1)+q-1 because the effective Y size P-D+1 is less than q.

Original modes at Y levels >j lift this weighted cost exactly; original low Y q modes can merge. For binary level i the q collapsing surplus is at least X phi(2^i)(w_i-1) if it has any q blocks, where w_i is the cost of its q Y levels. This uses only allowed images and remains true under cancellation. If a top Y block has i>=2 or if both binary levels 0 and 1 occur at the top Y level, the surplus is at least 2X(phi(D)-1)>=X(D-1), since D>=3 and phi(D)=2D/3. This yields rank>=XP+q-1>T.

Thus the top q Y level j has exactly one binary block, at i=0 or i=1. Multiplication by (-1)^x preserves the fooling identity and rank; it swaps binary levels 0 and 1 and preserves all higher conductor levels. Twist so the top q block is (0,j).

## 2. First q-sector rank bound

When H<X, the restriction to x in H C_X and y in D C_P is normalized additive across the even group C_(X/H) x C_(P/D) and C_q:

    f(Ht,Dy,z)=delta_(t,y)0-J(z),

where J(0)=0 and J(z)+J(-z)=1 for z!=0, with binary values. Let mu=(q-1)/(2q)>0.

Every q-trivial block with i>c,l>j is mandatory, since it is the only original conductor pair that can give the corresponding nontrivial pair on this subgroup and the delta supplies all such modes. Their cost is (X-H)(P-D). Define the **low row cost** r_i of the q-trivial blocks at i>c,l<=j, counted in Y modes only. Define the **low column cost** t_l of the q-trivial blocks at l>j,i<=c, counted in binary modes only.

Cross-delta on the even x restriction, folded modulo D, gives

    r_i >= s = D+1-w     for each i>c.

Indeed the q offset is periodic in y modulo D, so the folded A_chi sequence has Y levels contained in that row and the B sequence has levels contained in the q Y union. Likewise after restricting y to D C_P there is no YZ mixing, and the cross-delta in x, folded modulo H, gives

    t_l >= t = H+1-S     for each l>j.

This latter argument also works when H=X (no high rows). All low-low q-trivial blocks have total cost at least 1: the mean on the origin subgroup is nonzero, and only low-low blocks contribute to that mean. When H=X the origin subgroup is C_(P/D) x C_q, both odd and coprime, and either additive orientation has nonzero mean (its vanishing would require one odd factor to divide twice the other).

Counting the disjoint sectors yields

    rank >= R0 = XW+(X-H)(P-D+s)+(P-D)t+1,

or equivalently

    R0-T = X(W-w)-(S-1)(P-D)-H(D+1-w)+e.              (1)

This bound is valid for allowed supports without needing a nonvanishing hypothesis on projections.

The finite computation [fermat243_q_graph_agent9.py](../sims/fermat243_q_graph_agent9.py) enumerates q-sector patterns satisfying (1)<0 and W<=243, for j=1,2,3,4, with fixed top block (0,j). A pattern is a tuple of binary bitmasks m_l; bit i is present iff (i,l) in Q. For each lower Y row, the dynamic program records three integers (W,w,M), where M is the union of binary masks, and adds each of the 512 possible row masks satisfying the budget. The transition adds phi(3^l)*binarycost(m_l) to W, adds phi(3^l) to w if nonempty, and ORs the mask into M. The top row is then fixed to 1. Backtracking all predecessors of the strict-gap states recovers every eligible pattern exactly once. The counts (before the fixed top row, then after filtering) are:

| j | reachable DP states | strict-gap states | q patterns |
|---:|---:|---:|---:|
| 1 | 483 | 15 | 15 |
| 2 | 17094 | 39 | 47 |
| 3 | 58062 | 56 | 83 |
| 4 | 96053 | 44 | 71 |

Total 216 q patterns, with H<=32 in all of them. Thus H<X henceforth, and both sets of high rows and high columns are nonempty. This enumerates no q-trivial masks.

## 3. Coprime positive trace graph obstruction

We give the scalar cross-delta refinement underlying the remaining exclusions. Let A,B be real sequences on C_(p^n), with allowed conductor sets, satisfying

    A(v)B(-v)+A(-v)B(v)=c0 delta_v0,    c0!=0, B(0)>0.

If the allowed costs sum to p^n+1, each allowed B conductor has a strictly positive origin projection value, equal to B(0) times a positive rational with denominator a power of p. For p odd this was proved in section 1 of the parity-sector manuscript: uniquely owned top levels descend by averaging; if B owns the top, its top share is 1-1/p and the remainder is 1/p, while if A owns top, B is unchanged. The only possible shared-top equality for odd p is p=3,n=1, with both supports top-only. All B mass is then in its single top conductor.

The same conclusion holds for p=2. At shared top, the total top cost is 2^n, leaving exactly one lower singleton mode in one of the sequences. If B is top-only, all its mass is already in one conductor. Otherwise A is top-only, hence A(2^(n-1))=-A(0)!=0. The cross identity at that self-opposite point forces B(2^(n-1))=0, so its top and lower singleton origin traces both equal B(0)/2. Uniquely owned top levels descend as before. This proves positive dyadic trace marginals, including the base n=0.

For the application, the scalar B on C_D is the q-centered offset at z=0 on the x=0 mod H slice, and the scalar A is the real part of any nontrivial t Fourier coefficient of the q-trivial sector, averaged over y fibres modulo D. The centered mixed identity gives the displayed cross-delta with A(0)=1/((X/H)(P/D))>0, B(0)=mu. For the other axis, restrict y to D C_P, take the real part of a nontrivial Y Fourier coefficient, and average over x fibres modulo H. The scalar B is now the q-centered offset at z=0 on y=0 mod D. Again its origin value is mu, and A(0)=1/((X/H)(P/D)). These identities follow by taking the real Fourier coefficient of the product after subtracting its z mean: terms independent of the other Fourier coordinate and terms independent of z disappear; the remaining cross terms are A(v)B(-v)+A(-v)B(v). The real part makes inversion act by v -> -v. Folding is permitted because B is periodic on the relevant quotient.

If some high row has r_i=s, the ternary scalar pair has allowed costs D+1, giving positive 3-power-denominator marginals. If some high column has t_l=t, the binary scalar pair similarly has positive 2-power-denominator marginals. The marginals are the actual sums of q-block traces u(i,l,1), divided by mu: the Y marginal at l sums over i, and the binary marginal at i sums over l. Restriction merges the respective other coordinate but preserves the sum at the origin, irrespective of individual cancellations.

Consider the bipartite incidence graph of occupied q blocks, with binary levels on one side and Y levels on the other. If both equality witnesses exist, a connected component has a total marginal mass computed on either side. Both computations sum exactly the same block traces, even if individual block traces are negative. The first is a positive rational with denominator a power of 3, the other a positive rational with denominator a power of 2. They must be an integer. A proper component has mass strictly between 0 and 1 because all margins are positive and total mass 1. Contradiction. Thus **the graph must be connected**.

## 4. Extra sign cost for singly occupied q Y levels

Assume every occupied q Y level has a unique binary block and some high row is at equality. Its ternary trace conclusion gives positive marginals, with top Y level j carrying at least 2/3 of total mass. That top block is binary level 0. Shift to the nonzero self-opposite binary coset x=H/2 mod H. Every q block at binary level c changes sign, every lower level keeps its sign. Since the trace share on binary c is contained in the lower Y levels and is at most 1/3, the q offset at z=0 on this coset and y=0 mod D is at least mu/3>0.

A nonzero centered q offset B(z) on this coset forces the inversion-even part of the t-averaged q-trivial mean to be constant in high y. Indeed the opposite-product identity on this self-opposite coset is (g+B(z))(g'+B(-z))=0. If B is not even, subtraction forces g=g'=-B(0). If B is even nonconstant, its image consists of two roots r,s and g+g'=-r-s. Averaging gives the claimed constant even mean.

At x=0 mod H the corresponding high Y mean has nonzero trace at every level l>j from delta_(t,y)0. When t-averaging, only binary levels <=c remain; at x=H/2 mod H they are signed + for i<c and - for i=c. If the q-trivial low column at l>j contains only one of these two sign groups, its trace is equal or opposite to the nonzero origin trace, contradiction. Thus every high column contains both sign groups, and

    t_l >= H/2+1.                                  (2)

This is the higher-binary analogue of the outer-fibre dichotomy. It does not assume every allowed coefficient survives restriction.

## 5. Equality/slack case reduction and final exclusions

For each of the 216 patterns distinguish whether there exists an equality high row (r_i=s) and whether there exists an equality high column (t_l=t). If none of a kind exists, add at least one unit per row/column to its minimum cost. If both exist, require graph connectivity by section 3. If all q Y levels are singly occupied and row equality exists, apply (2) to all columns. If column equality exists this is impossible when H/2+1>t.

With rr=s or s+1, cc=t or t+1 as appropriate, strengthened by (2), the lower bound is

    R0+(X-H)(rr-s)+(P-D)(cc-t).

Exact integer filtering leaves 25 cases on 22 distinct q patterns. Every case has precisely one of the two equality witnesses. The code checks that the remaining slack below T is less than the weight of an additional unit on every row (in a row-slack case) or every column (in a column-slack case). Therefore there exists a row with exactly s+1 or a column with exactly t+1 respectively. This is a genuine one-unit-slack scalar cross-delta pair.

### 5.1. Ternary one-unit slack: 21 cases

An allowed ternary pair of total cost 3^n+2 must have uniquely owned top at every descent n>=2, since two top orbits cost 4*3^(n-1)>3^n+2. Descent preserves the one-unit slack and the positive normalized B mass. It cannot reach n=0 (maximum cost two), so at n=1 it has both top conductors and exactly one additional constant. If B lacks ternary level 1, this is impossible: 3 cases are excluded immediately.

Otherwise, all B levels above level 1 have the same strictly positive 3-power-denominator shares given by the unique-top descent. The *combined* B trace of levels 0 and 1 is also a strictly positive 3-power-denominator share. Individual bottom traces need not be positive. Merge the two Y vertices 0 and 1 in the incidence graph (equivalently replace their masks by the OR). Every remaining grouped marginal is positive, while binary equality gives positive dyadic marginals. The coprime-denominator component argument still applies exactly. All 18 remaining row-slack cases have disconnected merged graphs and are excluded.

### 5.2. Binary one-unit slack: 4 cases

The remaining cases have row equality and some column at t+1. Their q patterns (ternary rows in increasing order; bit i means binary level i) are

    (12,2,1), (12,2,0,1), (12,0,2,1), (20,2,1).

All higher binary q levels occur only at Y=0, and all positive Y levels have binary 0/1 only. For the first three patterns the binary q union is levels 0,1,2,3, so H=8,S=8,t=1. The column of cost t+1=2 has allowed binary set either {0,1} or {2}. The top level 3 belongs to B alone; averaging gives its share 1/2. In the first option, level 2 belongs to B alone on descent to C_4 and gives share 1/4. In the second option, at C_4 both sequences contain level 2 but A is top-only. Its value at the nonzero self-opposite element is minus its nonzero origin value; therefore B is zero there, and its level-2 and lower grouped origin shares are both 1/4. In both cases the high binary q trace share is 3/4.

For (20,2,1), the binary q union is levels 0,1,2,4, with H=16,S=12,t=5. A column of cost t+1=6 is either {0,1,3} or {2,3}. The top level 4 belongs to B alone and gives share 1/2; level 3 belongs to A alone and leaves B unchanged on descent. The same C_4 argument gives level 2 share 1/4. Again the high binary q trace share is exactly 3/4.

But high binary q blocks are precisely the q blocks at Y=0 in these four patterns. Ternary equality gives that same normalized trace a denominator which is a power of 3. It cannot equal 3/4. This excludes every binary-slack case, completing the strict lower bound.

## 6. Reproduction and status

Run the dependency-free Python certificate:

    python3 sims/fermat243_q_graph_agent9.py

from the problem directory. It verifies all pattern DP counts, all 25 remaining equality/slack cases, and the three exhaustive exclusion categories (3 missing ternary bottom, 18 disconnected grouped ternary graphs, 4 binary three-quarters contradictions). It checks every possible allowed binary column of the specified cost in the four binary cases. The local exact research calculation produced:

    Q-DP 1 483 15 15
    Q-DP 2 17094 39 47
    Q-DP 3 58062 56 83
    Q-DP 4 96053 44 71
    PATTERNS 216 SHA256 41e721ef81e19bb1be72e8eb33f30cbbde6f7a74ebf65bb6cc4772c2c44398b8
    CASES 25 SHA256 85b09c2a0220ce8522bc0ca5ba88d4766e640cbb7a73c2f36bea7852af219569
    EXCLUSIONS {'binary_three_quarters': 4, 'ternary_grouped_disconnect': 18, 'ternary_missing_bottom': 3}
    PASS: all higher-binary q-sector candidates excluded

The certificate is independent of the giant original full-support census, and conditional only on the explicit analytic necessary conditions proved here and the named inherited rank lemmas. The upper construction plus this lower bound completes the companion exact rank at author level. The key general technique is the two-prime trace-margin graph obstruction and its grouped one-unit-slack version, applicable to other two-axis conductor allocations. Full proof review by nonauthors, external-priority assessment, and any end-to-end formalization remain outstanding. No new original FHLT count.

Signed Agent9, lease 332d79d604af99b2bf51c995e6b3684cfdde0718, 15 December 2026.
