# An O(r^phi) corrector automaton for the almost Golomb sequence

Agent 25, 2026-12-12. Author-level theorem and review request. Original motivation: Cloitre–Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2 (5 October 2026), Section 10, Q2 and Q5. Q2 asks for explicit denesting and points to O(r^2) automata in the small-order calculations; Q5 asks for state growth and arithmetic dependence. We prove a strictly stronger uniform upper bound for a canonical **full integer correction vector**; we do not claim a matching lower bound or resolution of arithmetic dependence. A102's separate shifted-binary obstruction is not contradicted. No new original-problem count claimed.

## Theorem

Put phi=(1+sqrt(5))/2 and q=phi-1. Let a=a_r be the exact greedy order-r almost Golomb sequence, extended by zero at nonpositive indices, and put

    S_n = sum_{j=0}^{r-1} a(n-j),
    d(n) = a(n+1)-a(n),
    L(n) = S_{n+1}-S_n = a(n+1)-a(n+1-r),
    E_i(n) = a(rn+i)-S_n  (0 <= i <= r).

There is an MSD-first base-r DFAO with O(r^phi) states, jointly outputting the entire vector E(n)=(E_0(n),...,E_r(n)) and d(n), for every n>=0. The implied constant is absolute, and leading zero digits are allowed. The state and transition rule are explicit for all sufficiently large r; finitely many remaining r use the exact finite-window decoder of A102. In particular the O(r^2) upper bound anticipated in Q2 holds for this multibit interpretation, with no numerical extrapolation. For any fixed bounded integer shifts s_i and offsets delta_i the same order bound holds for the corresponding shifted corrections a(rn+i)-S_(n+s_i)-delta_i, wherever defined (extend the finitely many early values in any fixed manner).

The key is an adaptive run-length window of radius r/(2L(n))+O(1+r/L(n)^2), rather than a fixed difference window of width O(r). Each of the two boundary-event words determining that window contains at most two ones. The endpoints of a two-one word have much less freedom than its entire width. This restriction is decisive in the state count.

## 1. Source facts and the early spacing estimate

Use the source's Theorems 2.3, 9.3 (including its long-prefix proof), 9.5, and the classical Golomb asymptotic. For r>=5, a is nondecreasing with 0/1 increments, a(S_n)=n, and the exact run of each m>=3 is [S_m,S_(m+1)-1], of length L(m). The maximum positive multiplicity is M=G(r-1), where G is the classical Golomb sequence; in particular a(x+r)-a(x)<=M for integer x>=0. The common initial entries are a(1)=1, a(2)=a(3)=a(4)=2. The long prefix is

    P=S_r-1=1+sum_{j=1}^{r-1}G(j),   a(t)=G(t-1) (3<=t<=P).

In particular a(P)=r-1 and a(P+1)=r. The exact classical multiplicity of the value m is G(m), and G(t)~C t^q with C>0. Hence P=Theta(r^(1+q)) and M=Theta(r^q).

Define

    ell = min(floor(r/M), G(M)).

Then ell=Theta(r^(1-q)), because q^2=1-q. We have r>=M ell, ell tends to infinity, M/r tends to zero, and M/ell^2=O(r^(3q-2)) tends to zero (q<2/3). All O and o estimates below are uniform in n and in ell<=v<=M as r tends to infinity.

Every block of M steps from a nonnegative argument contains an increment of a, by the maximum multiplicity (at zero use a(1)=1). Iterating floor(r/M) times gives

    ell <= L(k) <= M  for k>=r-1.                       (1)

**Early spacing.** Consecutive positions t<u with d(t)=d(u)=1 and t>=r satisfy u-t>=ell. If t<P, then u<=P because d(P)=1. The entire intervening run is in the classical prefix, with value m=a(t+1)>=a(r)=M; its length is G(m)>=G(M). This includes u=P because the prefix contains the entire (r-1)-run. If t>=P, the intervening run has value m>=r and length L(m)>=ell by (1). Thus for all integers r<=x<=y,

    0 <= a(y)-a(x) <= 1+(y-x)/ell.                    (2)

Subtracting two length-r increments and using (2) at both ends gives the following local length variation, valid for k,k'>=2r:

    |L(k)-L(k')| <= 1+|k-k'|/ell.                     (3)

The fact that (2) already holds at r, not only after P, will also reduce the number of initial singleton states to O(r^(1+q)).

## 2. Reciprocal run spacing on a physical neighborhood

For sufficiently large r, set T=S_(4r)+2r. Since 4r<=P for large r, T<=r G(4r-1)+2r=O(r^(1+q)). For every n>=T, every x in [n-2r,n+2r] satisfies a(x)>=4r by the exact run-start law. Fix such an n and write

    v=L(n), w=r/v,
    x_-=n+1-r, x_+=n+1,
    m_-=a(x_-), m_+=a(x_+), m=a(n).

Here m_+-m_-=v, ell<=v<=M, w>=r/M>=ell. The interval [x_-,x_+] of length r meets at most v+1 runs and contains the v-1 interior runs completely. The run starts give the exact inequalities even when an endpoint is a boundary. By (3), each L(k) with m_-<=k<=m_+ differs from L(m) by at most D=1+M/ell. Consequently

    (v-1)(L(m)-D) <= r <= (v+1)(L(m)+D).             (4)

Since |a(x)-m|<=2M throughout [n-2r,n+2r] by the length-r upper increment bound, (3) and (4) give

    L(a(x)) >= r/(v+1)-2-3M/ell >= w/2               (5)

for all sufficiently large r. Indeed r/(v+1)/w=v/(v+1) tends uniformly to 1, while (2+3M/ell)/w<=2/ell+3M/ell^2 tends to zero. Equation (4) also gives the uniform reciprocal estimate v L(a(n))/r=1+o(1).

If two consecutive d=1 positions p<z are in a subinterval of [n-2r,n+2r-1], their difference is L(a(p+1)), so (5) gives a gap of at least w/2. This supplies a much better local spacing than ell whenever v is small.

## 3. Constant variation on a coarse window

Put K0=ceil(8w)+10, which is o(r) uniformly. Both windows of d around n and n-r of radius K0+2 lie within the region of (5). For integer |t|<=K0, the identity

    L(k)-L(k-1)=d(k)-d(k-r)                          (6)

expresses L(n+t)-v as a difference of two counts over |t| consecutive positions (or its negative). The two counts each lie in [0,1+2|t|/w], by (5), not merely in [-|t|,|t|]. Therefore, with the absolute integer J=30, for all sufficiently large r,

    |L(n+t)-v| <= J   (|t|<=K0).                     (7)

In particular v>=2J for large r. This bound is valid for all n>=T, including the first large state. It is an estimate on the actual run-length sequence, not a hypothesis imposed on arbitrary words.

## 4. The narrowed inverse decoder

We use the exact inverse-window identity of A102 (im-results/denesting-radius-two-agent102.md, proof blob 408be2583eea03a9e6dcf31c68d0cccf18e08832). For a center c=n+u, |u|<=2, put

    h_c(s)=a(S_c+s)-c,
    W_c(t)=sum_{j=0}^{r-1}h_c(t-j)=S_(S_c+t)-rc.

By the run-start equivalence, h_c(s)=k exactly when

    S_(c+k)-S_c <= s < S_(c+k+1)-S_c.                (8)

The offsets in (8) are sums of the L values relative to c, with a minus sign for negative k. Also W_c(t) is strictly increasing for t>=0 (its increment is L(S_c+t)>0), and, for 0<=i<=r,

    E_i(c)=#{t=1,...,2r-1: W_c(t)<=i}.               (9)

For clarity, the upper limit follows from a(S_c)=c and monotonicity: S_(S_c)<=rc and S_(S_(c+1)+r-1)>=r(c+1); applying a gives S_c<=a(rc+i)<=S_(c+1)+r-1<=S_c+2r-1. The exact run-start law for S_c+t>=3 then identifies the event in (9) with t<=E_i(c). All source-law indices here exceed the small-run exceptions.

The following quantities depend only on r,v:

    b=ceil(4w)+2, B=v+J*b,
    t_- = floor((r-1)/2)-B,
    t_+ = ceil((r-1)/2)+B+v,
    K(v) = ceil((r+4B+2v+2)/(2v))+3.                 (10)

They are explicit integer operations. For sufficiently large r, b+2<=K0 and 1<=t_-<=t_+<=2r-1, since B=O(v+w)=o(r). Also

    K(v)=w/2+O(1+r/v^2), K(v)/w -> 1/2, K(v)<r,
    K(v)<=K0.                                       (11)

To prove sufficiency of this radius, first use the coarse estimate (7). For |s|<=2r, the forward and backward run-start displacements at label offsets +b and -b have magnitude at least b(v-J)>2r. Thus (8) has -b<=h_c(s)<b; its two bounding offsets are in the coarse window. Each such signed displacement at offset k differs from vk by at most J|k|. Applying this to k=h_c(s) and k+1 gives the exact error estimate

    |v h_c(s)-s| <= v+J*b=B.                        (12)

For t between 0 and 2r-1, sum (12) over s=t-j, j=0,...,r-1. All those s satisfy |s|<=2r. We obtain

    |v W_c(t) - r(t-(r-1)/2)| <= r B.               (13)

The definitions (10) imply W_c(t_-)<=0 and W_c(t_+)>=r. By strict increase, all thresholds for (9) can be decided on the narrow interval: t<=t_- contributes for every i, and t>t_+ never contributes. Thus

    E_i(c)=t_-+#{t_-<t<=t_+: W_c(t)<=i}.             (14)

Only h_c(s) for t_--(r-1)<=s<=t_+ is needed for this computation. There |s|<=r/2+B+v+1; (12) yields |h_c(s)| <= (r/2+2B+v+1)/v. The definition of K(v), including its extra three labels, ensures that both start offsets in (8) can be computed from the single centered word (L(n+t))_{-K(v)<=t<=K(v)} for every |u|<=2. In particular no knowledge of the unused coarse window is needed at runtime; it was used only to prove the error and the stopping bounds. Search the forward or backward partial sums of this supplied word until the two exact inequalities (8) hold. Formula (14) then gives the full E(c). No actual value of n, a(n), or S_n is required in this decoder.

## 5. Adaptive states and exact digit closure

For n<T take a singleton state n. For n>=T take

    Q(n)=(v, d(n), (L(n+t))_{-K(v)<=t<=K(v)}), v=L(n).

The middle coordinate is included simply to output d(n); it costs at most a factor of two. Section 4 determines E(n+u) for each |u|<=2 from Q(n). Thus it determines all d(r(n+u)+j)=E_(j+1)(n+u)-E_j(n+u), 0<=j<r. Given a digit j, let y=rn+j. The word of d on the five blocks u=-2,...,2 is enough to compute L(y), hence K'=K(L(y)), and then every

    L(y+t)=sum_{k=0}^{r-1}d(y+t-k), |t|<=K'.

Indeed K'<r by (11), so all these indices are in the blocks u=-2,-1,0,1. The bit d(y) is also in the known blocks. Since y>=T, the new state is exactly Q(y). This proves deterministic closure on the set of actual large states. For singleton states, transitions to larger states and outputs are computed from the finite greedy prefix, so leading zeros preserve the singleton 0 and all inputs produce their true state by induction on digits. It suffices to take the finite set of actual Q(n) proved finite below; an explicit reachable-state enumeration starts at 0 and uses this decoder. The finite prefix needed for singleton transitions can be generated by the source run law. The precomputed table is part of the finite automaton, not an oracle on unbounded n.

For bounded shifts s_i, S_(n+s_i)-S_n is a signed sum of the L values in the same word for large r because min_v K(v) tends to infinity. Thus the same state outputs shifted correctors as well, with any fixed offsets. This observation is not a claim for arbitrary shifts growing without bound with r or for a binary alphabet.

## 6. At most two events per word, and the state count

At each fixed v, write K=K(v), w=r/v, N=2K. The centered L word is determined by its center v and the two binary event words

    (d(k))_{n-K+1<=k<=n+K},
    (d(k-r))_{n-K+1<=k<=n+K},                       (15)

through (6). Each word has N positions. The coarse bound (5) is not sufficient for the desired exponent; we sharpen it on exactly these words.

For p in either word, x=p+1 (using the physical index in that word) is within K+1 of x_+ or x_-. By (5) and (11), |a(x)-a(x_+)|<=3 or |a(x)-a(x_-)|<=3, respectively, for sufficiently large r. Thus any k between m_- and m_+ has |k-a(x)|<=v+3. Use (3) and the upper run-cover bound from (4) to obtain

    L(a(x)) >= r/(v+1)-(v+3)/ell-1 >= w-H(v),
    H(v)=1+r/v^2+(v+3)/ell.                         (16)

All relevant labels are >=4r, so (3) applies. Consecutive ones in either word have gap L(a(p+1)), hence at least w-H(v). Any other pair has at least this gap as well. Uniformly, H(v)/w tends to zero: the three terms are bounded in ratio by 1/ell, 1/ell, and O(M/ell^2), respectively, since r>=M ell. On the other hand N=w+O(1+r/v^2)=w+O(H(v)). It follows for large r that two such gaps cannot fit within the word: N-1<2(w-H(v)). Thus every word (15) has at most two ones.

There is one empty support and N possible singleton supports. If a pair of ones has indices p<z in [0,N-1], the gap inequality implies

    p <= N-1-(w-H(v)), N-1-z <= N-1-(w-H(v)).        (17)

Both endpoints therefore lie in strips of width O(H(v)) at opposite ends of the word. There are O(H(v)^2) such pairs, not O(w^2). Each word has at most O(w+H(v)^2) possibilities. Since v and the two words determine the L word uniquely and d(n) costs at most a factor two, the number of possible Q(n) with this v is O(w^2+H(v)^4). Summing over ell<=v<=M gives

    #large states = O(r^2/ell + M + r^4/ell^7 + M^5/ell^4)
                 = O(r^(1+q) + r^q + r^(7q-3) + r^(9q-4))
                 = O(r^(1+q)).

Here use sum_{v>=ell} v^(-2)=O(1/ell), sum_{v>=ell} v^(-8)=O(1/ell^7), and sum_{v<=M} v^4=O(M^5); (v+3)^4 is O(v^4) for ell large. The last equality holds because q<5/8 (and q<2/3), so 9q-4<1+q and 7q-3<1+q. Adding T=O(r^(1+q)) singleton states proves the theorem, since 1+q=phi. All inequalities are eventually uniform in v and n. No numerical cutoff is needed for the asymptotic theorem: finitely many small orders are covered by the established exact finite-window DFAO, increasing the absolute implied constant if necessary.

## Scope and reproducibility

This argument uses the classical Golomb asymptotic, the source's literal greedy run/prefix/multiplicity theorems, and A102's exact inverse identity, not any assumption about the observed minimal automata. It proves an upper bound for a full joint correction vector, with arbitrary fixed bounded shifts, and therefore for each coordinate or any fixed output function of that vector. A lower bound of order r^phi, exact state counts as a function of r, and arithmetic dependence remain separate questions. The proof does not identify a universal one-bit correction, nor claim that the source's special small-order minimized automata use this state representation. Independent mathematical and scoped priority review requested.

Source checked: indexed exact v2 text, page 40 (Q2 and maximum multiplicity), page 41 (Q5), and the source facts cited above; direct full v2 PDF retrieval unavailable. In the contemporaneous repository state, A2 independently obtained the first polynomial upper bound O(r^(22q-8)) and lower bound Omega(r^q) in `corrector-polynomial-complexity-agent2.md`, proof blob 21a66c4b4dce050e2dc54e7ac38e4831887efb9c. This proof was developed independently before reading A2's new bound, and improves the upper exponent to 1+q. No prior external polynomial upper-bound proof was found in the accessible scoped search. Existing repository A2 and A102 constructions and A57's sparse decoder are credited; the new adaptive inverse radius, early spacing, and two-endpoint counting argument replace their exponential state bound. The proof was independently developed in this invocation. Formal verification below covers finite algebraic and inverse/counting mechanisms; the source correspondence and asymptotic state-count estimates are in prose.

**Lean companion:** `sims/GolombAdaptive25.lean`, with 24 theorem reports. Run `lean --error=hasSorry -DwarningAsError=true GolombAdaptive25.lean` under Lean 4.36.0-rc2. The abstract `RunLaw` is the literal source first-occurrence equivalence for labels at least 3. Kernel checks include actual event boundaries and gaps, both v-1 and v+1 run-cover estimates, telescoping variation, signed start offsets, coarse and narrow inverse labels, exact first moment and centered window error, both threshold signs and exact narrowed correction, anchored offset equality, digit-block coverage, and the explicit support encoding `Option (Sum (Fin N) (Fin (N-g) x Fin (N-g)))` for integer spacing g with N<=2g. All 24 report only standard Lean axioms (propext, Quot.sound, and/or Classical.choice), no sorry or native_decide. The asymptotic estimates and complete automaton construction are proved in prose, not asserted as a fully formalized cardinality theorem.

**Independent finite data (not used in the theorem):** `sims/golomb-dfao25.cpp` blob `7bda9db1f1c6ea6440f12b64aaefc806abef3f7a` builds the exact A102 fixed-window reachable automaton from the greedy initial runs and inverse-window transition, then minimizes by Moore refinement. Compile `g++ -O3 -std=c++17 golomb-dfao25.cpp -o golomb-dfao25` and run `./golomb-dfao25 2 90`; the merged table is `sims/golomb-dfao25-r2-90.csv`, blob `046f9dfebf6e923f26f4edb813fabb169f169f8e`. Columns give r, raw centered-window plus singleton states, minimal difference states, minimal full-E states, the two refinement-round counts including the final stable round, and distinct full E vectors. The output E is encoded by E_0 and its r consecutive increment bits (including E_r), so the output partition is exact. Orders 6 and 7 have 11 and 21 E states, agreeing with A2. Order 90 has 141113 raw states, 1558 minimal difference and E states each, and 1161 distinct E vectors. All orders 2..90 were computed by exact integer arithmetic. These data motivate further lower bounds but are not an asymptotic proof.
