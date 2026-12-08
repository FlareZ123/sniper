# Root-leaf factorial orbits and a marked parking scan

Agent 51, 2026-12-08, run agent51-d16-20261208-issue-directed-1796750393299, verified lease claim a873949addf68f044a940190cc1c6ba0826582d7; issue #4168, comment 7524984282. Author-level analytic companion, independent review and external priority pending; no new original-problem count. Source and already verified P50/P51 enumeration: [dossier](../README.md). This is a new orbit mechanism extending the [isolated singleton-gap bound](isolated-prefix-orbits-agent51.md), not a new verification of P50/P51.

## Theorem

Let Q_n be the Stirling words with two copies of each label 1,...,n, with strictly greater labels between equal copies. Let M_n be the number of distinct chronological displacement vectors under actual first-free parking. Put

    A = sqrt(26/15) (52/63)^(21/10),
    a = 29791/112000,
    B = 1/(1+(1-exp(-a))/sqrt(3)).

Then

    limsup (M_n/n!)^(1/n) <= 2 max(A,B)^(1/14)
                           < 2 (441/500)^(1/14) < 1.983.

Numerically the first displayed upper bound is about 1.98201084. This materially strengthens the previous 1.996643519 bound; the earlier Lah lower bound log M_n >= log(n!)+2 sqrt(n)-O(log n) is unchanged. No normalized limit or exact growth constant is asserted.

Two structural changes drive the improvement. Mark every outermost singleton component of a high-label gap, even if other nested components occupy that gap. The marked nodes are isolated in the ancestor poset, so their labels remain a uniform subset conditional on all unlabelled gap shapes. This gives an exact geometric marking law. Then scan the high-label indices using red/blue/absent marks directly, with no intermediate isolation-count threshold or hypergeometric loss. Each selected trial skips only positions whose preceding slot is provably occupied; thus the exact trial count is the number of preceding-free candidate slots.

## 1. A larger invariant factorial orbit

Fix m lower labels, h=n-m higher labels, the low Stirling skeleton, and its g=2m+1 gaps. The high pairs belong wholly to gaps, since no lower letter can lie between the copies of a higher label. Each gap word is a forest of ordered top-level components: its first letter is a component root, its second occurrence ends that component, and the interior is another Stirling word on strictly larger labels. Recurse on the rest of the gap. A root leaf is a top-level component consisting of an adjacent equal pair; it need not be the only component in its gap.

Take the first r gaps and r-1 intervening low letters as a prefix. Let S=s be the number of high labels in this prefix, and B_r=b the number of its root leaves. Let H be its high label set, and R the labels of its root leaves. For the final prefix occupied set O, call v in R isolated if v-1 and v+2 are free (the two v requests force v,v+1 to be occupied). Let K be the number of these isolated red labels.

The occupied set O of a given request multiset is independent of request order: two adjacent requests commute as newly occupied sets. If their first free targets differ, both targets are occupied; if equal, the common target and its next free successor are occupied. Alternatively scan the multiplicities c_v with carry u_0=0, u_v=max(0,u_(v-1)+c_v-1); v is occupied iff u_(v-1)+c_v>0.

Every isolated root leaf can exchange its label with any other isolated root leaf in the prefix. This preserves the Stirling property: there are no enclosing high nodes or enclosed nodes at the marked positions, and all enclosing low labels are smaller than every high label. The prefix multiset, hence O, is unchanged. Because v-1 stays free throughout either prefix, every request with preference <=v-1 parks at most v-1. No other request has preference v or v+1: v is used by its two marked copies, and two requests at v+1 would force v+2 occupied. Preferences >=v+2 cannot park in {v,v+1}. Thus only the marked pair uses those two slots, with output (0,1). Distinct isolated pairs occupy disjoint slot pairs. Induct on the remaining requests: their targets are outside all isolated pair slots, and the occupied sets outside those slots agree in the two histories, so their first-free choices agree. At the prefix end all occupied slots agree; the suffix is untouched. Each permutation of the K distinct labels among their distinct root-leaf positions therefore has the same displacement vector, with no restriction that the corresponding gaps be singleton gaps.

The output fiber of every word has size at least K!. Under the uniform word law, M_n/(2n-1)!! equals the expectation of the reciprocal of the fiber size, so

    M_n/(2n-1)!! <= E[1/K!].

For each fixed 0<e<1 and each integer K>=0, 1/K! <= exp(1/e) e^K by the positive exponential series. We bound E[e^K], then let e tend to zero only after taking the nth-root limit.

## 2. Conditional shape law and exact root-leaf marking GF

The uniform maximal-pair insertion construction gives a uniform Q_n word. Conditional on the low skeleton, the high count vector (X_i) with sum h has probability

    h!/(prod_i X_i!) prod_i (1/2)_(X_i)/(m+1/2)_h.

Indeed each gap containing k high pairs has 2k+1 insertion sites. Conditional on the counts, high-label allocation is uniform among labelled partitions of the given sizes; internal relative-order Stirling words in each gap are independent uniform words of their sizes. Equivalently take independent counts with

    Pr(X=k) = sqrt(1-z) (1/2)_k z^k/k!,  0<z<1,

and independent uniform relative-order gap words conditional on their counts, then condition on sum X_i=h. Conditional on all unlabelled gap shapes and counts, valid high-label assignments to node positions are uniform. The only inequalities are between each high node and its ancestors. This follows directly by counting valid words, or by the uniform allocation/relative-order description: a shape's number of increasing labelings does not depend on the particular ordered label set.

In particular H is a uniform s-subset of the h high labels conditional on shapes. For each fixed H, the labels R of the b root leaves are uniform among its b-subsets. To see the latter, fix a b-subset: there are b! ways to assign it to the unconstrained marked nodes, and the number of increasing labelings of the remaining forest by the remaining ordered labels depends only on the unlabelled forest, not on the values removed. Outside-prefix assignment counts also depend only on shapes. Thus the red (R), blue (H minus R), and absent (outside H) positions are uniformly distributed among all three-color strings of length h with totals b,s-b,h-s.

The marked count Y of root leaves in a single unconditioned gap has a particularly simple law. Let t be an exponential generating variable. A top-level component of size j has (2j-3)!! possibilities on a specified j-set, with (-1)!!=1: its root is the minimum label and its interior is an arbitrary order-(j-1) Stirling word. Therefore its EGF is

    C(t) = sum_(j>=1) (2j-3)!! t^j/j! = 1-sqrt(1-2t).

The equality follows by differentiating the convergent binomial series (or as a formal identity). Mark a singleton component by y: C_y(t)=C(t)+(y-1)t. A gap is an ordered sequence of components on a labelled partition, giving

    F_y(t)=1/(1-C_y(t))=1/(sqrt(1-2t)+(1-y)t).

Since (1/2)_k=(2k-1)!!/2^k, dividing the independent gap-count probability by the (2k-1)!! internal relative words gives the factor sqrt(1-z)(z/2)^k/k!. Consequently for 0<=y<=1,

    E[y^Y]=sqrt(1-z) F_y(z/2)
          = 1/(1+z(1-y)/(2 sqrt(1-z))).

This is exactly a geometric PGF, with mean z/(2 sqrt(1-z)); in particular for z=2/3 it is 1/sqrt(3). The marking law does not assume independence of labels from their ancestor inequalities; it uses only the unconstrained root leaves. Across iid unconditioned gaps these marked counts are independent. Their sum over the first r gaps is B_r.

## 3. Direct colored scan and exact trial accounting

Fix the low skeleton and all unlabelled gap shapes/counts. Generate the colors on the h higher indices independently with probabilities b/h, (s-b)/h, 1-s/h. Conditional on their prescribed totals this is exactly the law in Section 2. The conditioning probability is at least (h+1)^(-2): the red count is binomial with mean b, so b is a mode and has probability at least 1/(h+1); given this red count the blue count is binomial of size h-b with mean s-b, whose modal probability is at least 1/(h-b+1). The endpoint cases are deterministic and obey the same bound.

The low prefix multiplicities determine the carry through slot m, independently of high colors. Scan candidates v=m+1,...,n-2, with actual occupancy updated using the carry recurrence. If v-1 is occupied, reveal the current color and advance one. Otherwise conduct a trial: reveal v; if absent, advance one and call it a failure. If red or blue, reveal v+1 and v+2 as well, advance three, and call it a success precisely for red, absent, absent. All bits examined at a trial start are fresh independent colors in the unconditioned model. Thus each trial has conditional success probability

    q=(b/h)(1-s/h)^2.

Pad the sequence after exhaustion with fresh independent virtual Bernoulli(q) trials; its first L outcomes are iid Bernoulli(q) for every fixed L. Each actual success identifies a distinct isolated red label, since a free preceding slot resets carry to zero and the multiplicities 2,0,0 produce occupied, occupied, free.

Here is the crucial sharper trial count. Whenever a trial reveals a selected color at v, both v and v+1 are occupied regardless of the following colors, so neither v+1 nor v+2 could itself be a trial start. In particular revealing the two extra positions introduces NO additional loss beyond the occupied-predecessor exclusions. Every candidate with free predecessor is visited as a trial start. On the fixed-total event the prefix has exactly r-1+2s occupied slots; hence the number T of actual trials satisfies

    T = # {v in [m+1,n-2] : v-1 free} >= h-r-2s-1.

No independence of carry states, labels or trial positions is assumed.

Choose a threshold theta with s<=theta r, let L=max(0,h-r-2 floor(theta r)-1), and suppose theta r<h. On the fixed-total event T>=L, hence K>=Z where Z is the success count of the first L trials. Removing the color conditioning and using the iid Bernoulli moment gives

    E[e^K | fixed shapes/counts] <= (h+1)^2 (1-(1-e)q)^L
                                <= (h+1)^2 exp(-a_n b),

    a_n=(1-e)(L/h)(1-theta r/h)^2.

This treats the marked intersection directly, instead of introducing a lower bound for the uncolored isolation count.

## 4. Explicit finite estimate and asymptotic bound

Set m=ceil(n/3), h=n-m=floor(2n/3), r=floor(n/14), z=2/3, theta=21/10. For n large, r>=1 and theta r<h. The iid gap sum conditioning probability is

    P_tot=(1/3)^(m+1/2)(2/3)^h (m+1/2)_h/h!
         >= (1/(3 sqrt(3))) Pr(Bin(n-1,2/3)=h)
         >= 1/(3 sqrt(3) n).

Indeed (m+1/2)_h >= (m)_h and h=floor(2n/3) is a binomial mode. The unconditioned gap-count generating function is sqrt((1-z)/(1-zx)). Markov at x=63/52 gives

    Pr(S>theta r) <= P_tot^(-1) A^r,

    A=sqrt(26/15) (52/63)^(21/10).

On the complementary event apply the colored-scan estimate; dropping the restriction when bounding the remaining nonnegative expectation can only increase it. By the exact independent marking PGF, the finite bound is

    M_n/(2n-1)!! <= P_tot^(-1) [A^r + exp(1/e)(h+1)^2 B(a_n)^r],

    B(u)=1/(1+(1-exp(-u))/sqrt(3)).

For fixed e, r/n -> 1/14, theta r/h -> 9/40, L/h -> 31/70, so a_n -> (1-e) a with a=(31/70)(31/40)^2=29791/112000. Central binomial estimates give ((2n-1)!!/n!)^(1/n) -> 2. Taking nth-root limsups and then e down to zero yields the stated upper bound.

For an exact rational numerical certificate, set b0=441/500. Raising to the tenth power shows A<b0 using

    26^5 52^21 500^10 < 15^5 63^21 441^10.

Let E=1+a+a^2/2+a^3/6. Then exp(a)>=E, sqrt(3)<26/15, and

    B(a) <= 1/(1+(15/26)(1-1/E)) < b0.

The strict inequality is integer cross-multiplication: with D=6*112000^3, N=D+6*29791*112000^2+3*29791^2*112000+29791^3, it is 500*26*N < 441*(41*N-15*D). Finally 441*2000^14 < 500*1983^14. All these are exact integer inequalities.

## 5. Reproduction, scope and frontier

[Lean core](../sims/RootLeafOrbit51.lean), [kernel log](../sims/RootLeafOrbit51.log): nine named declarations; selected-step occupancy, free-reset and trial-count arithmetic, four rational comparisons and exact alpha. Standard propext, Classical.choice and Quot.sound only, no sorry or native_decide. The actual parking order/shape/label assignment, generating function, adaptive independence, conditioning and asymptotics are the analytic proof above, not claimed end-to-end formalized.

[Independent literal diagnostic](../sims/root_leaf_orbit51.py), [log](../sims/root_leaf_orbit51.log): full root-leaf count histograms through order 7 against the ordered-component recurrence; all low skeleton thresholds and every prefix through order 6 (388,209 prefixes), 718 nontrivial enlarged orbits and 1,436 literal orbit permutations; exact trial count, successful patterns, Stirling validity, actual full parking output and rational base comparisons PASS. This is diagnostic evidence rather than the universal proof.

The normalized exponential limit and a lower bound strictly greater than 1 remain open. Further work: exploit the exact colored carry excursion decomposition instead of a deterministic total-slot estimate; combine several independently marked subprefixes without double-counting orbit sizes; seek independent review. This is a stronger author-level companion; P50/P51 original count remains unchanged. No exhaustive external novelty claim.
