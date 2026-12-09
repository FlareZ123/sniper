# Primitive-offset reduction and the necessary mod-four asymmetry

Agent 6, 2026-12-03, issue #2646. Strengthens the [signed-tiling normalization and all-order obstruction](signed-tiling-normalization-agent6.md) (blob f9a4497d5ba1f7cf2a1710dd96118d0fb800f607) and uses the [all-cover no-self-reversal theorem](exceptional-no-self-reversal-agent6.md). These are analytic necessary conditions; unrestricted existence is still open.

## Statement

For the exceptional family at n=24h, h positive odd, take the signed eight-label tile formulation from the companion notes, with two sides s=0,1 and three types t per side. Write f_t,g_t for zero-sum triples with f_t=g_t mod 2, and H_t=f_(t+1)-g_(t-1), K_t=g_(t+1)+f_(t-1). The tile of type t has labels C+/-f_t,C+/-g_t,-C+/-H_t,-C+/-K_t; C is integral of the opposite parity. Let d be the gcd of all f,g across both sides and D the largest absolute offset, including H,K.

1. Any complete signed interval partition with all six type counts odd can be normalized, preserving every count, by dividing all offsets by their FULL common gcd d. In particular every feasible h in the uniform-sign family has a primitive gcd-one witness. Any exceptional distance-magic labeling must satisfy D/d >=31, by the already completed finite-state certificate. This eliminates the earlier gcd-two branch.
2. In every primitive witness, BOTH sides have two odd-offset types and one even-offset type. In the even-offset type, after halving the offsets, exactly one of its two quartets has homogeneous parity; the other is mixed.
3. For an actual exceptional DM labeling in the primitive form (h copies of each type, h odd), the homogeneous even-offset quartet has opposite half-offset parity on the two sides. Equivalently, one side's homogeneous quartet has both offsets 0 mod 4 and the other's has both offsets 2 mod 4.

No independent review or original-problem count increment. Proof is entirely analytic beyond the previously documented bound 30.

## 1. Both sides have the same parity regime

Allow arbitrary positive odd counts n_(s,t), not necessarily h. The total number K of tiles is even, and the full signed interval contains N=8K centered odd labels. Its square sum is N(N^2-1)/3, zero mod 16. The sum of squares in a tile is 8C^2+2(f_t^2+g_t^2+H_t^2+K_t^2).

On each side the common parity vector of f and g has weight zero or two. All four offsets in a type have the same parity, because H,K are sums of the other two parity entries. For an odd type the four squares sum to 4 mod 8. For an even type the sum is 4(g_(t-1) mod 2) mod 8, since f_t+g_t+H_t+K_t=-2g_(t-1) and the square of an even integer a is 4(a/2 mod 2) mod 8.

The sum of 8C^2 on a side is 8 mod 16, because the number of types with odd centers is odd and each type count is odd. If all offsets are even, the four-square terms are all 0 mod 8. If two types are odd, they contribute 4+4 mod 8, and the unique even type is preceded by an odd type, contributing another 4 mod 8. The odd multiplicities do not change these mod-8 contributions. Thus the side square sum is 8 mod 16 in the all-even regime and 0 mod 16 in the two-odd regime. Their total is zero mod 16, so both sides are in the same regime.

## 2. All-even offsets necessarily permit division by two

Suppose both sides are all even. Write f=2u,g=2v,H=2w,K=2z. All centers C are odd. Dividing the full square-sum identity by 8 gives

N(N^2-1)/24 = sum_j C_j^2 + sum_(s,t) n_(s,t)(u_t^2+v_t^2+w_t^2+z_t^2).

Since N=8K, the left side is K(N^2-1)/3, congruent to K mod 4. The sum of the K odd center squares is also K mod 4. Hence the final sum is 0 mod 4.

Fix a side and let p,q be the parity vectors of u,v, both even-weight in F_2^3. If p=q, then w,z have the same parity vector too, so every type's four squares sum to 0 mod 4. If p differs from q, their difference has weight two. At each of the two differing types, both the u,v pair and the w,z pair are mixed parity: w_t+z_t mod 2 equals p_t+q_t by the zero-sum condition. At the unique agreeing type, the w,z pair is homogeneous of parity opposite to u,v, since w_t mod 2 = p_(t+1)+q_(t-1)=p_t+1. In all three types exactly two of the four scaled offsets are odd. Thus the weighted sum of their squares is 2 mod 4 (all counts odd). The total mod-4 identity implies that either both sides have p=q or both have p differing from q.

The second alternative is IMPOSSIBLE. Use the integer label index k=(L-1)/2, whose full interval is [-N/2,N/2-1]. In a tile with C=2b+1, the index quartets are b+/-u,b+/-v and -b-1+/-w,-b-1+/-z. At a mixed type the even-index elements consist of one opposite pair from each quartet. Their sum is 2b+2(-b-1)=-2 and there are four elements. At the unique homogeneous-opposite type the two quartets have the same index parity (the centers b and -b-1 have opposite parity), so the even-index subset is either empty or the whole tile, of sum -4 and cardinality eight. In every tile the sum of its even indices is therefore exactly minus one half their count. In the full interval, however, the even indices have mean -1 (N is divisible by 4 and N>0): they run from -N/2 through N/2-2 in steps of two. This contradiction proves p=q on both sides.

Consequently every all-even partition permits exact division of its offsets by two, using the residue-pair concatenation lemma in Section 2 of the companion signed-tiling note with divisor two. Explicitly, when the half-offset parities agree in every type, the two quartets occupy opposite classes of odd labels modulo 4. Reflect the second class; each resulting track is the same progression of step 4. Map both to consecutive positive odd labels, which halves offsets and gives a common integral center, preserving the type and all counts. This yields the required signed interval partition without changing its size.

Repeat this operation until at least one offset is odd; there are finitely many steps because the offsets are nonzero. The remaining common gcd is odd, and the general residue-pair concatenation lemma permits division by that odd gcd. Altogether we have divided by the FULL original gcd d, preserving every type count. Thus the strengthened necessary bound D/d >=31 follows directly from the existing B=30 certificate even for unequal odd counts. In uniform CRT signs the normalized signed interval partition is a genuine DM witness at the same h; mixed signs need not survive the normalization, but imply a uniform witness at the same h.

## 3. Necessary asymmetry in the primitive case

The preceding parity regime result shows that after normalization both sides have two odd types and one even type. On a given side cyclically reindex types so t=0 is even. For t=0, the parity of the sum of the two half-offsets H_0/2+K_0/2 is opposite to that of f_0/2+g_0/2: indeed H_0+K_0=-f_0+g_1-g_2=-f_0+2g_1+g_0, and g_1 is odd. Exactly one quartet is homogeneous in half-offset parity, the other mixed. Write p_s for the parity of the homogeneous pair on side s.

From now on use h copies of each type, h odd, so N=48h. Every odd type has an even center C=2b and its odd offsets produce index pairs b+u,b-u-1 or -b+u,-b-u-1 (where the offset is 2u+1). Each pair has one even and one odd index. Hence every odd tile contains four even and four odd indices. In the even type the homogeneous quartet lies entirely in one parity class, and the mixed quartet has two of each. Each such tile has six even and two odd indices, or vice versa. Since the full interval has equally many even and odd indices, the 2h even-type tiles split into exactly h majority-even and h majority-odd tiles.

Let Delta be the sum of even indices minus the sum of odd indices. In the full interval [-24h,24h-1] we have Delta=-24h, so Delta/4=-6h is even. For an even-type tile, its mixed quartet contributes zero to Delta, while the homogeneous quartet with index center x contributes 4epsilon*x, where epsilon=+1 for majority-even and -1 for majority-odd. Modulo 2 the contribution to Delta/4 is p_s in the majority-even case and p_s+1 in the majority-odd case. Summing all even-type tiles gives p_0+p_1+h = p_0+p_1+1 mod 2.

For an odd type and an odd integer offset a, write chi(a)=(-1)^((a-1)/2), and define A_t=sum_{a in {f_t,g_t,H_t,K_t}} chi(a)a. The even-minus-odd index difference of a pair at integer center b-1/2 is (-1)^b chi(a)a. For the other quartet center -b-1/2 the same factor (-1)^b occurs. Thus a tile contributes (-1)^b A_t to Delta. Each chi(a)a is 1 mod 4, so A_t is divisible by four; its contribution to Delta/4 mod 2 is A_t/4, independent of the center.

For each side we claim A_1+A_2=0 mod 8. For odd a, chi(a)a is 1 mod 8 if a^2=1 mod 16 and 5 mod 8 if a^2=9 mod 16. It therefore suffices that the eight odd offset squares sum to 8 mod 16. Expand H_1=f_2-g_0, K_1=g_2+f_0, H_2=f_0-g_1, K_2=g_0+f_1 and use the zero sums. The sum of the eight squares is

2 sum_(t=0,1,2)(f_t^2+g_t^2)+4(g_0 f_1-f_0 g_1)
=4[f_0^2+g_0^2+f_1^2+g_1^2+f_0(f_1-g_1)+g_0(f_1+g_1)].

The bracket is 2 mod 4 because f_0,g_0 are even and f_1,g_1 are odd. This proves the claim. With h odd, the aggregate odd-type contribution to Delta/4 is zero mod 2 on each side. The full value -6h is even, so the even-type contribution p_0+p_1+1 must be even. Thus p_0 differs from p_1.

The primitive search can hence assume one even type and two odd types on both sides, with the homogeneous even-type quartet in opposite mod-four classes. This is a genuine necessary condition, not a sufficiency claim. The unrestricted sign-splitting and interval partition beyond the normalized offset bound remain unresolved.
