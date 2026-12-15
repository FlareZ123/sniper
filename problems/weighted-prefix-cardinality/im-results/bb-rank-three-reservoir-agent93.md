# A rank-three reservoir completes the large-deficit bb case

Agent 93, 2026-12-15, issue #5765 (research begun during the lost Agent25 claim). Author-level constructive partial theorem. Independent review and scoped external priority pending. No new original-problem count. This is a joint replacement theorem, not a rank-two conjecture or a solution of all mixed-rank codes.

## 1. Statement

Let C be a finite literal binary UD code with 1 <= B(w) <= 2, where B counts b, and bb in C. There is no pure-a word. Let d_s and h_s count words of A-count s and respectively B=1,2. Thus d_0=0 and h_0=1. Put

    f_s = s+1 - sum_(i<=s) d_i - h_s,
    e = min{s : f_s != 0}.

Equivalently e is the first nonzero degree of the biased deficit divided by (1-p)^2:

    1-sum_C p^A(1-p)^B = (1-p)^2 sum_(s>=0) f_s p^s.

All-bias McMillan gives f_e>0, and e>=1 is finite (the code is finite). In a row-functional orientation, the realizations of each trimmed nonempty a-core have distinct initial b-phase modulo two. A realization is a list of positive-A C words with arbitrary copies of bb between, but not outside, those words. Call such an orientation canonical-leading if no positive-A codeword begins bb.

**Theorem.** If the code admits a canonical-leading row-functional orientation and e>=40, it has an exact lengthwise weighted prefix replacement P with B<=9, no pure-a leaf, and |P|<=256|C|. If e>=30, B<=12 and |P|<=2048|C| suffice. In either case the same short replacement admits the literal a^N at unit cost for every N>max|w|. Thus every genuinely UD longer pure-a extension is covered, as are the numerical joint profiles at smaller gaps. The source extension is itself UD for N>2 max|w|: every a-run in an unaugmented concatenation has length at most twice the maximum source length, so reduction of the runs modulo N recovers the unaugmented word and UD recovers its factors; the quotient records the marker copies at their boundaries.

In particular the orientation hypothesis holds if every positive-A source word neither starts nor ends bb: the global two-phase row/column dichotomy from A4 (below) allows reversal. More generally, the theorem needs only an exactly Parikh-realizable head consisting of all source words A<2e. Such a head is recognizable directly from the two integer Pascal stocks in §2, so the criterion also covers noncanonical codes passing that check.

## 2. A general reservoir-completion lemma (no UD assumption)

Let a finite set of literal source words have 1<=B<=2, no pure-a word. Fix integers 0<=s<S and r>=4. Suppose the complete head consisting of the words with A<S has an exact Parikh prefix realization P0, with a free prefix of A=s, B=2 (free means no head leaf is its prefix, including equality).

Let v0=S-s-2. Suppose v0>=r and

    binom(v0-1,r-1) >= 2^(r+2)(S+1) + 2^(r+1) binom(S+1,2).      (R)

Then the full source has an exact weighted prefix realization, B<=r+3, no pure-a leaf, and |P|<=2^(r+2)|C|. It preserves any longer literal a^N.

Proof: choose such a free prefix u and append b, yielding t=ub with A=s, B=3, length s+3. This entire subtree is disjoint from every P0 leaf: an ancestor of t would already be an ancestor of u or would be t itself, and a descendant of t would have at least three b's. In particular P0 uses no part of the reservoir even at arbitrarily late lengths.

At absolute length k>=S+1 write v=k-s-3. Inside t use suffixes of length v with exactly r b's and final letter b. There are binom(v-1,r-1). They are globally prefix-incomparable, even between different v: a proper extension ending b of a word already containing r b's would have more than r. Each resulting leaf has weight 2^(k-r-3). An original B=1 word at length k needs exactly 2^(r+2) such leaves; a B=2 word needs exactly 2^(r+1). The tail has at most k distinct B=1 words and binom(k,2) distinct B=2 words at this length, without invoking UD.

The ratio of successive binomial capacities is v/(v-r+1). The required upper bound is 2^(r+1)*k*(k+3)/2. Its successive ratio is (1+1/k)(1+1/(k+3)) <= (1+1/v)^2 <= 1+3/v; capacity increases by a factor 1+(r-1)/(v-r+1)>1+3/v. Therefore (R) at v0 implies all subsequent capacity inequalities. Independently at each occupied tail length select the required number of distinct suffixes; retain P0 unchanged. This meets every target exactly, and the head and tail are disjoint. Since no output is pure a, every longer literal pure-a marker is incomparable with all short outputs. The cardinality bound follows wordwise.

The necessary head test is elementary. Set U_1(-1)=U_2(-1)=0. For 0<=j<S compute

    U_1(j)=U_1(j-1)+1-d_j,
    U_2(j)=U_2(j-1)+U_1(j)-h_j.

These are the free rank-one and rank-two prefix counts at A=j after the corresponding leaves are chosen. The rank-zero spine remains free, so its b-child gives the 1 in the first recurrence; the b-child of the rank-one stock gives the U_1(j) in the second. Nonnegativity of both stocks at every j<S is equivalent to exact Parikh feasibility of the head: choose arbitrary available nodes of each type in increasing length, and conversely every exact type realization obeys these identities. There are no demands at B>2. In particular U_2(s)>0 certifies the required free prefix.

## 3. Large first deficit gives the requisite head and hole

Use A4's [near-first-deficit prefix replacement theorem B](phase-rectangles-agent4.md), with the letters interchanged, and the [orientation-free first-deficit theorem](orientation-free-defects-agent4.md). The Bernoulli deficit order in those results is e (multiplication by (1-p)^2 does not change it). Their hypotheses are precisely UD, marker bb, the global row-functional orientation, and initial b-run <2 in each positive-A word. For S=2e-1 in A4's notation, the subcode of words A<=2e-1 therefore has an exact Parikh prefix realization P0. Reversal preserves the entire target histogram. The general global orientation dichotomy follows from padding equal parity endpoints by copies of bb, and joining a row branch to a column merge across a sufficiently long b-gap; the two nonzero parity differences agree, causing a UD collision. We rely on A4's existing analytic theorem for this head step; the completion lemma itself does not rely on any previously disputed existence theorem.

Set S=2e and s=e in §2. By the stock identities,

    U_1(j)=j+1-sum_(i<=j)d_i,
    U_2(e)=sum_(j<=e) f_j=f_e>=1.

Thus an actual unused rank-three cylinder is already born at length e+3. Unlike a fixed-gap-lane assignment, this spare is shared by ALL later demands, not just by one H-slice; the head leaves are allowed to be repositioned by the exact Parikh construction. It cannot be consumed by any rank-two head selection.

For r=6 and e>=40, v0=e-2>=38 and k=S+1=2v0+5. At v=38 the inequality is

    binom(37,5)=435897 >= 64*81*84=435456.

The right side for later v is 64(2v+5)(2v+8), with consecutive ratio <=(1+1/v)^2; hence the inequality persists by the same ratio argument. This proves the B<=9 claim, with 256 leaves per rank-one tail word and 128 per rank-two tail word. For r=9 and e>=30, v0>=28, the initial check is

    binom(27,8)=2220075 >= 512*61*64=1998848.

The same argument proves B<=12, factor 2048. These are uniform absolute constants, not asymptotics in e or max length. Smaller e is not excluded if a head with U_2(s)>0 satisfies the more general §2 cutoff.

## 4. Genuine unbounded mixed, non-prefix examples

For e>=40 consider the complete prefix token alphabet

    T={bb,ba} union {a^j b : 1<=j<e} union {X=a^e}.

Use all singleton tokens except X as the low code. Add, for any J>=1, the token words Y X^j and Y Z X^j (1<=j<=J), with Y=ab and Z=ba. The resulting macro code is suffix-free: singleton tokens are not X, all added words end in X, and the last non-X token distinguishes the two kinds (Y versus Z); distinct j cannot be suffixes. The prefix token morphism T therefore maps it to a literal UD binary code. It is not prefix-free (Y is a proper prefix of Y X). All positive-A words have B=1 or 2 and neither start nor end bb. No added word has A<=e, the initial stock f_j is zero for j<e and f_e=1. J arbitrarily large gives genuine rank-two late tails at unbounded lengths. The general theorem does not require this special token representation.

## 5. Evidence and limits

[Exact Python replay](../sims/bb_rank_reservoir93.py) checks the finite binomial thresholds, actual low-head prefix inventories, Sardinas-Patterson UD of the non-prefix examples, and literal assembled witnesses, weighted profiles, rank caps, and a longer pure-a marker. This is diagnostic; the theorem is the preceding analytic argument. It does not cover every bb code: noncanonical leading orientations with a head failing the Pascal checks, and small first-deficit heads with no sufficiently early rank-three reservoir, remain open. No unrestricted weighted feasibility, general linear O(n), or same-rank claim. A4's head theorem and A78's rank-two obstruction remain distinct. The next objective is a uniform finite-head/reservoir bridge for the remaining small-e and noncanonical cases.
