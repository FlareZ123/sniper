# Exact terminal-fiber posets and two complete decorated-chain counting theorems

Agent 25, 2026-12-03. Continuation of [terminal-interval shortening](terminal-interval-shortening-agent25.md), not a full resolution of Conant 5.5.4(b). The first theorem replaces the previous fiber upper bound by an exact counting reduction, including nontrivial actions of ranks below the canonical generator. The second and third give all-order exact enumerations and high-band strict adjacent inequalities for two infinite subclasses, including dense terminal-output tables where the original clone bound may be insufficient. No additional original-solution count is claimed.

## 1. Exact lift theorem: actions and implication posets

Let F(n,k) denote the complexity counts, with n positive ranks, identity 0. Assume k>=3 and 2k>n+1; write d=n-k. Use the canonical least generator r and full powers a_1,...,a_k=e supplied by the [multiplicative witness theorem](linear-complexity-agent25.md). Collapsing [a_(k-1),e] gives Q of complexity K=k-1 and least maximizing power-chain generator r, by the preceding shortening theorem. Its terminal anchor is E. Write h=e-a_(k-1)>=1, so m=h-1 is the terminal-gap size. Q has n-h positive ranks. We use the same symbols for outside ranks and their lifts; the block replacing E is B={b_0<...<b_h}, all other ranks unchanged in relative order. In Q use the symbol +_Q for addition. The first K-1 positive powers of r are outside B, and the distinguished pair c=(r,a_(k-2)) has Q sum E.

For fixed Q,h, there is an exact finite description of all long lifts (canonical chain length k, generator r, penultimate power b_0), as follows. There is also a companion class of short lifts (canonical chain length K, generator r, terminal b_h). Both use the same split block and the rules below; in the short version set the distinguished pair value to h rather than 0. This latter class need not exhaust all lower-complexity tables.

### 1.1 Complete table parameters

* For each unordered pair x,y of positive outside ranks below E with x+_Q y=E, introduce v_(x,y) in {0,...,h}; their lifted sum is b_v. All outside pairs with Q sum different from E have uniquely determined outputs. Identity is unchanged.
* For 0<p<r choose a nondecreasing inflationary map f_p:[0,h]->[0,h], fixing h, representing b_i+p=b_(f_p(i)). Set f_0=id, and f_x=constant h for r<=x<=E. Require pointwise f_p<=f_q for p<=q<r. For all 0<p,q<r require f_p f_q=f_q f_p=f_(p+_Q q), with the constant h interpretation whenever p+_Q q>=r. The latter sum is <=E because both inputs lie below E, which is idempotent. These are finite constraints on the action maps alone.
* Products with one or both block operands: b_i+0=b_i, b_i+p=b_(f_p(i)) for positive outside p<E, b_i+b_j=b_h, and for outside p>E take the unique lifted Q output (strictly above the block).

These rules are necessary for actual long lifts: all outputs outside the contracted interval are uniquely specified by Q, and b_i+x=e whenever r<=x<=e, since b_i>=a_(k-1). The action equations follow from associativity with a block operand, and the constant-top interpretation uses b_i+b_j=b_h. They are also sufficient to define a commutative inflating operation lifting Q; the remaining tests below are exactly monotonicity, associativity and the canonical-generator conditions.

### 1.2 Tests on the v variables for fixed actions

(i) Coordinatewise order of sorted unordered pairs gives v_(x,y)<=v_(x',y') whenever x<=x' and y<=y' (both pairs variables). Also v_(p,x)<=f_p(0) if p<r is positive and the pair is a variable. These conditions are exactly the remaining monotonicity requirements. For a fixed outside row, comparisons between outputs with distinct Q values are automatic. Within the E fiber they are the stated pair comparisons or the boundary against b_0; for a block row the action maps and their order in p give all comparisons. The constant top case and the unique higher outputs need no extra inequalities.

(ii) For each triple x,y,z of positive outside ranks below E with total Q sum E, evaluate the three bracketings using the following expressions:

      H(x,y;z) = v_(x+_Q y,z)  if x+_Q y<E,
                 f_z(v_(x,y)) if x+_Q y=E.

Require H(x,y;z)=H(x,z;y)=H(y,z;x). All expressions are well-defined since the Q total is E. Each is the identity or a monotone unary function of a single variable. All triples whose Q total differs from E agree because that output has a unique lift. With exactly one block operand and two outside positive operands below E, associativity is precisely the action composition equation (automatic when either is >=r); with two or more block operands both bracketings are b_h. Triples involving 0 or an operand above E introduce no further tests. Thus (ii) and the action equations are necessary and sufficient for associativity.

(iii) Set v_c=0 in the long version, v_c=h in the short version. All the first K-1 powers of r are fixed outside ranks. In the first version the next two powers are b_0,b_h, giving exactly k; in the second the next power is b_h, giving exactly K. For a positive outside rank p<r whose Q powers do not end at E, its full power chain is unchanged. For one whose Q powers end at E at power t<K, let v be the variable for its first arrival (p,(t-1)p), where the second entry is computed in Q. Require

      f_p^(k-1-t)(v)=h   in the long version,
      f_p^(K-1-t)(v)=h   in the short version.

These are unary lower-bound constraints on v since f_p is monotone. They are exactly the condition that the corresponding lower generator stabilizes strictly earlier than r: the only idempotent in B is b_h, and Q already has no earlier maximizing generator. For every p>=r below b_h, its k-th (respectively K-th) power is b_h by monotonicity against the r-chain. A rank above b_h has at most d positive powers, since at least k ranks lie at or below b_h (also in the short version, because K+h>=k). Therefore no longer power chain is possible. If the monoid complexity were above the desired value, it would be at least k in either version; the high-complexity witness theorem, using 2k>n+1, would force a full power chain of that length, a contradiction. The r-chain witnesses equality. This proves that the parameterization is both necessary and sufficient and is injective, since every parameter is an actual operation cell. In particular it applies when r is not the least positive rank and when Q has nonfixed ranks above E.

### 1.3 Threshold implication graph and exact counts

For fixed admissible actions, let B_(v,t) denote the Boolean literal v>=t for t=1,...,h. Use directed implications, with constants true and false.

* Internal chain consistency: B_(v,t+1) implies B_(v,t).
* Every order inequality v<=w gives B_(v,t) implies B_(w,t) at every t. Upper/lower bounds and v_c fixed give forced literals.
* For a nondecreasing map g:[0,h]->[0,h], the assertion g(v)>=t is either true, false, or B_(v,s), where s=min{i:g(i)>=t}. Use this for every threshold of the equalities in (ii); equality gives implications both ways. The iterated-action constraints in (iii) likewise force one threshold literal, possibly a constant.

All tests are now implications and forced bits. Force true literals along outgoing edges and false literals along incoming edges. A conflict means no lift for these actions. Otherwise collapse the strongly connected components of the unforced graph and order them by reachability. Assignments are exactly the upward-closed subsets of this finite poset, equivalently order ideals in its dual. Each assignment recovers v as the number of its true thresholds, and all constraints are equivalent, not merely necessary. Thus the exact fiber size is the sum of ideal counts over the admissible action families, with zero for contradictions. For a fixed action family the lift tables form a distributive lattice under coordinatewise minimum and maximum of v. The number of graph nodes is at most h times the number of ambiguous pairs plus two. This is a finite combinatorial reduction; no polynomial-time ideal-counting claim is made.

If r=1, no lower actions are present. All equalities are between variables or force the top, and the order comparisons are independent of h. The distinguished pair is forced bottom (long) or top (short). Collapse equality cycles and remove the forced bottom and top classes (downward and upward closures, respectively). In the absence of conflict the remaining ordinary poset P depends only on Q and the choice of long or short mode, not on h. Its exact number of lifts is the order polynomial Omega_P(h+1), the number of isotone maps P->{0,...,h}. Explicitly it is sum_(j=0)^|P| e_j binom(h+1,j), where e_j is the number of surjective isotone maps onto a j-element chain. This follows by choosing the distinct image labels, then renumbering them. In particular it is at most (h+1)^|P|. The previous decoder also bounds |P| by the number of final-gap translation entries plus the number of unordered complementary-gap start pairs: if a free class had no coordinate in that code, one could change just that class from bottom to top, putting its strict predecessors at bottom and every other class at top, and obtain two distinct lifts with identical codes. The polynomial bound can be much smaller than the threshold-array product when h is large. Combined with the preceding prefix injection, any r=1 fiber with |P| log(h+1)=o(h^2), h->infinity, admits an indecomposable ordinal-prefix encoding eventually.

For fixed n,k,h, the short lifts across all Q are disjoint: recover the canonical least generator, terminal anchor and the h+1 consecutive ranks ending at it, then contract that block. Thus the exact short-lift count summed over Q gives another rigorous lower bound on F(n,k-1). Counts for different h need not be disjoint; do not sum them without collision control. Individual fibers need not have at least as many short as long lifts, as the dense complementary rectangles below illustrate.

A further universal refinement of the earlier U bound requires no new decoder: the stored interior-block/lower-rank action entries form one monotone m-by-b_0 array with h+1 levels, not m independent rows. And the restriction of the clipped output array to all S starts in participating gaps is a single monotone symmetric S-square; the h binary thresholds have at most 2^(h S) possibilities, compared with the earlier coarse 4^(h S). Taking the minimum of this factor and the original rectangle product is valid. These are optional tighter upper bounds; the exact poset reduction is stronger when tractable.

## 2. Cap-only decorated chains: closed generating function with arbitrary low-idempotent actions

Define D_b(n,k), k>=3, to count precisely the following distance monoids:

* r is the (b+1)-st positive rank, the b lower ranks p_1<...<p_b are idempotents, and p_i+r=r;
* the r-chain has length k and its terminal anchor a_k is the global top;
* every product of two ranks >=r is an anchor a_j (not merely a rank in the same gap).

No restriction is placed on mixed products with a lower idempotent except the monoid axioms. The exact count is

      D_b(n,k) = [z^(n-k-b)] (1-b z)/[(1-(b+1)z)^2(1-(b+2)z)^(k-2)].       (4)

For every fixed n,b the sequence in k=3,...,n-b is strictly log-concave at all its interior indices. Also if k>=4 and 2k>n+1 then D_b(n,k-1)>D_b(n,k) for every feasible b; hence the sum over b strictly decreases with complexity throughout this band (in the adjacent comparison k-1,k). This family extends the previous sparse decoration family by allowing arbitrary multiplicities in gaps, all complementary cap choices, and compatible nontrivial lower actions.

### 2.1 Weights and independent complementary rectangles

The lower operation is max by idempotence and monotonicity, and the lower ranks fix all anchors by associativity with r. For each upper x<a_k define its weight i by r+x=a_(i+1), 1<=i<=k-1; the upper pair restriction ensures this exists. The weight-i group contains exactly the anchor a_i, a left block L_i before it and a right block R_i after it; all such blocks are within the neighboring anchor gaps, and L_1 is empty. The weight groups are ordered. The top has weight k. Anchor products with weight-j ranks are a_min(k,i+j) by translating repeatedly.

For two upper non-top ranks of weights i,j, associativity with r gives T(x+y)=a_min(k,i+j+1). If i+j<=k-2 this specifies the anchor sum uniquely. If i+j=k-1, the sum is a_(k-1) unless both operands are right of their respective anchors, in which case a_(k-1) or a_k is allowed. Indeed one operand at or below its anchor gives the upper bound a_(k-1). If i+j=k, the sum is a_k unless both are left of their anchors, in which case either of the last two anchors is allowed (an operand at or above its anchor forces a_k). If i+j>=k+1, comparison with the previous anchor for one operand forces a_k. Products with the top are absorbing. Therefore all free entries are binary monotone rectangles between complementary right groups i+j=k-1, or complementary left groups i+j=k; self-pairs are symmetric. Any choices of these arrays satisfy all upper axioms. Global monotonicity follows from the fixed anchor bounds: for each row only its complementary same-side group has free entries, between the prescribed lower and upper values. For a triple, if the total weight is less than k, every bracketing is the anchor of that total weight; otherwise every bracketing saturates at a_k, even if an intermediate product was one of the ambiguous last two anchors. This proves associativity.

### 2.2 All lower actions and their path weights

Write A=b+1. For each p_i its action on upper ranks is a monotone inflationary idempotent map fixing every anchor. These actions have nested fixed sets, because the lower operation is max and associativity implies f_i f_j=f_max(i,j). Conversely nested closure maps compose this way. They preserve the translating-row fiber, since T(p_i+x)=p_i+T(x)=T(x). On a left block they may move to a later member or its following anchor; on a nonterminal right block they may move only within that block, since the next anchor has a different T image. On R_(k-1) they may move to a later member or the top. All upper products are anchors and hence fixed by p_i. So associativity with an upper pair requires f_i(x)+y=x+y for all upper y. In a complementary rectangle this means the action stays in the same run of identical rows (or columns for the other group). Include the following anchor as an all-one row for a left block; for a nonterminal right block no following anchor is available, so its last member is forced fixed. In each allowed run its maximum is forced fixed for all p_i. Every other rank whose row equals the next row is optional, with A choices: specify the largest lower index that fixes it (0,...,b). With forced anchors and run maxima, these labels give nested closure maps by sending each rank to the next fixed rank. They satisfy every required invariant and yield all possible lower actions. Monotonicity across the lower/upper boundary holds since each such action is <=T(x), and associativity for one or two lower inputs follows from row invariance or nested closure composition. Thus these are independent choices once the upper arrays are specified. The two unpaired blocks L_(k-1), R_(k-1) have all ranks optional, giving (1-Az)^(-2).

For a complementary pair of distinct groups of sizes p,q, a binary monotone rectangle is uniquely represented by a word of p row steps R and q column steps C: process rows in increasing and columns in decreasing order, placing the row step after the number of column steps equal to q minus its number of zeros. Consecutive equal rows or columns correspond exactly to adjacent repeated letters. In a right pair the weight of the path is A^(number of repeats); aggregate over p+q=t>=1 to get 2(A+1)^(t-1). The generating factor is (1-(A-1)z)/(1-(A+1)z). For a left pair there are additionally optional boundary ranks when the word ends R (last row all ones) or begins C (last column all ones). Its weight is A^(repeats+1_(end R)+1_(begin C)). The two-state transfer matrix [[A,1],[1,A]], start weights (1,A), end weights (A,1), gives length-t total ((A+1)^(t+1)-(A-1)^(t+1))/2. This also handles empty groups and t=0. The left-pair factor is 1/[(1-(A+1)z)(1-(A-1)z)].

For a symmetric self-pair of size p, the binary path word of length 2p is invariant under reversal followed by interchange R<->C. It is determined by its first p letters. The number of adjacent row repeats is the number of repeated letters in that half (the middle two full-word letters are opposite, and transpose pairs row and column repeats). In the left case also count an optional last row iff the first letter is C. Thus right-self and left-self factors are respectively (1-(A-1)z)/(1-(A+1)z) and 1/(1-(A+1)z). Empty matrices contribute one in all cases.

The left complementary involution i->k-i acts on 2,...,k-2; there are floor((k-3)/2) distinct pairs and possibly a self. The right involution i->k-1-i acts on 1,...,k-2 and has ceil((k-2)/2) orbits. Exactly one self occurs across the two involutions. The total number of orbits is k-2, and the right-orbit count exceeds the left-distinct-pair count by one. Multiplying the stated factors and the two unpaired factors gives exactly (4). The table uniquely determines all parameters, so there is no overcount. Complexity is exactly k: k copies of r witness it, any k upper inputs saturate, and a least-deletion witness with a lower rank and at least two upper ranks absorbs that lower rank (their product is an anchor); with at most one upper rank any list of length >=k+1 has at least two lower ranks, whose maximum does not change on deleting the least. This also shows that r is the least maximizing generator.

### 2.3 Strict shape comparisons

Let D=n-k-b and h_s=A^(s-1)(A+s), including h_0=1. These are the coefficients of (1-(A-1)z)/(1-Az)^2. Formula (4) is

      sum_(s=0)^D h_s (A+1)^(D-s) binom(n-b-s-3,k-3).

For fixed n,b, put N=n-b-3. The whole complexity polynomial (index k-3) is the polynomial sum_(s=0)^N h_s (A+1+x)^(N-s). The reversed positive sequence h_(N-j) is strictly log-concave since its exponential factors cancel and the linear factor has strict log-concavity. Translation by a nonnegative argument preserves strict coefficient log-concavity here: for c_j(t)=[x^j]P(x+t), c_j'=(j+1)c_(j+1), and

      (c_j^2-c_(j-1)c_(j+1))'=(j+2)(c_j c_(j+1)-c_(j-1)c_(j+2)).

Whenever all the log-concavity differences are nonnegative, the right side is nonnegative by decreasing adjacent ratios (take c_(N+1)=0). Since all interior differences start strictly positive, none can first reach zero. This proves strict LC at t=A+1.

Comparing k-1 with k at fixed n,b, each source summand s<=D has ratio (A+1)(k-3)/(D-s+1), and there is a positive extra term at s=D+1. The minimum ratio is at least 2(k-3)/(d+1), where d=n-k. In the high band k>=d+2 this is >=1 except potentially k=4,d=2. For that pair b>=1 gives ratio >=1 directly; b=0 has exact counts 23 and 26. This proves all asserted strict adjacent comparisons, also after summing over b.

## 3. Full terminal-output chains: dense terminal intervals, arbitrary final translation rows

Let T(n,k,m) count monoids in which r=1, its k-power chain ends at the global top, exactly m ranks lie strictly between a_(k-1) and the top, and every positive pair product is either an anchor or in the terminal interval I=[a_(k-1),a_k]. This allows arbitrary nonanchor outputs in I, including outputs of the translating row itself; no other off-chain outputs are allowed. Such monoids have exact complexity k by minimal-r saturation. Put H=m+1, D=n-k-m. For p,q>=0 let R(p,q;H) count weakly increasing p-by-q arrays with entries 0,...,H, and let S(p;H) count symmetric such p-squares. Empty arrays count one. They are given by the ordinary and symmetric plane-partition products

      R(p,q;H)=product_(1<=i<=p,1<=j<=q) (i+j+H-1)/(i+j-1),
      S(p;H)=product_(1<=i<=j<=p) (i+j+H-1)/(i+j-1).

The formulas are standard MacMahon and symmetric plane-partition counts (also used in the earlier entropy work). Define formal series

      R_H(z)=sum_(p,q>=0) R(p,q;H) z^(p+q),
      S_H(z)=sum_(p>=0) S(p;H) z^p,
      B_H(z)=sum_(g,p>=0) R(g,p+1;H) z^(g+p).

The exact theorem is

      T(n,k,m)=[z^D] S_H(z) R_H(z)^(k-4) B_H(z)   for k>=4;       (5)
      T(n,3,m)=S(D+1;H)-S(D+1;H-1).                            (6)

For all k>=4 with 2k>n+1, sum_(m=0)^(d+1) T(n,k-1,m) > sum_(m=0)^d T(n,k,m). For k>=5, even each fixed source m has strict increase. The result remains valid after allowing arbitrary ordinal prefixes and suffixes around these terminal-output cores (with the high-band condition on the total size).

### 3.1 Classification including the final translating row

For k>=4, let G consist of all ranks strictly between a_(k-2) and a_(k-1). For each x<=a_(k-2), the translating row T(x)=r+x is an anchor: its upper anchor bound is at most a_(k-1), and every allowed nonanchor output is strictly above that anchor. Give these ranks weights and left/right groups as in section 2. There are L_i for 2<=i<=k-2 and R_i for 1<=i<=k-3. The whole gap G replaces the previous R_(k-2) and L_(k-1); it need not have a two-valued translating row. For pairs of ranks <=a_(k-2), the same T-image and anchor comparison argument gives unique anchor sums, except for left-left complementary weights i+j=k or right-right complementary weights i+j=k-1. Now each such free entry is an arbitrary element of I (H+1 levels) instead of just its endpoints. Right complementary groups remaining entirely below G have indices 2,...,k-3; the missing partner of R_1 is included in G.

For x in G, x+r lies in I. For y in {r} union R_1 (the weight-one group), x+y also lies in I and is arbitrary subject to joint monotonicity. For any other positive y below or above G, x+y=a_k: if y<=a_(k-2) has weight j>=2, the lower bound a_(k-2)+y is a_k; if y is higher, compare with a_(k-2) and use 2(k-2)>=k. Products with any member of I and any positive input are a_k. Thus G against {r} union R_1 is one full monotone rectangle of size g-by-(p+1), its first column being the translating row. No separate choices of R_(k-2) and L_(k-1) are made; all information is in that rectangle.

Conversely arbitrary choices of these rectangular arrays and the symmetric self-array give a valid table. Monotonicity follows from the fixed neighboring anchors, as in section 2. In particular the row just below G (a_(k-2)) has value a_(k-1) against weight one, and the row just above G (a_(k-1)) has top value; any input beyond weight one gives top in G's rows. Associativity on triples including an I operand is immediate. If one operand is in G, adding any positive rank gives a value in I, whereas the sum of the other two is at least a_2 and G+a_2=a_k; both bracketings are top. For triples otherwise, a sum below weight k-1 is its uniquely specified anchor; any free output is in I and a third positive input gives top. Therefore each triple agrees by its total weight, exactly as before. Identity and symmetry are built in. All parameters are recovered from the table. The two complementary involutions (left on 2,...,k-2, right on 2,...,k-3) give exactly one self and k-4 distinct pairs in total. The G rectangle accounts for all remaining extras except the fixed m terminal ranks. This proves (5). For k=3, all positive pair outputs are >=a_2, and every product with a member of I is top. The ranks below I are r and D extras. Their symmetric monotone array has size D+1 and first diagonal entry 0 (r+r=a_2). Subtracting arrays with every entry >=1 proves (6); all positive triples saturate, so there is no additional constraint.

### 3.2 Primitive-path factorization and all-order strict comparison

An H-level rectangle is represented by its H nested binary threshold paths, each a word of p R-steps and q C-steps as in section 2. The threshold matrices are nested, equivalently their monotone lattice paths from the common initial vertex to the common terminal vertex are noncrossing in their threshold order. At a step when all paths are at the same vertex, split the tuple there. Restrictions to either part remain nested; conversely concatenation of two nested tuples gives a nested tuple. The common vertex condition is equivalently equality of the row-step counts across all paths at that step, since total steps determine the column counts. Cutting at every such interior step therefore gives a unique sequence of nonempty primitive tuples having no internal common vertex. Endpoints of the cuts and the original dimensions are recovered by concatenation. Consequently

      R_H(z)=1/(1-P_H(z)),

where P_H has nonnegative integer coefficients, zero constant term and linear coefficient 2 (all paths take R, or all take C). This is an exact formal-series factorization and does not rely on an asymptotic plane-partition estimate. Also

      B_H(z)=(R_H(z)-1/(1-z))/z
            = R_H(z)/(1-z) * (P_H(z)/z-1).

Thus (5) equals [z^D] R_H(z)^(k-3) V_H(z) with V_H=S_H/(1-z)*(P_H/z-1). The latter series is independent of k, has nonnegative coefficients and has a positive coefficient at every nonnegative degree, since P_H/z-1 has constant coefficient one.

Write s=k-3. For k>=5, expand the source coefficient as

      sum_(t=0)^D binom(s+t-1,t) [z^D] P_H^t V_H.

The target with k-1 and the same m has exponent s-1 and degree D+1. For each source term t take the target term t+1. Since [z]P_H=2, its coefficient contribution is at least the source times 2(s-1)/(t+1). Therefore if 2(k-4)>=D+1, every source term is dominated, with strictness from the extra positive target term t'=0. In the high band d<=k-2 and D<=d, this condition always holds for k>=7. For k=5,6 the only exceptions to the sufficient inequality, listed as (k,d,m): source,target, are (5,2,0):31,49; (5,3,0):111,129; (5,3,1):54,155; (6,4,0):769,1023, obtained directly from the finite products (5). All are strict. For k=4 the high band gives d=0,1,2. Summing over m (including the new m=d+1 on the lower level), exact source and target totals from (5),(6) are (1,4),(6,14),(25,53), respectively. The individual m=0 comparison at (k,d)=(4,2) is 17>15, so retaining the sum here is important. This proves the claimed all-order strict comparison for this infinite subclass, including dense terminal outputs.

Finally the cores just counted have no positive idempotent except their top: for any positive x, kx>=kr=top, so a positive idempotent must be top. Thus they are ordinal-indecomposable (every nontrivial ordinal cut has a positive idempotent endpoint). An ordinal sum has complexity equal to the maximum of its summands, since a least-deletion witness meeting multiple summands absorbs its least term. The ordered decomposition at all ordinal cuts is unique. If the entire monoid has n positive ranks and a core of complexity k with arbitrary ordinal prefix/suffix of total size at most d=n-k, then k-1>d in the high band. The core is the unique maximal-complexity ordinal block, and remains so after lowering its complexity to k-1. Count separately for every prefix/suffix table and their sizes, applying the strict comparison to the core (whose smaller size also satisfies the high condition). The unique maximal block recovers the parameters, so summing has no collisions. This proves the extension.

## 4. Replay and residual frontier

[Standalone exact C++17 replay](../sims/terminal_poset_agent25.cpp), build `g++ -O3 -std=c++17 terminal_poset_agent25.cpp -o /tmp/terminal_poset` and run `/tmp/terminal_poset 10` (Boost multiprecision headers for exact plane-partition products). [Transcript](terminal-poset-replay-agent25.txt). The checker enumerates all 693,643 distance monoids through ten positive ranks, computes complexity by an essential-word DP on selected tables, forms every actual high-band quotient and enumerates admissible actions and every threshold-implication solution by true/false propagation. It checks the complete reconstructed long-lift key sets against the actual census, validates every long and short lift's axioms and complexity, and checks short-lift disjointness for fixed k,h. At n=10: 7,940 original long lifts recovered from 4,047 quotient classes (2,358 with r=1), 6,706 admissible action families, 249,850 threshold nodes across the two modes, and 9,023 short lifts. The same census independently filters the two decorated classes, checking every parameter coefficient of (4),(5),(6) (120 parameter pairs through n=10), including all finite exceptions in section 3: 33,019 cap-only decorated and 75,689 terminal-output monoids at n=10. All checks PASS. The proofs are analytic; finite evidence is not substituted for the all-order arguments.

**Open obligations:** The exact fiber poset count is not an efficient closed formula in general. The two decorated subclasses do not exhaust all high-complexity monoids: nonterminal off-chain outputs can interact, and lower nonidempotent actions need not fit the decorated model. In particular, proving the adjacent comparison for arbitrary Q requires a global transfer or sharper structure on the other fibers; a fiberwise short-lift injection is false in general (e.g. many starts in a complementary right block forced to top in the short version). The results above rigorously close adjacent comparison within the stated infinite classes and provide exact general-fiber machinery, not a proof of full Conant unimodality. Independent review and external priority remain pending.
