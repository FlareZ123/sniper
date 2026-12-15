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

6. **Cross-lane bounded-span pooling (Section 9).** A fixed span of root birth depths, a uniform relative batch gap, and an exact finite early greedy test suffice for a uniform rank cap, even with zero-age overflows and relocation of the high-gap H tails. Rank-one arrivals require only the explicit parity/total test (9.1), and after the last birth continuation is automatic. This covers the Section 8 obstruction.

7. **Global effective-vector injection and two-slot graph (Section 10).** For fully representable runs the ordered effective token vector identifies the literal source word even across distinct lengths. A matching to missing D-product vertices of capacity two gives exact rank-two/cardinality preservation under the stated axis-product and representable-run assumptions.

8. **Unbounded-span pooling and expanded high-tail routing (Sections 11–12).** A prefix-free family forces diverging birth span under the old high-tail assignment. All residual H words now have enlarged effective/literal/natural candidates with quadratic age envelope. Polynomial root/demand growth relative to normalized root mass, a uniform relative gap and a finite early payment test give bounded rank for arbitrary staggered birth spans; bounded H-head heights make growth automatic.

9. **Deadline-slot graph characterization and no-go (Section 13).** Matching distinct second-b positions exactly characterizes rank-two realization in the effective-only graph model, but a genuine eight-word UD code with one missing product violates Hall. This retires the universal effective-only rank-two matching route, not the conjecture.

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

Consequently, a universal proof cannot proceed solely by retaining every high-gap slice as prescribed in Sections 4 and 7 and improving the overflow-assignment algorithm. Even arbitrary dyadic split-demand variants cannot cure this example. Joint transfer of the high-gap slices could work, but needs a genuinely new capacity argument. The fixed-lane route should be shelved; Section 9 gives a constructive bounded-span pooling successor. A natural bifurcation of #4203 is (i) cross-lane capacity/relocation for singleton b, with automatic causal assignments and bounded per-lane age envelopes as starting tools; (ii) the separate short pure-b marker bb case. The unrestricted cardinality-only issue #5689 is not resolved.

## 9. Cross-lane bounded-span pooling: exact early feasibility and uniform late packing

The no-go in Section 8 prohibits retaining every high-gap tail in its original lane. Here is a sufficient criterion that permits their relocation and permits zero-age overflow. It does not impose a new positive delay on the words. It applies to any number of separate pools, even when the absolute depths of the pools and the number of roots in a pool are unbounded.

After canonicalizing the D head and the high-gap H heads as in Section 4, use the finite family of residual roots R_g=a^g b a^(m_g) of length h_g=g+m_g+1. Include the lanes of all high-gap H tails and assign every overflow word to one of the effective candidates in Section 7, with no age restriction. Unused lanes may be included too. A demand assigned to g retains its original absolute length and weight; it is not required to remain in g. Partition these lanes into disjoint nonempty batches. Within each batch, freely relocate ALL its assigned demands among its residual cylinders, including the high-gap H tails. Keep the two kinds of canonical heads fixed.

**Bounded-span pooling theorem.** Fix an integer T>=0 and 0<eta<1. Suppose a partition and candidate assignment satisfy, in every batch:

* The birth depths h_g span at most T. Write a=min h_g and R=number of roots.
* Total biased mass of assigned demands (at p=2/3, q=1/3) is at most (1-eta) times the sum of the root masses.
* At every absolute depth through the last birth, expanding previously unused stock and adding all roots born at that depth, descending dyadic greedy can pay the assigned demand exactly.

Then the original mixed UD dictionary has a weighted prefix replacement of bounded b-rank M(T,eta), and the same replacement retains every literal a^N for N>K at cost one. In particular the cardinality ratio is bounded by 2^M(T,eta). The early test is an exact finite arithmetic test, not a hypothesis of an infinite or bounded-rank solution. It only uses T+1 consecutive depths per batch and at most T+1 ranks. No contiguous-support assumption is needed.

**Early causal test.** Every root has B=1 and every demand has source B=1 or 2. At absolute depth n>=2 divide all coin weights by 2^(n-2). Write A for the number of available rank-one coins (value 2), L for the total value of lower coins (each is a dyadic fraction <=1), and d for the integer normalized demand. Descending greedy first takes k=min(A,floor(d/2)) rank-one coins. The payment is possible iff

    d-2k <= L.                                                   (9.1)

Indeed a stock of dyadic denominations <=1 can pay any nonnegative integer at most its total: successively carry pairs to unit coins, recording the disjoint subsets represented by the carries. Descending exact payment is equivalent by the standard dyadic exchange argument. The greatest possible number k of value-two coins minimizes the remaining lower demand, proving necessity and sufficiency. Formula (9.1) is valid even if earlier payments and new arrivals have created gaps in denomination support.

For completeness, the early greedy test is complete for exact (unrestricted-output-rank) causal feasibility on those depths. When an exact payment exists, a smaller coin collection of value equal to an available larger unselected coin can be replaced by that coin, refining the residual stock. At a given denomination, exact extraction from smaller coins totaling at least that denomination follows by pairing up. Thus greedy leaves a refinement of any alternative residual. Expansion preserves refinement (expand each half of a split coin and compare with expanding the unsplit coin), and adding newly born roots preserves refinement. Induction therefore proves completeness of the greedy test. A refinement can always reproduce an earlier payment by selecting all constituents of each coin it replaced. The test can be implemented with integer counts in O(T^2) rank operations per batch after grouping births and demands; absolute exponents can be normalized by 2^(a-2). This is an arithmetic complexity bound, not a bit complexity claim about emitting all prefix leaves.

**Automatic continuation past last birth.** At any later depth, total mass suffices by the batch gap because all batch roots have arrived and only already-paid demands were removed. If a rank-one coin survives at the preceding depth, its b-child supplies a rank-two coin (value 1). Condition (9.1) then follows from the total-mass inequality: if k=A the remainder is at most L, and otherwise it is at most 1. If no rank-one coin survives, every available child has rank at least two, hence A=0 and total mass alone suffices. This remains true after setting aside any disjoint reserve roots, provided the remaining total mass pays future demands. Thus no support-contiguity or separate divisibility test is needed after the last birth.

**Uniform bounded-rank construction.** In a batch, normalize Bernoulli masses by p^a. The total root mass is

    S=sum_g p^(h_g-a)/2 >= R p^T/2.

At each absolute depth a+u, the number of assigned entries is at most R(u^2+4u+2). Indeed at local depth k>=1 the bound from Section 7 is k^2+4k+2; at depth zero there are at most two one-b overflow entries. A root that has not yet been born has no assigned entries at that depth.

Choose an integer ell>=1 so that p^ell <= eta/(16 H0), where H0=T+ell+1. Process demands by exact greedy through depth a+T+ell, even if this involves extending unused stock beyond the last demand. The residual mass is at least eta S. Its ranks lie in 1,...,H0, so some rank b0 has n0 free prefixes with combined mass at least eta S/H0. The normalized mass of each of these prefixes is mu=p^(T+ell) 2^(-b0), which is at most p^(T+ell)/2 <= eta S/(16 H0 R). In particular n0>=16. Reserve

    Q0=min(floor(n0/2),floor(eta S/(8 mu)))

distinct roots of this rank. Both arguments of the floor are at least two, so

    Q0 >= eta S/(16 H0 mu) >= eta R/(16 H0).

Their mass is at most eta S/8. Keep these reserve cylinders untouched while continuing exact greedy outside through a cutoff a+M. The outside total mass after every subsequent payment remains at least 7 eta S/8; the preceding automatic-continuation proof gives exact feasibility even if the reservation changed the rank support.

Take a fixed integer t>=4 (for instance H0+16) and choose M>=T+ell+t so large that for all integers u>M,

    [eta/(16 H0)] binom(u-T-ell-1,t-1)
         >= 2^(H0+t) (u^2+4u+2).                               (9.2)

Such M exists by polynomial degree. For computing a finite cutoff, the ratio of the binomial to the quadratic is increasing for u>=T+ell+t: the binomial's consecutive ratio is (u-T-ell)/(u-T-ell-t+1)>=1+(t-1)/u, while the quadratic's is <=1+2/u. One can thus search for the first successful cutoff by doubling. This is a conservative explicit computable constant depending only on T,eta.

For each later depth a+u, use only descendants of the Q0 reserve roots whose suffix ends at its t-th new b. These are mutually prefix-incomparable, even between distinct depths. Each has absolute b-rank b0+t and length a+u, so its weight is 2^(a+u-b0-t), an exact divisor of each target. Their available count is Q0 binom(u-T-ell-1,t-1), sufficient by (9.2) for the at most 2^(H0+t) R(u^2+4u+2) leaves required at that depth. Greedy's earlier leaves lie outside the reserved cylinders. Every early output rank is at most 1+M and every later rank at most H0+t. Take the cap to be max(1+M,H0+t).

All batches occupy disjoint prefix cylinders, the canonical heads remain prefix-free, and no new leaf lies on the pure-a axis. This proves the claimed exact weight, uniform rank, cardinality and literal-marker conclusions simultaneously. The same proof applies to numerical targets with the stated per-root age envelope, even without UD after the candidate-assignment step.

**Strict advance over independent lanes.** For the five-word obstruction of Section 8, assign aba and bba to lane 1, keep both H tails in the pool of lanes 1 and 2, and use T=1. The roots are ab and aab, with total mass 10/27=810/2187. Demand mass is 6/27+16/729+32/2187=566/2187; thus eta=1/4 works. At the last birth (depth 3) the stock has two rank-one coins and one rank-two coin, paying demand 6 exactly. The early test succeeds. The theorem covers this tight example where every independent-lane construction fails. It also covers unlimited numbers of mutually disjoint such batches. If the assigned tails are uniformly delayed, singleton batches recover the earlier delay mechanism.

This is a conditional cross-lane construction, not a proof that a uniformly bounded-span partition with uniform gap always exists. Section 11 gives a genuine unbounded-span obstruction to the old fixed-label partition, and Section 12 gives a more flexible varying-scale certificate. The unrestricted singleton-b obligation remains establishing appropriate concentration/slack or a new capacity mechanism. A search over independently filled lanes cannot substitute for this obligation.

## 10. Global effective-vector injection and an exact cardinality-preserving graph class

The age envelope in Section 7 can be strengthened in the case where every run is in the uniquely represented sum set S=X+Y. This is a direct literal UD statement, not an assertion that the projected dictionary is UD.

For any word w with positive B=r and runs r_0,...,r_r all in S, write each r_i=x_i+y_i with x_i in X, y_i in Y. Put g_j=x_(j-1)+y_j for 1<=j<=r, and t_g=a^(x_g) b a^(y_g), using the unique representation of g in S. Then

    w = a^(y_0) t_(g_1)...t_(g_r) a^(x_r).                       (10.1)

**Global injection.** Among all such literal source words of a fixed positive B, the ordered vector (g_1,...,g_r) is injective, irrespective of total length. If w,w' have the same vector, with pads y,x and y',x', then

    (b a^y') w (a^x' b) = (b a^y) w' (a^x b).

All the outer factors are in D by definition of the axes. UD forces equality of the middle factors. Moreover, if every effective product t_(g_j) belongs to D, then

    b w b = (b a^y) t_(g_1)...t_(g_r) (a^x b).

For r>=2 this is a genuine ambiguity. For r=1 equality of factor lists requires y=x=0 and w=t_(g_1). In particular each fully representable H has at least one effective coordinate missing from the literal D-product set. This strengthens the per-age bound for effective D words to at most one word per effective lane over all ages, including the canonical products.

**Two-slot graph theorem.** Suppose every D word is an axis product t_g (the product set need not be all of S), and every H word has its three runs in S. Form the finite graph whose vertices are missing products g in S with t_g not in D. Each H word is an edge with candidate vertices the missing coordinates of its ordered effective pair. The two coordinates may coincide; loops and one-candidate edges are allowed, and edges remain labeled by their source word. Every edge has a nonempty candidate set by the injection lemma. Assume the graph has a capacitated matching assigning every H word to a candidate vertex with capacity two per vertex. Equivalently, for every subset U of H, |U|<=2|N(U)|, where N(U) is the union of its candidate sets (ordinary Hall after doubling vertices).

Then there is an exact per-word Parikh-preserving prefix replacement, with **exactly |C| short leaves and output B<=2**, retaining the literal a^N for every N>K. To prove it, replace each D product t_g by a^g b. For an H assigned to g, its remaining a-count after this root is s=A(H)-g>=0, and it needs one more b. At most two H words are assigned to a vertex. There cannot be two with s=0: (10.1) would require the other coordinate to be 0 and both pads to vanish. The only possible words are t_g b and b t_g. These cannot both belong to C since b(t_g b)=(b t_g)b, and g is missing so t_g is not the zero token b. For a single H use suffix a^s b. For two, choose one of the nonnegative remaining counts s and the other count t>0, using suffixes b a^s and a^t b. They are prefix-incomparable. Different vertices already have disjoint roots a^g b, and no missing vertex is used by a D product. This constructs a literal prefix code preserving each source count and length without any Kraft-slack or age assumption.

For example, D={b,ab,baa} has X={0,1}, Y={0,2}, S={0,1,2,3}, one missing product t_3=abaa. Take H={babaa,aaabaaba}. The literal source is UD (Sardinas-Patterson replay), with effective pairs (0,3) and (3,0) and the latter word having nonzero exterior pads of total length three. Both H edges have only candidate 3, satisfying the two-slot criterion. The source is non-prefix and the projected unpadded words would have opposite orders with the singleton 0, so projected UD cannot be assumed. The construction nevertheless gives exact rank two and cardinality preservation. The two-slot hypothesis is only sufficient: higher incidence may also be feasible by joint suffix packing. Related macro/padding results are A76's common Cartesian marker theorem and A70's aligned-extension theorem; the new statement uses literal axis cancellation and does not assume a UD projected code or a prefix-token decomposition of the padded source.


## 11. Why bounded-span pools alone cannot be universal; enlarged all-tail candidates

The restriction to a bounded span of birth depths in Section 9 is genuinely necessary for that criterion as stated. It cannot be imposed on all literal UD codes while high-gap tails retain their original initial assignments, even if individual exactly feasible batches are exempted from the positive-gap requirement.

For any integer M>=4 let

    D={b} union {a^s b : 2<=s<=M+1},
    H={a b a^t b},   t=1+floor(M/2).

This is already prefix-free: the sole H word is in the missing a b cylinder, and the D words occupy distinct first-b cylinders. Here m=1, every m_g=0, X={0,2,...,M+1}, Y={0}, S=X. Each D tail a^s b has exactly one candidate from Section 7, namely g=s of age zero; it consumes the entire rank-one cylinder a^s b in weighted mass. The sole H word is a high-gap tail initially assigned to lane g=t.

Consider its batch in any Section 9 partition, even allowing arbitrary extra empty lanes. If all its lanes have 2<=g<=M+1, the D demands alone equal the total root mass, and the H demand makes the batch impossible by biased Kraft. Therefore its batch must contain some lane g=1 or g>=M+2. Its birth span is at least

    min(t-1, M+2-t) = floor(M/2).

No constant T can certify this family using the initial high-tail assignments. This is a strategy obstruction, not a weighted-prefix or rank-cap obstruction; the source itself is its exact rank-two solution.

**Enlarged all-tail candidate sets.** The proof of the age envelope in Section 7 gives more freedom than its original use restricted to low-gap H. Retain the canonical heads, and for EVERY remaining H word h=(i,t,j) include the following candidates (always g>=m):

* Its natural lane g=t if t>=m. Such a word is in the tail of E_t, not its retained head, so i+j>m_t and age u=i+j-m_t is positive.
* If t is in S, the effective left and right candidates g=x_i+y_t or g=x_t+y_j whenever the relevant exterior is also in S and g>=m. Their ages are those in Section 7 and m_g=0.
* A literal exterior g=i whenever i>=m and m_i<=t, with u=t-m_i+j; symmetrically g=j whenever j>=m and m_j<=t, with u=i+t-m_j.

These sets contain all old candidates: for low-gap H the old literal condition m_i<=y_t or m_j<=x_t implies the new one. Thus every overflow or tail has an eligible candidate. The original D candidates remain unchanged. No claim is made that every candidate yields a local UD dictionary.

For a fixed lane g and local depth k (absolute length minus h_g), count all incidences, not just one selected assignment. Natural H tails contribute at most 3k by Section 1. Effective candidates contribute at most 2 binom(k+1,2), since the decomposition of g is unique and the remaining three variables sum to k-1. The enlarged literal candidates contribute at most 2k: in the left orientation the pair (t-m_g,j) consists of nonnegative integers of sum k-1, and similarly on the right. D contributes at most two at each age. Hence

    N_g(k) <= k^2+6k+2 <= 3(k+1)^2, k>=0.                      (11.1)

At k=0 there are no H demands. This is a universal polynomial envelope, even allowing reassignment of high tails to entirely different birth scales. In the prefix family above the H word can now select literal g=1; this repairs the forced assignment problem. The zero-age D-only lanes can be solved exactly without invoking positive-gap packing. The broader assignment is strictly more flexible than merely increasing the batch span of the old one.

## 12. Unbounded-span concentration theorem for staggered rank-one arrivals

The common-depth reserve argument can be extended to arbitrary birth spans. This also supplies a way to use very distant spare lanes in Section 11 without assuming that each high-gap word can be relabeled individually. The condition is polynomial growth relative to NORMALIZED ROOT MASS, not to the total root count, and includes a finite early exact test.

Consider any finite nonempty family of disjoint rank-one prefix roots (all containing exactly one b), with birth depths h>=a=min h>=2. At absolute depth a+u let r(u) be the number of roots born there. All numerical demands have positive source rank 1 or 2 and are at depths >=a; let N(u) be their count. At p=2/3 normalize masses by p^a, and put

    S=(1/2) sum_(u>=0) r(u) p^u >=1/2.

Fix constants A0>=1, integer d>=0, 0<eta<1. Assume

    r(u) <= A0 S (u+1)^d,     N(u) <= A0 S (u+1)^d,            (12.1)
    total normalized demand mass <= (1-eta) S.                (12.2)

Choose a fixed integer L>=1 large enough that

    (A0/2) sum_(u>L) (u+1)^d p^u <= eta/4,
    p^L <= eta/[32(L+1)].                                     (12.3)

The tail sum is a convergent geometric moment and is computable by d derivatives of the geometric series. Suppose exact descending greedy with arrivals succeeds only through the finite window a,...,a+L, using (9.1). Then **all demands have an exact prefix realization with output b-rank bounded solely by A0,d,eta**, independently of the total number of roots and their birth span. All leaves lie below the supplied cylinders. This is a numerical forest theorem, without any UD premise once (12.1)-(12.2) and the early test hold.

**Proof.** By (12.1)-(12.3), the mass of all roots not born by depth a+L is at most eta S/4. The residual mass after the early test is therefore at least 3 eta S/4. All its ranks are in 1,...,H0=L+1. As in Section 9, some rank b0 class has combined mass at least 3 eta S/(4H0), each coin of mass mu=p^L 2^(-b0)<=eta S/(32 H0), since S>=1/2. Reserve Q0=min(floor(n0/2),floor(eta S/(8mu))) roots of this rank. Both arguments are at least two, and

    Q0 >= eta S/(16 H0 mu) >= eta S/(16 H0),
    Q0 mu <= eta S/8.

Continue greedy outside the reserve. At every depth after a+L, the available total mass pays the next demand and leaves residual mass at least 5 eta S/8, since already arrived mass >=(1-eta/4)S and all demands together cost <=(1-eta)S. There may still be new rank-one arrivals, but the exact parity condition (9.1) cannot fail. Indeed, if a rank-one root survived the preceding payment (outside the reserve), its b-child is a full lower unit. Otherwise all previously surviving roots have rank at least two; their expansion alone has lower-coin normalized probability mass >=5 eta S/8. At depth a+u a rank-two unit has normalized mass p^u/4 <=p^L/4 <= eta/(128H0) <5 eta S/8. Thus the lower coins have total value at least one unit, regardless of new arrivals. Formula (9.1) proves exact payment. This explains why late arrivals cannot cause a divisibility obstruction even though support may be disconnected.

For late packing choose a fixed integer t>d+1 and M>=L+t so large that for all integers u>M,

    [eta/(16 H0)] binom(u-L-1,t-1)
           >= 2^(H0+t) A0 (u+1)^d.                            (12.4)

This exists since t-1>d. It is an effective constant: for u>=2(L+t) each factor of the binomial numerator is at least u/2, and (u+1)^d<=2^d u^d. Continue outside greedy only through a+M. At each later depth use descendants in the reserved cylinders whose suffix ends at its t-th new b. They are pairwise prefix-incomparable across ALL such depths. Their number is Q0 binom(u-L-1,t-1), sufficient by (12.1), (12.4), and Q0>=eta S/(16H0). Their common rank b0+t gives an exact dyadic divisor of all targets. Ignore all roots arriving after the early cutoff; they were needed in the estimates of total root mass only, not for the actual late construction. The rank cap max(1+M,H0+t) follows. This proves the theorem.

**Bounded head-height corollary (genuine UD).** If m_g<=M0 for all g>=m with a fixed M0, the enlarged candidate assignment of Section 11 automatically satisfies (12.1) on ANY nonempty finite pool of these lanes, with A0=6(M0+1), d=3. In fact at most M0+1 roots can share a birth depth h=g+m_g+1. Equation (11.1) gives

    N(u) <= 3(M0+1) sum_(v=0)^u (v+1)^2
         <= 3(M0+1)(u+1)^3 <= 6(M0+1) S (u+1)^3.

The root count satisfies the same bound since S>=1/2. No bounded span is imposed. If additionally the full source's biased Kraft gap delta=1-F_C(2/3) obeys delta>=gamma p^m for a fixed gamma>0, include all used lanes and every g=m,...,G, where G>=m is chosen so p^(G+1)<=gamma p^m/2. All residual rank-one cylinders over g>=m together have total mass p^m minus the mass of the retained H heads. Omitting the unused lanes beyond G costs at most p^(G+1). The selected pool therefore has absolute gap at least delta/2>=gamma p^m/2, and since its mass is <=p^m its relative gap is at least gamma/2. Apply the concentration theorem with eta=gamma/2. Only the finite early exact payment test through a+L remains, with L depending on M0,gamma and not on m or maximum source length. The resulting replacement has a uniform rank bound, exact weights and a literal later marker, with all canonical heads unchanged.

This corollary removes the bound on root birth span, not the uniform height and relative-deficit hypotheses; it does not assert that the remaining finite early test always passes. The prefix family of Section 11 illustrates strict gain: put all lanes g=1,...,M+1 in one pool, retaining the old high-tail assignment. Its earliest root has mass q p, and after the D demands the only root mass not spent is q p. The H demand has mass q^2 p^(1+t), so relative gap is at least q(1-q p^t)>=23/81>1/4, using total root mass<=p. Every early payment succeeds: before the H target, one rank-one root survives each depth while new D demand consumes one arriving rank-one unit; at the H target its b-child supplies the additional rank-two unit. Subsequent D-only targets have their own arriving rank-one roots. The concentration theorem certifies the family uniformly even under the old assignment whose required bounded-span parameter diverges.

## 13. Deadline-slot Hall refinement and its genuine limitation

For the fully representable, axis-product D class of Section 10, replace the two identical slots per missing vertex g by distinct integer slots (g,x), x>=0. An H with missing effective coordinate g can use any x<=A(H)-g. Assigning all H words distinct slots by bipartite matching gives a rank-two prefix code: use

    a^g b a^x b a^(A(H)-g-x).

These leaves are incomparable by their first two b positions, avoid the D roots, and exactly preserve each source type. Only slots x<=max A(C) are needed. This is an exact characterization within the model that fixes D roots and requires every H's first b at a missing effective coordinate: in any rank-two prefix realization under those restrictions, two leaves with the same first and second b positions differ only in trailing a-length and are comparable. Their x slots must therefore be distinct. Ordinary Hall, or a max-flow with nested slot deadlines, decides feasibility. This strictly extends two-slot matching: a lane can now carry arbitrarily many H words as long as their deadlines permit distinct second-b positions.

**The slot Hall criterion is not automatic from literal UD, even with one missing product.** Take

    D={b,baa,ab},
    H={abaaba,ababaaa,abaabaaa,baaabaaa,babaaa}.

Here X={0,1}, Y={0,2}, S={0,1,2,3}, the sole missing product is t_3=abaa. Every H run is in S. The successive new nonempty SP residual sets of C are {aa,aaabaaa,aaba,aabaaa,abaaa}, then {aaa}; the residual closure excludes the empty word. Thus C is UD. The effective pairs of the five H words, in the displayed order, are

    (3,0), (1,3), (3,2), (2,3), (0,3),

with corresponding local a-count deadlines A(H)-3 equal to 1,2,3,3,1. Every H has only candidate vertex 3; all five need one of the four slots (3,0),...,(3,3). Hall fails. This is a literal UD obstruction to the entire effective-only rank-two lane model, not to unrestricted rank-two or bounded-extra-rank feasibility. The remaining graph question needs either spare non-effective physical lanes or additional output rank; improving the matching algorithm alone cannot solve it universally.


Credits: A16/A78 first-missing bayonet analysis, A100 arbitrary-rank head peeling, A89 fixed-gap gap-lane assembly. The homogeneous square transfer, axis-alignment lemma, automatic effective-axis causal allocation and its explicit quadratic delayed-overflow bound, the fixed-lane no-go example, bounded-span staggered-root pooling, global effective-vector injection/two-slot graph theorem, the enlarged all-tail envelope, arbitrary-span concentration theorem, and the two further strategy obstructions are the new contributions here. This is author-level mathematics, not an independently reviewed original solution or external novelty claim. Exact reproduction: [endpoint_square63.py](../sims/endpoint_square63.py).
