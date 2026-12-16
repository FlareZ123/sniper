# Uniform joint linear bound for unions of the two bayonet types

Agent 117, issue #4203. Author proof, independent review and external novelty check pending. This is a complete new restricted-class theorem, NOT a proof of the unrestricted Kraizberg conjecture.


**Current scope of the combined results.** The [completed one-minority theorem](union-bayonet-complete-agent37.md) and [uniform pure-axis size theorem](union-bayonet-pure-agent117.md) now give unconditional absolute O(n) cardinality with arbitrary optional pure words. For the no-pure-a class of this note, joint O(n+1) holds for every N>=2K-1; the construction below retains its additional constant marker-only bound at the larger stated gap. The original mixed-class proof, complete-head classification and diagnostics remain dependencies. Independent review and external priority are pending; the unrestricted mixed-rank problem remains open.

## Statements

Let D be a finite uniquely decipherable binary dictionary, every word mixed, with min(A(w),B(w))=1 for all w, where A,B count a,b respectively. Put n=|D| and K=max word length (K=0 for the empty dictionary). There is an absolute constant M and a binary prefix dictionary P such that for every k,

    sum_{w in P, |w|=k} 2^A(w) = sum_{w in D, |w|=k} 2^A(w),   |P| <= M n.

Moreover, for every N with N-K >= 2^(K+1), the augmented profile obtained by adding a^N has a prefix realization with at most M(n+1) words. Its marker contribution alone can be bounded by an absolute constant. No regularity, maximum-length bound, density hypothesis, orientation restriction, or comparability assumption is needed.

This covers arbitrary mixtures of a^i b a^j and b^i a b^j, i+j>=1, rather than a single common minority letter. It excludes any all-mixed one-minority counterexample family, including nonregular and asymptotically complete two-slope families. The proof does not assume the all-bias weighted triangle bound of A57.

A second theorem: an arbitrary (possibly infinite) UD dictionary D of such mixed one-minority words, complete at p=2/3 (sum of Bernoulli word masses =1), must, up to simultaneous reversal of all words, equal one of the following four prefix dictionaries: all a^k b and b^k a for k>=2, and independently for each t=ab,ba either the single word t or its two extensions ta,tb. Thus all complete dictionaries in the class are prefix or suffix; no regularity hypothesis is necessary.

## 1. Uniform forbidden-factor slack

Write p=2/3, q=1/3 and mu(w)=p^A(w) q^B(w). Let C be any binary UD dictionary, finite or infinite, and suppose a nonempty v of length L cannot occur as a contiguous factor of a member of C*. Put z=mu(v)>0.

**Lemma 1.** 1-sum_C mu(w) >= z/24.

Proof. In an iid Bernoulli block of length B=L-1+ceil(1/z), let X count occurrences of v at the first T=ceil(1/z) possible starts. Set E=Tz>=1. At two overlapping starts distance d<L apart, their joint probability is zero if inconsistent, otherwise at most z p^d (the additional d letters have individual probability at most p). At disjoint starts it is z^2. Consequently E[X^2]<=E^2+E(1+2p/(1-p))=E^2+5E. Cauchy-Schwarz gives Pr(X>0)>=E/(E+5)>=1/6. Also Bz<=2+L p^L<=2+p/(1-p)=4. Independent disjoint blocks give an upper bound (5/6)^floor(m/B) on the probability that a random length-m string avoids v.

For finite C with maximum length J, the distinct words from concatenating t codewords have total mass F^t, F=sum_C mu, and lengths between t and tJ. Thus F^t<=(tJ+1)(5/6)^floor(t/B). Take t-th roots and let t tend to infinity. F<=(5/6)^(1/B)<=1-1/(6B)<=1-z/24. For infinite C take the supremum over finite subdictionaries. QED.

The same counting argument without a forbidden factor gives the usual all-bias McMillan inequality for any UD dictionary; it applies also to infinite dictionaries by finite subdictionaries.

## 2. Run orientation and missing spines

Call x^k y a right spine and y x^k a left spine of letter x, where y is the other letter, k>=2.

**Lemma 2.** Suppose a dictionary of mixed one-minority words omits a left spine y x^l and a right spine u^r v (l,r>=2). Form a string of alternating runs, all of length at least 3, with a complete interior x-run of length l+1 followed by an interior u-run of length r+1, with at least one intervening complete run. Take one buffer run at each end. Then that string is not a factor of D*.

Proof. In any putative occurrence, each interior run is complete in the ambient concatenation. No codeword lies wholly in a run, since it is mixed. No codeword crosses both boundaries of a run of length >=3, since that would have >=2 copies of each letter. Thus the run is covered by at most two words, crossing its left and right boundaries respectively, and one of these words contributes at least two letters of the run. Label each interior run L or R according to the side of such a majority contribution; ties may be decided arbitrarily. Adjacent labels R,L are impossible: the same boundary would have to be crossed by two different codewords, or one word with >=2 copies of both letters. Labels therefore have the form L*R*.

If consecutive interior labels are L,L, the second run's majority word crosses their common boundary and takes exactly one letter from the first run. The first run's left-majority word therefore takes exactly its other l_run-1 letters. Because the preceding run has length >=3 and the word has only one minority letter, the word is precisely the left spine of exponent l_run-1. Likewise consecutive R,R force the right spine of the second run, of exponent l_run-1. This reasoning also applies at the first and last interior run because the two buffers have length >=3.

At the specified left-missing run, two successive L labels are impossible, hence its successor is R. Since R labels then persist, the specified right-missing run and its predecessor are both R, contradicting the missing right spine. QED.

For given missing spines choose buffer lengths 3 and intervening lengths 3: one intervening run if x=u and two if x!=u. This uses at most six runs in all, total length <=l+r+14. In particular if both missing exponents are <=21, then L<=56 and mu(v)>=q^56. The proof does not require UD.

Two useful explicit patterns, provided the indicated left and right spines are absent, are

    bbb aaaa bbb a^(A+2) bbb   (missing b a^3 and a^(A+1)b),
    aaa bbbb aaa b^(B+2) aaa   (missing a b^3 and b^(B+1)a).

By Lemma 1 their respective forbidden masses imply deficits at least

    c_a p^(A+1), c_b q^(B+1),
    c_a=p^5 q^9/24, c_b=q^5 p^9/24.                       (1)

The first exponents in these expressions follow from A+6 a's and 9 b's, and symmetrically for the second.

## 3. Complete classification and finite near-complete head

If the mass of D is one, Lemmas 1-2 show that it has every right spine or every left spine for both letters. Reverse the entire dictionary if needed; reversal preserves UD, lengths, and all Parikh weights.

Given every right spine, a word a^i b a^j with i>=2,j>=1 is impossible by the collision

    (a^i b a^j)(a^2 b) = (a^i b)(a^(j+2)b).

The analogous b-majority case is also impossible. Every remaining nonspine word starts with ab or ba, and is the tag t itself or belongs to one of the two pure-extension rays t a^j,t b^j (j>=1). At most one word can lie on each ray: two words t x^i, t x^j, i<j, give the collision

    (t x^j)(x^2 y) = (t x^i)(x^(j-i+2)y).

In particular the tag itself cannot coexist with an extension. Each tag group has mass at most pq; equality requires either the tag alone or both first extensions. The long spines have total mass p^2+q^2. Completeness forces both tag groups to have mass pq, proving the classification.

For finite D define

    delta_0=q^56/24.

If its mass F>1-delta_0, Lemmas 1-2 imply that, after possibly reversing D, D contains all right spines for both letters of exponents 2,...,21. For words of length <=21 the preceding collision arguments apply using only these bounded spines: if i>=2,j>=1 and i+j+1<=21, then j+2<=21; the differences of two tag-ray exponents are <=19. Thus short nonspine words form two tag groups obeying the same ray constraints. If a tag group is not canonical (tag itself or both first extensions), its short-word mass is <=pq-(pq)^2. Indeed if it has no tag and at most one ray word, the lost mass is at least pq min(p,q)>=(pq)^2; if it has both, a longer-than-first extension loses at least pq min(p-p^2,q-q^2)=(pq)^2.

All words of length k in the class number at most 2k, and each has mass <=p^k. Therefore the total mass of long nonspine words (length>21) is at most

    sum_{k>21} 2k p^k = 67108864/3486784401 < 2/81.

Counting the right spines by their infinite total mass p^2+q^2, a noncanonical short tag group would imply F<=1-4/81+2/81=1-2/81, impossible under delta_0. So both tags are canonical.

Let A,B>=21 be the maximal contiguous right-spine exponents of D for each letter. Define S as the finite prefix subdictionary consisting of these spines and the canonical tag words. S has two open cylinders, at a^(A+1), b^(B+1), and mass 1-p^(A+1)-q^(B+1). The next spine for each letter is absent by maximality. This is an actual literal subset, not merely a Parikh-equivalent profile.

## 4. Completing the opposite spine separates the two deficits

A word t is right-completable by S if t X=Y for some X,Y in S*. Every proper prefix of a word in S, including empty, is right-completable. The proper nonempty prefixes are pure powers a^i (i<=A), b^j (j<=B), and a tag whose two first extensions are in S. For a pure run x^i, if x^i y belongs to S use X=y^3 x and Y=(x^i y)(y^2 x). The only other case is i=1 with expanded xy tag: use X=y^4 x and Y=(xyy)(y^2 x). For the incomplete tag xy use X=x^3 y and Y=(xyx)(x^2 y). A,B>=4 ensure all the displayed factors belong to S.

Every w in D outside S greedily parses into an S-product followed by one of the two holes and a suffix. Otherwise it either is an S-product or ends at a proper prefix of S, so is right-completable by S, giving the forbidden ambiguity wX=Y with w outside S and Y in S*. In the one-minority class the hole a^(A+1) can only occur in a word with B(w)=1; the hole b^(B+1) can only occur in a word with A(w)=1. Moreover the respective majority count is >=A+2 or >=B+2. Indeed equality A(w)=A+1 (resp. B(w)=B+1) would require no preceding S-token, since every token is mixed, and give the missing next right spine. Let D_a,D_b be the two disjoint extra groups.

**Extension lemma.** Let C be UD, m incomparable by prefix with every old word, and assume every proper suffix r of an old word comparable by prefix with m is right-completable by C. Then C union {m} is UD.

Proof. In a hypothetical ambiguity cancel identical initial factors until two different first words remain. They must be old words, by incomparability. Compare prefixes, and follow the usual residual descent: retain the two nonempty consumed old products with different first words; their concatenations differ by a proper suffix of an old word. Compare that residual with the next word on the shorter side. If that word is old, consume it, shorten the residual or interchange sides; the new residual is still a proper suffix of an old word. An empty residual already gives an ambiguity in C. If the next word is m, the residual is comparable with m, hence right-completable by C. Appending the completion products on the appropriate sides again gives an ambiguity in C. The process consumes a word at every old-word step, so cannot continue indefinitely. QED.

This is the count-based generalization of A30's length-based safe-marker proof. The Lean file UnionBayonet117.lean formalizes it and its next corollary.

Apply the extension lemma to S union D_a, adjoining b^(B+1)a. Every old word is mixed, contains at most B b's and thus is prefix-incomparable with this new spine. Any old residual comparable with it must be a pure b^j, j<=B, so is right-completable. Iterate: all b-spines beyond B can be adjoined, retaining UD of every finite subset, hence of the infinite extension. The two missing words b a^3 and a^(A+1)b remain absent: b a^3 could not occur outside S since it contains neither hole, and it is not in S, and the next a-spine is absent by definition. Thus (1) applies to the infinite extension. Its mass is 1-p^(A+1)+sum_{D_a} mu(w). Hence

    sum_{D_a} mu(w) / p^(A+1) <= 1-c_a.

For every other bias 0<p'<1, McMillan applied to the same extension gives sum_{D_a} mu_{p'}(w)/(p')^(A+1)<=1. By exchanging letters and extending the a-spine in S union D_b we get the symmetric inequalities with c_b. These are inequalities for the shifted *histograms*, without claiming that the shifts themselves preserve literal UD.

The shifted D_a profile has positive counts of both letters and B=1; the shifted D_b profile has positive counts of both and A=1. The two groups thus have independent fixed slack after scaling, even when the original deficit tends to zero extremely fast.

## 5. A uniform packing lemma for fixed slack

Let a finite multiset of mixed count vectors satisfy min(A,B)=1 and all-bias Kraft <=1. Suppose at p=2/3 its mass is <=1-d, for some fixed d>0. There are constants depending only on d giving a lengthwise weight realization of O_d(n) leaves and a joint long-marker realization of O_d(n+1). The input here need not be UD.

First, the number of demands of type B=1 of lengths <=k is at most 3k for k>=2: evaluate the all-bias inequality at p'=(k-1)/k, where each such word has mass >=(1/k)(1-1/k)^(k-1)>1/(3k). Assign A=B=1 to this group; the other group has A=1 and weight 2 at every length.

Use the all-even descending greedy stock invariant (A16): at a depth free ranks (A counts) form an interval from 0 to a highest rank, with one free b-only word of rank 0. Expansion produces at least two coins of each strictly interior rank. If the demand W is even and <=the total free weight, it is <=total-1 because total is odd; descending greedy pays W exactly without consuming rank 0. After the first rank not exhausted, remainder is less than that rank's denomination, so at most one coin of each lower positive rank is taken, leaving the free support contiguous. This proves the invariant, starting with the root. The same induction applies if at one depth a highest positive-rank free root is removed/reserved.

Choose H with p^H<=d/2. If K<H, realize all demands by this greedy rule; each demand of weight <=2^(H-1) uses at most that many leaves, and b^K remains free. The marker may be realized at N by 2^(K+1) descendants of b^K having exactly one additional b in distinct suffix positions, possible since N-K>=2^(K+1). Each has weight 2^(N-K-1). The empty profile needs just a^N.

Otherwise realize all demands through H by descending greedy. Its free mass is >=d, so the free integer weight at H is >=d 3^H>=2*2^H>1. Choose a highest-rank free root u, necessarily positive A-rank, and reserve its whole cylinder. Write j=B(u)<H. Its mass is <=p^H<=d/2; remove this one free root from the inventory. Support remains contiguous from rank 0. Choose a fixed cutoff T>=2H+2 with T>=48*2^(H+1). Outside the reserved root, realize by descending greedy all remaining A=1 demands, and all B=1 demands of length <=T. There is enough total mass at every depth because all such selected mass including the head is <=1-d and the reserved mass is <=d/2. Rank 0 persists, so all demands can be met exactly. Head leaf count is bounded by 2^T times the number of head source words, while each late A=1 word contributes at most one output leaf.

Inside u, realize every B=1 demand of length k>T by 2^(j+1) fresh distinct suffixes of length k-H each having exactly two b's at a distinct pair of positions, and otherwise a's. Each full word has weight 2^(k-j-2), giving exactly the source weight 2^(k-1). Use each position pair at most once across all lengths: two such suffixes with distinct pairs are prefix-incomparable, even at different lengths. At depth k the number of cumulative pairs needed is <=3k*2^(H+1), while binom(k-H,2)>=k^2/16>=3k*2^(H+1). Thus fresh pairs can always be assigned greedily. This gives a linear leaf count with a constant depending only on H,T and therefore d.

For the marker at N, choose 2^(j+1) distinct one-b suffixes under u with their unique suffix b position strictly greater than K-H. They are mutually prefix-incomparable (same length), none descends from a selected two-b suffix, and none intersects a leaf outside u. Each full word has weight 2^(N-j-1), so the total is 2^N. The required suffix positions exist since N-K>=2^(K+1)>=2^(j+1). Marker cardinality is bounded solely by H. QED.

## 6. Combining the cases

If the original D has deficit >=delta_0, Section 5 with d=delta_0 gives the desired bound directly.

Otherwise normalize the orientation by reversal, keep the canonical S, and use the two separate hole cylinders. Apply Section 5 to the shifted histogram of D_a, with d=c_a, and prefix every output by a^(A+1). This restores length and multiplies weight by 2^(A+1). For the marker use virtual length N'=N-(A+1). If the shifted maximum length is K', then N'-K'>=N-K>=2^(K+1)>=2^(K'+1), so the same marker construction applies; after scaling its weight is exactly 2^N. If the group is empty place the literal a^N in the hole. For D_b, after subtracting B+1 b's the histogram has A=1 and all-bias Kraft <=1. All-even greedy therefore matches it with at most one leaf per source demand; prefix all output by b^(B+1), restoring length without changing weight. These two cylinders and the leaves of S are mutually disjoint. The result is a prefix code with the exact joint profile and at most M(n+1) leaves for an absolute M (take the maximum of the constants from Section 5 with delta_0,c_a and 1). In the short-only case omit all marker leaves, yielding <=M n. No assumptions on literal UD of the augmented source are needed for the construction.

## 7. Scope and evidence

This is a full analytic proof for the stated mixed one-minority subclass. It does NOT handle short-source pure powers, or words with both letter counts >=2. Those remain important gaps before an unrestricted proof. The constants here are deliberately loose; optimization is not required for the asymptotic claim. The forbidden-factor method is classical in spirit; the new contribution is its use with a two-letter run orientation and count-bounded opposite-spine completion to isolate uniform slack in both hole histograms. A57's single minority family and A30's spine/marker results are relevant precursors; A100's two-slope scalar obstruction is ruled out for this entire literal subclass. Literature search on bayonet codes found the usual single-bayonet triangle and cyclic-factorization problems, not this two-type theorem; external priority and independent review remain open.

Reproducibility: sims/UnionBayonet117.lean checks the abstract orientation obstruction, the generalized safe-marker residual lemma, and the count-bounded spine extension using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all three named axioms reports contain only propext and Quot.sound. sims/union_bayonet117.py checks 6,923 UD dictionaries through length 4, 43,600 missing-spine forbidden patterns, 500 canonical-head examples with 4,915 extras (including opposite-spine extension, explicit completions and all-bias spot checks), and 100 fixed-slack symbolic constructions using 4,122 late pair leaves. Diagnostics are not the proof. The entire analytic theorem, including the probabilistic slack and packing, is not fully formalized.

