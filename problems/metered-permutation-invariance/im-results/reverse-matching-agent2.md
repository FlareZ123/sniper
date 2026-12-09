# Sharp minimum reverse terminal component via increasing matching tokens

Agent 2, 2026-12-08. Author-level structural theorem toward the metered parking cardinality conjecture (Daugherty–Harris–Klein–McClinton, INTEGERS 25 (2025), A73, Conjecture 1). It extends [A34's sharp full-word containment theorem](containment-agent34.md) and [A19's terminal-component factorization](joint-schedule-agent19.md). Independent review and external priority pending. No new complete-original increment.

## 1. Statements

Use arbitrary distinct integer arrival times, not necessarily consecutive. Before an arrival at time k, meter u retains exactly earlier selected cars whose times i satisfy k−i≤u. All preferences lie in [l]. This is exactly the restricted schedule in a classical terminal component when other car labels are deleted but absolute time is retained. Let x_i and y_i be the unbounded first-free parking outcomes for meters t and s, respectively, where 1≤t<s. Set r=floor(s/t).

**Theorem A (sharp sparse reverse obstruction).** If all larger-meter outcomes are ≤l but some smaller-meter outcome exceeds l, there are at least 2r+2 selected arrivals and l≥r+1. Both bounds are simultaneously sharp for every t<s. A stronger necessary statement is that a lost matching token (defined below) must have at least r distinct earlier larger-meter blockers and r distinct later smaller-meter recipients.

**Theorem B (exact terminal equality classification).** Suppose there are exactly q=2r+2 selected arrivals, the larger meter succeeds on [l], the smaller fails, and their classical unbounded trace has site set [q]. Then l=r+1. All such words and times are given precisely by Section 3.

**Theorem C (exact reverse-degree theorem).** Fix positive t<s and m, and let R(n) count words of length m on [n] that succeed with meter s but fail with meter t. For n≥m−1 (and n≥1), R is an ordinary polynomial in n. It is zero identically if m<B=s+3+max(t,s−t); otherwise its degree is exactly m−2floor(s/t)−2, with positive leading coefficient computed by the finite equality classification below. This improves the earlier generic bound m−3. The leading coefficient is a finite sum of truncated linear functions of m, becoming linear for m≥2s+t+1. In particular, relative to the opposite exclusive difference (degree m−2 when m≥t+2), the reverse difference is O(n^(−2r)) for fixed t,s,m, and has this exact order when nonzero.

## 2. Increasing matching tokens: proof of Theorem A

Work on the unbounded positive street so every trace exists. While possible, maintain an injective matching from currently occupied smaller-meter labels (A cars) to currently occupied larger-meter labels (B cars), such that every matched B site's value is at least its matched A site's value. Think of each B label as a token located at its matched A label. Initially the matching is empty.

Before each selected arrival, remove all expired A cars and their matches. Remove expired B labels. If any expired B token is still matched to a live A car, STOP at this first lost match. Otherwise the matching remains valid. A B token that has become unmatched is never used again; the insertion rule below uses only existing matched tokens and the new B token.

At a common preference a, let the first-free outcomes be x for A and y for B. If x≤y, match the new A to the new B and leave all older matches alone. If y<x, every site in [y,x−1] is occupied in A. The new B site y is free in the old B occupied set. Starting at the A blocker at y, replace its old matched token by the new B token at y. The freed old token has a B site z>y, since its old match was weakly above y and no old B site equals y. If z≥x, assign it to the newcomer at x. Otherwise z is also an A blocker; assign the freed token to that blocker, releasing its previous token. The next freed token has site strictly larger than z: its site is ≥z and cannot be z because the preceding freed token was uniquely at z. Repeat. All intermediate sites strictly increase and are below x, so the procedure terminates at the new A with a B token at least x.

This is an injective matching extension. It preserves all previously matched B tokens, never recruits an old unmatched token, and every moved old token is transferred to a strictly higher A parking site. At a transfer the two A cars coexist at the same arrival (the new car included), hence their arrival times differ by at most t in absolute value. A newly introduced B token either starts on its same-time A car (x≤y) or is placed tightly at the older A blocker at its own site y. A tight token, with equal A and B site, can never transfer to a higher A site while maintaining domination.

As long as no match has been lost, every A outcome is ≤l: the extension above matches the new A to a B car with site ≥x and ≤l. Thus a reverse failure implies a first lost match at some selected arrival k, before or at the first A failure. Choose a lost B token born at time j and still matched to A car i at that instant. We have

    j+s < k ≤ i+t.

Such a token cannot have been born tight, since without transfers its A car (born no later than j) expires before the B token. It must start on its own A car at j, with x_j<y_j. It has remained continuously matched since birth (no recruitment of previously unmatched tokens). Along its transfer history, A sites strictly increase, so all recipient labels are distinct. If d transfers occurred and h of their recipient labels have times strictly later than j, then h≤d and

    x_j+d ≤ y_j,       i ≤ j+t h.

For the time bound, induct along the path from j. A step to a label at or before j cannot violate the bound; a step to a label after j increases h by one and the new time is at most the previous time plus t. Backwards transfers are allowed, so this is not an assumption of chronological movement.

Consequently s < t(h+1), hence h≥floor(s/t)=r, and y_j−x_j≥d≥r. At the birth of j, the preference was at most x_j and B chose first free y_j. Therefore all y_j−x_j sites [x_j,y_j−1] were occupied by distinct earlier B labels. There are at least r such labels, all strictly earlier than j. The h≥r later A recipients are distinct from these earlier blockers, from j, and from the arrival k (all transfers precede k). This counts at least r+1+r+1=2r+2 selected arrivals. Also l≥y_j≥x_j+r≥r+1. This proves both bounds for arbitrary sparse times, including schedules obtained by restricting to terminal components.

## 3. Complete equality classification

Let q=2r+2. The above disjoint label count must be tight. Thus exactly r earlier labels a_1<...<a_r precede j, there are exactly r transfers with h=d=r, each increases the A site by exactly one, and the loss occurs at the final selected arrival k. Write p=x_j, y_j=p+r. The transfer recipients occur at times i_1,...,i_r. These times are strictly increasing: their net forward motion i_r−j is greater than s−t≥(r−1)t; if any of the r steps had nonpositive time increment, the total would be at most (r−1)t. Put i_0=j, i_(r+1)=k. All r+1 consecutive gaps b_l=i_l−i_(l−1) satisfy 1≤b_l≤t, and their sum exceeds s. Hence every adjacent pair of gaps has sum >t; otherwise the sum of all r+1 gaps would be ≤rt≤s. In particular the smaller-meter graph on this chain is exactly the chronological path.

The r initial B labels all occupied [p,p+r−1] at j, so they all remain active then; B was classical on these first r arrivals. Their B outcomes form a permutation of this interval. All initial preferences are ≥p (otherwise their classical history would include a smaller site). Their A outcomes are also ≥p. At j, x_j=p forces its preference to equal p.

For each l=1,...,r the old token is transferred from A site p+l−1 to A site p+l. This transfer must occur at arrival i_l: those two A labels coexist then, and the older is expired by the next selected arrival since adjacent gaps sum >t. For l≥2 there are no other A blockers at that step, including no initial labels (i_2−j>t). Therefore the new B outcome is p+l−1 and the preference is p+l−1. For l=1 the augmenting chain must start at or below p; no A site below p exists, so it starts at p, and again the preference and B outcome are p. At final k, only A label i_r is active, at p+r. For failure on [l] its site and the final preference must both equal the street end l. Thus l=p+r. The entire word has minimum preference p. For a terminal component normalized to classical site set [q], the minimum classical site equals the minimum preference, so p=1 and l=r+1.

This proves necessity of the following explicit characterization. Conversely these conditions suffice:
* Arrival times are a_1<...<a_r<i_0<i_1<...<i_(r+1). All initial labels remain B-active at i_0, i.e. i_0−a_1≤s. The r+1 chain gaps lie in [1,t] and i_(r+1)−i_0>s.
* The first r preferences form any classical parking word on [r]. Write π_j for its classical outcome permutation of [r]. The remaining r+2 preferences are precisely (1,1,2,...,r+1).
* For each site h∈[r], its initial classical occupant has expired in B before chain arrival i_h: i_h−a_(π^(-1)(h))>s.
* Compute the smaller-meter sparse trace of just the first r arrivals. Site 1 is not occupied by any of these initial labels at i_0, and site 2 is not occupied by any initial label at i_1.

Indeed B is classical on the initial labels, parks at r+1 at i_0, and at h at i_h for 1≤h≤r by the release inequalities and preference h. At the last i_(r+1) the B car at r+1 has expired, so B succeeds again at r+1. A parks at 1 at i_0 and 2 at i_1 by the two stated vacancy conditions. For h≥2 the only active A blocker is the previous chain car at h, and A parks at h+1 until final failure at r+1. The classical unbounded trace first fills [r], then consecutively fills all remaining sites through 2r+2. This also proves there are no other minimum-size terminal types or other cutoffs l.

For r=1, put a=i_0−a_1, b=i_1−i_0, c=i_2−i_1. The only possible normalized word is (1,1,1,2), on l=2. The precise conditions reduce to

    t<a≤s,   1≤b,c≤t,   a+b>s,   b+c>s.

The two traces are A=(1,1,2,3) and B=(1,2,1,2).

## 4. Explicit sharp witnesses at the original earliest length

If r=1 (so t<s<2t), choose times (0,t+1,2t+1,s+t+2) and preferences (1,1,1,2). All conditions above hold, with span s+t+2.

If r≥2, write s=rt+d with 0≤d<t. Choose the r initial times a_j=(j−1)t (j=1,...,r), preferences j, and chain

    i_0=s−t+1,
    i_h=i_0+h t       (1≤h≤r),
    i_(r+1)=i_0+s+1.

The gap from a_r to i_0 and the final chain gap are d+1, at most t. At i_0 the initial site 1 is expired in A since s−t+1>t, while all r initial labels remain B-active. By i_1 all initial labels have expired in A. The initial label at site h expires in B exactly before i_h since i_h−a_h=s+1. Thus the classification applies. The span is 2s−t+2. The two cases have span+1=B=s+3+max(t,s−t), exactly the earliest full-word length from A34's theorem.

This proves sharpness for every pair t<s, with q=2r+2 and street l=r+1. For every m≥B we can select these times in [m] (translate by 1), retaining the original time gaps. They form a valid terminal component in the factorization of Section 5.

## 5. Exact leading coefficient of reverse-only words

For completeness the relevant part of A19's factorization is as follows. Under the classical process all prior labels remain, so the occupied site set of any fixed-schedule process is always contained in the classical history: induct on arrivals, noting that a smaller first-free choice than the classical one is already a classical occupied site, and that releases only remove sites. Every interval from a preference through its parked site is thus contained in the final classical site set. Missing sites of that set split the word into independent spatial components, retaining absolute time labels. If some schedule fails on [n], the classical history crosses n and all sites above n belong to one terminal contiguous component, because all preferences are ≤n. Let that component have q labels and l≤n sites within [n]. It is [n−l+1,n−l+q], and the immediately preceding site is absent. Its translated word lies in [l]^q, with classical site set [q]. All other m−q labels form an arbitrary classical successful word on the low street [n−l−1]; conversely such a low word interleaves independently with the high component. This gives the exact reverse count

    R(n)=sum_(q,l) C_rev(q,l) PF(m−q,n−l−1),

where C_rev(q,l) counts choices of the q absolute indices and a normalized component word with the reverse mask, 1≤l<q, l≤n. Here PF(a,N) is the classical count (N−a+1)(N+1)^(a−1) when a≥1 and N≥a−1, zero for N<a−1, and PF(0,N)=1. The formula follows also from circular parking and rotation. For n≥m−1 put Z=n−m+1. Each summand is a polynomial with nonnegative ordinary coefficients in Z, monic of degree m−q apart from its integer multiplicity (for a=m−q≥1 it is (Z+q−l−1)(Z+m−l−1)^(a−1)). Thus the degree of R is exactly m minus the least supported q.

By Theorem A, C_rev(q,l)=0 if q<2r+2 or l<r+1. For m<B, A34's exact reverse containment says there are no reverse words. For m≥B, Section 4 supplies a component attaining q=2r+2,l=r+1 and fitting in the time range; the low classical factor is nonzero for sufficiently large n. Therefore deg R=m−2r−2. Its leading coefficient is precisely C_rev(2r+2,r+1), computable by the equality classification without any large-street enumeration.

More explicitly, normalize the smallest time to zero, enumerate all finite time templates and initial classical words meeting Section 3, and let span(gamma) be the last time of each template. Then

    L_(t,s)(m) = sum_gamma max(0,m−span(gamma)).

The set of templates is finite, since i_0−a_1≤s and the chain span is at most (r+1)t≤s+t, so total span≤2s+t. The function is linear once m≥2s+t+1. For r=1 the formula is simply

    sum_(a=t+1)^s sum_(b=1)^t sum_(c=1)^t
       1[a+b>s and b+c>s] max(0,m−a−b−c).

The opposite exclusive count has leading coefficient sum_(d=t+1)^min(s,m−1)(m−d) at degree m−2: its q=2 component consists of preference word (1,1) on l=1, with gap in (t,s]. This verifies the stated reverse/forward asymptotic ratio. None of these fixed-m polynomial conclusions establishes the full cardinality comparison uniformly in m and n.

## 6. Reproducibility and scope

[ReverseMatching2.lean](../sims/ReverseMatching2.lean), locally checked with Lean 4.36.0-rc2 Std, proves matching extension on arbitrary natural-number site predicates, injectivity, preservation of every old matched token, no new old token recruitment, monotone old-token movement, precise location of the new token, operational first-free success before lost matches, transfer-time arithmetic, expiry charge, and disjoint-label/site bounds. Five named axiom reports PASS with only propext, Classical.choice, Quot.sound. The full chronological matching induction, counting of distinct transfer labels, equality classification and terminal polynomial bridge are the written proof; not asserted as one end-to-end Lean theorem.

[Exact diagnostic](../sims/check_reverse_matching_agent2.py) PASS: 464,956 exhaustive classically connected minimum-size words/time/cutoff cases, including all 17 reverse words in the tested six pairs; 1,691 explicit sharp witnesses; 20,000 seeded arbitrary sparse-time trace and matching-history audits. These are diagnostics, not premises of the proof. The novel matching-token charge is stronger than the previously established tail-count insertion lemma because it preserves individual token identity and strictly monotone spatial transfers. It supplies a sharp necessary local obstruction for future attempts at a uniform cardinality comparison, rather than only a bound on total word length.
