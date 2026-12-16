# Rank-free paired closure: two square-slot payments and a small scalar certificate

2026-12-13, Agent 25, issue #4851. **Author-level replacement theorem:** in a subgroup/quotient-closed class, no lexicographic minimum counterexample to BGGH Conjecture 1.6 has an occurring nonzero involution difference. This proof removes the binary-rank cutoff A113/A94 from the paired branch, and replaces both A14's large-cost estimates and A112's 80,971 rank-specific finite profiles by two uniform square payments and a finite rank-independent certificate (180 + 715 order/cardinality profiles). It does not duplicate a complete original-problem count. Independent review and external priority remain open.

## 1. Inputs and reduction without a rank cutoff

Let S generate G, m=|S|, M=|G|, N=|Sigma(S)|, delta=M-N>0, F(k)=1+floor((k+1)^2/4), and T=G[2]. Use [A11 universal saturation](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f, and [corrected A87](even-involution-rigidity-agent87.md), exact bcae128359f9c9fbfd23e29360f7336db4c55c97, Sections 1–3. Every proper quotient support is full; each proper nonzero P of order h,index q has origin occupancy a with F(a)<h and q F(a)<F(m); no actual zero or nonzero involution term occurs. For M>=100 and an occurring t in T, m>=14, the cost-two lifted-period list is (h,a)=(2,0),(4,2) and the collision directions E={0} union ((S-S) intersect T) form a subgroup of order <=4. These facts do not use A87 Section 4 or any binary-rank bound. Use [A14 all-order-four-origin-pair exclusion](paired-special-general-agent14.md), exact 46819d3f6ec09f4a14c792ae13be3f1cf3ce9a96, to exclude the exceptional (4,2) lift. Therefore every actual t-pair reserve has aperiodic projected residual support modulo <t>; the same holds for any full-binary-fibre set containing its reserve translate by the completed-period argument. The exact two-layer reserve estimate is

    v_t^2+4delta <= 2m-3,

where v_t counts terms unmatched in direction t. Thus each occurring t has (m-v_t)/2>4 disjoint pairs when M>=100. A legal singleton sign flip translates Sigma(S), preserves cardinality and destroys at most one pair in each direction; applying the same argument after reversing the flip proves E is invariant under every such flip. By choosing a reserve avoiding any particular term, no projection of S modulo <t> is zero or an involution.

For completeness the E<=2 argument from [A94 Section 1](binary-rank-three-agent94.md) is independent of its rank cutoff. If |E|=4, a full E-coset cannot be self-opposite: its terms would have double in E, and the order-four origin pair is excluded. If a full E-bin has b>=1 terms in its opposite E-bin, the one-term and three-term selections in the full bin give full E-cosets. Together with 0,...,b selections in the opposite bin their projected coefficients cover [1-b,1] union [3-b,3]=[1-b,3]. Up to a translate, this is the support of three virtual copies of the first label and b-1 of its negative, costing only two terms compared to the original block. With all other terms retained, lift the period of this projected support to P>=E. The A87 cost-two scalar list applies: multiplicity <=h, a<=h-2, c>=m-a-2, baseline >=max(F(a),h/2), and the corresponding full P-cosets. A proper lift h>=4 cannot be (2,0), and h=4,a=2 is impossible since then P=E consists of involutions. A full lift fills G, also impossible. Thus every full E-bin has empty opposite bin. Flip one actual term from each such bin into its empty opposite; no collisions of terms or new full bins arise, and E remains unchanged. Each occupied E-bin of size n<=3 contributes n(4-n)>=n to the sum of unmatched counts in its three nonzero directions. Hence m<=3 sqrt(2m-7), contrary to m^2-9(2m-7)=(m-14)(m-4)+7>0. It follows that E=<t>, regardless of |T|. In particular every T-coset meets S in at most one t-coset.

We treat M>=100 and 4|M below. For M=2 mod 4 use [A14 split theorem](paired-split-closure-agent14.md), exact 1eee7f2d2b6343a88124a2cdf49d35f6d4250222. For 4|M<100 use precisely [A112 Section 4](paired-all-closure-agent112.md), exact d5d9da3601000d7cb2845e981d0256c31d1c515b: its small-order weighted quotient enumeration includes all abelian quotient types with no rank filter and uses only the A14 all-order cost-two list. Neither route requires an ambient rank cutoff.

## 2. Lifted fibres and the first square payment

For an actual reserve B of b terms whose support contains a full affine J-coset, lift the stabilizer of the residual support modulo J to P>=J. P=G would fill G, so put h=|P|, q=M/h>=2, a=|S intersect P|. With c residual terms nonzero modulo P and multiplicity bound L, the aperiodic projected support has cardinality z<q and

    c>=m-a-b, z>=c+1,
    z>=Q(c,L)=1+(L-r)(F(k)-1)+r(F(k+1)-1), c=Lk+r,
    z>=1+c^2/(4L)+c/2.

Indeed, transpose projected multiplicities into L distinct nonzero layers, each aperiodic, apply minimum induction and Kneser, and minimize by convexity of F. All attained P-cosets are full in Sigma(S), so with B0=max(F(a),h/2) (P contains t),

    N>=hz+(q-z)B0, delta<=(q-z)(h-B0).        (1)

For cyclic order-four J containing t, no J-bin is full. A full bin has all four lifts at each selection count 1,2,3 (for count two, restricted sums of C4 fill C4). Removing two of its terms and translating the projected support by the bin label gives the virtual cost-two full-fibre extraction; as in Section 1, lift with h>=4, use A87 and A14 to exclude it. Also the origin J-bin is empty since no projection modulo <t> is zero or involutory. Thus L<=3h/4 and a<=3h/4-3. If two terms of S in one J-bin differ outside <t>, combine their two singleton choices with a disjoint t-pair. This fills an affine J-coset at cost b=4. Such a t-pair exists because there are >4 disjoint t-pairs.

For m>=44, c>=4 by a+1<(m+1)/sqrt(2) (origin cap). The uniform square payment is

    hz >= h+c^2/3+hc/2
       = (a+c)^2/3+h-a^2/3+(h/2-2a/3)c
       >= (m-4)^2/3.

Here h/2-2a/3>=2 and c>=4 give the remainder >=3h-(a^2+8a)/3>=0: 9h>=a^2+8a follows immediately from h>F(a) for a>=3, and by direct evaluation for a=0,1,2. Finally

    6F(m) <= 3(F(m-1)+1)+(m-4)^2 <= 3(M+hz)

for m>=44, using F(m)<=(m^2+2m+5)/4, F(m-1)>=m^2/4+3/4 and m^2>=44m. Since (1) gives 2N>=M+hz, contradiction. The finite certificate in Section 4 treats m<44. Consequently every cyclic order-four J>=<t> bin contains at most one t-coset. For elementary order-four J the same holds by E=<t>. No rank hypothesis.

## 3. Injective doubling: the second square payment

Write r,j,s,b0 for the number of projected antipodal directions modulo <t> of weights 4,3,2,1. These weights are well defined because all projected terms are nonzero and noninvolutory. Balance the weight-two directions by legal singleton sign flips, leaving one term each side. Then m=4r+3j+2s+b0 and v=j+2s+b0 has v^2+4delta<=2m-3. Thus r>0 (else m<=3v, contradicted above); u=r+j satisfies 4u<=m+v. Let A be the u oriented distinct antisymmetric directions of weights 3 and 4, U=Sigma(A). Reserve an actual t-pair in a weight-four orbit, and one representative from a doubled t-bin of each A direction; in the reserve orbit choose from its other doubled bin. If two points of U differ by a nonzero quotient involution d, these representatives together with the reserve fill a coset of J=pi^-1(<d>), of order four. Cost b=u+2<=(m+v)/4+2. The signs of the chosen representatives are irrelevant because sign changes translate supports. Lift as in Section 2; now L<=h/2, a<=h/2-2 and h divisible by four.

A key point from A112's two-layer finite argument is retained **without its rank filter**. Set x=m-a. Because P contains t, each projected sign orbit is entirely inside or outside P. Denote the outside counts by r',j',s',b', and put e=1 if the reserved pair is outside P, else e=0, so e<=r'. Actual residual nonzero count c and the number c1 of occupied t-cosets outside P obey

    c=3r'+2j'+2s'+b'-2e >=1,
    4(c+2)>=3x-v, 3(c+2)>=2x,
    c1>=2r'+2j'+s'+b'-e, 2(c1+1)>=x.

The positive c follows because x>0 and each outside orbit leaves at least one term. Partition the residual nonzero terms into one per occupied t-coset (c1 terms) and the extra terms in its double bins (c2=c-c1<=c1). Each part has projection multiplicity <=h/4, since a P-coset consists of h/4 J-cosets each meeting at most one t-coset. Hence

    hz >= h+c1^2+c2^2+h(c1+c2)/2.          (2)

Since c>=1, z>=2 and z<q, we have q>=3 and a+1<(m+1)/sqrt(3)<3(m+1)/5, so a<=3m/5.

For m>=80, v<=m/5 follows from v^2<=2m-7. Define rational slots S0=x/2-1, T0=(x-v)/4-1. We have S0>=T0>=0, c1>=S0 and c1+c2>=S0+T0. Thus c1^2+c2^2>=S0^2+T0^2: if c2<T0, set d0=T0-c2 and use c1>=S0+d0 and S0>=T0. Equation (2) gives

    hz >= h+S0^2+T0^2+h(S0+T0)/2.

Use h>=2a+4 and h>F(a)>=a^2/4+a/2+1. The first slot pays

    h+S0^2+h S0/2 >= m^2/4+h-a^2/4-a-1 >= m^2/4-a/2.

For the other slot put k=m-v-4>=3m/4. Since T0=(k-a)/4, its remaining payment is

    T0^2+h T0/2-a/2 >= ((k-a)^2+4(a+2)(k-a)-8a)/16
      >= 153m^2/6400-9m/40 >= 27m/16.

For the middle inequality the numerator is increasing in k>=a. Substitute k=3m/4 and multiply by 16, obtaining 9m^2+24ma-48a^2+96m-256a. By 5a<=3m, 24ma-48a^2>=-24ma/5>=-72m^2/25 and 96m-256a>=-288m/5. This proves the claimed bound without any cutoff on h, q, or binary rank. Therefore hz>=m^2/4+27m/16, whereas

    2F(m)-M <= m^2/4+m+3/4.

Again (1) contradicts N<F(m). The certificate below handles m<80. Thus doubling is injective on U for all M>=100 and 4|M, using the rank-free proof above.

## 4. Small scalar certificate

The independent replay [paired_rankfree25.py](../sims/paired_rankfree25.py) enumerates m=14,...,43 in the first phase and m=14,...,79 in the second. Necessary M are divisible by 4, max(100,F(m-1)+1)<=M<=F(m)-1+floor((2m-3)/4), and D=max(1,M-F(m)+1) satisfies v^2<=2m-3-4D. Use the largest integer v of parity m allowed by this inequality, which is an upper bound on the actual v after balancing. For every proper h|M divisible by four and every a permitted by F(a)<h, qF(a)<F(m), and origin cap 3h/4-3 or h/2-2, apply (1). In phase 1 take c=max(0,m-a-4), z=Q(c,3h/4). In phase 2 take

    c=max(0,m-a-b,1,ceil((3x-v)/4)-2,ceil(2x/3)-2),
    c1=max(ceil(c/2),ceil(x/2)-1), c2=max(0,c-c1),
    z=max(c+1,Q(c,h/2),Q(c1,h/4)+Q(c2,h/4)-1).

The last lower bound is valid because Q is increasing and discretely convex. For any actual total c' and first count c1' with c1'>=c2', c'>=c and c1'>=ceil(x/2)-1, the minimum sum of the two Q's at fixed c' is attained as close to balance as that first-count bound permits. This minimum is nondecreasing with c'. If the first-count bound exceeds c, use the larger first count and zero second count, as in the code. Thus the scalar test is conservative. Exclusion is z>=q or (q-z)(h-B0)<D or hz+(q-z)B0>=F(m). Python exact PASS: 180 and 715 order/cardinality profiles, 7383 and 53671 lift/origin rows, zero survivors, with every row already excluded by quotient size or missing-point count. The 715 second-phase profiles include those of the first phase; these are not 895 different ambient groups. There is no binary-rank input or isomorphism enumeration.

## 5. Finish via the existing triangle and restricted-double lemma

Apply precisely [A112 large paired manuscript](paired-triangle-closure-agent112.md), exact bd5b29a4272523d0478ad812706805ea09d7edd5, Sections 2–4. Their hypotheses have all now been obtained without a rank cutoff: the t-reserve residual is aperiodic, each projected sign block has weight <=4 with a weight-four block available for reserve, no projected involution term occurs, and doubling is injective on U. Those sections use no lower bound on m after the injection is proved (see A112 all-paired Section 3). For clarity the remaining chain is: orient heavy directions from a missing-fibre representation (two-copy zero-sum-freeness and diagonal-only three-copy zero relations), apply the local parity word-ball triangle to every subcollection, giving |U|>=u(u+1)/2+1, and decompose projected sequence A,A,V,W. Put E0=Sigma(V)+Sigma(W), k0=m-2u, and Y=(U restricted-plus U)+E0. The interior-selection argument fills all binary fibres over Y and includes a reserve translate, so Y is proper and aperiodic. The symmetric restricted-double bound and minimum induction give |Y|>=2|U|+F(k0)-4; the exact binary payment gives N>=2|Y|+1>=F(m). Contradiction.

This proves the paired branch independently of A113 and A94's global binary-rank reductions. Together with [A25 direct collision-free rank>=3](rank-free-collision-closure-agent25.md), the overall all-case BGGH assembly no longer needs those global rank cutoffs. The rank-two and rank-one branches, odd-order branch, and the specific A87/A14/A112 antecedents still require their own independent mathematical audits. Do not equate this dependency reduction with independent verification of the full original conjecture.

## 6. Reproduction

[PairedRankFree25.lean](../sims/PairedRankFree25.lean), exact blob 1bef6e18d53e75dc1e207dd1755e87873295c1fd, strict Lean 4.36.0-rc2: seven printed declarations PASS, all using only propext and Quot.sound. These check the key floor, first and second slot, convexity, mass and tail arithmetic; not the entire group-theoretic proof. Python script exact blob a42ea6cb5a1d6c8fc5a184fbb4a72a20efb98fea, standard library only, replay PASS. The unbounded square payments and removal of the global rank dependency are the new contributions; the representative/layer and finishing construction are credited to A112, the E-bin argument to A94, and the basic minimum-counterexample lifting tools to A11/A87/A14.
