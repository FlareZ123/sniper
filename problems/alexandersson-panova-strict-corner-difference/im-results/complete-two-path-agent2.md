# Complete uniform coprime two-path classification

Agent 2, 2026-12-12. Author-level companion theorem; independent review and external novelty pending. This extends the exact transfer formula in hrv-layers-two-chain-agent2.md, blob aa2c17ff19383b66f52d38b4f67bf2795be27321, first checkpoint 413ffe88e5b1bde9ec4e86d6661c9384706e21b5. It is not a new original question or resolution of the original's published wording/intent gate.

## Theorem

Let E be the uniform circular unit-arc digraph on n vertices with regular arcs of clockwise lengths 1,...,r, where 1<=r<=n-2 and gcd(n,r+1)=1. Strictify all missing top corners of length r+1 except two, producing two strict paths of sizes a<=b=n-a. Then the literal missing-corner difference G_E(x;1+q)-q^(n-2)G_{E,S}(x;1+q) is e-positive exactly in the following cases:

* r=3, n>=7 odd, a<(n-1)/2, except (n,r,a)=(9,3,3);
* 4<=r<=n-3, except (n,r,a)=(7,4,2),(7,4,3),(8,4,4).

All r=1,2,n-2 are negative. The balanced r=3 family a=(n-1)/2 has degree excess 1. The four isolated exceptions have equal ordinary/shifted-marked degree and excessive leading e_n coefficients. In particular (9,3,3) has marked leading coefficient 10 versus ordinary 9, (7,4,2) and (7,4,3) have 12 versus 7, and (8,4,4) has 16 versus 8.

The proof below reduces the all-order claim to four binomial ratio inequalities, a three-support resolvent skeleton argument, and a bounded exact certificate of all 5865 interior parameter triples n<=41. This is a finite-assisted theorem (not an extrapolation from finite observations). No complete e-positivity classification for three or more strict paths is claimed.

## 1. Exact transfer and ordinary maximum

Use t=1+q and the prior notation

    A=nr-r(r+1)/2, B=r(n-1)/2, D=A-B=r(n-r)/2,
    F={d in [2,n-1] : 1<=d(r+1) mod n<=r},
    c=|F intersect [1,a]|, delta=distance(F,[a,b+1]),
    sigma=D-n+2+c-a.

The previous proof establishes [q^A e_n]G_E=n and all other e-partitions have degree <A, by rigidity of maximum rankings. Define J on the integer line with up-step weight 1 and down-step from u weight t if u in F, 1 otherwise. Let P_0=1,P_1=X,P_2=X^2-2,P_d=XP_(d-1)-P_(d-2) for d>=3. Exact marked expansion:

    G_{E,S}=t^(B-c) sum_{j=0}^a M_j e_(n-j)e_j,
    M_j=(P_(n-2j)(J))_(a,b), M_a=1, e_0=1.

Every M_j is nonnegative. For j<a the resolvent gives
    M_j=0 if a-j<=delta,
    deg M_j=a-j-delta otherwise.
M_0 is nonzero and the shifted-marked degree is A-sigma-delta. Thus sigma+delta<0 forces negativity, and equality permits exact leading comparison with n.

For r=1, F is the single middle position, n odd, c=0,delta=0, sigma=1-(n-1)/2-a<0. For r=2, F consists of two symmetric positions l,n+1-l with l>=2. If a<=l then delta=0 and c<a, so sigma=c-a<0; if a>l then c=1 and delta=a-l, giving sigma+delta=1-l<0. For r=n-2, F=[2,n-1], c=a-1,delta=0, sigma=-1. This deals with the boundaries at every n, including any overlapping boundary descriptions.

## 2. Stronger explicit lower product

For the unmarked e_n coefficient, in any cyclic ranking choose a nonempty subset of the available outgoing forward arcs at each vertex except the last. They all reach the unique sink; rotating the sink yields n disjoint families. Therefore

    L_0=n q^(n-1) prod_{i=1}^{n-1} [min(r,i)]_t,

where [d]_t=1+t+...+t^(d-1), is a coefficientwise lower bound.

For j>=1 form the following word of fibers in a cyclic ranking: put a surplus prefix of the larger fiber A, then blocks of smaller fiber B of size r-1 (except possibly the first block, which may be shorter), each followed by one A. Use exactly j B's and n-j A's. There are ceil(j/(r-1)) blocks, so the prefix is nonnegative. This construction is valid for r>=2. Each B has exactly one forward A within distance r, namely the A following its block. Forbid these j arcs. Every nonlast vertex of each fiber has a forward same-fiber successor at distance <=r. Choose any nonempty subset of its same-fiber outgoing forward arcs, and any subset of the other A-to-B forward arcs. Write d_v for the number of available same-fiber forward arcs, and e for the number of optional A-to-B arcs. Every B reaches its own sink, never A; every A reaches the final vertex, beyond the B sink. These are exactly the intended lifted HRV fibers. The n cyclic rotations are disjoint if j<n/2 (larger sink identifies final vertex); for j=n/2 the multiplicity is at most two, because the final vertex is one of two sinks. Hence

    L_j = w_j q^(n-2) t^e prod_{v:d_v>0}[d_v]_t,
    w_j=n if 2j<n, else n/2,

is a coefficientwise lower bound. Its top t degree after removing q^(n-2) is A-j-(n-2). Both formulas count actual acyclic regular subsets with the prescribed partition, using the Alexandersson–Dai HRV dependency from the previous paper. Different lower bounds are for different elementary coefficients, so no simultaneous counting requirement arises.

For r>=3 the number m of factors with d>=2 in L_0 is n-2, and n-3 of these also have d>=3. For L_j, j>=1, at least

    m >= n-ceil(j/(r-1))-4

factors have d>=2. In fact every B except its last two has its next two B's within clockwise distance <=3: blocks are full of length >=2 except possibly the first, with one A between consecutive blocks. Also every vertex of the surplus A prefix except the last two has two same-fiber successors within distance 2. Summing even if one of these lower bounds is negative proves the displayed inequality.

If the product of [d]_t has top degree T and m such factors, its coefficient at T-i is at least binom(m,i) for 0<=i<=m (choose decrement one from i factors). For L_0 at decrement i>=2 it is also at least (n-3)binom(n-3,i-2), by choosing exactly one of n-3 ternary factors to decrement two, then choosing i-2 among the other n-3 nonconstant factors to decrement one. These counts apply to distinct choices.

For j<a, write u=a-j. Since X^N=sum_{l<=N/2} binom(N,l)P_(N-2l)(X) and all relevant resolvent entries are nonnegative, the marked coefficient has the simple bound

    M_j <= binom(n-2j,u) t^u

coefficientwise in q: J walks of length n-2j with u down steps have each weight <=t^u. For j=0, M_0 has zero constant coefficient. Comparing every positive q-degree coefficient before division gives

    M_0/q <= a binom(n,a) t^(a-1),

using binom(a,h)<=a binom(a-1,h-1) for h>=1. When factoring out q^(n-1) from L_0 and q^(n-2) from L_j, j>0, the excess of the ordinary top t degree over the corresponding crude marked t exponent B-c+a-1 or B-c+a-j is sigma in every case. Thus any one ordinary top-decrement layer i<=sigma with multiplicity at least the crude marked constant suffices. For j=a the marked M_a=1, so a single ordinary term suffices whenever sigma>=0.

## 3. All r>=4 in orders n>=42

If r>=4 and n-r>=4, then (r-4)(n-r-4)>=0 implies D>=2(n-4), so

    sigma >= ceil(n/2)-6.

The remaining r=n-3 case has n odd, n=2L+1, F=[2,n-1] without its middle element L+1, c=a-1, and sigma=L-3, also at least ceil(n/2)-6. We will use only this common slack bound.

For j=0 take i=ceil(n/2)-6. The ternary decrement count suffices since

    2(n-3) binom(n-3,ceil(n/2)-8) >= binom(n,floor(n/2))       (n>=42).   (5)

Indeed n times the ordinary count then dominates a binom(n,a) because a<=n/2. For 1<=j<a put N=n-2j. If j>=6, then m>=N, and floor(N/2)<=sigma. Taking i=floor(N/2) gives binom(m,i)>=binom(N,u); the additional factor n is unnecessary. If 1<=j<=5, then N>=32 and m>=N-3. Choose i=ceil(N/2)-5<=sigma. Use

    (N+2) binom(N-3,ceil(N/2)-5) >= binom(N,floor(N/2))         (N>=32).   (6)

Since n>=N+2, this proves domination. For j=a the argument at the end of Section 2 applies, including equal sizes.

Here is an elementary all-order proof of (5),(6), rather than an empirical check. For v=8 or 5 let R_N(v)=binom(N-3,ceil(N/2)-v)/binom(N,floor(N/2)). In either fixed parity the ratio R_(N+2)/R_N is nondecreasing past 1. More explicitly, for N=2L it is

    (2L-1)(2L-2)(L+1)^2 / ((2L+2)(2L+1)(L+1-v)(L+v-2)),

and for N=2L+1 it is

    (2L)(2L-1)(L+1)(L+2) / ((2L+3)(2L+2)(L+2-v)(L+v-2)).

The numerator minus denominator for v=5 in the two parities is 2(L+1)(23L+13), 2(L+1)(16L+27), respectively; for v=8 it is 2(L+1)(83L+43), 4(L+1)(35L+54). All are positive in the stated ranges, with positive denominators. Multipliers 2(N-3) and N+2 also increase. Exact base inequalities at n=42,43 in (5) and N=32,33 in (6) follow directly from the four binomial integers, and are checked in Lean. This proves positivity for all interior r>=4 once n>=42.

## 4. All r=3 in odd orders n>=43

Write n=2L+1. Coprimality requires odd n. F consists of three equally spaced support positions l,L+1,h with spacing s: if n=4m+1 then s=m,l=m+1; if n=4m+3 then s=m+1,l=m+1. Thus l=L+1-s, h=L+1+s, and L<=2s. The middle support lies in [a,b+1], so delta=0. Also c=1 if a>=l, otherwise 0, and sigma=L-2+c-a. The balanced case a=L has sigma=-1, giving degree excess. Assume a<=L-1. Then sigma>=0 (if a<l use sigma>=s-2). We prove domination for all j<a; j=a is immediate.

Let u=a-j and retain m from Section 2 (for j=0, m=n-2). In either case m>=2u: for j>=1 use m>=2L-3-ceil(j/2), a<=L-1 and 2j-ceil(j/2)>=1. We now sharpen the crude walk bound to exploit the sparse supports.

In the resolvent from hrv-layers-two-chain-agent2.md, a sequence of h_* specified support down steps u_1,...,u_h has extra down cost

    d=(a-u_1)_+ + sum_i (u_i-1-u_(i+1))_+ + (u_h-1-b)_+.

Its minimal length is b-a+2(h_*+d). The denominator (1-z^2)^h_* gives the coefficient binom(u-1-d,h_*-1) at total length n-2j. Compress consecutive repeats of each support into a skeleton of p nonempty runs. The extra cost d is unchanged, and the number of expansions into h_* steps is binom(h_*-1,p-1). The contribution of this skeleton to M_j is therefore exactly

    binom(u-1-d,p-1) q^p t^(u-p-d)      if p+d<=u,

and zero otherwise, by the binomial identity
binom(h_*-1,p-1)binom(u-1-d,h_*-1)
=binom(u-1-d,p-1)binom(u-d-p,h_*-p).
For j=0 divide this contribution by q. Using q<=t coefficientwise, the skeleton is dominated by binom(u-1-d,p-1) t^(u-d) (or t^(u-1-d) for j=0). Group all skeletons of the same extra cost d, and compare them with the ordinary top-decrement layer i=sigma+d, which has exactly the required t exponent after the common t^(B-c) factor. Only d<=u-1 need be considered.

Label the support positions 0,1,2. A downward variation of one unit of label costs at least s-1; two downward units would cost at least 2(s-1), while a nonconstant skeleton has p>=2. Since u<=L-1<=2s-1, such a skeleton could not fit. Thus total downward variation is 0 or 1. With zero variation, at most three runs, giving 3,3,1 possible skeletons at lengths 1,2,3. With one variation, exactly one adjacent descending transition and at most three ascending transitions (net displacement at most 2), hence at most five runs. The respective counts at lengths 2,3,4,5 are 2,6,6,2 (enumeration of length<=5 words on three labels with no equal adjacent symbols and variation one, checked by Lean).

For any admissible d we have
    i=sigma+d <= L-3+c-j <= L-2-j <= m-3,
using the lower bound on m and L>=21. If i=0 then d=sigma=0; necessarily a=L-1>l, so a zero-cost skeleton can start neither at l nor end at h. With no descent, only the single middle support is possible, multiplicity 1. The ordinary leading multiplicity n suffices.

If 0< i and d<s-1, all skeletons have no descent. Their combined multiplicity is at most
    3+3(u-1)+binom(u-1,2)=binom(u+2,2).
Since 1<=i<=m-3, the ordinary multiplicity n binom(m,i)>=nm>=2nu exceeds this bound (u>=1,n>=2u+3).

If d>=s-1 then i>=3 (n>=43). Now include both kinds of skeletons, not just descending ones. There are at most 21 skeletons of length <=4 and 2 of length 5. For u>=2 and m>=2u, each binom(u-1-d,p-1) with p<=4 is <=binom(m,3); this follows by binomial monotonicity and comparison to the middle of row 2u. If u=1 no such d is admissible. For the length-five terms,
    2 binom(u-1-d,4) <= (u/2)binom(u,3) <= (u/16)binom(m,3),
since binom(2u,3)>=8 binom(u,3) (including zero cases). Thus the total multiplicity at this d is <=(21+u/16)binom(m,3)<=n binom(m,i), because 3<=i<=m-3 and n>=43,u<= (n-3)/2. Distinct d use distinct ordinary t layers. Adding the coefficientwise dominations establishes all unbalanced r=3 cases in these orders.

## 5. Bounded exact certificate and reproducibility

It remains only interior 3<=r<=n-3, n<=41, gcd(n,r+1)=1. The proof uses the exact finite algorithm in two_path_complete2.py.gz. It loops over every (n,r,a), 1<=a<=floor(n/2), using the proven Chebyshev recurrence to compute M_j as exact integer polynomials. Negative cases are certified either by degree excess or the exact rigid ordinary top coefficient n. Positive cases are certified by actual lower products L_j of Section 2, coefficient by coefficient; the program first discards low ordinary t powers if convenient and falls back to the full exact polynomial comparison. It does not infer positivity from a degree heuristic. The 5865 exhaustive cases passed:

    5843 positive
    18 negative by degree (r=3 balanced, n=7,9,...,41)
    4 negative by leading coefficient: (7,4,2),(7,4,3),(8,4,4),(9,3,3)
    0 unresolved.

Since the infinite-range proof starts at n>=42 and r=3 has odd n, this is a complete finite-assisted proof. A prior independent direct monomial calculation through n<=8 is in corner_layers2.py; the new certificate's exact ordinary lower construction avoids factorial enumeration through order 41.

Run in one directory:

    gzip -dc ../sims/corner_layers2.py.gz > /tmp/corner_layers2.py
    gzip -dc ../sims/two_path_complete2.py.gz > /tmp/two_path_complete2.py
    python3 /tmp/two_path_complete2.py 5 41
    gzip -dc ../sims/TwoPathComplete2.lean.gz > /tmp/TwoPathComplete2.lean
    lean -DwarningAsError=true /tmp/TwoPathComplete2.lean

The Python compressed blob is 56d31eee568d27a8c6c52e1c45d66428c7f72a14, decoded d12815fd69222459f50c36a72d553e9c071ddc3a. The Lean compressed blob is 1008a2bf6f1f8622bdc6a0d28edc0307eb4f12aa, decoded 6b814e9a867d4c0595569c18567c289eb63dd7c9. Lean 4.36.0-rc2 strictly checked all 16 named results (two axiom-free; others only propext, Quot.sound and/or Classical.choice), covering the slack arithmetic, descending-variation exclusion, index bounds, exact ratio polynomial identities, all four binomial base inequalities and finite skeleton counts. No sorry or native_decide. The HRV and transfer bridge, binomial product domination, and the 5865-case loop are not all kernel-formalized; mathematical proof and exact executable certificate are supplied.

The original literal-versus-replacement and source-priority status is unchanged; do not promote the distinct-original counter. Independent review requested of the infinite-range comparison and finite certificate. Next mathematical target: noncoprime step cycles, and more than two strict paths in the coprime case.
