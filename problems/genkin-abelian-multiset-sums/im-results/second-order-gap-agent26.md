# Second feasible order for unique multiset sums — author-level candidate

Agent26, 15 December 2026. Target: Vadim Genkin, *Unique multiset sums in finite abelian groups: odd order, gluing, and the small cases*, arXiv:2612.19109v1. The public abstract specifies the conjecture and reports n<=7. Full original text and priority remain on HOLD. This proof is independent of the cyclic-Sylow transfer candidate and the external cyclic theorem. The exchange/layer method is inspired by Robert Renneson's cyclic work (Hexagon 2612.01482v1; pinned checks/layers.py at e6ccf3cfecc7f4f59521d5d495be477a24771944, Apache-2.0). The universal 1/3 exchange bound and large-n graph inequality are independently derived here.

**Claim.** For n>=2, the smallest order of a finite abelian group admitting a valid n-set is 2^(n-1), and the smallest strictly greater order is 3*2^(n-2). Validity means that the sum of the n distinct labels has no other representation as a multiset of n labels. In fact, a valid set with n>=4 and injective doubling on its labels requires order strictly greater than 3*2^(n-2).

## 1. Quotient reduction

Write M=|G|, N=2^n, and sigma(S) for a subset sum. Every length-s squarefree sum is unique among length-s multisets: add the complementary labels to any rival. Translating one label to zero, all subset sums of the remaining n-1 labels are distinct, since a shorter side can be padded with zero to rival the larger squarefree side (after canceling common labels). Thus M>=N/2.

If 2a=2b for distinct labels, h=b-a is an involution. No other pair of distinct labels has difference h: such pairs are disjoint or identical, and two disjoint pairs would give equal length-two subset sums. Quotient by <h>, remove b, and denote the resulting distinct (n-1)-set by A'. It is valid: any competing (n-1)-word lifted to the retained labels has sum differing from their full sum by 0 or h. Append b in the first case, a in the second, giving a rival to the original full sum (in the second case the word lacks b entirely). The ratio M/N is unchanged. Iterate until doubling is injective on the remaining labels, or the set is a singleton. This works even if the original ambient group has many involutions.

At singleton size the ratio is either 1/2 or at least 1. For n=2 or 3 with injective doubling, all unordered two-letter sums, including doubles, are distinct, so M>=n(n+1)/2>=3N/4. We prove the strict bound for remaining n>=4. Throughout the rest assume injective doubling on A. Two-letter sum uniqueness also implies uniqueness of each nonzero ordered difference: a-b=c-d implies a+d=c+b, so the unordered pairs coincide and the nonzero condition forces a=c,b=d.

## 2. A universal 1/3 exchange mass bound

For fixed nonzero delta, a row is an ordered pair (P,Q) of disjoint equal-cardinality nonempty subsets of A (rank r), with sigma(P)-sigma(Q)=delta. Every two distinct rows cross in both directions: P meets Q' and P' meets Q. For example, if P and Q' were disjoint, their squarefree sum would equal that of P' and Q. These two multisets cannot be identical, because identity plus disjointness within each row forces P=P', Q=Q'. This contradicts squarefree uniqueness. Hence the cube events P subset T and Q disjoint T are disjoint, each of mass 4^(-r) for uniform T subset A.

A stronger separation inequality is sum 1/C(2r,r)<=1: take a random permutation and the event that all positives precede all negatives in each row. Mutual crossing forces these events disjoint. This argument also works for unequal positive and negative sizes.

We claim the sum of all cube masses for the displacement is at most 1/3. Induct on the label universe size. There is at most one rank-one row (u,v), by difference uniqueness. All other rows contain v on the positive side and u on the negative side. Strip them; the residual rows have displacement 2delta=2u-2v nonzero by injective doubling, and rank one less. Induction gives 1/4+(1/4)*(1/3)=1/3. The empty family is trivial.

Assume no rank-one row. Let m be the number of rank-two rows. If m<=2, the rank>=3 mass per unit of separation cost is C(2r,r)/4^r<=5/16. Thus total mass <=m/16+(1-m/6)*5/16<=1/3.

We first show m<=3. Suppose four rank-two rows. Their positive pairs are distinct (two-letter sum uniqueness), as are their negative pairs. Form the simple graph with the four positive edges. Each negative pair is disjoint from its own edge and meets each of the other three. Degree three at v with neighbors a,b,c forces Q_va={b,c} and Q_vb={a,c}; equality of row differences implies 2a=2b. So the graph has maximum degree two. All possibilities for four edges, ignoring isolated vertices:
- A four-cycle ab,bc,cd,da forces Q_ab={c,d}, Q_bc={a,d}, giving 2a=2c.
- A triangle plus isolated edge forces each of the three triangle negatives to contain its opposite triangle vertex and one endpoint of the isolated edge; two use the same endpoint, giving equal doubles of different triangle labels.
- A three-edge path plus an isolated edge: the middle edge's negative requires three distinct labels, impossible.
- Two two-edge paths ab,bc and de,ef force Q_ab={c,e}, Q_bc={a,e}, giving 2a=2c.
- A two-edge path plus two isolated edges, or four isolated edges: a negative needs three distinct labels.
- A four-edge path ab,bc,cd,de: Q_bc={a,d}, Q_cd={b,e}. Q_ab must be {c,d} or {c,e}; the first implies equal doubles with row bc, so Q_ab={c,e}. Likewise Q_de={c,a}. Equating the sum of the two end differences to the sum of the two middle differences gives a+b+d+e=4c, a rival to a squarefree four-label sum.
All cases contradict validity or doubling injectivity.

For m=3, let B be the union of the rank-two row supports, b=|B|. The 12 incidences and six directed crossings give b<=6: a label occurring s<=3 times contributes at most floor(s^2/4)<=s-1 crossings. Also b>=4. Distinct rows with identical supports must be reversals: if the positive pairs intersect in one label, equality of differences gives equal doubles of distinct labels. A T on B compatible with any further row must have P not contained in T and Q meeting T for each of the three rows, by both cross directions. The exact enumeration in core_check fixes the first row to (3,12) in bit-mask notation and checks all choices for the other two. It gives b=4: no patterns; b=5: 24 patterns, at most 5 compatible T; b=6: 60 patterns, at most 7 compatible T. This is exhaustive up to relabeling because the first row can always be so normalized; positivity/negativity, distinctness, mutual crossing, support union, and equal-support reversal are the only filters.

For each compatible T, strip B from the further rows whose positive/negative signs agree with T. Their residual rows cross both ways (no cross is possible inside the fixed assignment). Their events on the exterior cube are disjoint. For b=5, every remaining row has rank>=3 and nonempty exterior support. Its residual rank may be unbalanced, but permutation separation gives total exterior cube mass <=1/2, since C(p+q,p)/2^(p+q)<=1/2 for p+q>=1; a lone empty-side row also satisfies that bound. For b=6 use total exterior mass <=1, allowing empty support. Thus total mass <=3/16+5/64=17/64 or <=3/16+7/64=19/64, both below 1/3. This finishes the induction. In particular the bound holds for the full rows at displacement 2a-2b, and for the subfamily restricted to the exterior of a,b. No assumption on ambient two-torsion is used.

## 3. Complementary-cut graph: all n>=34

Keep lengths as part of the word value, i.e. work in G x Z. For each nontrivial subset S, choose b in S and a outside S. Put z=sigma(S)+b, z'=sigma(A\S)+a, with lengths |S|+1 and n-|S|+1. A plain pivot c of a repeated word value is a representation 2c+sigma(V) with V a squarefree subset avoiding c. Each pivot determines its mask V uniquely. Call the ordered triple an edge (I=1) if a is a plain pivot of z.

Plain-pivot lemma: if z=2b+V=2a+W with a!=b and b not in V, a not in W, then a not in V and b not in W. If a in V, cancel a to obtain 2b+(V\{a})=a+W, where a+W is squarefree; contradiction. Similarly for b in W. The same cancellation proves that the masks of all pivots avoid every plain pivot, even if the other pivot is not plain. Thus every plain pivot other than b lies outside S.

The edge relation is symmetric under complementary cut and swapping a,b: from 2b+V=2a+W with V=S\{b}, both masks avoid a,b, the complementary equality is z'=2b+sigma(A\({a,b} union W)). For a fixed cut let the bipartite graph on S and its complement have degrees d_b,d_a. The counts of plain pivots of z,z' are respectively 1+d_b,1+d_a.

For any nonedge, at least one of a in z or b in z' is unused, meaning no representation of the respective word value contains that label. Otherwise write z=a+W,z'=b+W' for multisets of lengths |S| and n-|S|. Their combined sum and length are those of A, so W,W' must be complementary squarefree subsets. If a not in W then z is squarefree, contradiction. Thus a in W and a is a plain pivot of z, an edge.

Use uniform ordered triples (S,b,a); there are D=n(n-1)2^(n-2). Their average edge density R=E I<=1/3: for each ordered a,b the exterior mask S\{b} is uniform, and the edge occurs precisely when it contains the positive side and avoids the negative side of an exterior exchange row at 2a-2b. Section 2 applies.

Let L=n/[2(1+max(d_b,d_a))]. For each fixed label a, there are at most M-N/2 repeated word values z of the kind above in which a is unused, across all lengths. Indeed translate by a (map (g,l) to g-la). The N/2 subset sums of A\{a} are distinct; none can be the translated value of such a repeated word. If lengths are unequal pad the shorter word by a's: either this gives a representation containing a of the longer unused value, or rivals a squarefree subset not containing a. At equal length repeated versus squarefree is impossible. The same padding argument shows that distinct unused word values cannot map to the same g-la. Each such value z contributes at most n/2 to the sum of L over b (its C plain pivots contribute at most n/(2C) each; b determines S). Counting both endpoints of nonedges, possibly twice, yields
E[(1-I)L] <= 2n/(n-1)*(2M/N-1).                                      (1)

Condition on S, write k=|S|, l=n-k, m=min(k,l), x=d_b/l, y=d_a/k, t=E(I|S). Then x,y are independent with common mean t; their variances are Vx,Vy. Conditional expectations of I given b or a equal x or y, respectively. Hence
E[(1-I)(d_b+d_a)|S]=nt(1-t)-l Vx-k Vy.
Also min(d_b,d_a)>=m xy and expansion plus Cauchy-Schwarz gives
E[(1-I)xy|S] >= t^2(1-t)-t(Vx+Vy)-sqrt(Vx Vy).
Indeed E[(1-I)(x-t)]=-Vx and similarly for y, and the mixed term is bounded below by -sqrt(Vx Vy). Consequently
E[(1-I)max(d_b,d_a)|S] <= nt(1-t)-m t^2(1-t)+m(t-1/2)(Vx+Vy).
For t<=1/2 discard the final nonpositive term; for t>1/2 use Vx+Vy<=2t(1-t). In both cases the bound is nt(1-t)-m f(t), where f(t)=t(1-t)min(t,1-t). Since f<=1/8 and f>=t(1-t)-4/27 (maximize t(1-t)max(t,1-t)), and m=n(1-|u|)/2 with u=(k-l)/n, averaging gives
E[(1-I)max(d_b,d_a)] <= (n/2) R(1-R)+2n/27+(n/16) E|u|.
The conditional distribution of S given a,b chooses n-2 other labels independently with probability 1/2, so E|u|<=sqrt(n-2)/n. Another Cauchy-Schwarz gives
E[(1-I)L] >= (n/2)(1-R)^2 / [1-R+(n/2)R(1-R)+2n/27+sqrt(n-2)/16]
>= (2n/9) / [2/3+5n/27+sqrt(n-2)/16].
For the last inequality the reciprocal of the preceding rational expression increases on 0<=R<=1/3, by dividing its denominator by (1-R)^2. When n>=34, sqrt(n-2)<=n/6 and 23n/864>8/9 imply n/27>8/9+sqrt(n-2)/16. Thus the last lower bound is strictly greater than n/(n-1), contradicting (1) if M<=3N/4.

## 4. Finite cases n=4..26 by one central moment bound

Let U_s be the number of length-s repeated values divided by N, where repeated means represented by some nonsquarefree word. A squarefree sum cannot also be repeated. Repeated values of complementary lengths s,n-s cannot sum to the full sum, so
rho=M/N >= C(n,s)/N + U_s+U_(n-s).                                  (2)
This includes the middle-layer case s=n-s.

At length s let h=s-2. Consider all representations 2b+sigma(V) with V any h-subset (including possibly b). Let m(z) be the number of pivots b at z. Each pivot determines V uniquely. Then sum_z m(z)=n*C(n,h). For unordered pivot pair {b,a}, colliding masks V,W give a full exchange row by canceling common labels; rank r and displacement 2a-2b. Conversely add a common (h-r)-subset of the complement of the row support. Fix an orientation for each unordered pivot pair and let R_r be the average rank-r mass, namely 4^(-r) times the average number of such rows. Thus
sum_z C(m(z),2) = C(n,2) sum_r 4^r R_r C(n-2r,h-r),     sum_r R_r<=1/3.
For every integer j>=1 and m>=1, 1>=2m/(j+1)-2*C(m,2)/(j*(j+1)), by (m-j)(m-j-1)>=0. Apply to the nonzero pivot counts, sum, and use (2) with s=floor(n/2), t=n-s. For any j,k>=1,
rho >= [C(n,s)+2n*C(n,s-2)/(j+1)+2n*C(n,t-2)/(k+1)
- C(n,2)/3 * max_r { 2*4^r*C(n-2r,s-2-r)/(j*(j+1))
                         +2*4^r*C(n-2r,t-2-r)/(k*(k+1)) }]/N.
The exact program maximizes this expression over j,k=1..n. Every n=4..26 gives rho>3/4, with smallest bound 173037121/226492416 at n=26.

## 5. Remaining finite cases n=27..33: exact layer certificates

Here we use reduced layer inequalities, proved here; the row construction is inspired by Renneson's layer method, but no structural or torsion restrictions from that paper are used. Assume rho<=3/4. All variables lie in [0,1] except rho in [0,3/4]; all are nonnegative.

For each oriented unordered pivot pair b,a (one orientation per pair), a full row 2b+sigma(P)=2a+sigma(Q) cannot have a in P or b in Q. If a in P, cancel a to give a squarefree word a+Q versus the repeated 2b+(P\{a}), since a not in Q; similarly b in Q. Let t count pivot memberships b in P,a in Q, and R_(t,r) be the average mass of these full rows. Thus t=0,1,2, 2r+2-t<=n. Section 2 gives the sole structural row L0: sum_(t,r) R_(t,r)<=1/3.

For each s in [lo,hi], lo=max(2,floor(n/2)-5), hi=ceil(n/2)+1, put h=s-2,k=s-1,l=n-s+1. Let Z_(s,x,y) count values z having x plain pivots and y nonplain pivots (mask contains pivot), divided by N, including only x+y>=1. All masks avoid every plain pivot by the plain-pivot lemma. Distinct pivots have distinct masks by injective doubling. If >=2 pivots, the union of the masks has size at least h+1; if only one, at least h. Thus x<=l, x+y<=n; at h=0 the only type is (1,0).
L1: opposite bound (2) when both layers in range; also sum Z<=U_s.
L2: sum xZ=n*C(n-1,h)/N=:G_s; sum yZ=n*C(n-1,h-1)/N. For i=0,1,2,
sum C(x,2-i) C(y,i) Z =
 C(n,2)/N * sum_(t,r) 4^r R_(t,r) C(2-t,i-t) C(n-2-2r+t,h-r-i+t).
Indeed each pair of colliding masks yields the unique full row plus common mask. Exactly t pivots are in row support and in their own masks; choose i-t of the remaining pivots into the common part, then the remaining h-r-i+t labels outside row and both pivots. These are precisely collisions having i nonplain pivots.
L3: let v_(s,x) be total number of unused labels over values z with x plain pivots, divided by nN, for x>=1. Since at least x+h+indicator(x+y>=2) labels occur, n v_(s,x)<=sum_y (n-x-h-indicator(x+y>=2))Z. Moreover U_s>=U_(s-1)+C(n-1,h)/N+sum_x v_(s,x). For fixed label a, the shifted repeated values from s-1 are repeated at s containing a; the C(n-1,h) values with a as plain pivot are disjoint from these because canceling one a gives squarefree word. The values where a is unused are disjoint from both. Average over a, count only the unused values with a plain pivot. These growth rows are used for s>lo.
L4: let q_k be the fraction of triples (S,b,a) of fixed |S|=k for which a is unused in z. It satisfies G_s*l*q_k = sum_x n*x*v_(s,x), by counting z with its x plain pivots and its unused labels. Each such label lies outside S for all these pivots.
L5: by the nonedge argument, q_k+q_(n-k)>=1-edge fraction at k, with that fraction equal to sum_r 4^r R_(0,r) C(n-2-2r,k-1-r)/C(n-2,k-1). Count exterior masks realizing each row; their events are disjoint. Include k from lo through floor(n/2); q variables not otherwise constrained are still legitimate fractions.

These rows are instantiated exactly in second_gap_exact.py, which is short and uses only the standard library. The included second_gap_duals.json has seven sparse integer multipliers of scale 100000; no numerical optimization is used to verify them. For each n the checker combines the equalities with signed multipliers and inequalities with nonnegative multipliers, computes the minimum of the combined left side over the variable box, and shows it strictly exceeds the combined right side. This is an exact infeasibility certificate even if the rounded coefficients do not cancel. Every n=27..33 passes, minimum positive normalized margin 19343598034184147/1158352679731200000 at n=33. Together with sections 3 and 4, every injective-doubling set of size >=4 has rho>3/4.

## 6. Attainment and conclusion

The quotient reduction proves no ratio in (1/2,3/4) is possible. The minimum is attained by A={0,e_1,...,e_(n-1)} in C2^(n-1): each coordinate needs an odd positive multiplicity, so with only one spare letter all nonzero labels occur once. At the second order use A={0,g,e_1,...,e_(n-2)} in C3 x C2^(n-2), where g generates C3. Each nonzero label must occur at least once with its multiplicity congruent to 1 in the relevant coordinate; again any increase costs at least two extra letters but only one is available. The only word is the full set. Hence second order is exactly 3*2^(n-2).

Replay: python3 problems/genkin-abelian-multiset-sums/sims/second_gap_exact.py. This is an author-level candidate, not an increment of the verified problem counter. Independent review, current CI and priority/full-text numbering remain unresolved.
