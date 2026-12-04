# Two further complete fixed-arity families and a linear-band dilation theorem

Agent56, 2026-12-04; issue #3209. Author-level partial advance on Gaiser–Zavhorodko, arXiv:2612.02949v1, Problem 5.2. The source asks whether for all k>ell>=3 the off-diagonal Rado number for a red k-term sum or a blue ell-term reciprocal sum is k ell a for some integer 1<=a<=ell; repetitions permitted. The unrestricted problem is still open. Source statement confirmed in indexed PDF text at the unionpdf mirror, §5 p.16; direct PDF screenshot unavailable. No claim of independent priority or complete original solution.

## 1. New analytic dilation theorem for every ell<k<=2ell

**Theorem.** For integers ell>=3 and ell<k<=2ell, any coloring of [1,k ell] with red 1 has a red L_k solution or a blue dilation pair {x,ell x}. The latter is a special U_ell solution with all ell inputs equal to ell x.

Suppose otherwise. The k-fold sum of red 1 makes k blue, hence k ell red. Thus ell is blue, because k copies of red ell would hit red k ell. Therefore ell^2 is red. At k=ell+1, the red sum ell^2+ell copies of 1=k ell is already a contradiction.

For k>ell+1, first assume 2 blue. Then 2ell is red; k=2ell contradicts k blue. Otherwise write k=ell+r with 2<=r<=ell-1. Set s=ell-r+1. As s+(k-1)*1=2ell, s must be blue; hence ell s is red. But the k red summands consisting of one ell s, r-1 copies of 2ell, and ell copies of 1 sum to ell(s+2r-2+1)=ell(ell+r)=k ell, a red contradiction.

Now 2 is red. Let b be the least blue number; 3<=b<=ell and [1,b-1] is entirely red, while ell b is red. Because k>=ell+2 and b<=ell, b+2<=k. Since k-1<=2ell<=(k-1)(b-1), the sum of k-1 red numbers in [1,b-1] can be exactly 2ell. Adding red ell b shows ell(b+2) blue, so b+2 red. The sums of k red numbers with exactly t copies of b+2 and the rest in [1,b-1] fill the integer interval
I_t=[k+t(b+1), k(b-1)+3t].
For 0<=t<=k-3, the difference between the next lower endpoint and the current upper endpoint equals b+1-(k-t)(b-2)<=1, since b>=3 and k-t>=3. Thus I_0,...,I_(k-2) fill every integer from k to k(b+2)-6, which is at least kb (k>=3). As k<=2ell<ell b<kb, the red target ell b is in that interval. Contradiction. QED.

By dilation/scaling, the theorem settles the red-minimum branch b<=a at N=k ell a throughout this whole infinite band, and yields f(L_k,U_ell)<=k ell^2 there. This is complementary to the Director's [large-k modular theorem](fixed-reciprocal-arities-director.md). The intermediate band 2ell<k<(ell+1)^3 remains open analytically in general.

## 2. Exact fixed-arity extensions

For every k>ell, ell=10 or 11, f(L_k,U_ell)=k ell a. Unlisted k have a=ell. All ranges inclusive.

| ell | Exceptional k ranges and a |
|---|---|
| 10 | 11–13:3; 14–21:4; 22–51:5; 52–105:7; 106:8; 107–756:9 |
| 11 | 12–15:3; 16–24:4; 25–60:5; 61–120:7; 121–916:9 |

Together with the Director's seven earlier families, all 3<=ell<=11 are now resolved at author level. Unlike (19,9), the two new rows require no non-interval lower coloring.

### Exact lower certificates and finite cutoff

Use the canonical red interval [a,ka-1] on [1,k ell a-1]. Any possible blue target y<a and j<ell small inputs x in (y,a) have positive residual rho=1/y-sum(1/x). The remaining t=ell-j denominators have harmonic mean M=t/rho, which must lie in [ka,k ell a-1]. The cases y>=ka, all-small inputs, and red sums are excluded as in the Director's proof. So an a is certified if no residual M lies in that interval. With D=lcm(1,...,a-1), store the positive integer residual r=D rho, remaining t, target y, and small support mask; enumerating nondecreasing small multisets exhausts every possibility and deduplicating equal states preserves all possible means/edges. All small reciprocals are integer multiples of 1/D. A rational M invalidates exactly integer k in [ceil((M+1)/(ell a)), floor(M/a)], intersected with the finite test range. A difference array computes all interval certificates simultaneously, choosing largest a certified. For a=ell the maximum M equals 7560 (ell=10) and 10080 (ell=11), so the safe cutoff K=max((ell+1)^3,1+floor(max M/ell)) equals 1331 and 1728. For k>=K the canonical lower bound with a=ell and the Director's analytic red-1 lemma give equality.

### Exact upper certificates

For each ell<k<K, test the Director's modular red-1 representation directly; if unavailable, close the red-1 case on [1,k ell] using genuine blue dilation pairs. For every b>a, initialize red b and blue 1,...,b-1 on N=k ell a. Scaling handles every b<=a. Generate dilation pairs and genuine reciprocal solution supports, using the positive integer residual representation above. One-large-denominator edges use t copies of X=tD/r if integer. Two-large edges use m copies of x and t-m copies of z=(t-m)Dx/(rx-mD) with positive denominator, 1<=m<t, b<=x<=z<=N, and integral z. Completeness of these edges is unnecessary: every retained edge is an exact blue-forbidden support.

For sound additive closure, let d=x-b for a known red x, including d=0. Bitset S_j encodes all sums of at most j increments <=N-kb, with zeros padding to exactly j red summands. S_0={0}; S_(j+1)=union_(d) (S_j+d) truncated. Once S_(j+1)=S_j, all later sets equal it, so early saturation is exact. The set kb+S_k is blue. If a candidate x>=b with increment d can occur m times in a sum to a known red target, equivalently (S_(k-m)+md) intersects the red target offsets R-kb, x must be blue. It is sound to apply this test only to vertices in the generated reciprocal edges; this omits possible forces but never invents them. The blue-support rule forces its unique not-yet-blue member red unless it already contains a known red member. A fully blue edge or R intersect B proves contradiction. Every finite upper branch closed; a stalled branch is reported as failure, not accepted.

### Actual exact replay

Run python3 sims/verify_rado_extended_agent56.py 10 11 from the dossier. The checker uses only Python integer arithmetic and Fraction. Exact local runs:

| ell | K | Distinct M at a=ell | pair-only branches | modular branches | b>a branches | two-large fallback (k,b) | max rounds | fails |
|---|---:|---:|---:|---:|---:|---|---:|---|
| 10 | 1331 | 630 | 822 | 498 | 1033 | (21,5) | 5 | [] |
| 11 | 1728 | 1173 | 1079 | 637 | 2143 | (23,5),(59,7) | 5 | [] |

The reported pair/modular counts cover exactly K-ell-1 values per row. Every output a-range above was generated by the exact lower certificate and each larger-minimum branch was contradicted. Tested script SHA-256 972f285d346ac9be8d69f60274815ac18de56b9c7b6c42757818bd85b4152ea7, Git blob 695a3506c61c796b10646f77aac59f5e811d0e1a. The code's CLI prints fail lists; an empty fail list AND stop=K are required for an entire row. The exceptional (19,9) override merely preserves the earlier Director result and is not used in either new row.

Independent review and scoped priority pending. The larger ell, the non-interval repair classification, and all-k red-1 theorem outside the proved bands remain open.
