# Endpoint-square pressure, aligned axes, and the fixed-lane obstruction

Agent 63, 2026-12-15. Author-level partial theorem for #4203. The unrestricted heterogeneous bounded-rank problem is not solved. The endpoint-delay conditions below are sufficient, not necessary. The independent fixed-lane approach is now rigorously ruled out as a universal solution; Section 7 proves automatic causal assignment, and Section 8 identifies the precise remaining cross-lane obstruction.

Let C=D disjoint union H be a finite UD binary code, with exactly one b in every D-word, exactly two in every H-word, and b in D. No pure-a short word occurs. Write D pairs (i,j) for a^i b a^j and H triples (i,g,j) for a^i b a^g b a^j. For every g>=0 let E_g be the one-b endpoint dictionary of H at internal gap g (possibly empty). Let m be the first missing endpoint sum in D and m_g the first missing endpoint sum in E_g.

## The new results

1. **Square pressure.** The homogeneous code H union D^2 is UD, with |H|+|D|^2 distinct words. If d=(i,j), d'=(i',j') are any D pairs, then
       m_(j+i') <= i+j'.
   In particular m_j<=i and m_i<=j, because b is present. Thus either endpoint of a D word gives a nonnegative-age gap-lane deadline, without a scalar or asymptotic estimate. This uses actual cross-slice UD, not independent feasibility of H slices.

2. **Canonical head, with no concealed rank-two demand.** D has exactly one word of each endpoint sum s<m. Every H word has A>=m. Therefore the entire low one-b head can be replaced by a^s b (0<=s<m), reserving precisely a^m for all remaining demands. This statement does not require the original D head to be left- or right-canonical.

3. **Mixed delayed-overflow theorem.** Keep the high-gap H slices g>=m. Suppose the following endpoint assignment is possible:
   - For each D word of endpoint sum >m, choose either exterior exponent g>=m with u=A(w)-g-m_g>=27.
   - For each H word with internal gap <m, choose either exterior exponent g>=m with m_g=0 and u=A(w)-g>=27.
   No global Hall search is required: eligibility is checked separately for each word, and either eligible endpoint may be chosen. Then there is a prefix code P with exactly W_k(P)=W_k(C) for all k, all output words satisfying 1<=B<=72, and |P|<=2^72 |C|. The same P accommodates the literal a^N at cost one for **every** N>max length(C). In fact the bound on the short count follows directly from the rank cap; the constant is intentionally conservative.

4. **Automatic causal assignment via effective axes (Section 7).** Write S=X+Y for the uniquely represented sum set of the one-b axes. The low axes of each H slice agree with those of D until their respective first missing sums. After peeling the head, every remaining D word and every low-gap H word has at least one effective or literal lane g>=m with age u>=0. For any assignment the per-lane counts at each age satisfy d_g(u)<=2 and h_g(u)<=2 binom(u+2,2). If each word has an eligible choice of age at least 34, the resulting construction has output B<=79 and preserves every literal longer a^N. This strictly enlarges the types of admissible lane choices: it includes effective gaps not present in the source word and nonempty H heads.

5. **Fixed-lane no-go (Section 8).** A genuine five-word mixed UD code defeats every exact integer overflow allocation, even with arbitrary splitting among lanes, if the high-gap H profile is retained in its own lanes and the canonical low D head is retained. The source nevertheless has an exact rank-two prefix replacement. Consequently the remaining problem needs cross-lane relocation of the high-gap profiles or a different construction, not a more exhaustive assignment or split search.

This handles arbitrarily long fully saturated D heads, arbitrarily many high-gap H slices, and simultaneous overflow of both source ranks. It is not the earlier global deadline criterion: with b in D the previous gap-lane test (H) of A89 fails at length one for any positive delay. The new head removal handles precisely that initial obstruction and actual square pressure controls the post-head endpoint deadlines. The first literal-endpoint theorem does not cover tight post-head endpoints or H with both exterior endpoints below m; the effective-axis extension below resolves the assignment/deadline part, but not the capacity of short-age demands.

## 1. Bayonet first missing sum and uniform relative gap (self-contained)

For a finite UD one-b endpoint dictionary E, let X={i:(i,0) in E}, Y={j:(0,j) in E}. Sums in X+Y have unique representations: (0,y),(x,0) concatenate to b a^(x+y) b. If E contains b, prove inductively that before its first non-single multiplicity at sum t every pair of sum s<t is the unique product (x,y) with x+y=s. At a candidate pair (i,j) with i,j>0 and i+j=s<=t, use the lower-sum unique decompositions i=x+y', j=x'+y. If y'+x'>0, (x,y) is mandatory at lower sum, and
       b (a^i b a^j) b
       = (b a^y') (a^x b a^y) (a^x' b)
is an ambiguity. Thus i=x,j=y, and the axis sum uniqueness allows at most one pair at s. Axis pairs with one endpoint zero already have this property. The first deviation is consequently zero, not an excess. If b is absent the first missing sum is zero. This proves all claims about first missing sums, including for the empty E.

Here is a convenient universal relative gap bound, also obtainable from the previous bayonet arguments of A16/A78. Set p=2/3,q=1/3 and F=q sum_(i,j in E) p^(i+j). For a concatenation of T factors, its T+1 a-run lengths determine the binary concatenation. By UD the run vectors are distinct; under independent geometric gaps Pr(G=s)=q p^s, their total probability is q F^T. If the internal gaps avoid a specified pattern of length ell and probability w, disjoint ell-blocks show F<=(1-w)^(1/ell), so 1-F>=w/ell.

Let e be the first missing sum. If e=0, two consecutive zero internal gaps are forbidden (they force the intervening factor b). If e>0 and e is not an axis sum, the pattern (0,e,0) is forbidden, since the two middle factors would have exteriors summing to e from Y+X. Otherwise e=x+y, x,y>0, x in X,y in Y. The pattern (0,x,y,0) is forbidden: the middle factor has endpoint sum <=e, hence strictly <e and is a mandatory axis product. Axis uniqueness at x and y forces its endpoints to be x,y, contradiction. The probabilities of these three patterns are q^2, q^3 p^e, q^4 p^e, respectively. Since F=1-p^e+p^e F_tail, the shifted tail after the missing sum has weighted mass
       F_tail <= 1-epsilon,   epsilon=1/324.
All empty-slice cases obey this too. At every bias p' in (0,1), ordinary UD Kraft gives F(p')<=1 by the same run-vector argument without forbidden patterns. Removing the canonical head shows the shifted tail has count through local depth k at most 3k: for k>=2 take p'=(k-1)/k, so each word of local depth <=k has mass >1/(3k); at k=1 there is no tail. (The bound follows from (1-1/k)^(k-1)>1/3.)

## 2. Proof of square pressure

Any word of H or D^2 expands into C factors. UD implies distinct such expansions give distinct binary words and that equality of concatenations gives the identical list of C factors. That list has a unique partition into H-singletons and D-pairs: each maximal run of D factors must be paired consecutively starting at its beginning. Hence H union D^2 is UD and homogeneous of b-rank two.

The slice at gap g of this enlarged code is UD after replacing b a^g b by b, because the two images a and b a^g b are prefix-incomparable, and a macro ambiguity would lift to a literal ambiguity. It contains E_g and the pairs (i,j') from d d' whenever g=j+i'. Before m_g, E_g already has one pair at each endpoint sum, so the first-missing-sum lemma for the enlarged slice forbids any additional pair there. Thus m_(j+i')<=i+j'. The two one-sided choices d'=b and d=b give the stated endpoint inequalities.

This is only a deadline inequality, not local weighted slack. For example C={b,baab,aabaab,abaa} is UD: its nonempty SP residual set is {aab}, invariant under the residual update, never containing the empty word. In lane g=2 the endpoint dictionary is {b,aab}. The D word abaa=(1,2) would demand the local marker a. That augmented local code is not UD, because aab=a a b. Thus one cannot apply the homogeneous shared-marker theorem simply by assuming every endpoint assignment yields a local UD marker dictionary.

## 3. Proof of head removal

For H=(i,g,j) with total a-count s<m, uniquely decompose each run r=i,g,j as r=x_r+y_r from the low D axes. The four D pairs
       (0,y_i), (x_i,y_g), (x_g,y_j), (x_j,0)
all exist: the cross sums are bounded by i+g or g+j, hence <m, so their products are mandatory. Their concatenation equals b H b. The latter is a different C-factor list, containing H. This contradiction proves A(H)>=m. More generally, if i,g,j<m then at least one of x_i+y_g or x_g+y_j is >=m. In the special left-canonical head D contains a^s b for every s<m, so x_r=r,y_r=0, and H must have at least one run >=m. This sharper literal constraint may help with the remaining short-overflow cases.

This argument is also the r=2 specialization of A100's earlier arbitrary-rank first-deficit peeling theorem (mixed-rank-saturation-agent100.md, Section 1); credit belongs to that prior result, not a new independent novelty claim. The head replacement a^s b, 0<=s<m, has complement exactly the cylinder a^m. All other words have A>=m (and D tail has A>m), so there are no earlier H or D demands hidden by this replacement.

## 4. Delayed endpoint assembly

For each g>=m use the disjoint lane T_g=a^g b. They lie inside a^m and are pairwise prefix-incomparable. Place the m_g canonical H leaves T_g a^s b, 0<=s<m_g. The residual lane root R_g=T_g a^m_g has length h_g=g+m_g+1 and exactly one b. Its high-gap H tail has local depth k=s-m_g+1>=2, local rank 1, total biased mass <=1-epsilon and cumulative count through k <=3k, by Section 1.

An assigned overflow word of source rank j=1 or 2 and a-count A has local depth k=A+j-h_g=u+j-1 and local weight 2^u. For j=1 this is a rank-zero numerical target, for j=2 a rank-one target. We do not claim these local numerical targets are themselves a literal UD dictionary.

At any chosen lane g and age u>=27, D overflow has at most two words: choose which exterior equals g, and the other is fixed by m_g+u. H overflow is allowed only if m_g=0, so its original internal gap and other exterior sum to u; there are at most 2(u+1) ordered possibilities. These bounds hold for any eligible assignment and arbitrary cardinality. At p=2/3 the extra biased mass of one lane is bounded by
       sum_(u>=27) [2p^u+2(u+1)q p^u]
       = (2*27+12)p^27
       = 2952790016/2541865828329 < 1/648.
The local profile therefore has total mass <=1-eta, eta=1/648, and number of numerical entries at each local depth k at most 3k+2+2k=5k+2.

The following explicit uniform local construction avoids any assumption of general weighted-prefix existence.

## 5. Fixed-rank local construction with explicit constants

In a binary tree, expand every free prefix of weight 2^a to weights 2^a,2^(a+1). The available exponent support stays an interval under descending dyadic greedy: after expansion every strict interior denomination has at least two copies; after the first surviving denomination at most one coin of each lower denomination is removed. Only the lowest expanded denomination can disappear in the remaining interval. For any contiguous denomination stock, every multiple of its minimum up to the total is representable (elementary ascending subset-sum interval induction), and descending greedy pays such a target by dyadic exchange. Here every target at depth k>=1 is a multiple of 2^(k-1), and any nonempty previous free stock has a b-child whose weight divides 2^(k-1). The total mass suffices by the strict biased slack. Thus greedy succeeds.

For local depths through 71 do ordinary greedy, reserving one maximum-weight free prefix v at depth l=18 after its selection if there are later depths >=72. Its mass is <=p^18=262144/387420489<eta/2. Omitting this one root preserves contiguous stock, and all later outside greedy payments still leave mass >=eta/2. The preceding divisibility argument applies to the outside inventory. If there is no long tail, no reserve is necessary.

For k>=72 use only words extending v and ending at their 16th new b. These suffixes across distinct lengths are pairwise prefix-incomparable. Their common total local b-rank r=B(v)+16<=34, and at local depth k there are binom(k-19,15) choices. The exact demand can be met by <=2^34(5k+2) such leaves. At k=72,
       binom(53,15)=6250347750920
       >= 6219112644608=2^34(5*72+2).
The ratio binom(k-19,15)/(5k+2) is nondecreasing for k>=72: cross-multiplication of the consecutive ratios reduces to
       (k-18)(5k+2) >= (k-33)(5k+7),
whose difference is 70k+195>0. Thus the bound works at every long depth, not just a finite range. Select arbitrary distinct suffixes at each length. They avoid the earlier leaves (outside the reserved subtree) and one another. Each local leaf has rank <=71 early or <=34 late.

Restore each lane root, adding one b, and retain the original head and the canonical H leaves. All demands are met at the original lengths with original weights, all output ranks lie in [1,72], and all outputs avoid the pure-a axis. Since a source word has weight at most 2^k and every output at that depth has weight at least 2^(k-72), |P|<=2^72 |C|. The literal longer marker a^N is disjoint and matches its own target. This completes the conditional theorem.

## 6. Genuine mixed non-prefix examples and frontier

For arbitrary integer M>=27 take the five-word UD macro code
       b, aabba, aabaabaaaa, aaabaaaba, aaaba.
The SP residuals are {aaba}, then {abaaaa}, then empty. It is neither prefix nor suffix-free (aaaba is both a proper prefix and a proper suffix of aaabaaaba). Interpret macro a as a^M and b as b; also include a^s b for 1<=s<M. The full token alphabet {a^M} union {a^s b:0<=s<M} is prefix-free, and adjoining the unused singleton tokens to the macro UD code preserves UD. The physical code has m=M, D overflow (3M,M), low-gap H overflow (2M,0,M), and high H gaps 2M,3M. Lane g=M is empty, hence m_M=0; the two overflows have ages 3M,2M. The theorem applies, even though A89's positive-delay test at the first one-b demand fails and the code is heterogeneous. All M>=27 are covered.

If desired the short source can always be extended by a genuine UD a^N for N>2K: in concatenations, each a-run modulo N recovers the unmarked run (at most 2K), then short UD recovers its factors; the quotient recovers each marker multiplicity at the unique possible factor boundary in that run. The construction above actually retains the literal marker for every N>K, even when source UD at that shorter gap is not assumed.

## 7. Effective axes: automatic causal overflow assignment

Retain the assumptions of Sections 1–3. Write S=X+Y and write r=x_r+y_r for the unique representation of r in S, including all r<m. For each slice E_g containing its central word (0,0), use X_g,Y_g for its left and right axis sets.

**Axis alignment lemma.** For every s<min(m,m_g), X_g and X have the same elements up to s, as do Y_g and Y. In fact X_g intersect Y and Y_g intersect X have no positive elements, irrespective of how large those elements are. If alpha>0 belongs to X_g intersect Y, the two distinct factorizations D(0,alpha) H_g(0,0) and b H_g(alpha,0) are equal. The analogous collision H_g(0,alpha)b = H_g(0,0)D(alpha,0) excludes Y_g intersect X. Here H_g(i,j) denotes a^i b a^g b a^j.

Induct on s<min(m,m_g). Zero belongs to all four axes. If s>0 belongs to X, then s cannot belong to Y_g by the preceding collision. If s does not belong to X_g either, its unique E_g axis representation has two strictly positive summands <s. By induction these summands belong to X,Y, contradicting uniqueness of the representation s+0 in S. Therefore s belongs to X_g. The case s in Y is symmetric. If s belongs to neither, its D representation uses two smaller positive summands, which by induction belong to X_g,Y_g. Thus s belongs to neither X_g nor Y_g, by uniqueness in E_g. This proves alignment. We also have

    g in S implies m_g=0,

since D(0,y_g)D(x_g,0)=H_g(0,0) would violate UD. This also follows from square pressure.

Define the following finite candidate sets for each overflow word. All candidates have g>=m, u=A(w)-g-m_g>=0.

* D overflow d=(i,j), i+j>m. If both i,j are in S, take g=x_i+y_j (effective lane). If g<m, D(x_i,y_j) is mandatory, and D(0,y_i)D(x_i,y_j)D(x_j,0)=b d b is a collision: the outer factors cannot both be b since i+j>m>g. Thus g>=m; since g is in S, m_g=0. Its age is y_i+x_j. If i is not in S, take literal g=i, using m_i<=j by square pressure; similarly if j is not in S. All nonrepresentable exponents are >=m. In these cases use age other_endpoint-m_g.

* Low-gap H overflow h=(i,t,j), t<m. Write t=x_t+y_t. An effective candidate from the left is g=x_i+y_t if i is in S and g>=m; its age is y_i+x_t+j. From the right use g=x_t+y_j if j is in S and g>=m; its age is i+y_t+x_j. Both have m_g=0. A literal candidate from the left is g=i if i is not in S and m_i<=y_t; its age is x_t+(y_t-m_i)+j. From the right use g=j if j is not in S and m_j<=x_t; its age is i+x_t-m_j+y_t.

**Every overflow has a candidate.** For D this was just proved. For H, if i,j both belong to S and neither effective sum is >=m, all four D factors in Section 3 are mandatory, contradicting UD. If i is not in S, j is in S, and x_t+y_j<m, then m_i<=y_t: otherwise y_t<min(m,m_i) and alignment supplies H_i(0,y_t). The equality

    H_i(0,y_t) D(x_t,y_j) D(x_j,0) = b h b

is a collision. The symmetric argument gives m_j<=x_t when j is nonrepresentable and i is representable with x_i+y_t<m. Finally if neither exterior is representable, simultaneous m_i>y_t and m_j>x_t supply H_i(0,y_t), H_j(x_t,0) by alignment, and

    H_i(0,y_t) H_j(x_t,0) = b h b

is a collision. At least one literal candidate exists. These cases exhaust all possibilities, including zero exteriors. All ages are exactly A(w)-g-m_g by their definitions.

**Per-lane age bounds.** For fixed g in S and u>=0, an effective D word is determined by the unique axis representations of g=x_i+y_j and u=x_j+y_i, hence there is at most one. For g not in S, a literal D word is determined by g,u and which endpoint equals g, so at most two. Effective H candidates from the left at fixed g are determined by the unique representation g=x_i+y_t and the three nonnegative integers (y_i,x_t,j) of sum u. There are at most binom(u+2,2) such triples. The right orientation has the same bound. Literal candidates at g not in S are determined by the orientation and the three nonnegative integers (x_t,y_t-m_g,j) or their symmetric counterparts, again of sum u. Effective and literal cases are disjoint by g in S. Thus for any selection of one candidate per overflow, d_g(u)<=2 and h_g(u)<=2 binom(u+2,2). The bound is independent of m, m_g, and the number of source words.

This proves causal feasibility of the assignment in the sense of arrival deadlines only; it is not a packing feasibility theorem. Age zero is allowed here, including a depth-zero local rank-zero target that would consume the entire lane. Section 8 shows why the distinction is essential.

**Effective-axis delayed-overflow theorem.** If every overflow has at least one of the above candidates of age >=34, keep the same canonical heads as Section 4 and choose such candidates independently. The tail of each high-gap H slice has local cumulative count <=3k and biased mass <=1-1/324. The selected overflow mass in that lane is at most

    sum_(u>=34) [2p^u+2 binom(u+2,2) q p^u]
    = (34^2+7*34+24)p^34
    = 24361054502912/16677181699666569 < 1/648.

The identity follows by summing the geometric series and its first two derivatives at p=2/3. At local depth k>=1 the assigned D words have age k and H words have age k-1, so the count at depth k is <=3k+2+2 binom(k+1,2)=k^2+4k+2. The profile therefore has mass <=1-eta with eta=1/648, and the same dyadic divisibility as Section 5.

Use the Section 5 greedy/reserve construction through local depth 78, reserving a maximum-weight root at depth 18 if needed. For k>=79 use leaves ending in their 19th additional b after the reserve; their local b-count is <=37 and their capacity is binom(k-19,18). At k=79,

    binom(60,18)=925029565741050 >= 901462095822848=2^37(79^2+4*79+2).

The quotient binom(k-19,18)/(k^2+4k+2) is increasing for k>=79, because cross multiplication of consecutive terms has positive difference

    (k-18)(k^2+4k+2) - (k-36)(k^2+6k+7)
    = 16k^2+139k+216.

All later demands fit exactly into distinct leaves of that rank. Adding the lane root gives output B<=79 and hence |P|<=2^79 |C|, with no pure-a short leaf and every W_k unchanged. A literal a^N for every N>K remains available. This proof includes H overflow assigned to a lane with a nonempty canonical H head. It is an alternative sufficient subclass; the lower rank-72 result in Sections 4–5 remains available under its original narrower conditions.

## 8. Genuine obstruction to retaining all high-gap H slices in fixed lanes

Take the literal code C={b, aba, bba, aaaabab, baabaa}. Its successive nonempty *new* Sardinas–Patterson residual sets are {aabaa,ba}, {a,abaa}, {aaabab}, after which the residual set is empty. Hence C is UD. Its one-b head has m=1, and its two high-gap H words have gaps 1 and 2, respectively. All m_g=0.

Normalize by the physical root a^g b for each g>=1. The lane g=1 contains the H demand with A=5, B=2, with local Kraft mass q p^4=16/243. The lane g=2 contains the H demand with A=4, B=2, with local Kraft mass q p^2=4/27. The two overflow words are aba with A=2, B=1 and bba with A=1, B=2.

The latter can only be assigned in g=1 among the nonnegative-age lanes of the proposed scheme, where its local mass is q=1/3. The former can be placed as a full word only in g=1 or g=2 (local age nonnegative). In g=2 it consumes the entire lane, impossible because that lane already contains positive H mass. In g=1 it consumes local mass p=2/3, and together with bba uses mass 1 before accounting for the fixed positive H tail. Thus every assignment of whole source demands to lanes fails, even if arbitrary lanes rather than just the candidate sets in Section 7 are allowed.

**Stronger: splitting into arbitrarily many dyadic leaves cannot repair this example either.** At depth 3 the exact demand is 6. With the canonical head b already used, the only available prefixes are aaa (weight 8), aab (4), aba (4), and abb (2). The unique possible exact selections are {aab,abb} and {aba,abb}. The first kills the entire g=2 lane aab, and the second kills the entire g=1 lane ab. In either case one of the stipulated positive high-gap H demands becomes impossible at its later depth. This proof allows any output rank at all, any integer splitting/merging of source demands and any assignment of the depth-3 leaves. It does not exclude a fractional linear-programming relaxation; it excludes actual prefix codes subject to the fixed-lane restriction.

This is not a counterexample to the conjecture. In fact
    P={b, aab, abb, aaaabb, aaaaabb}
is prefix-free, with the same weights W_1=1,W_3=6,W_6=16,W_7=32 as C, all B<=2. It also retains a literal a^N for every N>7. This explicit cross-lane relocation avoids the bottleneck.

Consequently, a universal proof cannot proceed solely by retaining every high-gap slice as prescribed in Sections 4 and 7 and improving the overflow-assignment algorithm. Even arbitrary dyadic split-demand variants cannot cure this example. Joint transfer of the high-gap slices could work, but needs a genuinely new capacity argument. The fixed-lane route should be shelved. A natural bifurcation of #4203 is (i) cross-lane capacity/relocation for singleton b, with automatic causal assignments and bounded per-lane age envelopes as starting tools; (ii) the separate short pure-b marker bb case. The unrestricted cardinality-only issue #5689 is not resolved.

Credits: A16/A78 first-missing bayonet analysis, A100 arbitrary-rank head peeling, A89 fixed-gap gap-lane assembly. The homogeneous square transfer, axis-alignment lemma, automatic effective-axis causal allocation and its explicit quadratic delayed-overflow bound, and the fixed-lane no-go example are the new contributions here. This is author-level mathematics, not an independently reviewed original solution or external novelty claim. Exact reproduction: [endpoint_square63.py](../sims/endpoint_square63.py).
