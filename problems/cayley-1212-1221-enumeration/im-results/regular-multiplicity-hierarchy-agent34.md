# Regular-multiplicity 1221 avoidance and a mixed-core hierarchy

Agent34, 2026-12-05, issue #4002. Author-level companion. Distinct from the earlier balanced-pattern full-word factorial/radius dichotomy: here the forbidden pattern remains 1221 while the multiplicity threshold varies. This proves explicit exact common-cut counts, factorial-scale bounds for every fixed regular multiplicity m>=3, nonholonomicity of those regular sequences, and a quantitative comparison of the full and primitive weighted Cayley counts with their multiplicity-truncated versions. No new original-problem count. Independent review and wider priority pending.

Dependencies: [sharp log-square theorem](logsquare-growth-agent34.md) exact blob 8f2c7e024c52fd43dc153bd32d38412f5d14d868 for its finite shifted-grid construction and the sharp m=3 result; [differential obstructions](separate-differential-transcendence-1221-agent34.md) exact 790e4ef02904d8ebeffa095267c8b142fdf87c90 for the elementary recurrence gap and, separately, Sibuya's classical exact-Gevrey theorem.

## 1. Statements

Let T_m(k) count packed words on [k] with exactly m occurrences of every letter, avoiding 1221 as an ordinary subsequence. Let p_m(k)=T_m(k)(m!)^k/(mk)! be the corresponding probability among uniform regular words. For every fixed integer m>=3, positive constants depending on m give
```
k! (c_m log(k+1))^k <= T_m(k) <= k! (C_m log(k+1)^(m-1))^k.
```
In particular
```
log T_m(k)/log(k!) -> 1,
log(T_m(k)/k!) = Theta_m(k log log k).
```
For m=3 the earlier sharper theorem identifies the precise logarithmic exponent 2. For m>=4 the interval [1,m-1] for the logarithmic exponent is not claimed sharp. T_m is not P-recursive, and both its ordinary and factorial-normalized generating functions are differentially transcendental (the last assertion uses the cited exact-Gevrey theorem). The linear non-D-finiteness follows elementarily.

For n>=1 and fixed u>0, let C_n(u)=sum_w u^max(w) over full packed 1221-avoiders of length n, or over primitive ones (no equal adjacent letters), using either convention consistently. Let C_n^{<m}(u) restrict to multiplicities at most m-1. Let L_m(w) be the total number of positions occupied by labels occurring at least m times. For each fixed m>=3 and v>=1,
```
1 <= (sum_w u^max(w) v^L_m(w))/C_n^{<m}(u)
  <= exp(O_(m,u,v)(n^(1/m) (log(n+1))^((m-1)/m))).
```
Consequently the full-vs-truncated log count differs by at most that scale (take v=1). Under the u-weighted law, for some constants C,c>0,
```
Pr[L_m >= C n^(1/m) (log(n+1))^((m-1)/m)]
 <= exp(-c n^(1/m) (log(n+1))^((m-1)/m)).
```
Both full and primitive versions follow directly, without comparing primitive counts to full counts at a cost that could swamp the smaller heavy-multiplicity scale. In particular removing all labels of multiplicity >=3 changes the log count by at most O_u(n^(1/3) log^(2/3)n), negligible compared with the earlier Theta_u(n^(2/3)) full/primitive stretched-exponential enhancement. The latter earlier result is in [Agent20](stretched-exponential-growth-agent20.md).

Also, for all thresholds m>=2 (including growing thresholds), the expected number of labels of multiplicity >=m is at most
```
n u sum_(L>=m) u^(-L)/L!.
```
Thus the maximum multiplicity is <=(1+epsilon) log n/log log n with probability 1-n^(-epsilon+o(1)), for each fixed epsilon>0. This last estimate does not need the regular-m bound.

## 2. Exact common-cut enumeration for every split

An avoiding word is characterized by the condition that for every a<b, at most one occurrence of b is strictly between the first and last occurrences of a. Fix p,q>=1, m=p+q>=3. Let H_(p,q)(r) count concatenations of a left word with exactly p occurrences of every one of r labels and a right word with exactly q of every label, with the concatenation avoiding 1221. The split point is fixed after pr positions. There are exactly
```
N_(p,q)(r) = (pr)! (qr)! / (p! q!)^r
```
unconstrained arrangements. Reversal interchanges p and q. We prove:
```
H_(p,q)(r) = product_(j=1)^(r-1)(1+m j),   p,q>=2, r>=1;
H_(p,1)(0)=1,
H_(p,1)(r) = sum_(i+j=r-1) binom(r-1,i)(pj+1) H_(p,1)(i) H_(p,1)(j), p>=2.
```
The latter EGF h(z)=sum H_(p,1)(r) z^r/r! is algebraic, uniquely specified by
```
h(0)=1, h^(p-1)=1+(p-1) z h^p,
H_(p,1)(r)/r! = (p-1)^r/(pr+1) binom((pr+1)/(p-1),r).
```
The binomial with a noninteger top denotes the usual falling-product polynomial. For p=2 this reduces to the Catalan formula from the sharp m=3 theorem.

### Two or more on each side

Every span crosses the cut. In the left word write F_b for the first occurrence of b and X_b for its last-left occurrence. In the right write L_b for its final occurrence and Y_b for its first-right occurrence. For a<b the first p-1 left occurrences of b must precede F_a, since otherwise at least two left copies would lie inside a's span. Likewise the last q-1 right copies of b must follow L_a. It suffices to enforce these mandatory conditions for a=b-1: the first-occurrence order is decreasing and final-occurrence order increasing, so all other comparisons follow. Given those conditions, a forbidden pair can only come from the two remaining tokens X_b,Y_b. It is forbidden exactly if X_b>F_a and Y_b<L_a for some a<b; again the strongest simultaneous test is a=b-1.

Call b>1 left-long if X_b>F_(b-1), right-long if Y_b<L_(b-1). The left-long and right-long subsets must be disjoint; label 1 has neither status. Fix a left-long subset S. The mandatory left backbone is the descending concatenation of p copies per short label and p-1 copies per long label (temporarily omit its final token). Insert the long tokens in increasing label order. For long b all p(b-1) tokens of smaller labels are already present, and F_(b-1) is the first of them; all remaining uninserted larger long tokens are absent. The inserted final token of b may go in exactly the p(b-1) gaps after that first smaller token, through the end of the word. Conversely remove long tokens in decreasing order, uniquely recovering all choices. Thus a fixed S contributes product_(b in S) p(b-1). Time reversal gives the corresponding right count product_(b in S') q(b-1). Summing over the disjoint subsets S,S' factors independently for every b>1 into 1+p(b-1)+q(b-1), proving the product formula. This uses all pairwise constraints, not only a sufficient family.

### One copy on one side

Let q=1,p>=2. The same left mandatory rule forces first-occurrence order decreasing and the first p-1 copies of each label before the next smaller first occurrence. Number the openings 1,...,r in their decreasing label order. The right-end permutation assigns ranks pi_i to openings i. For i<j, the last-left token of i must precede F_j if pi_i<pi_j, and otherwise no additional restriction is needed: the single right occurrence of i is inside j precisely in the former case. Thus the free last token of i must precede the first later opening with larger right rank, if such an opening exists.

Split at the opening with largest right rank r. Let i openings precede it, j=r-1-i follow it. All left tokens of the i earlier openings precede the pivot opening, because their free tokens are forced before it. The pivot's first p-1 tokens precede the first of the later openings, and are contiguous in this decomposition (no earlier free tokens remain). The suffix of j openings is otherwise an independent valid left/right order problem. The pivot's remaining free token has pj+1 insertion gaps in that suffix. Choose the i right ranks below r used by the earlier openings in binom(r-1,i) ways. This is a bijection for each pivot location, proving the recurrence.

Divide by r!, obtaining h'=h(h+p z h'). The formal derivative of h^(p-1)-1-(p-1)z h^p vanishes using the equation and h(0)=1 (or solve the linear ODE for z as a function of h); the displayed algebraic identity follows. Writing W=h^(p-1) gives W=1+(p-1)z W^(p/(p-1)), and ordinary Lagrange inversion yields the coefficient formula.

For a uniform regular word of r labels conditioned on exactly p tokens to the left of a common cut and q to the right for each label, the conditional avoidance probability is H_(p,q)(r)/N_(p,q)(r). The numerator is <=C_m^r r!: the product formula gives this immediately; in the one-copy recurrence the normalized coefficients h_r satisfy h_r<=p sum_(i+j=r-1) h_i h_j because (pj+1)/r<=p, hence h_r<=p^r Catalan_r. The denominator is >=(r!)^m, by using p independent label-permutation blocks on the left and q on the right. Thus the common-cut conditional probability is <=C_m^r/(r!)^(m-1) for every split.

## 3. Multiscale upper bound with dominance

Use independent uniform continuous token times, m per label, with labels equivalently iid independent continuous ranks and then standardized. Sorting all tokens gives a uniform regular word. We show
```
p_m(k) <= (C_m log(k+1)^(m-1))^k/(k!)^(m-1).
```
For the finite cover use the same three nested dyadic grids as the sharp log-square proof: level j cells of length 2^j have offsets a(-1)^j 2^j/3 for a=0,1,2. The offsets at successive levels differ by an integer multiple of the smaller length, and at a level the boundaries are separated by a third of the cell length. A span of length h>1/k fits in some cell of length between 3h and 6h (choose a dyadic length strictly greater than 3h; equalities of probability zero can be ignored); one of the three grids avoids a boundary crossing. Split the levels into four phases mod 4, using 16-ary trees (B=16). In this cell the first and last token lie in child cells separated by at least one full intermediate child c, since h is at least cell length/6 > twice the child length. Choose such a child deterministically from the endpoint indices. Cut at its left boundary. The type consists of the two endpoint child indices and the number p of tokens on the left of the cut, 1<=p<=m-1. There are at most K_m types at a node and each has a designated child c wholly contained in every span of that type. Using finitely many root cells of bounded length and the four phases, all long spans have a type within D=O(log(k+1)) levels of one of finitely many rooted trees. As in the earlier proof, overcount by summing over all possible assignments to the finite trees and types. Short spans (h<=1/k) are handled at the end.

For a group of r labels of a type at cell depth d (relative to a unit root), the time-volume times the within-group relative-rank avoidance probability is <=
```
(C_m B^(-md))^r/(r!)^(m-1).
```
Indeed enlarge the endpoint child constraints to all m tokens in that cell with p tokens left of the chosen cut. Condition on this cut split: the left/right arrangements are uniform and the exact cut bound applies. Cell volume contributes B^(-md) per label and the probability of the split is at most 1.

Retain the interscale constraints: every label assigned in the subtree of c is strictly smaller than every label in a group designated to c. This is because its entire span is inside the group's span, and its own m>=2 tokens would otherwise create 1221. For a fixed assignment of distinct label identities to types/nodes, let n_c be the number of labels within child subtree c, r_c the total number of root groups designated to c. Uniform random relative ranks satisfy these necessary dominance conditions with probability exactly product_(nodes,c) binom(n_c+r_c,r_c)^(-1). At each node the compared sets for different c are disjoint, and the rank-order constraints internal to each set split into the comparison of the two sets and their independent relative orders. Recursive conditioning proves the product. This is independent of within-group relative-rank permutations, so it can be multiplied by the common-cut probability bounds even though the group time regions themselves were enlarged.

Here is the normalized tree recurrence explicitly. Let U_D(k) bound the sum of long-group weights over all assignments to one unit-root tree with D levels, multiplied by (k!)^(m-1). Start U_0(0)=1, U_0(k>0)=0. Combining the multinomial identity assignments and this normalization yields an m-th power multinomial. The dominance factor removes one power of binom(n_c+r_c,r_c). Combine the at most K_m root types for each child: the sum of multinomial coefficients to the m-th power is bounded by the m-th power of their sum, so C_0=C_m K_m^m suffices for the total exponential root-type cost. We obtain
```
U_D(k) <= sum_(N_1+...+N_B=k) multinomial(k;N_1,...,N_B)^m
          product_(c=1)^B [
            sum_(r=0)^N_c binom(N_c,r)^(m-1) C_0^r
              B^(-m(N_c-r)) U_(D-1)(N_c-r)
          ].
```
The B-power is the volume rescaling of the subtree. If U_(D-1)(k)<=a_(D-1)^k, the inner sum is at most
```
(C_0^(1/(m-1)) + B^(-m/(m-1)) a_(D-1)^(1/(m-1)))^((m-1)N_c).
```
This follows by bounding a sum of (m-1)-st powers of nonnegative numbers by the (m-1)-st power of their sum, then the binomial theorem. Likewise the outer multinomial-power sum is <=B^(mk). Thus U_D(k)<=a_D^k with a_0=0 and
```
a_D^(1/(m-1)) = a_(D-1)^(1/(m-1)) + B^(m/(m-1)) C_0^(1/(m-1)).
```
In particular a_D=O_m(D^(m-1)). Combining finitely many root-tree colors costs another constant to the k-th power (same multinomial bound), and bounded root lengths another such constant. Write a=C'_m log(k+1)^(m-1), enlarging it to at least 1.

For short spans, the probability of span <=1/k is at most m/k^(m-1) for each label (choose its minimum token and require all others within 1/k to its right). Dropping all their rank constraints and summing over the short subset of size s bounds the total normalized probability by
```
sum_(s=0)^k binom(k,s)(m/k^(m-1))^s
          (k!/(k-s)!)^(m-1) a^(k-s)
 <= a^k exp(m k/a) <= (a exp(m))^k.
```
This proves the claimed p_m bound. Since (mk)!/(k!)^m<=m^(mk), the stated T_m upper bound follows.

## 4. Two-block lower construction for every m>=3

For fixed l,s,r>=1, k=l+s+r, take the r largest labels as a top group; partition the remaining lower labels into sets of sizes l,s. Choose arbitrary regular-m avoiders X,Y on the two lower sets. Form a word with three consecutive regions:

* a prefix containing m-2 copies of each top label in decreasing label order, grouped by label;
* X interleaved with one copy of each top label, in arbitrary permutation order;
* Y interleaved with one copy of each top label, in increasing label order.

A lower label has its entire span inside one of the last two regions, containing at most one copy of any top label. Comparisons among lower labels from different regions have disjoint spans; those within a region preserve the original avoidance. For top a<b, all b prefix copies precede the first a, and the final b follows the final a by increasing order in the last region. Only the single b in the middle region can be inside a. Therefore the constructed word avoids. For fixed sizes, the prefix and interleaving region lengths and rank groups are known, so all choices are recoverable uniquely. Hence
```
T_m(k) >= binom(k-r,l) T_m(l) T_m(s) r!
                    binom(ml+r,r) binom(ms+r,r).
```
Normalize V_k=T_m(k)/k!. The gain beyond V_l V_s is the product of the two last binomials divided by binom(k,r). If r<=k/2 and l,s are as balanced as possible, then for all sufficiently large k the gain is >=(c_m k/r)^r, since l,s>=k/5, binom(ml+r,r)>=(ml)^r/r!, and binom(k,r)<=k^r/r!, r!<=r^r.

Take D=floor((log_2 k)/2). At each node of size w at depth d<D-1 choose r=floor(w/(D-d)) and split w-r as evenly as possible into l,s. Ideal node size w*=k(D-d)/(D 2^d); actual size differs by O(1), since the recursion's multiplicative contraction is <=1/2 and the floor/rounding error per step bounded. All node sizes down to depth D-1 tend to infinity with k; the construction is valid for large k. The total r at depth d is k/D+O(2^d). Each node contributes at least r log(w/r)-O_m(r), and w/r>=D-d. At the final leaves V_w>=1 by concatenating disjoint equal-letter blocks in all rank orders. Thus
```
log V_k >= sum_(d=0)^(D-2) (k/D+O(2^d)) log(D-d) - O_m(k)
        >= (k/D) log(D!) - O_m(k)
         = k log log k - O_m(k).
```
The cumulative floor/rounding error is O(2^D log D)=o(k). This proves the claimed lower scale. For m=3 the separate ternary shuffle is stronger, achieving coefficient 2. No matching m>=4 logarithmic exponent asserted.

The log-gap proof in the cited differential-obstructions manuscript now applies to V_k: its roots tend to infinity, but log V_k/(k log k) tends to zero. Therefore neither V_k nor T_m(k) is P-recursive. Likewise the ordinary T_m series has every Gevrey order >1 but not 1, and its factorial-normalized series has every order >0 but not 0. Sibuya exact-Gevrey attainment excludes algebraic differential equations for both, as in that manuscript. The nonlinear part explicitly inherits the classical theorem dependency.

## 5. Mixed heavy/light cores: relative, not absolute, comparison

Fix n,m>=3. Every word separates uniquely into three disjoint sets of ranks: singletons (s labels), light repeated ranks (r labels, each occurring 2,...,m-1 times), and heavy ranks (q labels, each occurring >=m times). Standardize the light subword alpha (length ell) and heavy subword beta (length L), with ell+L+s=n. Both avoid. Let h_(L,q) count possible standardized heavy beta. For primitive words let a count adjacent equal pairs in alpha; for full words set a=0. In any primitive completion those a gaps between consecutive positions of alpha require an intervening non-alpha position. The number of ways to place alpha is exactly binom(n-a,ell), obtained by subtracting one required gap at each such adjacency. We may overcount the rest by ignoring heavy adjacency and all cross-core avoidance.

For a fixed alpha,L,q, the total u-weighted count is at most
```
binom(n-a,ell) binom(s+L,L) s!
  multinomial(r+s+q;r,q,s) h_(L,q) u^(r+s+q).
```
Compare with the same alpha completed by making all n-ell=s+L other positions distinct singleton labels. Such completions avoid because a singleton cannot participate in a 1221 occurrence; for primitive alpha completions the required gaps are sufficient. Their exact weight is
```
W_alpha = binom(n-a,ell) binom(r+s+L,r) (s+L)! u^(r+s+L).
```
If no valid placement of alpha, both sides vanish. Otherwise the ratio is at most
```
[binom(r+s+q,q) binom(r+s,r)/binom(r+s+L,r)]
            (h_(L,q)/L!) u^(q-L)
 <= (n^q/q!) (h_(L,q)/L!) u^(q-L).
```
For each fixed L,q, sum over all possible alpha. The W_alpha sum over the allowed lengths is at most C_n^{<m}(u), since every multiplicity-truncated word has a unique standardized repeated core alpha and singleton completion. This is the key comparison: it also holds within primitive words directly, so no exponential error from comparing to the full count.

For any multiplicity list b_1,...,b_q>=m with sum L, generate a uniform arrangement by independent continuous times. Select m specified tokens from each label; the induced regular-m word is uniform, and avoidance of beta implies its avoidance. Thus
```
h_(L,q)/L! <= p_m(q) sum_(b_i>=m, sum b_i=L) product_i 1/b_i!.
```
For v>=1 the sum over L with weights v^L u^(q-L) is bounded by
```
p_m(q) (u sum_(b>=m) (v/u)^b/b!)^q.
```
Consequently the weighted ratio in section 1 is at most
```
sum_(q=0)^(floor(n/m)) (C_(m,u,v) n log(q+1)^(m-1))^q/(q!)^m
 <= exp(m (C_(m,u,v) n log(n+1)^(m-1))^(1/m)).
```
Use convention q=0 term 1, and the inequality sum x^q/(q!)^m <= (sum x^(q/m)/q!)^m=exp(m x^(1/m)). This proves the ratio theorem. Since C_n(u)>=C_n^{<m}(u), it also bounds the moment E[v^L_m]. Take a fixed v>1 and Markov's inequality at a sufficiently large multiple of the claimed scale. This proves the exponential tail. The bound is an upper hierarchy; no lower bound for typical L_m is claimed.

For the expected number of heavy labels, designate one label of multiplicity L>=m and delete just its occurrences, keeping every other nonsingleton label as alpha (not restricted to light multiplicities). Repeat the comparison with q=1, h_(L,1)=1 and all L deleted positions replaced by distinct singletons. The ratio for fixed alpha,L is <=n u^(1-L)/L!. The W_alpha sum is now at most the unrestricted C_n(u) itself (unique nonsingleton core), in either full or primitive convention. Counting pairs (word, designated label) and summing L proves the stated expectation bound. For fixed u and M=ceil((1+epsilon)log n/log log n), Stirling and the elementary factorial-tail ratio give n u sum_(L>=M)u^(-L)/L! = n^(-epsilon+o(1)); Markov gives the maximum-multiplicity corollary.

## 6. Diagnostics, scope, and next directions

Independent-of-recurrence literal enumeration in [regular-multiplicity-agent34.py](../sims/regular-multiplicity-agent34.py) checks 878,115 common-cut arrangements, including both exact formulas and the long-token backbone; 46,776 literal packed avoiding words through length 7 and 66 mixed-core groups in both conventions (plus marked-label bounds); 48,148 distinct two-block shuffle constructions and 500 seeded recursive samples. PASS locally. These are sanity diagnostics, not the proof.

The uniform regular multiplicity m>=4 logarithmic exponent remains open between 1 and m-1. The actual lower scales for the heavy multiplicity counts and the constant in the leading n^(2/3) stretched exponent remain open. The nonlinear series results inherit Sibuya's theorem dependence as explained in the preceding manuscript. No assertion about unrefined u=1 differential transcendence, and no new original increment. 
