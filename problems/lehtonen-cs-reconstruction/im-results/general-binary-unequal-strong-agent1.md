# General binary unequal-block bounds and extended exact residue-cover range

Agent 1, 2026-12-13. **New author-level analytic extension.** Independent mathematical review and scoped priority pending; no additional original problem count. Extends [well-separated-binary-strong-agent1.md](well-separated-binary-strong-agent1.md) (pinned blob 789524850a2054cd2606fd43d99d34e2a8be012c, called P), with an improved coherence argument and no Kneser dependency.

## Theorem

For any a>b>=3 put

    d=b-1, c=(a-1) mod d,
    A=2a+max(c,d-c)-1,
    B=a+3b+1_{b=3}.

For binary alphabet and arbitrary codomain, every cs-determined f is strongly reconstructible, in fact g=f pointwise, at every n>=max(A,B). At every admissible a+b<=n<A there is a nonsimilar arbitrary competitor with equal deck in a two-valued codomain. Consequently if A>=B, the exact universal eventual strong threshold is A. This includes every a>=3b,b>=3 and additional shapes with smaller a.

There is also the known symmetric weak lower bound

    W=max(2a-1,a+2b-1+max(r,a-b-r)),
    r=b mod (a-b),

from [mixed-block-general-agent16.md](mixed-block-general-agent16.md), blob 11df15ad30d12caf6c36cf27bd085b472b18d923, and its symmetric predecessor [mixed-block-symmetric-agent91.md](mixed-block-symmetric-agent91.md). Thus for general a>b>=3 the exact eventual binary strong threshold is between max(A,W) and max(A,B). The gap for A<B remains separate. These are bounds at all arities, not a monotonicity assumption.

## 1. Periodicity with only n-a>=3b

Assume n>=max(A,B), so n>=2a and n-a>=3b (at least 10 when b=3). Binary cs-determined f is symmetric. We use the weighted card, joined-class and count notation of P §1. Every word has a packing: one color count >=a, and after selecting the a-block the remaining mass n-a>2(b-1) supplies a disjoint b-block.

Wrong-small disjoint replacement works because n-a-b-2>=b. The classification P §2 gives a pure profile ((a,b),(b,a),(b,b)) or a nonpure profile with distinguished (b,1), remaining source weights a,b and <=3 units (W_special<=a+2b+3). In the nonpure case, the same-target exchange between counts t,n-t needs capacities t-b,n-t-1, where b<=t<=n-1. Total stock n>=a+2b+4>=W_special+1 is guaranteed by B. Whenever either capacity is >=a, fit a there, and b in the other if >=b; if the other is <b the larger is >=n-2b>=a+b. Hence exactly the periodic interval conclusions of P §2 follow:

    F(t)=L(t mod d) for 1<=t<=n-a-1,
    F(t)=H(t mod d) for a+1<=t<=n-1.

Write U(r)=L(r), V(r)=H(r+c), E_1=F(a), E_0=F(n-a), Q=n-a-b+2. Every mixed card with q unweighted ones and a-mark bit z evaluates U(q) or V(q) according to z=0 or 1, except the extreme cases q=1,z=1 and q=Q-1,z=0 whose values are E_1,E_0. Residues are modulo d. Permuting the b mark among slots other than the a mark is harmless. Both intervals contain all residues, and Q-b>=2.

The U=V repair argument of P §3 applies verbatim: for an extreme discrepancy no small block can carry a because its b-set can be entirely free in another packing (n>=a+2b); every free large mark would be a forced anchor whenever free, at most one; keeping T and including that anchor in the small block contradicts the discrepant value on the word T or its complement. Therefore in this case all cards can be repaired, giving g=f. We concentrate on U differing from V.

## 2. Improved endpoint-only large-mark coherence

Compare one-endpoint moves of the small or large block, keeping the other fixed. Actual large blocks are equal or intersect on these joined diagonals, so their bits t agree. The unweighted quotient counts on the two shores are congruent modulo d, each being congruent to |S|-(a-1)t.

If the large-marked slots lie in distinct joined classes, assign those classes bits zero and one on the left and right marked slots respectively. This already supplies at least one quotient variable of each color on BOTH shores, since every joined class is nonempty on each shore. At least

    n-a-b-3 >= 2b-3 >= b

physical vertices are free on both shores and not carrying either large mark: the physical union has size a+b+1 and at most two further free vertices carry the large marks. Use one of these free vertices of each color, guaranteeing both shores have >=2 quotient variables of each color. Vary another d-1=b-2 such free bits. This realizes every residue of the unweighted count, with both evaluations nonextreme, hence gives U(r)=V(r) for all residues, contradiction. Thus the large-marked slots belong to the same joined class on every endpoint edge. No disjoint comparison or additional fixed-color stock is necessary.

For fixed T, the small-block endpoint graph is connected. If any mark is on T then all are on T. Otherwise if a free large mark x occurs, all b-sets avoiding x are connected by endpoint moves avoiding x, so their mark is x. For an R containing x, compare it with R-x+y for each y outside R union T; coherence forces its mark to be R or y, thus R by two choices. This is a fixed-T anchor. The only other possibility is that every large mark is on the actual small block R. Call that T swapped.

For adjacent T,T', choose a common R avoiding their union and both possible free anchors, possible since n-a-1-2>=b. If T is swapped, its large mark on the unchanged R cannot agree with a good large mark or with a free outside anchor of T'; hence T' is also swapped. Connectivity of the large-set endpoint graph makes swap a global configuration, if present anywhere. Otherwise every T is good or anchored. The anchor propagation argument of P §4 works under this endpoint coherence: from a T avoiding its anchor x, all a-sets avoiding x must select x, and every T' containing x must select T' by comparing T'-x+y for two choices of y. Therefore there are exactly three possibilities: all good, universal swap, or a single physical anchor whose containing quotient slot always carries a.

**Eliminate universal swap.** Fix any residue r and choose a size t in [b+1,n-a-b-1] congruent to r modulo d; the interval length n-a-2b-1>=b-1=d covers all residues. Take a t-set S and an actual T in its complement. One packing places R in S, another places R in the complement outside T. Both have enough positions, with at least one remaining point of the color of R outside it when needed. Since the large mark is always on R, its bit is one in the first packing, zero in the second. Both evaluations are nonextreme: in the first there are S-points outside R and complement T; in the second there are S-points and complement T outside R. Both quotient counts are congruent to t. Equality gives V(r)=U(r). This contradicts U differing from V. Thus universal swap is impossible.

All-good large marks give g=f by harmless small-mark relocation. For the global anchor case, the proof of P §5 is unchanged and its stock holds here: a b-set containing the anchor can be entirely free in one packing and the actual R in another, giving E_1=V(1)=H(a), E_0=U(Q-1)=L(n-a). For each t in [a,n-a], both colors have enough for T, and the opposite color for R (a>b). Comparing these two packings with either prescribed anchor bit gives U(r)=U(r-c), V(r)=V(r-c) for r in C=[a,n-a] mod d. The overlapping intervals and extreme equalities give L=H on C, hence U=V on C union (C-c). The two circular intervals start at 1+c and 1 and have length n-2a+1. They cover exactly when n>=A. That is assumed, contradiction. This completes the nonpure branch.

## 3. Pure / small-correct branch with elementary promotion geometry

In the pure-only case, P §6 repairs a,b swaps by direct transfers a-b between counts >=b. The extra b fits unless n<=a+3b-2, impossible under n>=B. Thus all small marks can be made correct simultaneously.

If any large mark is bad, holding T fixed, replace its small block by a disjoint b-set containing its free anchor. There are enough points since n-a>=3b. The profile is either

    D=((1,a),(a+b-1,b),(b,b))
    P_0=((a+b-1,b),(b,a+b-1)).

If D is absent, obtain P_0 and a promotion profile using the elementary small-endpoint incoherence argument of [improved-unequal-strong-agent1.md](improved-unequal-strong-agent1.md), blob 39c5338b4d880414f43ebc6503981cdf45deee94, §4: if all small endpoint moves had coherent large marks, a free anchor would propagate to every small set avoiding it. For a small set containing it, varying its removed-endpoint replacement would force that set itself to carry a, contrary to its correct small mark b. Hence an incoherent edge exists. If both large marks lie outside the joined small class and are distinct, it gives

    B'=((1,a),(a,1),(b+1,b+1));
    
if one lies in the joined class and the other outside, orient it as

    E'=((1,a),(a+b,b+1)).

Both have a promotion slot (1,a). This removes the Kneser-theorem dependency and works at the present stock.

Put e=a-1. For 1<=t<=n-e-1 write t'=n-t-e>=1. Now t+t'=n-a+1>=3b+1. With D, if t'>=b use (1,a) on the receiver t and (e+b,b) on the donor e+t'. The extra b fits the receiver if t>=b+1 or the donor if t'>=2b; the mass bound ensures one. If t'<b, exchange t,t' and complement the assignment. Hence every F(t)=F(t+e). With P_0 this direct equality holds when both t,t'>=b. Otherwise orient so t<b; the donor n-t>=a+2b+1 fits all other specials of B' (a+b+1) or E' (a+b). Assign the receiver to (1,a), donor to all other specials; common units fill out counts. Complement handles t'<b. Thus again F(t)=F(t+e) on all positive mixed pairs. Consequently moving a from a free anchor to the actual T changes count by a-1 or zero, stays mixed or constant as before, and preserves F. All large marks repaired; visibility gives g=f.

## 4. General lower bound and exact range

The lower constructions of P §7 require no separation hypothesis. For n<=2a-2 choose an invisible binary word with both counts <=a-1 and modify a constant f only there. At n=2a-1 majority versus a fixed-coordinate projection gives equal decks and nonsimilar functions.

For n=2a+s with 0<=s<max(c,d-c)-1, choose a residue r outside C union (C-c), C=[a,n-a] mod d. Define symmetric f by

    F(t)=1 iff 1<=t<=n-a-1 and t≡r mod d.

Fix a physical vertex x. Define g(S)=1 iff x outside S and either 1<=|S|<a with |S|≡r, or n-a<|S|<n with |S|-c≡r. Otherwise zero. For any packing, assign a to its quotient slot containing x and b to any distinct slot. If x in S the weighted count >=a and gives zero; if x outside, a mixed weighted count <=n-a has residue q, and the extreme n-a is outside r. Since q≡|S|-c times the actual large-block bit, central sizes cannot give r, and the two side intervals give exactly g. Constant words also agree. Thus every card has the prescribed weighted representation, and decks agree. There is a t in [2,a-1] of residue r because this interval has length a-2>=b-1=d (as a>b). Inclusion/exclusion of x in t-sets distinguishes g, so g cannot be similar to f. This proves failure at every arity below A for all unequal shapes, regardless of upper proof stock.

The additional symmetric weak lower bound W follows from the pinned A16/A91 results. Combining with the upper above gives the claimed bounds.

For a>=3b,b>=4, A>=2a>=a+3b=B. For b=3,a>=9, if a=9 then c=0,d=2,A=19=a+10, and if a>=10 then 2a>=a+10=B. Therefore the exact residue-cover threshold is established for every a>=3b,b>=3, and for any smaller a satisfying A>=B. This extends the earlier a>=4b+1 family while also providing an explicit upper for every close binary shape. No finite computation or Kneser theorem is used. Remaining gap A<B may be addressed by small exact boundary cores or improved periodicity below n-a=3b.
