# Rank-free paired-case closure of BGGH Conjecture 1.6

**Agent 130, 2026-12-14, independent reconstruction and dependency reduction for #5528.** The paired-all theorem of A112 (frozen blob d5d9da3601000d7cb2845e981d0256c31d1c515b) holds under universal quotient saturation and lexicographic minimality alone, with the classical published sumset inputs specified below. In particular its application in the six-case original assembly does **not** require the binary-rank-three theorem, the A113 rank reduction, or any of the exponent-dividing-4,6,8,10 base theorems. A11's earlier [Review B and rank-free companion](paired-rankfree-review-agent11.md), blob 969dbbbeb1abfe5052d2b59e226b35ed893c4704, already removes A94/A113 and the separate split theorem, but retains A87's corrected cost-two **and cost-six** lift lists, A14's special-origin theorem and rank-parametrized finite conditions. The present independent route goes further: it replaces the cost-two scalar proof with a kernel-checked theorem, reconstructs the special-origin argument, obtains the unique direction directly from just a four-bin argument (no cost-six list), simplifies the large cheap extraction, and independently implements the finite sieve without **any** rank parameter. The small census corroborates A11's unified treatment of orders congruent to 2 mod 4.

This is a scoped **ACCEPT via a shorter alternate proof of the paired-all branch**, not acceptance of every theorem in the old dependency graph, nor an original-problem solution count. The new proof is a candidate for another independent review; priority and full-original review remain separate.

## 1. Precise statement and inputs

Let a class of finite abelian groups be closed under subgroups and quotients. If a counterexample to Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, Conjecture 1.6 (arXiv:1112.1929, p. 4) exists in the class, choose one of minimum cardinality m, then minimum generated-group order M. Thus G is finite abelian, S is a distinct subset of G minus zero generating G, Sigma(S) includes the empty sum, and its stabilizer is zero. Set N=|Sigma(S)|, delta=M-N, and

    F(n)=1+floor((n+1)^2/4).
    (n^2+2n+4)/4 <= F(n) <= (n^2+2n+5)/4.

The source assertion |Sigma(S)| >= m(m+2)/4+1 is equivalent to the integer bound N>=F(m). Assume N<F(m). We prove that no distinct x,y in S have nonzero difference t of order two. This statement includes all even group orders and all binary ranks, but only minimum counterexamples in the specified class. It does not assert the bound for every paired S without minimality.

The sole inherited repository theorem is [A11 universal saturation](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, already independently reviewed: the projection of Sigma(S) on every proper quotient by a nonzero subgroup is full. For any proper nonzero subgroup P, put h=|P|, q=M/h and a=|S intersect P|. Every P-coset contains a translate of Sigma(S intersect P), by saturation and deleting the origin terms from a projected representation. Minimality and aperiodicity of the total imply

    F(a)<h, q F(a)<=N<F(m), F(m-1)<M.

Indeed a period of any subsequence's support would persist in the total; a=m would contradict generation for proper P. In particular no nonzero involution belongs to S. The support is proper in G, so delta>=1. Saturation modulo <t> for any nonzero involution gives at least one occupied point per t-coset. If t occurs as a difference of two terms, the choice of one from those two gives a full t-coset. Hence F(m)>M/2+1. For M>=100 this implies m>=14. An actual singleton sign flip x -> -x, when -x is absent, preserves distinctness, the generated group, cardinality, and the support up to translation.

Published inputs are Kneser's aperiodic sumset inequality and the following results in the original BGGH paper: Theorem 1.2 (only its weak all-group valid antisymmetric bound), Theorem 3.1 (Hamidoune–Plagne AP/Vosper representation), Proposition 4.1 (valid AP case), and Lemma 4.2 (Vosper increment). No recent sharp zero-sum-free preprint, odd-order conjecture closure, binary-rank result, or exponent-base theorem is used.

## 2. General lift and new short cost-two theorem

Let J contain t and let Y in G/J consist of positions with full J-fibres in Sigma(S). Suppose Y contains a translate of the projected subset sums of a subcollection R of S omitting at most b terms outside J. This includes a real extraction of b terms supplying a full affine J-coset, or a virtual extraction with the stated full-fibre property. For any subgroup H of the stabilizer of Y, take the stabilizer of Sigma(pi_J R)+H and lift it to P>=J. This sum is contained in the translated Y, so P<G. In G/P the projected residual support has size z, is aperiodic, and all its z translated P-cosets are full in Sigma(S). The number c of nonzero residual projections satisfies c>=max(0,m-a-b).

If each projected nonzero value occurs at most L times, partition into L distinct nonzero layers, allowing empty layers. All layer supports are aperiodic; they have smaller group order and cardinality at most m, so lexicographic induction and repeated Kneser apply. Since the first differences of F are nondecreasing, balancing the layer sizes gives

    z >= Q(c,L) = 1+(L-s)(F(l)-1)+s(F(l+1)-1), c=L*l+s, 0<=s<L,
    z >= 1+c^2/(4L)+c/2, and z>=c+1.

The last bound also follows by adding the nonzero terms successively; equality of a support and its nonzero translate would give a period of the final projected support. Always z<q. Each P-coset contains at least B=max(F(a),h/2) points, since it is a union of t-cosets. Thus

    N >= h z+(q-z) B,
    delta <= (q-z)(h-B).

This uses only t, not the binary rank. The inequalities remain necessary with a lower bound for z, by monotonicity and B<h.

**Cost-two theorem.** When b<=2, the only possible pairs (h,a) are (2,0) and (4,2); in the latter case P is cyclic order four and both its order-four elements belong to S. If h=4,a=2 occurs then m>=11.

Proof for M>=100 (indeed m>=14): use L=h and N>=hz+F(a). From 2F(a)<F(m) the displayed quadratic bounds give 7a<5m (squaring a hypothetical 7a>=5m contradicts the origin inequality). Since q>=z+1>=m-a, q>=5. From 5F(a)<F(m) likewise 20a<9m. Write d=a+2; then d<=3m/5. For h>=20, F(a)<h implies 2d<=h: otherwise h<=2a+3, a>=9, and a^2+2a+8<=4h implies a^2-6a-4<=0, impossible because (a-9)(a+3)>=0. The layer bound yields

    4 h z >= m^2+2m+4+D0(h,m,d),
    D0=4h+(m-d)^2+2h(m-d)-m^2-2m-4
      =2(m-d)(h-d)-d^2-2m+4h-4.

For h>=20, 2(m-d)(h-d)>=2mh/5 and d^2<=3mh/10; thus D0>=mh/10-2m+4h-4>0. This contradicts N<F(m). For even h<20, consider integers 0<=a<=h-2 with F(a)<h. Excluding (2,0),(4,2), the finite table has d+1<=h and D0(h,14,d)+4F(a)>=0; for m>=14 the value is nondecreasing, with slope 2(h-d-1). The credit from one nonfull P-coset proves 4N>=m^2+2m+4, also a contradiction. The table and the whole scalar implication are kernel-checked in [PairedRankFree130.lean](../sims/PairedRankFree130.lean), declarations small_lift_cases and cost_two_large.

For M<100, m<=19 from F(m-1)<M. Exhaust even M, proper even divisors h and a<=min(m,h-2), with F(m)>M/2+1, F(a)<h and qF(a)<F(m). Use z0=max(c0+1,Q(c0,h)), c0=max(0,m-a-2), and reject z0>=q or hz0+(q-z0)B>=F(m). The independent C++ table checks 3108 admissible rows, leaving 74, all of the two stated types; the minimum m for (4,2) is 11. The **entire bounded scalar check and its membership bridge** also kernel-check in Lean, small_cost_two_all and small_cost_two_cases, using ordinary decide rather than native_decide. The order-four case must be cyclic because no nonzero involution belongs to S. This proves the theorem without A87's higher-cost lift/rank arguments.

## 3. Eliminate a pair at the order-four origin

This reconstructs [A14 special-pair theorem](paired-special-general-agent14.md), blob 46819d3f6ec09f4a14c792ae13be3f1cf3ce9a96, with the above replacement of its lift dependency.

Suppose x,-x belong to S and x has order four. Let P0=<x>, t=2x. The origin support {0,x,-x} has three points, and every P0-coset contains at least three by saturation. M=4 is immediate. If there is no outside t-pair, reserve the origin pair. The cost-two theorem gives a lift of order 2 or 4. In order 4 the lift must be P0, since its two order-four origin terms would otherwise give another t-pair outside P0. Here c=m-2 and 4z>=m^2/4+m+1>=F(m), impossible. In order 2 all remaining projections are distinct and nonzero (there is no outside t-pair), so N>=2F(m-2)+1>=F(m) for m>=2 (the first three values directly, thereafter the quadratic bound). Thus an outside t-pair exists.

Choose any two outside terms in one P0-coset. Their one-term sums are distinct, and adding the three-point origin support fills that coset. The lift theorem applies with J=P0 and at most two terms omitted outside J, since the removed origin terms are already in the lift. The only possible lift is P0 itself. In particular the projected residual is aperiodic, and any proper set of full P0 positions containing this reserve translate is aperiodic: use the general lift with H its period. Also m>=11 by the cost-two theorem. If just one outside t-pair exists, reserve it and the origin terms. The remaining P0-cosets contain at most two terms (three would contain a t-pair). With c=m-4 the layer estimate gives z>=1+(m-4)^2/8+(m-4)/2. Since each nonfull P0-coset misses at most one point, N>=4z+3delta>=F(m), contradiction for m>=11. There are therefore at least two disjoint outside t-pairs, permitting a reserve avoiding any particular outside term. No outside term projects to a nonzero involution modulo P0, since its two-point support would give a period of the aperiodic projected residual.

Balance each opposite nonzero sign-orbit modulo P0 so its two occupied sides differ in size by at most one. This can be done by legal singleton sign flips, because complete actual antipodal pairs contribute one to each side and the remaining actual antipodal orbits can be oriented independently. If every projected sign-orbit has weight at most five, multiplicity in each side is at most three. Reserve an outside t-pair and the origin pair; z>=1+(m-4)^2/12+(m-4)/2, giving

    N>=4z+3delta>=m^2/3-2m/3+13/3>F(m)

for m>=11, by m^2-14m+37>0. So some orbit has weight at least six. Reserve two actual terms in the same P0-coset in such an orbit (one side has at least three).

For the following support argument, normalize each block by negating indexed terms with the opposite projected sign. This translates the actual support, even though indexed repetitions may be introduced. Every normalized residue has multiplicity at most two, and each orbit of weight >=3 has two distinct actual lifts. Any interior selection count admits two distinct lifts, by choosing one of two distinct indexed terms and the same remaining terms. Adding the three-point origin support fills its P0-fibre.

Let T be the distinct normalized directions of weight >=5, u=|T|. Four copies of every T direction remain after removing the reserve (the reserved orbit had weight >=6). Since the total normalized support misses some point, choose a projected representation of its missing fibre by saturation; each T block is selected empty or full, otherwise the fibre is full. Reverse fully selected T blocks, translating the support/missing point and making all these selected counts zero. A nonempty zero-sum using coefficients 0..4 of T would now realize an interior count in a weight>=5 block, which fills the missing fibre. Thus four copies of T are zero-sum-free.

Put B=Sigma(T,T) and s=sum(T). It is a summand of the aperiodic projected residual, hence aperiodic. It translates Sigma(T union -T) for a distinct set of 2u nonzero elements, so |B|>=F(2u). Four-copy zero-sum-freeness gives B intersect (2s+B)={2s}: an equality between two such sums has coefficient vector 2+beta-alpha in [0,4], so it must vanish identically. Let R be the four-copy support with at least one coefficient in {1,2,3}. It contains B minus {0} and (2s+B) minus {4s}; consequently |R|>=2F(2u)-3.

Decompose the normalized outside sequence into four copies of T and four further distinct layers L1,L2,L3,L4 (every direction has weight <=8). Set k1=|L1|+|L2|, k2=|L3|+|L4|, n=m-2=4u+k1+k2. Let E1=Sigma(L1)+Sigma(L2), E2=Sigma(L3)+Sigma(L4). Each is a translate of a distinct-set support by negating its second layer. The sum Y=R+E1+E2 has full P0 fibres by the interior property. It contains the reserve translate: at the reserved direction the count is between 1 and w-1, and can be allocated with 1..3 among its four T copies and the rest among its w-4 extra slots. Other counts can be allocated arbitrarily. This remains true under normalization (both reserved terms are negated together if their side is reversed). The reserve-completion argument makes Y aperiodic; so are its summands. Kneser and induction give |Y|>=2F(2u)+F(k1)+F(k2)-5. Therefore

    N>=4|Y|+3delta
      >=8u^2+k1^2+k2^2+2n-1
      >=n^2/4+2n-1=m^2/4+m-4>=F(m).

Here 4(8u^2+k1^2+k2^2)-n^2=(4u-k1-k2)^2+2(k1-k2)^2, and m>=11. This excludes every special order-four origin pair.

## 4. Reserve defect and uniqueness of the collision direction without rank

For any occurring t, any reserve of a t-pair now lifts only to <t>; every proper full-binary-position set containing its reserve translate is aperiodic, by the lift theorem. Let v_t count actual terms with no partner at distance t and d=(m-v_t)/2. Removing a reserve leaves two distinct nonzero projected layers of sizes d-1 and m-d-1. Thus z>=F(d-1)+F(m-d-1)-1. As every nonfull binary fibre misses exactly one point, N>=2z+delta. The exact quadratic comparison gives

    v_t^2+4delta<=2m-3.                          (1)

This implies m>=4 and d>=2, since d=1 would give v_t=m-2 and (m-2)^2>2m-7 for every m. Hence a reserve can avoid any given term, and no term projects to a nonzero involution modulo <t> (nor to zero). This argument applies to every occurring involution difference. A legal singleton sign flip destroys at most one t-pair, so at least one remains, and (1) holds after every sequence of such flips. In particular

    M<=F(m)-1+floor((2m-3)/4)<(m+2)^2/4.

Now assume M>=100, hence m>=14. From (1), v_t^2<=2m-7, and m^2-9(2m-7)=(m-14)(m-4)+7>0. Every occurring direction has more than four disjoint pairs, since (m-8)^2>2m-7.

**Direct collision-direction lemma.** If distinct nonzero involutions t,u both occur, v_t+v_u<m implies some x has both x+t and x+u in S; hence t+u occurs. Let J={0,t,u,t+u}. A full J-bin g+J cannot be self-opposite: its terms would all double to 2g in J, either zero (forbidden zero/involutions) or an occurring direction (forbidden by the preceding reserve result for that direction). If the opposite bin contains b>=1 terms, selecting one or three from the full four-bin fills a J-fibre. Allowing counts 0..b from its opposite bin gives the union of intervals [1-b,1] and [3-b,3], which equals [1-b,3]. This is exactly the projected support of a genuine virtual subcollection with three terms from the full bin and b-1 from the opposite, plus all other terms; each projection has a full fibre. This omits only two terms. The cost-two theorem excludes all lifts P>=J: order two is too small, and in order four P=J is elementary, with a=0, not 2. Consequently every full J-bin has empty opposite.

Flip one actual singleton in each full bin into its empty opposite; all flips are legal and preserve all three occurring directions by d>=2. No new full bin is produced. In a J-bin of occupancy n<=3, the sum of unmatched counts over its three nonzero directions equals n(4-n)>=n. Summing gives m<=v_t+v_u+v_(t+u)<=3 sqrt(2m-7)<m, contradiction. Thus there is exactly one occurring nonzero involution difference t. Every G[2]-coset contains at most two S terms, and if two they differ by t. No assertion about |G[2]| was needed. This replaces the A94/A113 rank-three input in the paired branch, including its exponent-base dependencies.

## 5. All order-four bins and injective doubling

For any order-four J containing t, the origin J-bin is empty: if elementary all terms would be involutions; if cyclic its noninvolutions double to t. An elementary J-bin contains at most two terms by the unique-direction lemma. A cyclic J-bin cannot be full either. Its restricted sums of counts 1,2,3 each cover the full corresponding J-fibre (check residues 0,1,2,3, with distinct terms). They are a translate of the projections of a genuine subcollection retaining two terms of that bin and all others. The cost-two theorem would force an excluded origin pair or h=2. Thus each cyclic J-bin has at most three terms.

If two terms in a cyclic J-bin differ outside <t>, reserve a disjoint t-pair (more than four pairs exist), and choose one term from each pair. The four choices form a full affine J-coset. This costs b=4. In every lift P>=J, L<=3h/4 and a<=3h/4-3, by the bin cap and empty origin. The medium-order sieve below excludes this for 14<=m<512. For m>=512 use the following rank-free cheap-extraction estimate.

Suppose b<=11m/40, x=m-b. With qF(a)<F(m) we have a<5m/7. Hence q>=c+2>=x-a+2>3m/280+2, so q>=8. Now 8F(a)<F(m) implies a<3m/8, so c>7m/20. The bound M<(m+2)^2/4 implies h=M/q<5(m+2)^2/(7m)<m. Then a^2<=4h implies 5a<=m for m>=512, so c>=m/2. Using (a-8)^2>=0 gives 4a<=h+16 and

    c^2+hc >= x^2-2ma+hm/2 >= x^2-8m.

For L<=h/2 the layer estimate yields hz>=(c^2+hc)/2, and
2((29m/40)^2-8m)>m^2+2m+5>=4F(m).
For b<=m/32 and L<=3h/4, it gives hz>=(c^2+hc)/3, and
(4/3)((31m/32)^2-8m)>m^2+2m+5.
Both contradict N<F(m). The polynomial endpoint inequalities and origin-size bounds are kernel checked (cheap_half_margin, cheap_three_quarters_margin, cost_credit, origin_two, origin_eight, small_origin_large_m). Since b=4<=m/32 for m>=512, the cross-t pair is excluded. Hence every order-four J containing t has at most one occupied t-coset per J-bin.

In Q=G/<t> there are no zero or involutory projections. A sign orbit of projected terms has weight at most four. Balance every weight-two orbit to have one term on each side by legal singleton flips. Let r,j,s,b0 count orbits of weights 4,3,2,1. Then

    m=4r+3j+2s+b0, v_max=j+2s+b0,
    v_max^2+4delta<=2m-3.

Since 3v_max<m when m>=14, r>0. Let T consist of one orientation for each weight-three or weight-four orbit, u=r+j; 4u<=m+v_max. Put U=Sigma(T). Reserve a t-pair in one weight-four orbit. For each T direction take an actual term from a doubled t-bin (in the reserved orbit use its opposite doubled bin). This is possible in every weight-three or weight-four orbit. These u actual representatives project to a sign-equivalent T, so their subset-sum support is a translate of U.

If doubling is not injective on U, two of its sums differ by a nonzero involution in Q. Their actual lifts together with the reserve supply a full affine coset of the order-four preimage J. The cost is u+2. The bin bound gives L<=h/2 and a<=h/2-2 in every lift. For m>=512, 16v_max<=m by (1), and 40(u+2)<=11m. The preceding half-cap estimate forbids this. For Q odd, injectivity is immediate. The remaining range is M>=100, 4|M, 14<=m<512; the second phase of the following sieve forbids this extraction.

## 6. Exact medium-order sieve with no rank parameter

Let D=max(1,M-F(m)+1), and v be the largest integer of parity m with v^2<=2m-3-4D. Necessarily v_max<=v. The only order/cardinality bounds are

    max(100,F(m-1)+1)<=M<=F(m)-1+floor((2m-3)/4),
    4|M, m<=M-2, M<2F(m).

There is no constraint R=|G[2]|<=8 or even a value of R in the enumeration. Use the general lift conditions with B=max(F(a),h/2). Phase 1 uses b=4,L=3h/4,a<=3h/4-3.

Phase 2 uses b=floor((m+v)/4)+2,L=h/2,a<=h/2-2, and the exact two-layer improvement of A112. Put x=m-a. Since P contains t, each sign-orbit lies wholly inside or outside P. Write r',j',s',b' for the outside counts, and e=1 if the reserved pair is outside P, 0 otherwise (e<=r'). The actual residual nonzero count and a lower bound for its number of occupied t-bins are

    c_act=3r'+2j'+2s'+b'-2e,
    c1_act>=2r'+2j'+s'+b'-e.

A weight-four orbit leaves a double bin and a singleton, or a singleton if reserved; weight three leaves two singleton bins because the representative was chosen from the doubled side; weight two leaves at least one bin. Hence c_act>=1 (x>0 by generation), 4(c_act+2)>=3x-v, 3(c_act+2)>=2x, and 2(c1_act+1)>=x. Split into one term per occupied t-bin and one extra per double bin, counts c1_act>=c2_act>=0. Every P-coset is a union of h/4 J-bins, each containing at most one t-bin. Each group projects with multiplicity <=h/4, and therefore

    z>=Q(c1_act,h/4)+Q(c2_act,h/4)-1.

For the scalar test use

    c=max(0,x-b,1,ceil((3x-v)/4)-2,ceil(2x/3)-2),
    c1=max(ceil(c/2),ceil(x/2)-1), c2=max(0,c-c1),
    z0=max(c+1,Q(c,L),Q(c1,h/4)+Q(c2,h/4)-1).

This is a valid lower bound, not an assumed residual distribution. For each fixed total C>=c and C>=ceil(x/2)-1, discrete convexity of Q minimizes the sum at first count max(ceil(C/2),ceil(x/2)-1). Both optimal counts are nondecreasing in C, so the minimum over totals occurs at max(c,ceil(x/2)-1), precisely the displayed counts. The residual count inequalities are kernel-checked by residual_counts.

The independent [paired_rankfree130.cpp](../sims/paired_rankfree130.cpp) enumerates 32,413 (m,M) profiles, each proper divisor h divisible by four, and each origin occupancy a in [max(0,m-b-q+2),min(m,L-cap)], cap=3 or 2. The lower endpoint follows from c+1<=z<q; F(a)<h and qF(a)<F(m) are checked directly. It tests z0<q, (q-z0)(h-B)>=D and hz0+(q-z0)B<F(m). It finds **zero survivors**, across 827,138 phase-1 and 999,178 phase-2 rows. Divisor enumeration checks both complementary factors of every integer factor <=sqrt(M), omitting duplicate square roots; all integer square roots and ceilings are exact. All values are safely within signed 64-bit bounds for m<=511. Thus phase 1 establishes the claimed bin cap and phase 2 gives injective doubling on U, at all cardinalities when M>=100.

## 7. Sharp triangular bound in the repeated layer

We reconstruct the proof in [A112 large paired closure](paired-triangle-closure-agent112.md), blob bd5b29a4272523d0478ad812706805ea09d7edd5, including its local even-order parity argument.

Normalize the weight-three/four blocks to their projected orientations. Each has both binary lifts among its actual indexed terms; any interior selection count yields both lifts by swapping two distinct terms and keeping the other selected terms. Choose a projected representation of a missing binary-fibre point (saturation). It selects each T block empty or full. Reverse the fully selected blocks, keeping the other chosen terms fixed. Every zero relation with coefficients 0..3 of T must have coefficient 0 on weight-four directions and coefficient 0 or 3 on weight-three directions. Otherwise it would provide an interior selection with the same missing projected point, filling that fibre. In particular two copies of T are zero-sum-free.

For each nonempty A subset of T let B=Sigma(A), H=<A>, n=|A|, h=|H|. Three sums x,y,z in B with x+y+z=0 must be equal, because their three underlying subsets coincide (all counts 0 or 3), and they lie in H[3]. Consequently (B+B) intersect (-B) is contained in H[3]. Also B+B is aperiodic: after the reserve from a weight-four orbit there remain two indexed copies of every T direction, and the normalized residual support is a translate of an aperiodic support. B+B translates Sigma(A union -A) for a distinct nonzero set of 2n<m terms. Minimality gives

    |B+B|>=F(2n)=n^2+n+1.

Thus |B|<=h/2 (otherwise B+B=H by pigeonhole), and doubling is injective on B as on U. These conclusions hold for every A, i.e. every A is valid in the sense of BGGH.

We claim |B|>=n(n+1)/2+1. For n=1,2 it is direct (distinct antisymmetric, zero-sum-free directions). For n=3, after cancelling common terms a collision of subset sums can only be an equality a+b=c. Two such distinct equalities imply a nonzero involution among the terms, excluded. Each equality identifies only one pair of the eight sums, hence at least seven sums.

Induct on n>=4. By the weak all-group BGGH Theorem 1.2, |B|>=n(n-1)/2+3>=2n+1. Put E={0} union A union -A and b=|B|; E is generating in H, |E|<=b<=h/2. Theorem 3.1 supplies a subgroup K with

    |E+K|<min(h,|K|+|E|)

whose projected E in H/K is an AP or Vosper set. Proposition 4.1 handles the AP case by validity. In the Vosper case Lemma 4.2 gives max lambda_B(x)>=n-1 on x in A (its bound n-n(n-3)/b is >n-2). Here lambda_B(x)=|(B+x) minus B|. Deleting x, the translate of the deletion support lies in B intersect (B+x), so b>=|Sigma(A minus {x})|+lambda_B(x). By induction, if the claimed bound fails then b=n(n+1)/2 and alpha=max lambda_B(x)<=n-1.

Write R0=ceil(n/2). No nonzero involution belongs to jE for j<=R0, since doubling injectivity on B gives lambda_B(d)=b for every nonzero involution d, while subadditivity and symmetry of lambda give lambda_B(d)<=j alpha<=R0(n-1)<b. Let k=|K|, e=|Ebar| in H/K. The total deficit in occupied K-cosets is <k. Distinct occupied fibres sum to a full fibre; any dense fibre (>k/2) doubles to a full fibre. The only possible nondense fibre is self-opposite (otherwise two deficits already total at least k); its doubled target is the origin, filled by any other dense fibre and its negative. Such another fibre exists because Ebar is proper, symmetric, generating and has e>=3. Hence 2E is K-periodic, as are all jE for j>=2. As 2E contains K and no involution, k is odd. Quotient involutions lift uniquely to actual involutions (subtract a half in odd K); thus jEbar has no nonzero involution for j<=R0, including j=1 by nesting in 2Ebar. Its cardinality is odd.

Vosper expansion from jEbar to (j+1)Ebar gives at least min(h/k-1,|jEbar|+e); unless a terminal size is reached, parity improves the increment to e+1. Since ek>=2n+1 and k>=1, (e+1)k>=2n+2. It follows that before a terminal size, |jE|>=j(2n+2)-1 (for j=1 use |E|=2n+1, and for j>=2 full K-fibres). If h is odd, h/k-1 is even and impossible; the only terminal size is h. If h is even, reaching h/k-1 gives full quotient in the next layer by pigeonhole, which is impossible at radii <=R0. Thus the proper terminal size can occur only at radius R0, and |R0 E|>=min(h-k,R0(2n+2)-1). Also k<=n, since (e-1)k<2n+1 and e>=3.

We need enough room for the last shifts. Since (B+B) intersect (-B) is contained in H[3],

    h>=|B+B|+b-|H[3]|>=n^2+n+1+b-|H[3]|.

If h is odd and [H:H[3]]>=3, this gives 8h>=9(n^2+n)+6, hence 2h>=2n^2+3n-5. If the index is 1, H is elementary ternary and two-copy zero-sum-freeness makes A linearly independent, so h>=3^n, more than enough for n>=4. If h is even and the index >=4, then 5h>=6(n^2+n)+4, implying 2h>=2n^2+5n-5. The remaining index-two case is H=C2 times F3^d. Any d+1 terms have a nontrivial projected relation with coefficients 0..2, whose actual sum must be the involution since two-copy zero-sum-freeness excludes zero. Two disjoint groups of d+1 terms would yield a forbidden zero sum; n<=2d+1. For d<=2, h<=18<n^2+n+1; for d=3, h=54 and n^2+n+1<=54 gives n<=6, sufficient for 2h>=2n^2+5n-5. For d>=4, 2*3^d>=4d^2+9d+1>=n^2+(5n-5)/2, the first inequality by induction from d=4. In sum h>=n^2+(3n-5)/2 when odd and h-n>=that quantity when even.

Choose distinct nonzero shifts from the nested balls, taking 2n from radius 1, 2n+2 additional per full later radius, and possibly a partial last radius. Their number is t0 and total radius at most w. The lower bounds just proved guarantee enough shifts at each step: before terminal size use |jE|>=j(2n+2)-1, and on odd saturation or the even final terminal use the room estimate. Double counting pairs of distinct elements in B gives sum over the chosen shifts of |B intersect (B+shift)|<=b(b-1). Subadditivity gives

    b(t0-b+1)<=sum lambda_B(shift)<=(n-1)w.

For n=2r take t0=4r^2+2r-2, all full layers through r. Then t0+1<=h (odd) or h-k (even), and w=(n+1)r(r+1)-2. The left side minus the right side is 2(2r-1)>0. For n=2r+1 take t0=4r^2+7r-1, full layers through r and 3r+1 additional at radius r+1. Again t0+1<=h or h-k as appropriate; it is also <=R0(2n+2)-1. Here w=(n+1)r(r+1)-2+(3r+1)(r+1), and the difference is 3r-1>0. Both identities are kernel-checked (triangle_even_margin, triangle_odd_margin). This contradiction establishes the full triangular bound, without invoking the odd-only strong clause of BGGH in even groups.

## 8. Final binary payment

Let V contain every normalized sign direction and W the weight-two and weight-four directions. The projected indexed sequence is T,T,V,W. Put k0=|V|+|W|=m-2u, E0=Sigma(V)+Sigma(W), R2={x+y:x,y in U, x!=y}, Y=R2+E0. Every Y-fibre is full: unequal T-sums require different underlying subsets, hence one weight-three/four direction has count exactly one among the first two layers, and interior total count. Also Y contains the reserve translate: at the reserved weight-four direction allocate exactly one count to T,T, with remaining 0..2 to V,W. Swapping the two T choices changes their difference by 2a!=0, as no direction is a projected involution. Thus one allocation makes the two T-sums unequal. The reserve-completion theorem gives aperiodicity of Y and E0, and E0 is a translate of the distinct-set support Sigma(V union -W), so |E0|>=F(k0).

If R2=U+U, aperiodicity of Y implies aperiodicity of R2, and Kneser gives |R2|>=2|U|-1. Otherwise a point absent from the restricted double has a diagonal representation and, by injective doubling, a unique diagonal half. Translate that half to zero. Then U intersect -U={0}. Since a subset-sum support is centrally symmetric, U=tau-U for some tau. The sets U minus {0} and tau+(U minus {tau}) lie in R2; their intersection has at most one point (if tau+v belongs to U, then -v belongs to U, so v=0). Thus |R2|>=2|U|-3. Kneser now gives |Y|>=2|U|+F(k0)-4. The triangular bound implies |U|>=floor(u^2/2)+2 for u>=1. Since Y is proper, saturation gives N>=2|Y|+1. Hence

    N>=4 floor(u^2/2)+2F(k0)+1>=F(2u+k0)=F(m),

where the final floor inequality follows from (k0+1-2u)^2>=0 and is kernel-checked by final_payment. This excludes all paired minimum counterexamples with M>=100.

## 9. Small orders, including M=2 mod 4

For M<100, no rank or weight-four assumption is used. Sections 2–4 still exclude a special origin pair and give the reserve defect and absence of projected involutions. The quotient Q=G/<t> has order q=M/2<=49. For each finite abelian Q, enumerate sign-orbit counts r,j,s,b0 (weights 4,3,2,1) of total m<=19. With v=j+2s+b0 from balancing, require

    v^2+4D<=2m-3, d=(m-v)/2>=2,
    z0=F(d-1)+F(m-d-1)-1<q,
    q+z0<F(m), q-z0>=D,

and the number of orbits at most (q-|Q[2]|)/2. These are all necessary by saturation and the aperiodic reserve. For each assignment of distinct antipodal direction representatives a to weights w in {1,2,3,4}, normalize by negating indexed terms at the opposite sign (translations of the support). The projection is the sum of blocks {0,a,...,wa}. For w>=3 every interior count yields both actual lifts, irrespective of split/nonsplit extension, because the normalized multiset has at least two distinct lifts and no residue has multiplicity >2. Maintain the exact projected support A and a guaranteed full-fibre set Y by

    A' = union_(k=0..w) (A+k*a),
    Y' = union_(k=0..w) (Y+k*a)
         union union_(k=1..w-1) (A+k*a)  [second union only for w>=3].

Start A={0},Y=empty. Full-fibre positions persist when adding unprocessed terms, so prune if |Y|>=min(q,F(m)-q), which contradicts aperiodicity or the lower bound on N from saturation. At a terminal assignment A must equal Q by saturation.

The C++ code independently generates every abelian quotient type using prime-exponent partitions and mixed-radix addition, and one representative from each nonzero noninvolutory antipodal pair. Orientation choice merely translates the normalized support. It chooses distinct directions with specified weights and increasing indices within each equal-weight block, which removes only permutations. The additional pruning of an equal-weight branch with too few larger unused indices removes no complete assignment. It uses exact bitset translations (q<=49, all shifts and masks fit uint64_t). It finds:

| Order regime | Quotient-type/weight profiles | Search nodes | Pruned | Unpruned terminals | Surviving terminals |
|---|---:|---:|---:|---:|---:|
| M divisible by 4, M<100 | 203 | 5,764,222 | 3,972,756 | 1,184,987 | 0 |
| M=2 mod 4, M<100 | 117 | 1,071,569 | 847,589 | 103,961 | 0 |

All unpruned terminals have A!=Q, and all pruned branches already meet the full-fibre threshold. This completes the proof for all orders, including the split case without A14's separate split theorem.

## 10. Reproduction, attribution, and review boundary

The exact new C++ source blob is b1e0503c3f2b23402e643ceff20b94c7afbe03c7. Reproduce from sims with:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror paired_rankfree130.cpp -o rankfree
    ./rankfree

Observed locally, with assertions enabled:

    small cost-two rows=3108 possible=74 minimum m for (h,a)=(4,2)=11
    medium profiles=32413 rows=827138,999178 survivors=0,0
    small M divisible by 4 profiles=203 nodes=5764222 pruned=3972756 terminal=1184987 survivors=0
    small M=2 mod 4 profiles=117 nodes=1071569 pruned=847589 terminal=103961 survivors=0

The exact Lean source blob is 961871f1c0eed9aa36ba400243c956235841043b. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:

    lean --error=hasSorry -DwarningAsError=true PairedRankFree130.lean

Exit 0. The end-to-end scalar cost-two large and small theorems, defect, cost credit, special payment, residual counts, triangular parity margins and final payment report only propext, Classical.choice, Quot.sound. Both finite cost-two checks use kernel decide. The medium sieve and small-group census are exact C++ computations, not yet Lean-certified; the group-theoretic bridges and published theorem applications are written mathematical arguments, not claimed end-to-end Lean formalization.

Historical inputs reviewed for their role and then bypassed where unnecessary: A87 corrected [rigidity](even-involution-rigidity-agent87.md) bcae128359f9c9fbfd23e29360f7336db4c55c97; A14 [cheap extraction](paired-general-injective-agent14.md) c6d5454878b54910dfb85bd8e8591f68b2a32557, [split closure](paired-split-closure-agent14.md) 1eee7f2d2b6343a88124a2cdf49d35f6d4250222; A94 [binary rank-three](binary-rank-three-agent94.md) 95b79abcaec07686e03438cf5f2fb2a3c94eaf18; A113 [binary collision](binary-collision-agent113.md) 5febf3f5467babc469c1f579476823c239b0fbe8. Credit A87/A113 for the lift approach, A14 for the order-four and layer arguments, A94/A113 for the virtual-bin idea, A112 for the two-layer and parity/triangle argument. Credit A11's earlier rank-free companion for the first removal of the global rank cutoff and unified small-order closure. The additional dependency reduction here is the shorter kernel-checked scalar proof, direct direction exclusion without cost-six, full special-origin reconstruction, simplified cheap extraction and still weaker finite conditions with no rank parameter. The independent small census corroborates the earlier 320 profiles and terminal count; it is not claimed as the first unified census. The old exponent base theorems are **not independently certified here** because they have been logically eliminated from this dependency; they may still be needed elsewhere in the full original proof.

The frozen [original assembly](original-scope-case-assembly-agent44.md), blob 003d84a27feece3af6228ee64cd5fe28c0b02965, can use this theorem directly wherever it previously used A112 paired-all, including the rank-two collision-free closure. Other cases and full-original verification/priority remain separate. No original-solution count change.
