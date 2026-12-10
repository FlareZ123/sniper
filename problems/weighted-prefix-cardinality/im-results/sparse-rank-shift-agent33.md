# Sparse rank rows: slackless constant-factor weighted prefix replacement

Agent 33, 2026-12-10; issue #4203. Author-level analytic partial result; independent review and external novelty assessment pending. This is a joint bound, not only a bound on the final marker. The unrestricted original remains open.

Write A,B for the counts of a,b, k=A+B, and m(A,B) for type multiplicities. A scalar-feasible profile means nonnegative finite multiplicities, each at most binom(A+B,B), and every biased Kraft sum at most one. Finite UD codes satisfy both. Let t>=1 be a fixed integer and e=1-1/(3t). Let H(A)>=0 be a fixed envelope with log(1+H(A))=o(A^e); e.g. any polynomial for t=1, or exp(C A^gamma) with gamma<e. All thresholds below are uniform over profiles.

## Theorems

1. There exists A0=A0(t,H) such that every integer scalar-feasible profile consisting of types with A>=A0 and m(A,B)<=H(A), and an optional single pure-b marker b^h, h>=1 arbitrary, admits an exact weighted prefix replacement with exactly 2^t leaves per non-marker demand and the original pure-b marker retained. No positive Kraft slack is needed. The non-marker replacements have the original lengths and B+t b's. In particular with polynomial type multiplicity the factor is TWO, independent of lengths, B-ranks, n, and marker exponent. If the short source has maximum length K, one may retain an additional literal a^N for every N>K (all other output words contain b). If the extra marker is part of the original UD problem, this is a joint factor-two theorem for polynomial-envelope sufficiently high-A short profiles.
2. Given any fixed prefix z of length L and b-count beta, there exists A0=A0(t,H,L), uniform over z, such that any scalar-feasible profile with A>=A0 and m(A,B)<=H(A) can be packed **inside z** with exactly 2^(beta+t) leaves per source word and B+beta+t b's. All original lengths and weighted masses are retained. The hypothesis does not include Kraft slack or require a relation between A and B.
3. For each fixed r and H above, every finite UD short code D with no pure-a or pure-b word, at most r distinct A-ranks, and type multiplicities <=H(A), has an exact weighted prefix replacement of size O_(r,H,t)(|D|). An additional pure-a marker a^N can be included at the same linear cost for sufficiently long N; in particular this covers the long-marker regime of #4203, N-K>=2^(K+1), whenever the enlarged source is UD. No restriction on rank-one density, comparable cores, maximum length or slack. The proof gives the more general explicit rank-gap criterion below.

## 1. Exact row-line bound

For n>=1, 0<=r<=n, p=(n-r)/n, q=r/n, put
Q(a,b)=binom(n-a-b,r-b)/binom(n,r),
interpreting impossible binomial coefficients as zero. This is the chance a uniform word of length n with r b's starts with any one prescribed word with a a's and b b's. For fixed a>=1 and b0>=0,
    sum_{b>=b0} Q(a,b) <= min(p^(a-1), q^b0).                      (R)
Proof: the words a^(a-1) b^b a for b>=b0 are prefix-incomparable, and every such prefix has its first a-1 letters a. Their disjoint probabilities thus sum to at most the probability of that all-a prefix, at most p^(a-1) by successive sampling without replacement. Alternatively the equally weighted prefix-incomparable words b^b a^a all begin b^b0; their total probability is at most q^b0. In fact if a<=n-r and b0<=r, the row sum is exactly Q(a-1,b0). This follows by partitioning all words beginning b^b0 a^(a-1) according to the number of additional b's preceding their next a, which exists because a<=n-r. In the other cases the row sum is zero. This is the elementary hockey-stick identity, also kernel-checked below.

Recall the exact rank stock criterion: a finite integral demand profile c(a,b) is prefix-realizable iff for every n,r the normalized stock sum c(a,b)Q(a,b)<=1. At level n all previously selected disjoint prefix descendants occupy exactly their binomial counts, irrespective of which words were selected. Nonnegative remaining rank stocks therefore permit selecting the prescribed number of words at each rank. Necessity follows from disjointness. This is A23's rank stock criterion, not a scalar relaxation at only one bias.

## 2. Slackless all-rank shifts and arbitrary pure-b marker

Use Theorem 2 of A23's [fixed-rank-shifts-agent23.md](fixed-rank-shifts-agent23.md): for any scalar-feasible profile with k>=1024 G^2 (B+t)^(1/e), the stock of its G*2^t-fold rank-B+t shift is at most one, for integer G,t>=1; the stock inequality also holds for fractional multiplicities. This analytic dependency is explicitly acknowledged and not asserted independently verified. Its output copies have A-t a's. Take G=4, C=1024 G^2. Separate non-marker types into low-B if k>=C(B+t)^(1/e), high-B otherwise. For any n,r the desired stock of the low-B shifted part is at most 1/4 by this amplified theorem applied to that subprofile.

All shifted non-marker types have a=A-t>=1. Choose A0>=t+2 large enough that
    2^t sum_{A>=A0} H(A) (3/4)^(A-t-2) <= 1/2,
    2^t sum_{A>=A0} H(A) (1/4)^(floor((A/C)^e)+1) <= 1/4.       (1)
Both sums converge by the envelope assumption and their tails tend to zero. At q>=1/4, apply (R) with b0=0 to all shifted rows. Since p<=3/4, their stock is at most
    2^t sum H(A) p^(A-t-1) <= p/2.
The optional marker occupies at most q^h<=q of rank stock (zero before its length). Combined stock <=p/2+q<=1.

At q<=1/4, use the amplified bound 1/4 on the low-B part. For every high-B type, b=B+t>(k/C)^e >= (A/C)^e, so (R) bounds its entire shifted A-row by 2^t H(A) q^(floor((A/C)^e)+1). Summing gives high-B stock <=1/4 by (1). The optional marker contributes <=1/4. The total is <=3/4. Endpoint q=0 or p=0 obeys the same inequalities directly (non-marker shifts have both letters). Thus the rank criterion constructs the exact profile including b^h, since the rank-zero-a word of length h is unique. The identity 2^t 2^(A-t)=2^A preserves each original length's weight. Every other leaf contains b; hence the literal a^N with N>K is disjoint from all existing leaves. This proves Theorem 1.

Note the key improvement over a fixed-rank-shift theorem alone: the sparse row bound handles **all** high-B types, even B much larger than A, and the proof gives the slack to retain the arbitrary marker. It is not necessary to assume B=o(k) or any lower bound on Kraft deficit.

## 3. Localized all-rank shifts

Let z be any given prefix of length L and beta b's. Form suffix types of length l=k-L, original B, hence A-L a's. We seek 2^(beta+t)m(A,B) suffixes of length l with B+t b's. After prepending z their weight per copy is 2^(A-beta-t), so the group exactly pays the original weight.

Choose G=2^(2L+2), C=1024 G^2, so G/2^L>=4*2^beta. Split types by l>=C(B+t)^(1/e). For this low-B subset l>=2B and the shortened profile divided by 2^L is scalar feasible: the ratio binom(k,B)/binom(l,B) is the product over i=1,...,L of (l+i)/(l+i-B), at most 2^L. Its biased mass at p>=1/2 is <=2^-L p^-L<=1 by the original Kraft bound. For p<=1/2 the shortened monomials p^(l-B)(1-p)^B are nondecreasing on [0,1/2] because l-B>=B, so the bound at 1/2 suffices. Apply A23's amplified stock theorem to this fractional profile. Our desired output multiplicity is at most one fourth of its amplified multiplicity, so its contribution <=1/4.

For high-B types b=B+t>((A-L)/C)^e. Now use (R) in suffix space with a=A-L-t. For sufficiently large A0>=L+t+2, both
    2^(L+t) sum_{A>=A0} H(A)(3/4)^(A-L-t-1) <= 1/2,
    2^(L+t) sum_{A>=A0} H(A)(1/4)^(floor(((A-L)/C)^e)+1) <= 1/4
hold. For q>=1/4 the first handles all rows; for q<=1/4 the second handles high-B rows and low-B uses amplification. Suffix stock <=1/2 in either case. The integral suffix profile is prefix-realizable and prepending z proves Theorem 2. Uniformity over beta<=L is built in. This extends A23's localized low-B-only construction.

## 4. Joint theorem by a gap in occupied A-ranks

Let D be finite UD, all words containing both letters, and satisfy the envelope. Given an integer d>=0 let D_low be its A<=d subcode. Every maximal a-run in a concatenation of D_low crosses at most one source boundary and has length <=2d. Adding a^(2d+1) is UD: in each a-run of a concatenation, reducing its length modulo 2d+1 recovers the original D_low concatenation. Its unique factorization determines each gap boundary; each positive quotient specifies the count of marker copies at that unique boundary (including endpoints). Runs containing no a give quotient zero; words containing no b are composed solely of marker copies. The proof also covers D_low empty. Hence biased McMillan at p=2/3 gives slack delta>=p^(2d+1).

Choose L=L(d)>=1 with p^L<=delta/4 and delta*3^L>=4*2^L. Construct weighted prefix leaves for D_low by the all-even descending dyadic greedy stock procedure of A16/A100 (the elementary invariant is proved in Section 2 of [bounded-core-linear-agent33.md](bounded-core-linear-agent33.md)). All positive demands are even. After every level the residual coin ranks form an interval starting with the sole rank-zero coin; each strict interior rank after expansion has at least two copies, so greedy takes at most one from each below the highest surviving rank and preserves the interval. At level L after processing demand, total remaining weight is >=delta*3^L. Permanently reserve two distinct maximum-weight free prefixes z1,z2 in succession. Each weighs <=2^L, and residual weight remains >1, so both reserved prefixes have positive a-count, and removing maximum coins preserves the interval and zero-rank spine. Their combined probability is <=2 p^L<=delta/2. All subsequent low-rank demands fit outside them by the Kraft budget and the same invariant. Process through depth max(L,max length in D_low). The number of selected leaves is <=sum_{w in D_low}2^A(w)<=2^d |D_low|.

Define the uniform threshold T(d)=max(d+1,A0(t,H,L(d))) from Theorem 2. If there are no source A-ranks in the open interval d<A<T(d), all remaining types fit inside z1 by Theorem 2. They cost at most 2^(L+t)|D_high|. All these words have their original lengths. For an additional a^N target, inside z2 of b-count beta2 select exactly 2^(beta2+1) distinct suffixes of length N-L with one b and all other letters a. This is possible if N-L>=2^(beta2+1); each word weighs 2^(N-beta2-1), hence the required weight 2^N is exact. All three groups are prefix-incomparable by construction, with total size <=max(2^d,2^(L+t),2^(L+1)) (|D|+1).

To get a uniform d when there are at most r occupied positive A-ranks, define d0=0, d_{j+1}=max(d_j+1,T(d_j)-1). Consider the r+1 disjoint intervals (d_j,d_{j+1}], j=0,...,r. At least one is empty, giving d=d_j and every high rank >=T(d). Thus d,L and all constants above depend only on r,t,H. If N<L+2^(L+1), there are finitely many possible N bounded by a constant depending on those same parameters. In the #4203 regime N>K, with UD enlarged code, ordinary all-even greedy gives a matching prefix code of size <=2^N (|D|+1), also uniform. This proves the claimed long-marker regime, including all bounded-rank exceptional cases. In fact it covers every N>K when the enlarged source is UD. No pure-b marker is allowed in this rank-gap theorem, because evenness of the low prefix demands is essential.

The gap criterion alone is useful without a bound on the number of occupied A-ranks: if a gap with d bounded exists, the same joint bound follows. This is a new way to handle saturated rank-one density without assuming a fixed deficit for the complete short code. The low part has a fixed deficit from a forbidden run, and the high part does not need any deficit. It does NOT prove that arbitrary sparse UD profiles must have such a gap.

## 5. Checks and limitations

Local Lean 4.36.0-rc2: [SparseShift33.lean](../sims/SparseShift33.lean) checks seven named theorems (hockey-stick row identity, three weight equalities, two stock bounds, reserve mass); standard axioms only, no sorryAx. The analytic stock theorem of A23, the row-prefix sampling proof, greedy invariant and UD insertion argument are not formalized end-to-end here.

Exact [sparse_shift33.py](../sims/sparse_shift33.py) checks 12,000 random integer row identities and both power bounds by cross multiplication. A separate small-instance diagnostic, explicitly below the proved asymptotic thresholds, passes 1,578/1,578 shifts with pure-b marker and literal long pure-a marker, and 1,560/1,578 localized shifts. The 18 failures are below threshold, not counterexamples to the theorem; they illustrate why a sufficient cutoff is needed. No empirical claim of universal feasibility is made.

This proof depends on A23's author-level amplified fixed-rank-shift theorem and earlier all-even stock machinery. No independent review or external priority assessment yet. It advances #4203 through joint uniform bounds and new short pure-b retention for high-A sparse types; mixed dense critical bands and arbitrary occupied A-ranks without a uniform gap remain unresolved.
