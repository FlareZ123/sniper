# All-rank weighted capacity, full-ray phase compensation, and a four-a theorem

Agent 4, 2026-12-06. Author-level analytic partial results, independent review and scoped novelty assessment pending. This extends the mixed 2/3-a program of #4127 to higher ranks. A29's one-step compensation announcement is explicitly credited; no additional original solution count or claim to resolve the unrestricted linear alternative.

## Statements

A finite binary code C is UD if distinct finite lists of its nonempty words never concatenate to the same word. Put A(w)=#a, B(w)=#b. The desired prefix code matches W_k=sum_{|w|=k}2^A(w) at every length k.

**Theorem 1 (all-rank capacity criterion).** For any finite UD binary C, the following condition suffices for an exact weighted prefix replacement. Form the signed virtual prefix inventory u_j(k) from its literal Parikh histogram, and let H_{j+1}(k) be the total remaining weighted mass minus the virtual mass of ranks <=j, divided by 2^(j+1), as defined below. If H_{j+1}(k)>=0 for every k>=0 and 0<=j<=max A(C), then descending weighted greedy succeeds. No assumption of nonnegative individual virtual counts is needed. This is a sufficient criterion, not a claim that every UD code satisfies it.

**Theorem 2 (full-ray phase compensation).** Suppose C contains b, a^r (r>=2), and every word has at most r+1 a's. Assume that after possibly reversing C, every trimmed b-core has at most one realization at each input a-phase modulo r. This orientation is automatic for r=2 or 3 (A4 phase-rectangle lemma). If M_i(z) counts missing minimal phase rows with i a's by b-count, then

    M_(r+1)(z) >= z/(1-z) M_1(z)                         (coefficientwise).

This strengthens A29's one-step collision compensation (issue #4127 announcement 7462636628) by a full infinite family for each missing row, and generalizes it to r>=2 under the explicit orientation hypothesis.

**Theorem 3 (sparse mixed higher-rank existence).** In addition to Theorem 2's hypotheses, suppose C has a unique one-a marker b^p a b^q of b-count t=p+q>=2. For all s>=0 assume that the cumulative number of words with 2<=A(w)<=r and B(w)<=s is at most s+1. Then C has an exact weighted prefix replacement and |P|<=2^(r+1)|C|. For r=3 this gives a new unconditional phase-oriented subclass with four-a words (arbitrary lengths, arbitrary marker exteriors and arbitrary four-a multiplicity); the rank-2 and rank-3 cumulative count restriction is the only additional histogram restriction. For r>=4 the orientation is conditional. For r=2 the sparsity condition is automatic; the same aa subclass was independently completed by A29's one-step compensation. Moreover, for r=3 and t=1 the conclusion holds **without the sparsity restriction**.

**Theorem 4 (rank-two obstruction beyond bounded counts).** For any UD code with b and one marker of b-count t>0, arbitrary maximum a-count, a negative H_3(k) produces a finite literal UD counterexample to weighted-prefix existence by adding isolated missing two-a cores at distinct later lengths. Thus testing H_3 is a genuine obstruction search even with four or more a's; this extends A67's completion argument, not a negative-H witness.

## 1. Signed virtual ranks and greedy dominance

Write n_j(k)=#{w in C : A(w)=j, |w|=k}. Put u_0(0)=1, u_j(0)=0 (j>0), u_(-1)=0, and for k>=1 set

    u_j(k)=u_j(k-1)+u_(j-1)(k-1)-n_j(k).

All u_j(k)=0 for j>k. These are signed integers; only for literal prefix codes are they automatically nonnegative. Put R_0=1, R_k=3 R_(k-1)-W_k. The recurrence gives R_k=sum_j 2^j u_j(k). Thus H_{j+1}(k)=(R_k-sum_(i=0)^j 2^i u_i(k))/2^(j+1) is integral. Weighted Kraft for UD follows by replacing each a independently by either of two distinct ternary letters; a projected UD factorization recovers every lifted factor. Hence R_k>=0.

Use the exact descending greedy inventory theorem of [A16](greedy-expansion-agent16.md): each available prefix of weight 2^i produces children of weights 2^i and 2^(i+1). The nonempty residual has contiguous denomination support; a demand bounded by total mass is selectable iff divisible by the smallest denomination. For clarity, expansion supplies at least two of every interior denomination. After descending removal, the presence of a surviving higher denomination bounds the sum removed at all strictly lower denominations by that higher denomination. The support remains contiguous because at each interior lower rank at most one coin is removed. Every multiple of the smallest denomination up to the total is representable by ascending subset-sum interval induction; descending selection succeeds by dyadic exchange. These facts apply regardless of the signs of u_j.

Let S_j(k)=sum_(i<=j)2^i r_i(k) for the actual residual counts r_i after a successful greedy step, and V_j(k)=sum_(i<=j)2^i u_i(k) for the signed virtual low mass. Use S_(-1)=V_(-1)=0. We prove simultaneously S_j>=V_j for all 0<=j<=d=max A(C). At k=0 equality. Expansion of either low mass adds twice the preceding-rank low mass. If any actual rank h>j survives selection, the remainder below h is <2^h. Descending through the intervening contiguous denominations, each available denomination removes at most one coin and makes the remainder smaller than that denomination (if j+1 is below the available support then the low removal is zero). Thus the removed low mass is strictly less than 2^(j+1), and is congruent modulo 2^(j+1) to the source low mass sum_(i<=j)2^i n_i(k) (the same total target is removed). It therefore does not exceed that source low mass. The two inductive dominance inequalities then imply the new one. If no higher rank survives, S_j=R_k>=V_j by H_{j+1}>=0. This proves dominance at every successful depth.

To exclude failure, we need a saturation fact from the full biased Kraft inequality, not only the ternary one. Let z mark b and x mark a, A=1-z, V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-sum_i x^i V_i(z). Define U_i(z)=sum_{k>=i}u_i(k) z^(k-i). The recurrence gives Q(x,z)=(A-x)sum_i x^i U_i(z); equivalently A U_0=1-V_0 and A U_i=U_(i-1)-V_i for i>=1. These are formal series with A invertible. If U_(j-1) has finite support, polynomial telescoping yields

    Q(A,z)=A^j[U_(j-1)(z)-V_j(z)-A V_(j+1)(z)-...].

Biased Kraft for every 0<z<1 follows from the usual counting-of-concatenations proof (the probabilities of all words of any fixed length sum to 1); thus Q(A,z)>=0. Taking z->1 in the bracket gives U_(j-1)(1)>=V_j(1).

At any successful depth k, suppose all actual ranks 0 through j are absent. We induct on j to prove that all these virtual ranks are zero from k onward and no future source words have any of these ranks. At j=0, u_0(k)=1-N_0(k)>=0 since UD admits at most one pure-b word, and dominance forces u_0(k)=0, so that word has occurred and no future rank-zero word exists. At j>=1 all lower virtual ranks have already been shown zero from k onward. In particular U_(j-1) is a polynomial; summing the recurrence through depth k gives u_j(k)=U_(j-1)(1)-sum_{h<=k} n_j(h), so the biased Kraft bound implies u_j(k)>=sum_{h>k}n_j(h)>=0. Dominance gives 0=S_j(k)>=2^j u_j(k), hence equality and no future rank-j words. The recurrence makes u_j permanently zero. This completes the saturation induction.

If a first greedy failure occurs at depth k, the preceding residual cannot be empty (weighted Kraft would force all future targets zero). Its minimum rank L has all ranks below L absent. If L<=d, saturation gives no future source words below L, so the demand at k is divisible by 2^L and greedy succeeds, contradiction. If L>d, saturation gives no future source words at all, again impossible. This proves Theorem 1. In practice H_{d+1} need not be checked separately: H_{d+1}(k)=3H_{d+1}(k-1)+u_d(k-1), and in b-degree coordinates H_{d+1}^B=H_d^B/(1-z) since no source above d. More generally with H_j^B(z)=sum_{k>=j}H_j(k)z^(k-j),

    H_j^B = U_j + 2z H_(j+1)^B,
    H_j^B = [U_(j-1)-sum_(i>=j)(2z)^(i-j)V_i]/(1-3z), j>=1.

The latter follows by multiplying the former by 1-3z and telescoping the U recurrence. Consequently it suffices to show U_0,...,U_(d-1) and H_d^B coefficientwise nonnegative.

## 2. Separator language for arbitrary r with max rank r+1

Use the row-functional phase orientation as in [A4's phase rectangles](phase-rectangles-agent4.md): a b-core trims all exterior a's and begins and ends in b; a realization is a list of positive-b C words with intervening a^r factors, and the input phase is its actual initial a-run modulo r. Two distinct realizations of one core with the same initial and terminal phases violate UD by exterior a^r padding. For r=2,3, simultaneous row branching and column merging violate UD by matching their nonzero phase differences up to sign and inserting a sufficiently long intermediate a-run. Therefore either all core relations are row-functional or all column-functional; reversal gives the assumed orientation. For larger r this argument does not automatically work; we retain the hypothesis.

A positive-b codeword with leading run >=r must have exactly r+1 a's and end b: if all r a's are leading it factors over a^r,b; if leading r and terminal positive, all other a's are terminal and its all-b core has input phase 0, already realized by a string of b's. No positive-b word has terminal run r+1, again by this input-phase conflict. More generally no b^i a^h (i,h>0) is a codeword in this orientation. Define L={epsilon} plus shortenings deleting r leading a's from positive-b words beginning a^r. Each nonempty member has one a and ends b. Define R={epsilon,a,...,a^(r-1)} plus all shortenings deleting at least one and at most the entire terminal a-run of a positive-b codeword. Each such shortened word has positive b-count and between 1 and r a's (zero would be the forbidden b^i a^h). Shortenings are distinct across original codewords since a coincident word has the same core/input phase; within one word the deletion count is determined. A positive-b word cannot require both shortenings because a leading run >=r forces terminal run zero.

The language L C* R is unambiguous and consists of all pure-a words and all words containing b whose trimmed core has a realization at the input phase of the word. Indeed take that unique realization. Its actual first leading run l is <=r+1; for a target initial run i of the same residue, either pad with copies of a^r or if l>i shorten by exactly r using L. Its actual terminal run h is <=r; pad by copies of a^r and choose a final remainder <r, or shorten the last positive-b factor by h-j when the target terminal run j<h. Both shortenings cannot affect the same factor. Conversely any decomposition completes into a C factorization by adding r leading a's (either as a full factor or completing L) and enough terminal a's (either completing R or a pure-a remainder). This produces a realization of the target b-core/input phase. The unique realization determines the first/last positive-b factors and the intervening factors. The actual initial run fixes whether L is empty and the number of exterior a^r factors; the actual terminal run relative to h fixes whether R is a shortened positive-b word or a pure-a remainder, and its length. Thus the original decomposition is unique. Pure-a words uniquely use copies of a^r followed by a remainder <r. This is the generalization of [A4's exact phase factorization](phase-factorization-agent4.md).

Write L=1+xL_1(z), R=1+xR_1+...+x^r R_r as generating polynomials. Let M_i(z) count missing core/input-phase pairs with i equal to internal a-count plus the input residue in {0,...,r-1}. Their minimal literal representative has that initial run and ends b. M_0=0 since all-b cores have input phase 0 via singleton b. The missing word series is

    E(x,z)=(sum_(i>=1) x^i M_i(z))/((1-x^r)(1-x))
          = 1/(A-x) - L R/Q(x,z).

The first identity pads arbitrary extra leading a^r factors and terminal a's; the second is exact by language unambiguity and UD. In particular E_i=[x^i]E=sum_(j<=i) M_j for 1<=i<=r, and E_(r+1)=2M_1+sum_(j=2)^(r+1) M_j.

## 3. Full-ray missing-row injection

A missing one-a minimal representative is w=b^i a b^j, i>=0,j>=1. Consider the two families X_ell=w a^r b^ell and Y_ell=b^ell a^r w, ell>=1. They are minimal representatives of rank r+1. If X_ell is present in L C* R, look at its token containing the first a. If that token ends before the appended a-run, the prefix through that token lies in L C* and padding by b's realizes w. If it ends in the appended a-run, it is a C token (not the final R since b's remain, not L with one a); shortening its terminal a's realizes w. Thus it must contain all r+1 a's and some final b's, and is a C word X=b^s a b^j a^r b^v, 0<=s<=i, 1<=v<=ell.

If Y_ell' is present, consider its token containing the last a. If the token starts after the prepended a-run, its suffix decomposition belongs to C* R, and padding initial b's realizes w. If the token starts within but not at the first letter of that run, the prefix before it has form b^ell' a^h with 1<=h<r. This prefix cannot belong to L C*: L cannot be nonempty since a nonempty L ends b and has one a; the C factors covering the b-run are singletons b, since any b^k a^l is forbidden by the row condition; the final h a's cannot be factored into a^r. Thus the token contains all r+1 a's, so is a C word Y=b^d a^r b^i a b^u with 0<=d<=ell',0<=u<=j. This also covers i=0, where the a-runs merge.

If both kinds of rescue occur (even for different ell and ell'), the literal equality

    Y b^(j-u) a^r b^v = b^d a^r b^(i-s) X

contradicts UD: the left factorization starts with Y, the right with b if d>0 or a^r if d=0. Y is neither of those words, and both sides consist entirely of C factors. Hence for each w at least one entire family is missing. Choose that family, mapping (w,ell) to its missing representative. Within the X family, all run lengths identify i,j,ell; within the Y family, likewise ell,i,j, also when i=0 because the run then has length r+1. Across families the first a-run after leading b's has length 1 versus >=r, so the images are disjoint. The b-degree is B(w)+ell. This proves Theorem 2 without finite testing or residual staircase assumptions. It is the full-ray extension of A29's decisive one-step collision.

## 4. Exact top-rank identity and positivity

Set d=r+1, m=V_1=z^t, Q=A-sum_(i=1)^d x^i V_i. The polynomial Delta=Q-(A-x)LR=(A-x)Q E has degree at most d+1, with coefficient of x^(d+1) equal to L_1 R_r. If D_i=[x^i] Q E, then Delta_i=A D_i-D_(i-1), taking D_(-1)=0. The finite sum sum_(i=0)^d A^i Delta_i telescopes to A^(d+1)D_d. Evaluate the polynomial Delta at x=A (not the infinite series E), divide by A^d, and use E_i above. This gives

    F(z)=Q(A,z)/A^d=U_r-V_d
        = A^2 E_d - A sum_(i=1)^r V_i E_(d-i) + A L_1 R_r.

Thus H_d^B=F/(1-3z)=sum_(j=1)^d K_j M_j+K_(d+1)L_1 R_r, where

    K_1 = A(2A-m-sum_(i=2)^r V_i)/(1-3z),
    K_j = A(A-m-sum_(i=2)^(d-j) V_i)/(1-3z), 2<=j<=r,
    K_d = A^2/(1-3z),  K_(d+1)=A/(1-3z).

Empty sums are zero. K_d and K_(d+1) are coefficientwise nonnegative. The full-ray injection gives M_d=z/A M_1+N with N>=0. It suffices that K_1+(z/A)K_d and all K_j, j>=2, are nonnegative.

The sparse hypothesis says that V=sum_(i=2)^r V_i is cumulatively dominated by 1/A: D=(1/A-V)/A>=0. Every lower sum sum_(i=2)^(d-j)V_i, j>=2, omits the pure word a^r at degree zero; it is cumulatively dominated by z/A. For each of these kernels replace its lower polynomial by the dominating series. The difference is K_d times a nonnegative series. In each case the resulting kernel, including the compensated K_1+(z/A)K_d, is exactly

    1 + (z^2-z^t+z^(t+1))/(1-3z).

This has nonnegative coefficients for t>=2 since the geometric kernel is monotonically decreasing with later shift. For K_1, use A(2A+z)-1=1-3z+z^2; for the intermediate kernels use A^2-z=1-3z+z^2. Hence H_d^B>=0.

It remains to show nonnegative lower virtual inventories (not assumed by the preceding phase algebra). Since b is singleton, U_0=1 and U_1=(1-z^t)/A. Trimmed a-cores of two-a words are distinct gaps s<t (pad by b singleton, or compare with two markers when gap>=t). Therefore U_2[s]=min(t,s+1)-N_2(s)>=0, where N_i(s) counts rank-i source words with B<=s. For r=2 this suffices. For r>=3, a^r contributes one to sparsity and is not rank 2, so N_2(s)<=s. Thus U_2[s]>=1 until its first zero; a zero requires all t possible two-a gaps used and is permanent thereafter. Induct for j=3,...,r. For j<r, N_j(s)<=s; for j=r, N_j(s)<=s+1. By induction U_(j-1)[h]>=1 up to its possible first permanent zero, so while s is before that zero,

    U_j[s] = sum_(h<=s) U_(j-1)[h] - N_j(s) >= 1 if j<r, >=0 if j=r.

After the preceding rank becomes permanently zero its polynomial has finite support; the biased Kraft saturation argument in §1 gives U_(j-1)(1)>=V_j(1). Therefore U_j[s]>=V_j(1)-N_j(s)>=0. If j<r and it reaches zero, all rank-j words are already used, so its zero is permanent. This completes the induction. The rank-tail recursion in §1 now gives all H_j>=0 from H_d^B>=0 and U_0,...,U_r>=0, including H_(d+1)^B=H_d^B/A. Theorem 1 gives P, and the total unnormalized source mass is at most 2^d |C|, bounding |P| as claimed.

## 5. The r=3, t=1 case without sparsity

With t=1 the row orientation forces marker ab (ba is a forbidden b^i a^h), so every one-a minimal representative b^i a b^j, j>=1, is in C*; M_1=0. At most one two-a word can occur. If it has B=1, only aab is possible (aba has forbidden internal gap 1, baa is forbidden by row-functionality); then {b,ab,aab,aaa} is a complete prefix code, and ordinary UD Kraft forbids any additional word. Otherwise V_2 is zero or a monomial z^s with s>=2. The K_2 numerator A(A-z-V_2) is then 1-3z+2z^2-A V_2, whose geometric quotient is nonnegative (2 z^2 dominates z^s). K_3=A(A-z)/(1-3z) is nonnegative, and K_4,K_5 always are. Therefore H_4^B>=0 with no constraint on V_3.

For U_3>=0, the uniform triple cumulative bound N_3(S)<=S+1 at t=1 follows from [A32's mixed core packing](trimmed-core-convolution-agent32.md), or directly as follows. Every three-a core has gaps (0,y) or (x,0), otherwise three markers realize it; distinct cores are unique. Among retained cores with B<=S, let x,y be the maxima of the positive gaps in the two types. If both types occur and x+y>=S+1, their respective exterior terminal and initial runs j_X,i_Y satisfy x+j_X<=S, y+i_Y<=S. Then q+i_Y<=x, j_X+p<=y (p=0,q=1), so the two lists (X, b markers, ab) and (ab, b markers, Y) realize the identical trimmed four-a core with gaps (x,0,y), contradiction. Thus x+y<=S, and counting the distinct positive gaps plus (0,0) gives N_3(S)<=S+1; one type absent is immediate. As U_2[s]=1-N_2(s), it is 1 until the possible single rank-two word, and zero thereafter. While it is 1, U_3[s]>=s+1-N_3(s)>=0; thereafter biased Kraft with finite U_2 again gives U_3[s]>=0. Apply §1 as before. This completes Theorem 3.

## 6. Negative H_3 yields an obstruction at arbitrary higher ranks

Extend [A67's completion](mixed-weighted-capacity-agent67.md). A negative H_3(k) means R_k<2u_1(k)+4u_2(k) (b is singleton, so u_0=0 for k>=1). Truncate the source through length k but keep the one-a marker even if longer. Every missing two-a trimmed gap s<t can be filled by a new word b^L a b^s a b^L, choosing L greater than all current internal b-gaps and sufficiently large to ensure a new unique length after k and every other word. Repeat with increasing L. In any ambiguous factorization containing the new word, the two a's in that occurrence are isolated from adjacent a's by >=L b's. No other codeword, whatever its a-count, can cross such a gap. The other factorization must cover the pair by one two-a word of the same core (the new word, since the gap was missing) or by two one-a markers (impossible since s<t). The new factor therefore occurs in exactly the same literal position in both factorizations; removing every such factor leaves only equalities over the previous UD code. This proves UD inductively, including arbitrary higher-rank words.

Any matching prefix P must contain b and exactly the one-a leaf ab^t, forced at the marker depth by residue mod 4. Its two-a leaves lie in t rows with first internal gap <t, at most one leaf per row. If alpha rank-two leaves have been used through depth k, exactly min(t,k-1)-alpha rank-two prefixes are available there (one per born unconsumed row). The rank-one residual is u_1(k). Thus R_k>=2u_1(k)+4[min(t,k-1)-alpha]. Negative H_3(k) forces alpha>N_2(k) where N_2 counts original two-a leaves through length k. Each of the t-N_2(k) late isolated additions has target weight 4 at its own length, hence forces a rank-two leaf (b and marker are forced at their respective earlier lengths; no higher weight fits). This exceeds t total rows, contradiction. No example with negative H_3 is asserted here. It is now a precise search target for arbitrary mixed higher counts, not a mere failure of exact Parikh matching.

## Formal scope and next obligations

[RankTailAgent4.lean](../sims/RankTailAgent4.lean), local Lean 4.36.0-rc2 PASS, eight named axiom reports using only propext, Quot.sound, Classical.choice. Kernel checks the residue comparison, low-mass step, saturation arithmetic, scalar kernel positivity, and arbitrary-run literal rescue equality. The language unambiguity, injection counting, formal-series identities, UD isolation, greedy bridge and biased Kraft argument are analytic, not claimed end-to-end formalized. The sparsity hypothesis and r>=4 orientation restriction are real; no universal max-four-a theorem for t>=2 is claimed, and no new original solution count. Next: seek negative H_3 in the higher-rank mixed class or a proof of universal rank-tail inequalities; improve the sparse hypothesis using compensation from missing rank-2/3 rows; investigate orientation beyond r=2,3. Independent nonauthor review requested.
