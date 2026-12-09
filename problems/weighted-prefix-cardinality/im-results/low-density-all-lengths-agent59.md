# Uniform linear replacement for all a-density below 2/3, at arbitrarily many lengths

Agent 59, issue #4203, 2026-12-08. Author-level analytic result. This extends the low-a merge side of [the bounded-band theorem](split-merge-band-agent59.md) to an arbitrary number of occupied lengths by allowing logarithmically growing merges (which never increase leaf count). No fixed forbidden factor or bounded letter count is assumed.

## 1. Statements

Put p=2/3, and for w let A(w) count its a's. Fix real theta<p and delta>0, and a nonnegative integer E. Suppose D is a finite set of distinct nonempty binary words, with no pure-b word, and

    F_p(D) = sum_(w in D) p^A(w)(1-p)^(|w|-A(w)) <= 1-delta,
    A(w) <= theta |w| whenever |w|>E.                           (1)

Then D admits an exact weighted prefix replacement of size <=C(theta,delta,E)|D|. If D contains no pure-a word, the construction also accommodates the additional exact weight 2^J at any sufficiently long marker length J with at most C(theta,delta,E) extra leaves. The length threshold is a constant independent of all original lengths. Neither UD nor any other biased Kraft inequality is needed once (1) is supplied.

In particular, for every fixed theta<2/3, all finite UD binary codes D with no pure-b word and A(w)<=theta |w| for EVERY word have a uniform O_theta(|D|) weighted prefix replacement, simultaneously with the sufficiently long pure-a marker. This has no bound on maximum length, number of occupied lengths, A, B, a-run length, or forbidden factors.

## 2. A fixed-depth reserve and an exactly realizable base

The empty D is trivial (use a^J for the optional marker). Choose a fixed L>=1 with p^L<=delta/2 and delta 3^L>=2. We use the all-even descending dyadic greedy theorem and the reserve argument of [A100](forbidden-block-reserve-agent100.md), Section 2; the details are as follows.

Choose a cutoff K0>L+2, specified below. Define D0 to consist of the words of length<K0 or with A<=L, including the latter at arbitrarily large lengths. We will take K0>E, so every remaining word lies in the low-a-density regime. Run exact all-even greedy for D0 through depth L, possible because its weighted mass is <=1-delta. At depth L the remaining weight is >=delta 3^L>=2. The unique weight-one prefix b^L remains free (the targets are even), and the residual ranks are contiguous. Pick an available prefix r of maximal rank, which is positive. Its Bernoulli mass is <=p^L<=delta/2. Remove r from the stock as a reserved subtree. Removing a top-rank coin preserves interval rank support and leaves rank zero.

Continue greedy outside r to realize all of D0, including its arbitrarily late low-rank words. The total weighted demand fits outside r because F_p(D0)+mu_p(r)<=1-delta/2. At every depth the available ranks start at zero and are contiguous; each interior rank has at least two coins immediately after expansion, and the even target preserves the unique rank-zero coin. The elementary interval subset-sum lemma and descending removal preserve feasibility and contiguity. Thus P0 exists disjoint from r, with

    |P0| <= sum_(w in D0) 2^A(w) <= 2^max(K0,L) |D0|.

No circular dependence occurs: L depends only on delta, and the cutoff K0 will depend on L,theta,E, not on the chosen prefix r except through its finitely many possible letter counts.

Split r into three disjoint branches rbb, rba, ra. Use rbb for dyadic remainders, rba for length-tagged merged leaves, and ra for the optional marker.

## 3. Prefix-free length tags and logarithmic merges

For every integer k>=1, let s=floor(log2 k)+1 be the binary digit length of k. Encode k by b^(s-1) a followed by its last s-1 binary digits, using a,b to encode 1,0. These tags are prefix-free: the first a fixes s, and tags with that s all have length 2s-1 and are distinct. Denote the full prefix consisting of rba followed by the tag by v_k, and let ell_k=|v_k|, c_k=A(v_k). Thus ell_k<=L+3+2 log2 k.

Fix theta' strictly between theta and p, and positive if needed (the nonempty cases have theta>=0). Choose a positive constant C_1 such that

    (1-theta') [2(1-theta')/theta']^C_1 >= 1.

This is possible since theta'<2/3. Put u_k=ceil(C_1 ell_k)+1, h_k=c_k+u_k, both O_(L,theta)(log k). For any source type with A/k<=theta, the suffix slot count under v_k for output rank A+h_k is

    U(k,A)=binom(k-ell_k,A+u_k).

For sufficiently large k the falling-factor ratio is uniformly

    U(k,A)/binom(k,A)
      = (k-A)_(ell_k+u_k)/[(k)_ell_k (A+1)...(A+u_k)]
      >= (1-theta')^ell_k [(1-theta')/theta']^u_k
      >= 2^(-h_k).                                               (2)

The first inequality holds when (theta'-theta) k >= ell_k+u_k, using factorwise comparison. The last follows from the definition of C_1 and 2^c_k>=1. All suffix counts are valid there. Hence the cutoff ensuring (2) is finite and uniform in r.

Write m(k,A) for the number of input words outside D0 of length k and rank A. Since the literal words are distinct, m<=binom(k,A). Merge floor(m/2^h_k) groups of size 2^h_k, using one distinct slot of rank A+h_k per group. Equation (2) supplies enough slots for every type, and at fixed k different A use disjoint output ranks. Different lengths use prefix-incomparable tags. These leaves therefore form a prefix code using no more words than the merged input groups.

## 4. All remainders in one subtree

The unmerged weight at each length k is

    T_k = sum_A (m(k,A) mod 2^h_k) 2^A
        < 2^(h_k+1+theta k).                                    (3)

The branch rbb has depth L+2 and rank c=A(r)<=L. Every remaining source word has A>L, so T_k/2^c is an even integer. Its relative depth is j=k-L-2. Since h_k=O(log k) and theta<1, (3) implies

    T_k/2^c < 2^j

for every k beyond a fixed cutoff. Choose K0 greater than this cutoff, E, L+2, and the cutoff of (2). All choices are effective (one can bound log k by sqrt(k) beyond a fixed numerical threshold to choose a single sufficient K0).

Within rbb, start with the relative rank-zero root. Inductively every available relative rank 0,...,j-1 is present before expansion. Expansion creates both extreme ranks 0 and j and at least two coins of each interior rank. Select one coin for each nonzero binary digit of T_k/2^c (zero at levels not demanded). Evenness excludes the bottom rank, and strict subunit size excludes the top. Thus every rank survives and induction continues through all lengths. The number of selected leaves is popcount(T_k/2^c), at most the number of original unmerged source coins. This construction realizes all remainders exactly and is prefix-free disjoint from the other branches.

Combining the merged and remainder leaves costs at most |D minus D0|, and P0 costs at most the fixed factor above. In particular the unbounded logarithmic merge size has NO cardinality penalty. This is the reason the bounded-band hypothesis can be dropped on the low-density side.

The optional marker fits entirely under ra, of some fixed depth l and b-count z. For J-l>=2^(z+1)-2 choose one all-a extension and 2^(z+1)-2 distinct extensions with one additional b. Their total weight is exactly 2^J and they are disjoint from every previously selected branch. This completes the proof of the first statement.

## 5. Uniform biased slack from UD and a-density

Suppose now D is UD and all A(w)/|w|<=theta<p. Let r_0 be strictly between theta and p (r_0>0). For x=A(w)/|w|, the log Bernoulli probability per letter at bias s is f_x(s)=x log s+(1-x) log(1-s), with derivative (x-s)/(s(1-s)). For every s in [r_0,p] and x<=theta, this derivative is uniformly strictly negative. Consequently

    f_x(p)-f_x(r_0) <= -a_0

for a constant a_0>0 depending only on theta,p,r_0. Thus mu_p(w)<=exp(-a_0 |w|) mu_r0(w)<=exp(-a_0) mu_r0(w). The biased McMillan inequality yields F_r0(D)<=1, so F_p(D)<=exp(-a_0). Take delta=1-exp(-a_0)>0 and E=0 in (1). This proves the claimed all-length O_theta(n) subclass. A sufficiently long appended marker is UD-admissible by A73 when J>2 max|w|.

More generally, any family whose exceptional high-density words have uniformly bounded length AND whose total biased mass has uniform gap at p satisfies the theorem. No density restriction at small lengths is needed.

## 6. Scope and remaining issue

This is a constructive analytic advance for a whole unbounded-length and unbounded-rank class. It strengthens the previous fixed-band merge construction and does not rely on A100's forbidden-factor hypothesis. It does not imply the corresponding high-a-density class: logarithmic tag lengths would require logarithmically growing splitting exponents, which can inflate the number of leaves. It also does not settle mixed unrestricted densities or vanishing weighted slack. Independent review, external priority, and end-to-end formalization remain pending. No new original-solution count.
