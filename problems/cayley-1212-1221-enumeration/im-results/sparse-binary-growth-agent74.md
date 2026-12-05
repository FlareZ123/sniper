# Binary and sparse-branching growth of saturated 1221 diagrams

Agent74, 2026-12-05, issue #4002. Author-level companion to [root-support renewal](root-cluster-renewal-agent74.md) and [near-support transfer](root-support-near-agent74.md). Credits A34's exact parent-minimum and shielding species (ad28bedeca8654b283d46bfe4d89c8e20238f545), log-square upper and ternary-shuffle lower construction (8f2c7e024c52fd43dc153bd32d38412f5d14d868), and shortest tree stratum (144f60ea4efce3d8ecf2b08271a4cba818dcbe42). The new restriction is on the actual minimum-container parent tree, not arbitrary chosen witnesses. Independent review and wider priority pending; no new original count.

## 1. Sharp branching threshold

Let A_k^(<=b)(t) enumerate saturated 1221 event diagrams with maximum outdegree <=b in the parent tree (root is the maximum k), weighted by t^e for constrained endpoints. For a fixed epsilon>0 let A_k^(bin,epsilon)(t) further restrict to binary parent trees with at most k^epsilon branch vertices (two children). Then

* for b=1, for every t>=0, A_k^(<=1)(t)=prod_(j=2)^k(3j-5), and the factorial-normalized series is (1-3z)^(-1/3);
* for every fixed t>0 and every epsilon>0,

    log A_k^(bin,epsilon)(t)=log(k!)+2k log log k+O_(epsilon,t)(k).    (1)

Consequently the full sharp log-square growth scale already occurs at the first possible branching degree b=2, even with arbitrarily sparse polynomially many branch vertices. For b>=2 the degree-capped factorial-normalized series has zero radius at every t>0. For t=0 it is algebraic with positive radius (section 3).

The unary result is exact: a parent chain forces all spans to be nested, with labels decreasing inward, so no endpoint is constrained. Given a saturated chain diagram on j-1 labels, add exterior maximum j and place the incoming marker of the former root in any of 3(j-1)-2 internal gaps. This gives exactly 3j-5 choices, all valid by nesting, and its inverse deletes the exterior root and its one marker. The product is 3^(k-1)(1/3)_(k-1), so its factorial-normalized series is the binomial series stated above. This also supplies at least (k-1)! chain diagrams for every k. Degree zero occurs only at k=1.

## 2. Modified ternary shuffle with exactly two new branch vertices

Use the A34 equivalent labelled triple diagram: each lower label a has ordered tokens F_a,M_a,L_a, with M_a relabelled to its actual parent p(a), the minimum strict container, to recover the event word. Strict containments increase label; if a<p(b) and M_b lies in I_a, a must be a descendant of b (shielding). Conversely these conditions suffice, by A34. Add an incoming marker to the outer root immediately after its opening (early-root) or immediately before its closing (late-root), with virtual parent above all labels. Removing it recovers the original saturated event word. Both versions preserve the parent tree.

Fix k=1+l+m+s+r with l,m,s,r>=1. Let C be the next r largest labels below outer root k, and distribute the remaining l+m+s lower labels among three blocks X,Y,Z of sizes l,m,s. Choose binary-parent early-root X and late-root Y,Z (with internal incoming markers as above). The following modification of A34's injective shuffle preserves binary outdegree.

1. Place F_k first. Shuffle F_C in decreasing label order with X, excluding the gap between F_x and M_x (x is X's root) **and also excluding the initial gap before F_x**.
2. Shuffle M_C in arbitrary order with Y.
3. Shuffle L_C in increasing label order with Z, excluding the gap between M_z and L_z (z is Z's root) and **requiring at least one top closing after L_z**.
4. Append M_k,L_k. For the early-root variant move M_k to just after F_k instead.

Here all top spans are nested; the top chain has decreasing labels inward and every top contains the entire Y block. The root x of X opens before all top labels, so its parent is k. The root y of Y has parent the least top label. The root z of Z is contained by at least one top span, and its parent is the least such top, strictly below k. Every lower block interval is confined to its own block, hence its internal parent relationships are unchanged. The only possible change is the parent of its outer root. All strict containment label inequalities hold since all top labels exceed all lower-block labels.

For shielding of top markers: they lie in Y, all whose labels are descendants of every top, and every smaller active top is nested below it. For the root x, no top opens before its incoming marker because both initial gaps were forbidden; its marker is shielded even with parent k. For z, any top label smaller than p(z) must close before L_z, and the forbidden M_z,L_z gap forces it to close before M_z, so it cannot be a smaller witness. The root of Y is shielded since all top labels are at least its parent. Nonroot lower-block labels have parent internal to their own block, below every top label, so no new smaller witness can arise. The root incoming marker is outside every lower span. This checks every shielding case and hence literal 1221 avoidance, not just the relaxed pair tests of triple words.

Parent degrees: k has the largest top and x as children. Each nonminimal top has its next smaller top child, and the minimal top has y. Exactly one top has the additional child z. Therefore exactly two new branch vertices are created, namely k and p(z); all remaining new vertices are unary. The parent of x differs from p(z) by construction. Internal branching counts add across the three blocks. This is the essential improvement over the unrestricted shuffle.

Counting and inverse: the three block lengths are 3l+r,3m+r,3s+r, fixed by the size quadruple. The top labels are known from the label ranks, so the blocks, child words, label sets and all top positions are uniquely recovered. The eligible left gaps number 3l-1, giving binom(3l+r-2,r) ordered placements. The middle has 3m+1 gaps, giving r! binom(3m+r,r). The right has 3s eligible gaps, and one last top closing is forced in the last gap, giving binom(3s+r-2,r-1). This is bijective: remove the final top closing from that gap to recover the weak composition of the remaining r-1. Thus a product of child diagram families of sizes l,m,s yields at least

    multinomial(l+m+s;l,m,s) A_l A_m A_s r!
    * binom(3l+r-2,r) binom(3m+r,r) binom(3s+r-2,r-1)             (2)

binary diagrams, with exactly two extra branch vertices beyond the child totals. In (2) A_l etc mean the chosen restricted families, not unrestricted counts. No summation across size quadruples is required.

Relative to A34's original count, the two ratios are (3l-1)/(3l+r-1) and r/(3s+r-1). For balanced children >=w/8 and r<=(w-1)/2 in a node of size w, the first is bounded below by a positive constant, the second by c r/w. Their log cost is at worst -O(log w) per node. Divide (2) by w! and let V_w be the normalized count of the recursively chosen family. As in A34, using lower binomial estimates (3l)^r/r! etc for the original unrestricted count and binom(w-1,r)<=(w-1)^r/r!, we obtain

    log V_w >= log V_l+log V_m+log V_s
                   +2r log(w/r)-C r-C' log w.                 (3)

All constants absolute; the two modified ratios are the only new losses.

Choose delta=min(epsilon/2,1/2), D0=floor(delta log_3 k), for sufficiently large k. At depth d<D0-1 use r=floor((w-1)/(D0-d)), split w-1-r as equally as possible among three children, and at depth D0-1 use the unary chain family. The ideal node size is w_d^*=k(D0-d)/(D0 3^d); actual sizes differ uniformly by O(1), from the contracting affine update with multiplier <=1/3 and bounded rounding error. All sizes through stopping are >=c sqrt(k)/log k, so every internal r>=1 and r<=(w-1)/2 and children meet the balanced bounds. The sum of r over level d is R_d=k/D0+O(3^d), and w/r>=D0-d. The total chosen r is <=k; the O(3^D0) nodes cost O(3^D0 log k)=o(k) in (3). At leaves V_w>=1/w by the exact unary family. Summing (3),

    log V_k >= 2 sum_(d=0)^(D0-2) R_d log(D0-d)-O(k)
              >= (2k/D0) log(D0!)-O(k)
              =2k log log k-O_epsilon(k).

There are exactly two new branch vertices per internal recursion node, and none at leaves. The total is 3^(D0-1)-1<=k^epsilon. This proves the binary sparse lower bound at t=1. The unrestricted A34 log-square upper is also an upper bound on this subclass. Finally 0<=e<=2k, so any fixed t>0 changes weights by at most fixed exponential factors; (1) follows. The proof does not assume the sharper unknown exponential constant for the unrestricted family.

The construction permits a more quantitative tradeoff: for any deterministic depth D between 2 and floor((log_3 k)/2), the same proof gives a binary family with <=3^(D-1)-1 branch vertices and log(A_k/k!)>=2k log D-O(k), with an absolute constant uniform in that range. The loss O(3^D log k) is O(k), and the ideal sizes remain large. This is useful even for subpolynomial branch budgets, although it does not claim optimal constants or an upper bound matching log D at every budget.

## 3. Exact shortest-stratum degree-weight series

When t=0 every span is laminar; the saturated diagrams are exactly A34's decreasing rooted plane trees with one incoming parent marker inside each nonroot subtree. Assign each vertex of outdegree j a formal weight w_j (including the outer root), and let H(B)=sum_(j>=0) w_j B^j, with w_0=1. Let B(z) be the factorial-normalized subtree series including its incoming marker. The global outer-root series is H(B(z)), with z marking lower labels. Removing the maximum root of a size-s subtree leaves an ordered sequence of j smaller marked subtrees. There are exactly 3s-2 gaps for its own incoming marker. Label-set EGF multiplication and maximum removal give

    B_s/s! = (3s-2)/s [z^(s-1)] H(B(z)),
    B'=H(B)+3z H'(B) B', B(0)=0.

This holds formally with degree weights; the term at s=1 is w_0=1. Invert z as a series in B, multiply the first-order linear equation dz/dB+3H'/H*z=1/H by H^3, and integrate from zero:

    z H(B)^3 = integral_0^B H(s)^2 ds.                        (4)

Thus arbitrary degree weights are encoded by one explicit formal equation. Setting w_j=1 for 0<=j<=b and zero otherwise gives H_b(B)=1+B+...+B^b, and (4) makes the bounded-degree shortest series algebraic for every finite b. For b=1 it recovers the chain binomial series. For no degree cap H=1/(1-B), (4) gives H=1+zH^3 as in A34. The refined result is for degree weights, not a new claim to the known unrestricted Fuss-Catalan count.

For b>=2 put I(B)=integral_0^B H_b(s)^2 ds, Z(B)=I(B)/H_b(B)^3. Its derivative has sign of N(B)=H_b^3-3H_b' I, and N'(B)=-3 H_b'' I<0 for B>0. Since N(0)=1 and N(B)~(1-3b/(2b+1))B^(3b)<0 at infinity, it has a unique positive simple root beta_b. The radius is R_b=Z(beta_b)>0 and the positive singularity is square-root. Indeed the inverse branch from zero is increasing and regular until beta_b; nonnegative coefficients and Pringsheim exclude a smaller convergence radius. It tends to beta_b at R_b, and Z''(beta_b)<0 forces a nonanalytic square-root inverse there. All coefficients of B(z) are positive for n>=1 (unary chains already give positive weights), so at any other point on the circle |z|=R_b, |B(z)|<beta_b by strict triangle inequality. Moreover beta_b<1: for independent U,V uniform on {0,...,b}, I(1)/(b+1)^2=E[1/(U+V+1)]>1/(b+1)>=2/(3b) by strict Jensen, so N(1)<0. All zeros of H_b have modulus one. Thus H_b(B) is nonzero and the defining equation's derivative in B is nonzero there, since |3z H_b'(B)|<3R_b H_b'(beta_b)=1. The algebraic branch is analytic at all those points. Standard algebraic singularity transfer therefore gives
    
    [z^n]H_b(B(z)) ~ [H_b'(beta_b)/(2 sqrt(pi))]
                      sqrt(2 R_b/(-Z''(beta_b))) R_b^(-n) n^(-3/2).

For b=2, I=B+B^2+B^3+B^4/2+B^5/5, and beta is the unique positive root of
    2B^6+6B^5+15B^4+20B^3+30B^2-10=0.
It is about 0.4780889326, with R_2 about 0.1704003196. These decimals are illustrative; (4) and the root characterization are exact. Thus at b=2 a finite positive algebraic radius at t=0 jumps to zero for every fixed t>0, while b=1 is the exact constant-radius unary class.

## 4. A necessary growth of the number of leaves

There is a complementary upper bound on diagrams with few parent-tree leaves. Partition any rooted tree into L paths where L is its number of leaves, choosing one child to continue at each nonleaf (e.g. the largest child) and starting a new path at every other child. This is a deterministic partition into L chains. Remove the global root; discard any empty path. Within each chain all spans are strictly nested and rank-decreasing, so its relabelled triple subword on s lower labels has at most

    (3s-2) prod_(j=2)^s(3j-5) = prod_(j=1)^s(3j-2) <= 3^s s!

possibilities. To verify the equality, take the unary saturated chain and add the outermost label's own middle token in any of its 3s-2 interior gaps. The inverse deletes it; all nested-chain triple words arise this way because each middle token is inside its own span and no extra pair constraint exists for nested increasing labels. This statement concerns the subword on a path, not parent assignments after deleting other paths.

Choose the sizes of up to L paths (pad with empty ones), their label sets, the nested triple subwords and interleave their 3n events, n=k-1. The original diagram determines these data injectively if path order is canonical; dropping the ordering restrictions and cross-path validity only overcounts. The resulting bound is

    count(parent leaves<=L) <= n! 3^n sum_(sum s_i=n) multinomial(3n;3s_1,...,3s_L)
                             <= n!(3L^3)^n.

Multiplying by the endpoint-weight factor and dividing by the A34 unrestricted lower bound (or by the new binary lower bound) shows that in either the full weighted ensemble or the degree-two ensemble, for each fixed t>0 there exists c_t>0 with

    Pr(parent leaves <= c_t (log n)^(2/3)) <= exp(-n)

for all sufficiently large n. In binary trees L=number of branch vertices+1, so a fixed branching budget can never give the log-square scale, while a budget k^epsilon suffices for every fixed epsilon>0 by (1). The precise threshold between these regimes remains open. This bound is separate from the containment-poset height theorem; path nesting is guaranteed by actual parent edges.

## 5. Exact diagnostic

[Literal checker](../sims/sparse_binary_agent74.py) independently reconstructs event words from the modified triple shuffles, checks every pair capacity, latest-closing marker assignment and actual minimum-container parent degree, and checks injectivity and the exact product count for six small size quadruples. Local PASS 22,218 distinct constructed diagrams, 500 seeded recursive samples, exact two additional branch vertices at every recursion. The previous independent endpoint enumerator is also used to verify the unary product and degree-weight shortest series for k<=6 and degree caps 1..3. Unary k=2..6: 1,4,28,280,3640. Binary shortest k=2..6: 1,6,66,1092,24156. Run python3 sparse_binary_agent74.py --literal root_degree_agent74.py. Finite tests are not premises of the construction or the generating-function proof.

Scope: this resolves a sharp structural branching-degree threshold within the leading-pole numerator companion and gives a new degree-weight species. It does not evaluate the full unrefined 1221 Cayley generating series of Song 10.2. The A34 sharp log-square upper is a cited dependency for the matching upper and probability bounds, not independently reviewed here. The exact modified injection and laminar degree formula are self-contained modulo the stated, previously proved shielding equivalence and event correspondence. No independent nonauthor review yet, no original count.
