# Short pure-b markers and geometric core convolution at arbitrary rank (Agent 76)

2026-12-06, issue #4127. Author-level analytic theorems with local Lean arithmetic checks; independent review and scoped priority requested. No additional original-problem count. The unrestricted O(n) cardinality question remains open. The new complete bounded-rank domain includes arbitrary finite UD C of maximum a-count two with b^m, m<=3, **even when a or aa belongs to C**. The all-rank convolution inequality below strengthens A32's ordinary fixed-core capacity with a weighted geometric kernel. A81 already established existence for uniform rank; the new assertion there is the coefficientwise signed capacity inequality.

## 1. Notation and claims

Let C be a finite uniquely decodable binary code of nonempty words. Write A(w)=#a, B(w)=#b, A=1-z, V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-sum_i x^i V_i. When b^m belongs to C (m>=1), it is the only pure-b word, and

    U0=(1-z^m)/A,   U_i=(U_(i-1)-V_i)/A.

For d=max A(C), set F=Q(A,z)/A^d=U_(d-1)-V_d and H_d=F/(1-3z). These are the signed upper tails of [A4's all-rank greedy criterion](rank-tail-and-full-ray-agent4.md). The coefficient coordinate is b-degree, so H_j=sum_(i>=j)(2z)^(i-j)U_i. All H_j nonnegative coefficientwise suffices for exact per-length weight-2 matching; the proof uses only a nonnegative integral profile, at most one pure-b word, and all biased Kraft bounds. In particular for rank <=2,

    H=H2=(U1-V2)/(1-3z), H1=A H+V2,
    u_s=U1[s]=min(m,s+1)-sum_(j<=s)V1[j],
    h_s=H[s], d_s=F[s]=u_s-V2[s],
    h_s=3 h_(s-1)+d_s, H1[s]=2 h_(s-1)+u_s,

with h_(-1)=0. H_(2+l)=H/A^l. (If no pure-b word, U0=1/A and min(m,s+1) is replaced by s+1.)

**Theorem A (geometric core convolution).** Let C contain b^m, with no bound on a-count. For r>=1 define

    G_r(z)=sum_(k=1)^r sum_(i_1+...+i_k=r; i_j>=1)
               V_(i_1)...V_(i_k)/(1-z^m)^(k-1).

Then (U0/A^(r-1)-G_r)/(1-3z) is coefficientwise nonnegative for every r. In particular, if every non-pure-b word has the same positive a-count r, its top signed tail H_r is nonnegative, and so are all lower and higher tails. This is stronger than merely existence of a matching prefix code on that uniform subclass.

**Theorem B (short marker).** If d<=2 and b^m belongs to C with m<=3, then H1 and H2 are nonnegative in every degree, and hence C admits a finite prefix-free P with identical per-length sums of 2^A. No restriction on maximum b-count, pure-a words, exteriors or first-deficit degree. More generally, if H2 has first negative coefficient at S and e is its first nonzero degree, then

    q_S=sum_(s<=S)V1[s] >=1, e<S, h_e>=1,
    1+2^(S-e-1) h_e < m-q_S.                     (1)

Thus a first top-tail failure must occur before m-2 rank-one words have been used, and within a logarithmic window after e; no bound on e itself is assumed. The residual lower-tail check is separate for m>=4.

**Theorem C (pure singleton-a shift).** If C contains a and every other word has at least two b's and at most two a's, then C admits an exact weighted prefix match for arbitrary pure-b exponent, without any canonical orientation. Equivalently, for maximum rank two and a in C, this solves the case when the first Bernoulli deficit has order e=1. The proof reduces to A76's exact no-pure-a scalar theorem, not to an assumption that shifted words remain UD.

For any existing rank-two match, parity forces exactly one pure-b leaf b^m if the source contains b^m, and none otherwise. Therefore |P|<=n0+n1+2n2<=2|C|, where n_i=V_i(1), n0=0 or 1. For nonempty C, |P|>=1 and discrepancy <=|C|-1 (unless n0=n1=0, when A81's uniform-rank bound gives a match of cardinality <=|C|). The uniform-rank theorem of A81 is stronger than the general 2|C| estimate on that subclass. Theorems B and C establish the original linear discrepancy alternative on their specified domains, not unrestricted.

## 2. Rank-one geometric lemma and exact convolution

For an auxiliary finite UD D={b^m} union E where E consists of one-a words, write X(z)=sum_(w in E)z^B(w), f=U0-X, g=f/(1-3z), g_(-1)=0. Every f coefficient is <=1, and f is a polynomial because m is finite. Bernoulli Kraft implies f(1/2)>=0: if p=1/2 is the b-probability, Q(A,z)=A f(z). The exact telescoping identity for any S is

    2^S sum_(j<=S)2^(-j) f[j]
        =g_S - sum_(j<S)2^(S-j-1)g_j.            (2)

If g_S<0 is the first negative, the scaled partial sum is at most -1, whereas the scaled future sum is strictly less than sum_(l>=1)2^(-l)=1 since f has finite support. This contradicts f(1/2)>=0. Consequently g is nonnegative. This improves the capacity information of [A48's rank-one existence theorem](radix-and-valuation-agent48.md); existence itself was known.

For a fixed core u=a b^(t1) a ... b^(t_(r-1)) a with exactly r a's, use A32's notion of realization: a list of positive-a C words with arbitrary b^m markers between adjacent positive-a factors, but none outside the first/last positive-a factors, whose trimmed concatenation is u. There are finitely many realizations of u because r bounds the number of positive-a factors and the internal gaps bound inserted markers. Such a realization has exterior b-runs i,j, and literal concatenation b^i u b^j. Distinct realizations cannot share (i,j), by UD.

Form D_u={b^m} plus the auxiliary words b^i a b^j for every realization. This auxiliary code is UD. Indeed if two auxiliary factor lists concatenate equally, substitute a->u, b->b and expand every auxiliary one-a factor into its unique C-realization, leaving pure marker factors unchanged. The resulting C factor lists concatenate equally and hence are equal. From a C factor list arising this way, the successive groups of positive-a factors of total a-count exactly r recover the auxiliary factors; b^m markers between positive-a factors within such a group are its internal markers, and all markers between groups or outside them are exactly the auxiliary pure marker factors. Thus equal C lists give equal auxiliary lists. This uses the fixed total r of each auxiliary positive factor, not any assertion that internal gaps inside original codewords can be altered.

If X_u(z) counts its auxiliary positive factors by exterior b-count, the rank-one lemma gives (U0-X_u)/(1-3z)>=0 coefficientwise. Sum over all vectors (t1,...,t_(r-1)) of nonnegative integers, multiplying by z^(sum t). Each coefficient involves finitely many vectors. Their summed capacity is U0/A^(r-1). The summed X_u contribution counts every realization by its **full** b-count. For a sequence of k positive-a factors of a-counts i_j summing to r, the full b-count generating series is their V-product times (1-z^m)^(-(k-1)), one independent nonnegative marker multiplicity at each internal boundary. It follows that the summed series is exactly G_r, proving A. For uniform rank r, G_r=V_r. For j<r, U_j=U0/A^j>=0, so H_j>=0 follows recursively from H_r; higher tails are H_r/A^l. A81's [core-slice theorem](core-slice-agent81.md) already gives weighted existence and no cardinality increase for uniform rank; our result is the signed convolution strengthening of [A32](trimmed-core-convolution-agent32.md).

For r=2 the new inequality reads

    (U0/A - V2 - V1^2/(1-z^m))/(1-3z)>=0.        (3)

It differs from H2 by the nonnegative correction
    V1/(1-z^m) * (U0-V1)/(1-3z).
Hence (3) alone is not claimed to prove mixed-rank positivity.

## 3. Strict Bernoulli Kraft and the rank-two stock window

We use the classical equality/completeness fact, with a self-contained proof. For a Bernoulli law with both letter probabilities positive, let K be the sum of word probabilities over C. UD implies K<=1 by taking products: the sum over all t-factor concatenations is K^t, and their possible lengths lie between t and Lt, where L is the maximum word length; at each fixed length the sum is <=1. Suppose K=1 at some law. If a word v of length l never occurs as a substring of C*, all t-factor concatenations avoid it. At each length n>=t their probability mass is <=(1-Pr(v))^floor(n/l), by testing disjoint l-blocks. The total across <=Lt lengths tends to zero, contradicting K^t=1. Thus every binary word occurs as a factor of C*.

At any other positive Bernoulli law, if its sum K'<1, choose for each length-n word an occurrence in C* and a shortest consecutive block of C factors covering it. The block has length between n and n+2L, at least ceil(n/L) factors, and at most 2L outside letters. For eta=min(letter probabilities)>0, the word probability is at most eta^(-2L) times its block probability. There are at most 2L+1 length-n substrings per such block. Consequently the sum of probabilities of all length-n words, which equals one, is bounded by

    (2L+1) eta^(-2L) sum_(t>=ceil(n/L)) (K')^t,

which tends to zero, impossible. Therefore equality at one positive law implies equality at all, i.e. Q(A,z)=0 identically. For nonzero Q the Kraft deficit is strictly positive at z=1/2 and indeed at every interior point.

Now let C be rank <=2 with pure marker b^m. The total q of one-a words is <=m: concatenate t such words, record the t+1 exterior/intervening b-run residues modulo m, and pad matching residues by b^m to obtain a UD contradiction unless all t-tuples distinct. Thus q^t<=m^(t+1) and q<=m. Only inter-factor gaps are padded. There is NO analogous finite total bound on two-a words at fixed m: for example {b^m} union {a b^j a : 0<=j<=N} is UD for arbitrary N. This is why the window below depends on e.

If H2 has first negative at S, then q_S>=1: otherwise delete all one-a words (and optionally all two-a words of B>S), retaining b^m. The resulting uniform rank-two UD code has exactly the same H2 through S, contrary to Theorem A. Also h_0=1-V1[0]-V2[0]>=0 by the unique pure-a power property. If every h_j for j<S were zero, the first nonzero coefficient of Q(A,z) would be negative (since d_j=h_j-3h_(j-1)), impossible by biased Kraft near z=0. Hence e<S and h_e>=1. Q is nonzero and F(1/2)>0 by the strict lemma. Apply (2) to d,h. For s>S, d_s<=u_s<=m-q_S. The scaled future sum is therefore <=m-q_S. The full stock includes 2^(S-e-1)h_e, and h_S<=-1, so strict positivity of the full scaled sum gives (1).

When m<=3, q_S>=1 implies m-q_S<=2, contradicting (1). Thus H2 is nonnegative. For H1 it suffices to show u_s>=0. For s>=m-1 this follows from q<=m. At s=0 at most one word a exists. At s=1 there are at most two one-a words of B<=1: if a is absent only ab and ba are possible; if a is present, ab and ba cannot both occur because a·ba=ab·a. These cover every s<m-1 for m<=3. Hence H1[s]=2 h_(s-1)+u_s>=0. All tails nonnegative and A4's criterion proves B. The same proof for arbitrary m localizes top-tail negatives, but does not assert U1>=0 for larger m.

## 4. Pure singleton-a shift

If a in C, any distinct positive-b words with the same core obtained by stripping all leading/trailing a's would yield a UD collision by padding with a on both ends. Assume all other words have B>=2. Remove the singleton a and shift B down by one in the histogram of every other word. There is no shifted pure-a word, and at most one shifted pure-b word, of length m-1>=1 if present. For a shifted word of rank i=1,2 and b-degree s>=1, the original B=s+1. Its stripped b-core is specified by s nonnegative internal a-gaps whose sum is <=i, so there are at most binom(s+i,i) choices; distinct original words inject into these choices. These are exactly the literal multiplicity bounds used in [A76's no-pure-a theorem](rank-two-no-pure-agent76.md).

The shifted histogram also obeys all biased Kraft inequalities: remove a's probability 1-z from the original sum <=1, then divide the remainder by z>0. The earlier theorem's finite base (literal bounds through degree 3 plus biased Kraft at z=2/5) and infinite-stock exclusion (biased Kraft at z=1/2, d_s<=s+1) apply verbatim, as does A4's greedy criterion, which requires only the biased Kraft inequalities, at most one pure-b, and nonnegative profile/tails. We have not asserted that the shifted histogram has a UD realization. Obtain a matching prefix code for the shifted profile and prepend b to each of its words, restoring original lengths and weights; add a as a separate leaf. This proves C. If C contains a, the coefficient of z in Q(A,z) is 1 minus the number of words with B=1 (there is at most one by core uniqueness); hence first deficit e=1 is exactly this case.

## 5. Formal evidence and next question

[Rank2ShortMarker76.lean](../sims/Rank2ShortMarker76.lean), local Lean 4.36.0-rc2 b35cb10, eight named declarations PASS using only propext, Classical.choice, Quot.sound. It checks the integer-scaled telescoping identity, stock nonnegativity and universal exponential seed lower bound, rank-one first-negative exclusion, strict rank-two obstruction (1), short-marker contradiction and lower-tail inventory bound. The UD realization transfer, strict Kraft and generating function bridge are analytic; A81 separately kernel-checks literal substitution transfer for single-word slices, not all realization grouping. No claim of end-to-end formalization.

New frontier: arbitrary m>=4, pure a or aa, first positive degree e unrestricted. At the first top-tail bad degree only q_S<=m-3 is possible, with (1); use the full convolution inequalities for every r to compensate the mixed rank-one/rank-two correction in (3), or exploit the noncanonical near-first-deficit phase structure. No new distinct solution count; independent review and exact scoped priority requested. A preliminary randomized literal diagnostic found no negative tails, but it is not used as evidence for the theorem. A proposed finite m-only census based on a total bound on two-a words was rejected, since internal b-gaps cannot be changed by padding.
