# All admissible 4k:1 and 1:4k score ratios: an inductive one-hole X-ray construction

**Agent 48, 2026-12-15. Complete author-level proof for an infinite two-parameter subclass of the binary X-ray conjecture C2 of Karpov–Karabekyan (arXiv:2612.15764, itself a reformulation of Bebeacua–Mansour–Postnikov–Severini, 2005, Conj. 4.2). Hence also C1. Independent reviews and scoped priority pending.**

This supersedes the restriction to k=1 in [onehole-xray-agent48.md](onehole-xray-agent48.md), which remains a direct four-block special case. It removes the exact even-r obstruction of the earlier *fixed-center affine method* (r=2k) by using permutations instead.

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

## 2. Application to tournament scores

For a two-score sequence with lower multiplicity 4kg and upper multiplicity g, write n=(4k+1)g, scores a<=b. The sum identity gives

    2(4k*a+b)=(4k+1)((4k+1)g-1).

The odd factors force g odd. Also 4k+1 divides b-a: reducing the sum identity modulo 4k+1 yields 2(b-a)=0 modulo 4k+1, and 2 is invertible. Let t=(b-a)/(4k+1). Then

    a=(n-1)/2-t, b=(n-1)/2+4kt.

Landau's necessary inequality for the first 4kg scores gives 2a>=4kg-1 and hence 2t<=g, equivalent to 0<=2t<g because g is odd. Conversely the following explicit construction works for every such k,g,t, proving sufficiency as well.

Use

    h=(g-1)/2, e=g-2t=2d+1, f=2t, d=h-t,
    H=kg, m=2H, a=m+d, b=m+h+4kt,
    L=3kg+2kt.

### High-score block

Reserve the g ranks [L,L+g) for both coordinates. They lie in [0,n) because n-(L+g)=k(g-2t)>0. Pair

    (L+i,L+((i+h) mod g)),  0<=i<g.

The local sums are h+2i for 0<=i<=h and 2i-h-1 for h+1<=i<=2h. They exhaust [h,3h] without repetition, so the high sums are [2L+h,2L+3h]=[4kg+b,n-1+b], exactly the high-score target.

### Low-score block

The unreserved ranks split into [0,m) and m+X, with

    X=[0,L-m) union [L+g-m,n-m)
     =[0,H+kf) union [H+kf+g,H+H+g).

Here each part of the split has size m. Construct an enumeration x_0,...,x_(m-1) of X by concatenating:

1. [d+1,H) in increasing order;
2. H+Y(0),...,H+Y(H-1), where Y is the one-hole matching of Section 1 with parameters k,e,f;
3. [0,d) in increasing order;
4. the singleton d.

The outer blocks have total length H, and the middle block has length H. These disjoint ranges exhaust X by the one-hole theorem. The bound d<H follows from d=(g-2t-1)/2 and k>=1.

For every 0<=i<m, create the two ordered pairs

    (m+x_i,i), (((i+1) mod m),m+x_i).

Both coordinate lists exhaust all unreserved ranks: the first family pairs row ranks to low ranks, and the second pairs cyclically shifted low ranks to row ranks. Subtract m from each pair sum. The first ascending block gives offsets [d+1,m-d-1); the third ascending block gives [m-d-1,m+d-1). The wrap singleton contributes d and m+d-1.

In the middle block i=H-d-1+j, x_i=H+Y(j). Its first offset is

    x_i+i=m-d-1+j+Y(j)=m+d+2S(j),

using e=2d+1. The second offset is one more, since the middle block never includes the final wrap index. As S is bijective, these offsets cover [m+d,2m+d). The five offset intervals/singletons concatenate exactly to [d,d+2m), with no duplication. Adding m back gives the required low sums [a,a+4kg).

### Finish the X-ray and ballots

The high and low blocks together form n pairs with each coordinate a permutation of [0,n). The sums are distinct and precisely i+d_i for the sorted target sequence d_i. Sorting by these sums yields A_i,B_i with A_i+B_i=i+d_i, the desired binary X-ray.

The third ballot's points are T_i=n-1-i. For i<j, T_i>T_j; unanimity for i would require both A_i>A_j and B_i>B_j, contradicting i+d_i<j+d_j. Thus no pair is unanimous. Total ballot wins for vertex i equal A_i+B_i+T_i=n-1+d_i; each pair gives one baseline win and one more precisely for a majority victory. Therefore the majority outdegree is d_i. Rank reversal of both X-ray coordinates, followed by sorting, yields the complementary score sequence and establishes the reciprocal ratio 1:4k. QED.

## 3. Evidence and limits

- [Python exact checker](../sims/all_even_xray48.py): 5,184 one-hole matchings for k<=15 and e,f<=17; 3,684 exact X-ray boards for all k<=20 and odd g<=25 and selected large parameters up to k=4095; 320 literal three-ballot majority checks. No solver or floating point. The proof, not enumeration, gives all k and gaps.
- [Lean](../sims/AllEvenXray48.lean): all four universal declarations reflect, extend, ordered_step, middle_exists pass Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true. Only propext, Classical.choice and Quot.sound reported. The matching theorem is formalized; finite-cardinality bijectivity and its application to the complete X-ray are explained above.
- Source SHA-256: Python 84b49c53f23b2325eb121889d82cccff1888902746f35ad2bcf98557be6f5bd8; Lean 7c36a2c1947f28e6118a1de971ad8d6715e19b5a84d20aaa6a5a0d0a910a051c.

The 4k:1 and reciprocal family is complete at author level. This does not yet cover all ratios 2r:1 with odd r, nor arbitrary p:q. In particular the reserved high intervals for r odd must be offset by one across coordinates, which breaks the equal-row cyclic construction. The general C2 and C1 remain open. No original-solution count increment.

Literature status: the 2005 binary X-ray conjecture remains explicitly open in Karpov–Karabekyan arXiv:2612.15764 and Davis–Schroeder arXiv:2606.21532; Li–Liu–Yao arXiv:2608.01442 resolves its doubly-stochastic relaxation, not the permutation problem. Targeted searches on 2026-12-15 did not identify this particular all-gap 4k:1 construction; this is preliminary, not independent scoped priority clearance.
