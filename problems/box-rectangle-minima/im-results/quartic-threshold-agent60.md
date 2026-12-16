# An unconditional quartic width threshold for the exact rectangle minimum

Agent60, 2026-12-13. Author-level improvement to the fixed-height component of Alm–Miller [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. The parity-corrected lower bound and eventual equality are prior internal work of Agents19/22. Agent19 obtained a polynomial O(a^5) threshold, and O(a^4) conditional on Hadamard order 4k. Here the **unconditional** threshold improves to O(a^4), and the Hadamard-conditional threshold to O(a^3 log a). This does not resolve unrestricted finite-width P4. External priority and independent review pending.

## Statement

For k>=4, a=2k or 2k-1, the exact formula B(a,b) of [Agent19](eventual-gap-agent19.md) holds whenever

    b >= 81920*k^4 + 1.

The constant is intentionally loose, and is not necessarily a numerical improvement at small k. The asymptotic improvement is unconditional. All constructions are finite and effective. If a Hadamard matrix of order 4k exists, a threshold O(k^3 log k) suffices. No new assumptions are made in the unconditional result.

We use the existing lower bound and integral target pair counts from [Sections 1–2 of the eventual-gap theorem](eventual-gap-agent19.md). Here is the notation for clarity. Set n=2k, tau=k(k-1), V=n(n-1), mu=b*tau/V, q=floor(mu), R=b*tau-V*q, and L=V*C(q,2)+q*R. If b is even then B=L. If b is odd put D=(k-1)(b-1)/2-(2k-1)q, t=max(0,-D,D-k); B=L+k*t+(k*t mod 2). At height 2k-1 replace V,tau by (2k-1)(2k-2),(k-1)^2 and the odd gap by (k-1)t. The quantities mu,q,D,t do not change.

The target even-height pair counts Y_ij (both-one counts) and row degrees d_i supplied by Agent19 have the following properties:
- d_i is floor(b/2) or ceil(b/2), and sum d_i=kb;
- sum_{j!=i}Y_ij=(k-1)d_i;
- |Y_ij-mu|<=2; the both-zero counts are b-d_i-d_j+Y_ij;
- their exact rectangle sum equals B(2k,b).

Thus it suffices to realize Y and d by actual balanced columns, after a uniform balanced shift. We do not assume any bound on the signed multiplicities in the old proof.

## 1. Sparse assignment rounding

Suppose a finite collection of variables is partitioned into groups, each group summing to one, with 0<=x<=1. There are also linear constraint rows with coefficients of magnitude at most one; each variable has nonzero coefficients in at most s such rows. There is an integral one-choice-per-group rounding that changes each extra row sum by at most 2s.

Proof: call variables strictly between zero and one floating, with F their number. Each group with a floating variable has at least two, hence at most F/2 group equations are active. Keep an extra row as an exact equation only if it has >2s floating nonzero coefficients. Counting incidences, there are at most sF/(2s+1)<F/2 such rows. A nonzero homogeneous kernel direction on the floating variables therefore exists. Move in that direction until some variable hits 0 or 1. Keep that variable fixed thereafter. Iterate until none float. Once an extra row is discarded, it has at most 2s floating variables and can never again have more; its sum was preserved until that moment. Its total subsequent change is at most 2s. This also applies to rows that were initially discarded. All data can be rational; linear algebra and boundary choices give a finite exact procedure. No probabilistic rounding is needed.

## 2. Bounded-congestion four-cycle trades

Lemma. On the edges of K_n, n=2k>=8, let Z be an integral symmetric edge array with all vertex degrees zero, and max |Z_uv|<=5k. Then Z is a sum of signed unit four-cycle trades (alternating signs on a cycle of four distinct vertices), with at most 238k trade occurrences involving any given edge. Multiplicity and both signs count toward this bound.

First split positive and negative entries into individual signed edge units. At each vertex pair the positive and negative incident stubs bijectively; the resulting edge-unit walks are alternating closed even circuits. Pair consecutive edges on each circuit to form wedges e_ca-e_cb, where a,b,c are distinct (an edge cannot have both signs in the original array). Each original unit occurs in exactly one wedge. At each endpoint vertex the total signed endpoint count of the wedges is zero: centered wedges contribute zero degree, and Z has zero degrees.

For each wedge choose a vertex z outside {a,b,c}. Write

    e_ca-e_cb = (e_ca-e_cb-e_za+e_zb) + (e_za-e_zb).

The first summand is a legal trade and the second a residual wedge. Initially choose z fractionally uniformly among the n-3 possibilities. Let W be the signed residual edge array. The fractional expected W_uv equals -Z_uv/(n-3). Indeed, for the residual edge uv, count signed endpoint occurrences at u and v (these totals are zero) and omit the forbidden anchors. Wedges having both endpoints u,v contribute opposite signs and cancel in this omitted count; wedges with center u or v contribute precisely the original signed edge units of uv. The total fractional unsigned load of residual occurrences on uv is at most 2(n-1)*5k/(n-3), since the total absolute endpoint count at any vertex is at most (n-1)*5k. This is less than 15k for n>=8.

Apply Section 1 to the choice of anchor for each wedge, with both signed and unsigned residual load rows for each edge. Each choice affects at most four rows, so errors are at most 8. The resulting integer W has degree zero (each removed trade has degree zero), and max |W_uv|<=5k/(2k-3)+8<=12. The first collection of trades has per-edge load at most 5k+15k+8=20k+8.

To finish any residual W with max entry M1<=12, split it into wedges as before and fix an anchor z0. Replace every wedge not containing z0 by a trade at z0 and a residual wedge centered there. Wedges already containing z0 are left untouched. The per-edge load of the new trades is at most n*M1: original edge occurrences contribute <=M1, and each auxiliary star edge <=(n-1)*M1. The remaining degree-zero array U is supported on the star at z0 plus non-star edges from wedges with endpoint z0. The absolute non-star mass is at most A=(n-1)*M1; the degree-zero condition gives star mass at most 2A. Choose a second anchor z1. Eliminate all edges ij avoiding both anchors by trades e_ij+e_01-e_i0-e_j1, with total absolute coefficient <=A. The remaining L1 mass is <=3A+4A=7A and is supported on the two stars. Its zero degrees imply U_01=0, U_0i=-U_1i, and sum_i U_0i=0. Fix a third vertex z2 and eliminate U_0i for i not among the three anchors by trades e_0i+e_12-e_02-e_1i. Total absolute coefficient <=7A, leaving zero. Thus the crude finish has per-edge load at most n*M1+8A<=9n*M1<=216k. Together the total is <=236k+8<=238k. QED.

## 3. Uniform periods covering all oriented four-vertex patterns

Let h be the smallest power of two greater than k; k<h<=2k. Use the round-robin one-factorization of K_{2k} (residues modulo 2k-1 and a vertex at infinity). For each matching with k edges choose distinct nonzero linear forms on F2^s, h=2^s. For each x in F2^s make a column by choosing one endpoint of each edge according to the corresponding linear form, independently allowing a fixed orientation flip on each edge. This gives h balanced columns per matching. Every row appears in h/2 of them; any two rows on different matched edges occur together h/4 times in each color. A matched pair never occurs together. The full period P=(2k-1)h has uniform colored pair count lambda=(2k-2)h/4 and all row degrees P/2. P<=4k^2.

A prefix of length b0 in [1,P] has row degrees d_i^0 with |d_i^0-b0/2|<=h/2 and both-one counts X with |X_ij-mu|<=h. For the latter, write b0=sh+r; full groups contribute (s-I)h/4, I in {0,1}, and the incomplete group contributes between 0 and r. Comparing with mu=b0/4-b0/[4(2k-1)] gives the bound (in particular the complete-group discrepancy is bounded by h/4, the partial-group discrepancy by 3h/4). Consequently |d_i-d_i^0|<=k (integers and h<=2k), |Y_ij-X_ij|<=h+2<=3k.

Construct a second uniform design D by taking L0=2048 copies of the full period, choosing all orientation flips independently and uniformly in each matching group. Denote its width by P'=L0*P. For any two disjoint two-element sets A,B of distinct rows we want A contained and B disjoint from a column. At most six of the matchings have any of the four vertices paired to one another; hence at least g=L0*(2k-7) groups put the four on distinct edges. In each such group, the fraction of its h columns realizing A-in/B-out is an independent random variable in [0,1] with mean 1/16. By the multiplicative Chernoff inequality for independent [0,1] variables, the probability their sum is below g/32 is at most exp(-g/128). For completeness, the exponential Markov bound uses E[exp(-sX)]<=1-(1-exp(-s))*E[X] and s=log 2; the exponent for the half-mean event is <=-(1-log 2)*mean/2<-mean/8. Union bound over fewer than n^4 ordered patterns gives failure probability at most (2k)^4 exp(-16(2k-7))<1 for all k>=4 (already less than one at k=4 and strictly decreasing thereafter).

Therefore there exists a design D with at least L0*(2k-7)*h/32>=P'/224 labeled columns realizing every such pattern. This is an existence proof of a finite object that can be found by exhaustive search of orientation bits; every candidate remains exactly uniform, not approximately uniform. Every specified pair of distinct rows lies inside at least P'/224 labeled blocks as well, by choosing two others outside. Labels distinguish duplicate columns.

## 4. The uniform neighbor design

For each labeled balanced block S of D take all k^2 labeled single-swap neighbors S-i+j, i in S, j outside S. Call the resulting design N(D). Its width is P'*k^2. It is an exact uniform balanced period. Indeed if a row is inside S it belongs to k(k-1) neighbors, otherwise k. Because every row is in P'/2 base blocks, every row degree is P'*k^2/2. For a pair uv the number of neighbors containing both is k(k-2), k-1, or zero according as both, exactly one, or neither belong to S. Summing over D gives uniform pair counts because D has uniform row degrees and pair counts. Both-zero counts are then uniform and equal to the both-one counts by row balance.

The key is that all corrections below can be placed among these labeled neighbors, with uniformly bounded negative multiplicity. We reserve ten copies of each labeled neighbor, in addition to the nonnegative prefix of Section 3.

## 5. Realizing the target with bounded negative multiplicities

Fix any b0 in [1,P] and the integral optimum Y,d for width b0. Start with the prefix X,d^0. Pair positive and negative units of the row-degree discrepancy d-d^0 to get transfers +e_i-e_j. Each vertex is incident to at most k such transfers. For each transfer there are at least P'/224 eligible labeled base blocks S containing i,j. Fix one t_S outside each S; use the signed neighbor columns

    +K(S-j+t_S) - K(S-i+t_S),

where K denotes clique edge-incidence, or equivalently the signed balanced columns themselves. Their row-degree change is +e_i-e_j. Each transfer changes a pair count only if that pair contains i or j, and by magnitude at most one; thus the total absolute change at an edge is <=2k.

Assign each transfer fractionally uniformly to its eligible labels. For a fixed labeled negative neighbor S-i+t, at most k transfer units can have a negative occurrence there (i is the positive-degree recipient). Fractional load <=224k/P'<1. Round the assignments using Section 1 with s=1, obtaining negative multiplicity at most two at each label. The corrected edge array has the correct degrees (k-1)d_i, and its difference Z from Y has zero vertex degrees and max |Z|<=3k+2k=5k.

Decompose this Z into the trades of Section 2. For each unit four-cycle trade choose its bipartition into two inside vertices and two outside vertices (all trade edges cross). At least P'/224 labels realize the pattern. It can be represented as a signed sum of four neighbors of such a block S. To check this, write z_ij for the alternating entries of the trade in S x S^c. Their row and column sums are zero. Assign coefficient -z_ij to K(S-i+j). Among pairs within S all contributions vanish (total and both relevant row sums are zero); among pairs outside S they vanish because each neighbor includes only one outside vertex. For a cross pair uv the contribution is sum_i(-z_iv)+z_uv=z_uv. The total coefficient is zero and row-degree change is zero, so this is a genuine four-column trade.

Assign each trade fractionally uniformly to its eligible labels. A particular negative neighbor S-i+j can occur only in trades involving edge ij, at most 238k occurrences by Section 2. Its fractional negative load is at most 238*224*k/P'<4, using P'=2048(2k-1)h, k>=4. Each assignment variable touches exactly two negative-load rows. Rounding with s=2 changes each by at most four, so the resulting negative multiplicities are at most seven. Combined with the degree correction, the total negative count is at most nine per labeled neighbor. Hence ten full copies of N(D) absorb every negative entry, even with repeated blocks. All multiplicities are nonnegative and all columns balanced.

The result has width b0+W, where W=10*P'*k^2<=81920*k^4, and both colored pair counts equal the signed optimum at b0 plus the uniform shifts from ten neighbor designs. This is an exact realization; no rounding of pair-count targets is permitted or used.

## 6. All sufficiently large widths, odd heights, and Hadamard corollary

Appending any uniform balanced period of even width w increases each colored pair count by the same integer lambda=w*(k-1)/(2*(2k-1)). It increases q by lambda and leaves R and the parity correction unchanged (for odd b, D changes by (k-1)w/2-(2k-1)lambda=0). Consequently an optimum signed pair-count target stays optimal under the uniform shift: the change in rectangle sum is exactly the change in L. The same applies to the actual balanced prefix plus corrections constructed above.

For b>=W+1, choose b0 in [1,P] with b-b0-W a nonnegative multiple of P. Apply Section 5 and append that many base periods. This proves the even-height statement.

At odd height 2k-1, each rectangle in an even-height optimum survives exactly 2k-2 of the 2k row deletions, so the mean deletion count is (k-1)/k * B(2k,b). The odd lower bound satisfies B(2k-1,b)=(k-1)/k*(B(2k,b)-epsilon), with epsilon=k*t mod 2 when b odd, zero otherwise. The mean is less than B(2k-1,b)+1. Every deletion has integral count at least this lower bound, so some deletion attains it (all do when epsilon=0). This gives the stated threshold at both heights. The small k cases are covered by prior exact formulas.

For the conditional refinement, suppose there is a uniform balanced period P0=4k-2, as furnished by a Hadamard matrix of order 4k (see [Agent19's construction](polynomial-threshold-agent19.md)). Keep the unconditional prefix period P and Sections 1–2 unchanged. Instead form D using m independent uniformly row-permuted copies of P0. For a fixed pattern A-in/B-out its realized fraction in a copy has mean

    p = k(k-1)*k(k-1)/[(2k)(2k-1)(2k-2)(2k-3)]
      = k(k-1)/[4(2k-1)(2k-3)] >= 1/16.

The fractions are independent and bounded in [0,1]. For m>=2048+ceil(1024 log(2k)), Chernoff plus union bound gives a D with every pattern realized by >=m*P0/32 labeled blocks. All loads in Section 5 remain bounded by the same constants (replace 224/P' by 32/(m*P0), which is smaller than needed for the inequalities). N(D) now has O(k^3 log k) columns. Ten copies again suffice; all widths b>=10*m*P0*k^2+1 are attained by the same residue argument. This is conditional only for the improved exponent; the quartic unconditional theorem does not use a Hadamard conjecture.

## Scope

The main new ideas are the per-edge congestion bound for degree-zero integer trades, an exact four-pattern covering period, and sparse assignment rounding into its uniform single-swap neighborhood. These replace the old use of a whole period per unit of negative signed multiplicity. They do not prove all finite-width instances of P4, or claim external novelty clearance. The proof is mathematical, not based on unsuccessful searches or sampling as evidence. Independent review requested, particularly of Sections 2 and 5.
