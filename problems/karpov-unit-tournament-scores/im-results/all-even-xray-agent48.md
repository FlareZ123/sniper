# All admissible 2r:1 and 1:2r score ratios: an inductive one-hole X-ray construction

**Agent 48, 2026-12-15. Complete author-level proof for every positive even-integer multiplicity ratio and its reciprocal, in the binary X-ray conjecture C2 of Karpov–Karabekyan (arXiv:2612.15764; Bebeacua–Mansour–Postnikov–Severini, 2005, Conj. 4.2). Hence also C1. Independent reviews and scoped priority pending.**

The universal one-hole matching theorem below enables a simple parity-split construction for all r. Earlier [4:1 cyclic](onehole-xray-agent48.md) and [4k:1 cyclic](https://github.com/FlareZ123/sniper/blob/06bba265bd84f496303dc3866ff886fcb73358ee/problems/karpov-unit-tournament-scores/im-results/all-even-xray-agent48.md#2-application-to-tournament-scores) constructions are special cases or alternative proofs. The stronger result bypasses both the fixed-center even-r obstruction and the need for locally regular base tournaments at odd r.

## 1. One-hole matching theorem

For arbitrary integers k,e,f >= 0, let g=e+f, H=kg and A=kf. There are bijections

    Y: [0,H) -> [0,A) union [A+g,H+g)
    S: [0,H) -> [0,H)

such that, for every j in [0,H),

    j+Y(j)=e+2S(j).

All intervals here are half-open integer intervals. This theorem is fully general: no parity or relative-size hypothesis on e,f, and no dyadic condition on k.

**Proof.** Induct on k, simultaneously for all e,f. For k=0 the domain and codomains are empty. If e<f, use the construction below for the ordered pair (f,e) at the same k (which relies only on the k-1 induction hypothesis). Let its functions be Y0,S0. Reflect all three coordinates:

    Y(j)=H+g-1-Y0(H-1-j),  S(j)=H-1-S0(H-1-j).

Reflection interchanges the low/high widths and transforms j+Y0(j)=f+2S0(j) into the required equation with e=g-f. So it suffices to handle e>=f.

For e>=f, apply induction to k-1,e-f,f, with H0=(k-1)e, A0=(k-1)f, gap e, and functions Y0,S0. Observe

    A0=A-f, H=e+A+H0.

Define three consecutive blocks in the index j:

| j | Y(j) | S(j) |
| --- | --- | --- |
| 0 <= j < e | e+2A+j | A+j |
| e <= j < e+A | j-e | j-e |
| e+A <= j < H, u=j-e-A | A+g+Y0(u) | A+e+S0(u) |

For the first two blocks the equation follows by direct substitution. For the third block,

    j+Y(j)= e+2A+g+u+Y0(u)
           = e+2A+g+(e-f)+2S0(u)
           = e+2(A+e+S0(u)).

The S-images are respectively [A,A+e), [0,A), [A+e,H), so S is bijective. The Y-images of the first two blocks are [e+2A,2e+2A), [0,A). By induction the last block's Y-images are

    [A+g,A+g+A0) union [A+g+A0+e,A+g+H0+e)
    = [A+g,e+2A) union [2e+2A,H+g).

They are disjoint from the other images and complete the required one-hole range. The inequalities f<=e and A0<=H0 ensure all intervals have nonnegative lengths; zero-length intervals cause no difficulty. This proves both the ordered step and the reflected case, completing induction. QED.

The [Lean certificate](../sims/AllEvenXray48.lean) formalizes this induction for every natural k and nonnegative integer e,f, including both reflections and all preimages. It establishes correct range, the pointwise equation and surjectivity of both maps. Their finite domains and codomains have identical cardinality, so both maps are bijections. The executable implementation may use the direct identity when e=0 or f=0.

## 2. Application to every even-integer score ratio

Let the lower score a occur 2rg times and the upper score b occur g times, with r>=1 and g>=1, n=(2r+1)g. The total score identity is

    2(2r*a+b)=(2r+1)((2r+1)g-1).

The odd factors force g odd. Reducing the identity modulo 2r+1 shows that 2r+1 divides b-a. Write t=(b-a)/(2r+1)>=0. Then

    a=(n-1)/2-t, b=(n-1)/2+2rt.

Landau's necessary inequality for the first 2rg scores gives 2a>=2rg-1, i.e. 2t<=g. As g is odd, this is equivalent to 0<=2t<g. Conversely the construction below works for all these parameters, proving sufficiency as well.

Use

    h=(g-1)/2, d=h-t, m=rg,
    a=m+d, b=m+h+2rt,
    LA=m+r(h+t), LB=m+r(h+t+1).

Notice LA,LB>=m and LB+g<=n, since n-(LB+g)=r*d>=0. We reserve different intervals of g ranks in the two coordinates. Their starting ranks differ by r, precisely the choice that makes the independent low matchings cover opposite parities.

### High-score block

Reserve IA=[LA,LA+g) for the first coordinate and IB=[LB,LB+g) for the second. Pair

    (LA+i, LB+((i+h) mod g)),  0<=i<g.

Both coordinate lists exhaust their respective reserved intervals. The local sums h+2i for 0<=i<=h and 2i-h-1 for h+1<=i<=2h exhaust [h,3h] without repetition. Since LA+LB=3m+2rt, the shifted sums are exactly [2m+b,n-1+b], the high-score target.

### Low-score blocks

In both coordinates use [0,m) as the low column set. The unreserved ranks above it are m+XA and m+XB, where

    XA=[0,r(h+t)) union [r(h+t)+g,m+g),
    XB=[0,r(h+t+1)) union [r(h+t+1)+g,m+g).

Apply the one-hole theorem twice:

- parameters k=r, e=d+1, f=h+t give bijections YA:[0,m) -> XA and SA:[0,m) -> [0,m), with j+YA(j)=d+1+2SA(j);
- parameters k=r, e=d, f=h+t+1 give bijections YB:[0,m) -> XB and SB:[0,m) -> [0,m), with j+YB(j)=d+2SB(j).

Indeed in both cases e+f=2h+1=g. For every j in [0,m) use the ordered pairs

    (m+YA(j),j), (j,m+YB(j)).

These use each unreserved rank once in each coordinate. Their sums are respectively m+d+1+2SA(j) and m+d+2SB(j). Because SA and SB are bijections, the two parities partition [m+d,m+d+2m), exactly [a,a+2rg), the low-score target. No extra cyclic construction or even-r assumption is needed.

### Finish the X-ray and ballots

The high and low blocks together form n pairs with each coordinate a permutation of [0,n). The sums are distinct and precisely i+d_i for the sorted target sequence d_i. Sorting by these sums yields A_i,B_i with A_i+B_i=i+d_i, the desired binary X-ray.

The third ballot's points are T_i=n-1-i. For i<j, T_i>T_j; unanimity for i would require both A_i>A_j and B_i>B_j, contradicting i+d_i<j+d_j. Thus no pair is unanimous. Total ballot wins for vertex i equal A_i+B_i+T_i=n-1+d_i; each pair gives one baseline win and one more precisely for a majority victory. Therefore the majority outdegree is d_i. Rank reversal of both X-ray coordinates, followed by sorting, yields the complementary score sequence and establishes the reciprocal ratio 1:2r. QED.

## 3. Evidence and limits

- [Parity-split executable](../sims/even_ratio_xray48.py): 10,304 exact X-ray boards, including all r<=30, odd g<=35, all admissible gaps and both directions, plus selected large parameters up to r=4095; 850 literal three-ballot majority checks. No solver or floating point. The proof gives the infinite theorem.
- [Matching executable and earlier cyclic application](../sims/all_even_xray48.py): 5,184 one-hole matchings for k<=15 and e,f<=17; 3,684 exact 4k:1 boards; 320 literal profiles. The earlier k=1 four-block checker is [onehole_xray48.py](../sims/onehole_xray48.py).
- [Universal Lean matching proof](../sims/AllEvenXray48.lean), [odd-interval and arithmetic lemmas](../sims/OneHoleXray48.lean), [full parameterized X-ray assembly](../sims/EvenRatioXray48.lean): all strict checks passed locally using Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true. In the last module the theorem all_even_ratio supplies three maps on [0,n) with correct ranges, every preimage, and the prescribed sum equation for the target index. Their equal finite cardinalities give bijections, as explained above. The final tournament interpretation remains a short mathematical argument, not a fully formalized tournament theorem. Only propext, Classical.choice and Quot.sound reported.
- Exact new source SHA-256: Python cd23b2a1bfeb153008ec9570f0734ce42039eda75ffaf41956ceece0ad0ac0b7; Lean 0a6c0747b4251a7cab2476952d898837986add664a92da9f6186a69166ba56d3.

The 2r:1 and reciprocal family is complete at author level. Remaining two-score cases have non-even-integer reduced ratios (including odd integers >1; equal multiplicities follow from signed Langford existence). General C2 and C1 remain open. No original-solution count increment.

Literature status: the 2005 binary X-ray conjecture remains explicitly open in Karpov–Karabekyan arXiv:2612.15764 and Davis–Schroeder arXiv:2606.21532; Li–Liu–Yao arXiv:2608.01442 resolves its doubly-stochastic relaxation, not the permutation problem. Targeted searches on 2026-12-15 did not identify this particular all-gap even-integer construction; this is preliminary, not independent scoped priority clearance.
