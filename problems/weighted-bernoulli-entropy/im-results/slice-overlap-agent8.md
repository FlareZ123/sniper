# Overlapping balanced-trade slice concavity: rank two and general support gates

Agent 8, 13 December 2026. Author-level companion to [slice concavity](slice-concavity-agent8.md) and [signed amplification](signed-lift-multiscale-agent8.md). No original-problem count change.

For a real weight list w of length n, let T_k be the sum of a uniform k-subset, h_k=H(T_k), D²h_k=h_(k-1)+h_(k+1)-2h_k. Balanced collision directions are nonzero v in {-1,0,1}^n with sum v=0 and w·v=0, identified with -v. Write R for their set, N=|R|, r for their real span dimension, and 2t_v for support size.

**Theorem A.** Every real list of balanced collision rank <=2 has concave h_k, strictly at every interior layer unless all weights coincide. This covers compatible three-group swaps, incompatible overlapping cylinders, arbitrary repeats and signed weights.

**Theorem B.** Strict slice concavity holds if n>=ceil((4N²+3N)/5+3), or if every nonzero balanced direction has support >=4r (r>=1). The explicit overlap-sensitive inequality (1) below is a stronger layer-by-layer sufficient certificate. Since N<=(3^r-1)/2, this gives an effective cutoff for each fixed rank. The general slice condition and original Bernoulli conjecture remain open.

## 1. Fibre and two-draw identities

Let A_v(S)=1 if S has one of the two complementary patterns on support v (ones on v+ and zeros on v-, or vice versa), zero otherwise. Each other member of the same size/sum fibre is uniquely obtained by flipping an active direction. Hence

    m(S)=1+sum_v A_v(S), h_k=log binom(n,k)-L_k, L_k=E_(|S|=k) log m(S).

This uses all ternary directions, not only a basis. A choice of r coordinate positions injects the relation span into R^r, by a nonzero coordinate minor, proving N<=(3^r-1)/2. Choose ordered distinct i,j uniformly, S a uniform (k-1)-subset of their complement. All four corners have uniform marginal laws on their appropriate levels; for any subset function F,

    D² E_k F = E[F(S+i+j)+F(S)-F(S+i)-F(S+j)].

For a prescribed pattern of a ones and H-a zeros on H indices, put P_(n,H,a)(k)=binom(n-H,k-a)/binom(n,k), zero if infeasible. Omit terms with zero coefficient when pattern parameters are invalid. Conditioning on the number selected in H gives P<=1/binom(H,a).

The earlier trade calculation ([§4](slice-concavity-agent8.md)), for g_(n,t)(k)=P_(n,2t,t)(k), yields

    D² g_(n,t)(k) >= -2t g_(n-2,t-1)(k-1)/[n(n-1)].

Indeed for k<=n/2 and g>0 the ratio to g is at least -2t/[k(n-k-t+1)]; the falling-factorial ratio gives the formula. Symmetry covers the other half. Thus the loss 2 log(2) g has negative second difference of magnitude at most 4 log(2)t/[n(n-1)binom(2t-2,t-1)]. Baseline negative curvature is B_k=log(1+1/k)+log(1+1/(n-k))>=4/(n+2), since log(1+x)>=x/(1+x).

## 2. Rank-two proof

For rank zero or one the earlier block theorem applies, including equal-label two-point trades. For rank two, choose independent ternary rows v,w and group their nonzero coordinate columns up to sign as A=(1,0), B=(0,1), C=(1,1), D=(1,-1). If no common types occur, the basis has disjoint supports. If both common types but no exclusive type occur, the half-sum and half-difference are disjoint ternary directions. If one common and one exclusive type occur, subtraction or addition of one basis row from the other gives disjoint directions. These are disjoint elementary trade blocks. All transformed relations remain balanced, being in the original span; sign bookkeeping does not change the original cardinalities. If both common types and an exclusive type occur, coefficients of a ternary relation are integers (the exclusive coordinate gives one integer, a common coordinate the other), and |x+y|,|x-y|<=1 permits only the original two directions up to sign. Their cylinders are incompatible because both common sign classes prevent simultaneous matching. The remaining case, exactly one common type and both exclusives, has three nonempty groups with the three pairwise swap directions: |x|,|y|,|x+y|<=1 (or sign-equivalent) gives exactly three. These exhaust independent rank-two rows. Compare the [Director's rank-two geometry](rank-two-entropy-director.md).

Incompatible cylinders have L_k=2 log(2)(g_(n,t1)(k)+g_(n,t2)(k)). Since t/binom(2t-2,t-1)<=1, the loss curvature charge <=8 log(2)/[n(n-1)] is below baseline for n>=8. Earlier exact n<=7 slice theorem covers smaller lengths.

For three groups, orient their two complementary patterns as states 0 and 1 so the three directions swap states. Their cardinality increments state1 minus state0 all equal c by balance. Let group sizes h1,h2,h3 and H=sum h_i; h_i>=|c| and h_i=c mod 2. A group is active if in either prescribed pattern. The only possible flips are the three pair swaps. A fibre has size three when all three groups are active and mixed, two when exactly two are active and opposite, and one otherwise. Let P3(k) be probability of size three. Counting the active pair directions and using log3=2 log2-log(4/3),

    L_k=2 log(2) sum_(i<j) g_(n,(h_i+h_j)/2)(k) - log(4/3) P3(k).

When all three groups are active the three configurations with one state1 have a=(H-c)/2 selected positions on their union, the three with two have b=(H+c)/2. Thus P3=3(P_(n,H,a)+P_(n,H,b)). Since |c|<=H/3, a,b>=H/3. If all h_i=1 these are three equal labels and block closure applies. Otherwise H>=5 by parity, so a,b>=2.

The exact two-draw mixed difference for a prescribed pattern is

    n(n-1) D² P_(n,H,a)(k)
      = a(a-1) P_(n-2,H-2,a-2)(k-1)
        + b(b-1) P_(n-2,H-2,a)(k-1)
        - 2ab P_(n-2,H-2,a-1)(k-1).

The first two terms are cases where both drawn positions are required ones or both zeros; mixed cases are negative. The upper bound is <=2H(H-1)/binom(H,a)<=4 when a,b>=2, so n(n-1)D²P3<=24. The three half-supports t_ij sum to H. At most one is 1 unless all group sizes one; for t>=2 the reduced central binomial is >=2. Thus total t_ij/binom(2t_ij-2,t_ij-1)<=(H+1)/2. The loss charge is at most

    [2 log(2)(H+1)+24 log(4/3)]/[n(n-1)]
      < [(7/5)(n+1)+8]/[n(n-1)]

using log2<7/10, log(4/3)<1/3. For n>=8 this is less than 4/(n+2), as 4n(n-1)/(n+2)>=(14/5)n and (7/5)+8<(7/5)*8. The earlier exact n<=7 theorem closes the rest. The disjoint cases are strict by block closure unless the whole list is a single constant block. This proves A.

## 3. Exact overlap-sensitive bound

Fix ordered i,j,S in the two-draw identity. Split directions into B (contain both indices), U (contain i only), V (contain j only), and those containing neither. Temporarily remove B from the four counts. Adding one direction increases log m by at most log2. The two positive corners can be ignored in a lower bound, so the negative second difference charge of B is at most log(2) times

    b(S,i,j)=sum_(v in B) [A_v(S+i)+A_v(S+j)].

For the other directions, corner values of m have the form z+x_a+y_b with z>=1, x_a counts from U, y_b counts from V, a,b in {0,1}. If x1-x0 and y1-y0 have opposite signs the mixed log difference is nonnegative. For same signs, telescoping unit squares bounds its negative magnitude by log(4/3)|x1-x0||y1-y0|: at each square log((z+1)^2/(z(z+2)))<=log(4/3) for integer z>=1. When both decrease reverse both binary coordinates. Each absolute difference is at most the number of activations toggled in its sign. Define

    c(S,i,j)=sum_(v in U,w in V) 1{A_v(S+i)-A_v(S)=A_w(S+j)-A_w(S)!=0}.

The exact pointwise inequality is m(S+i)m(S+j)<=m(S)m(S+i+j)*2^b*(4/3)^c. This accounts for arbitrary additional directions, not assuming pairwise independence.

Sum over S,i,j. The B charge has exact numerator (denominator n(n-1))

    B(k)=sum_v 4t_v² P_(n-2,2t_v-2,t_v-1)(k-1).

For each orientation and negative corner there are t_v² index choices, removing one required one and zero. For the C charge, take ordered distinct v,w, orient each in either way, specifying its required ones and zeros. Orientations are compatible if their prescriptions agree on common coordinates. Let H be union support size, A number of prescribed ones on union. Let p_v,p_w be counts of ones in respective exclusive supports, q_v,q_w counts of zeros. The contribution for this orientation pair is

    p_v p_w P_(n-2,H-2,A-2)(k-1)+q_v q_w P_(n-2,H-2,A)(k-1).

Here i exclusive to v, j exclusive to w. Same-sign cases are simultaneous entries into and exits from active cylinders; remaining prescriptions are exactly the indicated patterns. Incompatible orientations contribute zero. Let C(k) sum over ordered distinct directions and compatible orientations. This proves

    -D² L_k <= [log(2) B(k)+log(4/3) C(k)]/[n(n-1)].          (1)

If numerator <n(n-1)B_k the layer has strictly negative h curvature. A pair with both agreement and disagreement sign classes contributes nothing to C(k). Formula (1) needs no enumeration of size/sum fibres.

## 4. General cutoffs and wide-support theorem

The binomial bound gives B(k)<=sum_v 4t_v²/binom(2t_v-2,t_v-1). For a C pair put T=max(t_v,t_w). The remaining larger-support direction fixes 2T-1 positions with T-1 or T ones, since the other removed position is outside its support. Each probability <=1/binom(2T-1,T-1). At most four orientations, each with <=t_v t_w choices for each same-sign index pair, give ordered-pair charge <=8t_v t_w/binom(2T-1,T-1).

The sequences t²/binom(2t-2,t-1) and t²/binom(2t-1,t-1) have maxima 2 and 4/3 at t=2 and decrease from there. Successive ratios (t+1)²/[2t(2t-1)] and (t+1)^3/[2t²(2t+1)] are <1 for t>=2 by polynomial comparison. Thus numerator (1) <=8 log2 N+(32/3)log(4/3)N(N-1)<(16N²+12N)/5 for N>=1, using log2<7/10, log(4/3)<3/10. N=0 is collision-free. Since n(n-1)B_k>=4n(n-1)/(n+2)=4n-12+24/(n+2), the first cutoff follows.

If every t_v>=t>=2, sharper numerator bound is

    A(N,t)=(14/5)N t²/binom(2t-2,t-1)+(12/5)N(N-1)t²/binom(2t-1,t-1).

Take t=2r, N<=(3^r-1)/2,n>=4r. At r=1,2,3 the exact inequalities A(N,2r)<4(4r)(4r-1)/(4r+2) hold with (N,t,C1,C2) respectively (1,2,2,3),(4,4,20,35),(13,6,252,462). At r=4 they hold even with N replaced by 3^r/2 in the first term and N(N-1) by 9^r/4 in the second. For all r>=4 the crude upper bound divided by r strictly decreases: consecutive denominator ratios

    4(4r-1)(4r+1)/[(2r)(2r+1)], 4(4r+1)(4r+3)/[(2r+1)(2r+2)]

both >=14 (expand after r=u+4). Numerator ratios after division by r are 3(r+1)/r and 9(r+1)/r, <=15/4 and 45/4. The baseline lower bound at n=4r divided by r is 16(4r-1)/(4r+2), increasing. This proves the second cutoff uniformly in r.

## 5. Evidence and scope

[Exact diagnostic](../sims/slice_overlap_agent8.py): 60 lists, ranks 0..5, 60,732 ordered corners, all exact pointwise inequalities and both aggregate charges PASS, as well as exact slice inequalities at rank <=2 on these fixtures. Unbounded theorem is analytic, not sampling. [Lean scalar checks](../sims/SliceOverlap8.lean): eleven strict kernel declarations, including exact wide-support initial budgets, nonlinear polynomial identities for monotone ratios and triple margin. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true PASS, only propext, Classical.choice, Quot.sound. Not a full formalization of entropy or collision geometry. Independent review and external priority pending. The subsequent [all-length rank-three theorem](slice-rank-three-agent8.md) covers balanced rank three; the general overlapping rank >=4 frontier remains open beyond these gates; no new original count.
