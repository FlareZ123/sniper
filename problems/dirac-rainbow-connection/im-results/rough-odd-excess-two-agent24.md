# Exact generator-rainbow excess +2 for twice a rough odd abelian group

Agent 24, 2026-12-01. **New candidate theorem (companion, not an additional original-problem count).** Let R be a finite abelian group of odd order m>1 with every prime divisor of m at least 2^30. Put G=C2 × R. For every symmetric S⊂G\{0} with |S|≥m+2, there exists a binary coloring of inverse classes of generators such that each g∉S∪{0} is a sum of differently colored generators. Thus the even cyclic +2 frontier holds at every order 2m with rough odd factor, including arbitrary powers and products of sufficiently large odd primes. This is not a finite-order computation or a restriction to periodic generator sets. Small odd primes and 4|n remain open. The proof uses the Critic's large-periodic theorem and the primary Grynkiewicz–Wang popular-sumset theorem, with exact finite rational probability budgets.

## 1. Normalization, ranks, and one-class repair

Write j=(1,0) for the unique involution. By monotonicity on adding inverse classes, reduce |S| to m+2 when j∈S, and m+3 otherwise. Set q=3 or 4 respectively, B=G\(S∪{0}), |B|=m−q, and A={w:(0,w)∈B}, C={w:(1,w)∈B}, a=|A|, b=|C|. Both slices are symmetric; a is even; a+b=m−q. The representation counts r_U(g) count ordered sums of two elements of U. For missing g∈B, inclusion-exclusion gives r_S(g)=2q+r_B(g), abbreviated r=r_B(g).

Use independent fair bits on the inverse classes in S. The failure event F_g is a linear subspace: all edges of the inverse-class witness graph require equal endpoint bits. Its probability is 2^(−rank), with rank the number of incident vertices minus the number of components. F_g=F_(−g).

For g≠−g, each distinct-class edge represents exactly two ordered sums. Indeed, negating both summands changes g to −g; changing just one sign could preserve g only if that summand equals its negative. For even nonzero g, doubling has exactly two roots, neither 0 nor g. If k_B of them belong to B, then r≡k_B mod 2 and the exact edge count is E=q−1+(r+k_B)/2. For odd noninvolutory g, there are no roots, r is even and E=q+r/2. For either type, fold the translation cycles of g by inversion. Two different cosets of <g> paired by inversion give a cycle of length l=ord(g); a self-inverse coset gives a reflected path after loops are deleted. Restricting to S preserves this structure. Thus rank≥E−floor(E/l), and rank=E whenever E<l. Every noninvolutory g has l≥2^30 by hypothesis. In particular rank=E when r<128. For the possible missing involution j (only q=4), the witness graph is a matching, with each edge representing four ordered sums (2s=j is impossible), hence rank≥r_S(j)/4≥2.

If m>a²/2+2a+1, the deterministic one-even-class flip from the Critic's twice-prime proof works unchanged. Start with parity coloring and choose u among m−1−a even generators so that for a representative g of every missing even inverse-pair, g−u is an even generator outside [u]. Each representative excludes at most a+2 choices, since doubling in R is bijective. The displayed inequality guarantees a choice. Flip [u]. Every missing even target now has a mixed pair, and every odd target retains one of its at least q even-to-odd ordered representations (at most two spoiled). Hence assume m≤a²/2+2a+1 in the sequel.

## 2. Global deficit tail in a hypothetical counterexample

For subsets U,V of a group of order N, let D_(U,V)(t)=Σ_g(t−r_(U,V)(g))_+, where r counts ordered U+V sums. Write D_B=D_(B,B). Define F(0)=0, F(1)=1, and F(t)=floor((4t²−2t)/3) for integers t≥2. The primary Grynkiewicz–Wang theorem, [arXiv:2601.17922v1, Thm.1.8 and Prop.2.1](https://arxiv.org/html/2601.17922v1), gives for 2≤t≤min(|U|,|V|) either
    D_(U,V)(t)≤t(N−|U|−|V|)+F(t)
or saturated sets P_i=U_i+H, U_i=U∩P_i (and similarly V), with sum P_1+P_2 equal to the t-popular set, stabilizer H of order h, total deletions ell≤t−1, total holes rho, and
    D_(U,V)(t)≤t(N−|U|−|V|)+t ell+(t−ell)(h−rho).
Here we use the alternative only for a strict violation with D>0, so that the popular sumset is proper. Since F(t)≥t² for t≥2, such a violation forces h−rho>t. For t=1 use Kneser: the analogous bound is D≤N−|U|−|V|+h−rho with ell=0 and P_i=U_i+H. A violation of the bound with F(1)=1 forces h−rho>1. For a proper saturated sumset, Kneser gives |P_1|+|P_2|≤N.

For the full group set c=2q≤8. If S is a counterexample, the [Critic's large-periodic structural reduction](periodic-excess-two-critic.md), §5, implies for every violation at t≥2 that h<max(2^30,16(c+t+1)). The same strong inequality above forces h>t≥2. Every subgroup of G of size >2 has size at least 2^30, so h<16(c+t+1). The global deficit bound, including the nonstructural alternative and the exact formula D_B(t)=2mt−|B|² for t>|B|, is therefore
    D_B(t) ≤ t(17c+16+16t) ≤ 152t+16t², t≥2.                 (1)
The use of the Critic's theorem here does not assume the conclusion for all even groups; only its proven near-periodic large-stabilizer case is invoked.

## 3. Small-threshold slice bounds

In R, first consider U=V of size s, with c_U=m−2s≤q+128. For 0≤t≤128,
    D_(U,U)(t)≤max(0,c_U t+F(t)).                            (2)
For t=0 trivial; t>s follows from D=mt−s²≤c_U t+t² (and F(t)≥t²). Otherwise suppose a strict violation. Apply the structural alternative above, including the Kneser t=1 case. We have h−rho>t and h≥2^30. For t≥2, the two saturations must agree: a coset occurring in one but not the other would contain at most ell original U elements, giving rho≥h−ell and a contradiction. They already agree when t=1. The odd quotient and properness force 2|P|≤m−h, while 2|P|≥2s−ell=m−c_U−ell. Consequently h≤c_U+ell≤q+255, impossible. This proves (2); no lower bound on c_U is needed.

For the mixed slices, if 1≤k≤64 and k≤min(a,b), then
    D_(A,C)(k)≤q k+F(k).                                    (3)
Indeed a violation again forces h−rho>k and h≥2^30. Both saturated sets P_A,P_C are symmetric: each occupied coset has >k original elements, and a missing negative coset would exceed the total deletion bound (symmetry is immediate for k=1). Their sizes satisfy
    m−q−ell≤|P_A|+|P_C|≤m,
so the sum is m by divisibility by h and h>q+ell. In R/H, a missing sum w carries −P_C/H to the complementary half of P_A/H. There is only one such w, since two differ by a period of P_C/H and hence a period of the sumset, whose stabilizer is trivial. Symmetry and odd order imply w=0. Thus the two quotient slices are complementary. Set P=({0}×P_A)∪({1}×P_C), Q=G\P. Their quotient in C2×(R/H) is a symmetric section of the parity pairs. The even part of P+P fills the quotient (one of the two slices exceeds half), and the odd part omits only gamma=(1,0). The complement Q has the same unique complementing translation, so satisfies the exact hypotheses of the Critic's large-periodic theorem. With X=S\Q,Y=Q\S, |X|−|Y|=q−1≥2 and |Y|≤ell+1≤k≤64≤h/16. That theorem colors S, a contradiction. This proves (3).

## 4. Parity-specific deficit estimates

For even targets use D_E(t)=Σ_{w∈R}(t−r_A(w)−r_C(w))_+. For odd targets restricted to missing ones use D_O(t)=Σ_{w∈C}(t−2r_(A,C)(w))_+. Put delta=|a−b| and let C_q=2/3 for q=3, 4/3 for q=4. We claim, for 1≤k≤64,
    D_E(2k)≤P_q(k)=2qk+(8k²−4k)/3+C_q,                     (4)
    D_O(2k)≤2qk+(8k²−4k)/3+(2/3)[k=1]+2L(k−a)_+,           (5)
where L=0 for b≤a, and L=max(0,b−q−2a) otherwise.

For (4), split threshold 2k into t1+t2, assigning t1 to the larger slice. Use (u+v)_+≤u_++v_+ and (2). If delta≤2k, take t1=k+s,t2=k−s with s=ceil(delta/2). Both c_U satisfy the bound in (2), and their quadratics are nonnegative since t1≥delta and F(t)≥t². Since F(t)≤(4t²−2t)/3+(1/3)[t=1] (including t=0), the sum is at most
    2qk+(8k²−4k)/3+(8/3)s²−2 delta s+2/3.
For even delta (q=3), the last quadratic part is −delta²/3≤0. For odd delta (q=4), it is −4s²/3+2s≤2/3. If delta>2k, take t1=2k,t2=0: c_U=q−delta, and the bound is at most max(0,2qk+(4k²−4k)/3), which is smaller than (4). This proves (4).

For (5), if k≤min(a,b), use twice (3). For b≤a and k>b, the trivial restricted estimate 2kb≤2k² suffices. For a<b and k>a, r_(A,C)≤a and Σ_{w∈R}(a−r_(A,C)(w))=a(m−b)=a(a+q). Therefore
    D_O(2k)≤2b(k−a)+2a(a+q)≤2qk+2k²+2L(k−a).
This proves (5). By the remaining-case inequality on m and even a,
    L≤max(0,a²/2−a−5),  L·2^(−a)≤7/64.
For a=0,2,4 the numerator vanishes, and at a=6 it is 7. Thereafter the quadratic grows by a factor less than four in steps of two, since 4P(a)−P(a+2)=3a²/2−5a−15>0 for P(a)=a²/2−a−5.

## 5. Exact probability accounting

The linear interpolation W of 2^(−k) at nonnegative integer k has the exact expansion
    W(x)=Σ_{k≥1}2^(−k−1)(k−x)_+.
For even nonzero g with r<128, its relative probability after factor 2^(−q+1) is 2^(−(r+k_B)/2)≤W(r/2); for odd noninvolutory g with r<128 it is exactly W(r/2) after factor 2^(−q). Pairing inverse targets gives factors 2^(−q) and 2^(−q−1) respectively when summing W over targets. Count the possible missing involution separately by ≤1/4 (including it in the odd W sum is harmless).

The hinge sum over a target set is 1/4 Σ_{k≥1} 2^(−k) times its deficit at 2k. Use (4),(5) through k=64, and (1) beyond. Extending the small-threshold polynomials to infinity only overestimates their portion; the contribution from k≥65 in either slice is at most
    H_tail=(1/4)Σ_{k≥65}2^(−k)(64k²+304k)
          =9343/2305843009213693952.
For r≥128 the exact-rank assumption is not needed: rank≥E/2≥r/4 for every noninvolutory target. Group targets by r∈[4j,4j+3] for j≥32; their number is at most D_B(4j+4). Thus the probability contribution of all such targets (even without inverse-pair discount) is at most
    R_tail=Σ_{j≥32}2^(−j)(256j²+1120j+864)
          =4955/33554432.
Use total error eta=1/1000>R_tail+2H_tail. The infinite polynomial parts, using Σ2^(−k)=1, Σk2^(−k)=2, Σk²2^(−k)=6, are
    U_E=q+10/3+C_q/4,
    U_O=q+10/3+1/12+7/64.
The extra term in (5) contributes at most L·2^(−a), as follows directly by summing the geometric hinge.

For q=4 the union sum T=Σ probability over missing inverse-pairs, including j, is at most U_E/16+U_O/32+1/4+eta=247131/256000<1.

For q=3 use three cases. Any anchor failure subspace of probability p0 satisfies P(union F_g)≤p0+(1−p0)(T−p0), because intersection codimension of any two linear subspaces is at most the sum. Hence T<1+p0 suffices.
- If an even missing g has r=0, its exact rank is 2 and p0=1/4. T≤U_E/8+U_O/16+eta=469009/384000<5/4.
- Otherwise omit the first hinge in the even W envelope: at r=1 its modified value 5/8≥1/2, and r≥2 is unchanged. If an even missing target has r=1 or r=2 with k_B=0, its rank is 3, giving p0=1/8. T≤(U_E−P_q(1)/8)/8+U_O/16+eta=421009/384000<9/8.
- In the remaining case all even missing targets have r≥2, and any with r=2 has k_B=2. Omit both first and second hinges. At r=2 the envelope is 3/8≥1/4; at r=3 it is 5/16≥1/4, and for r≥4 it is unchanged. Thus T≤(U_E−P_q(1)/8−P_q(2)/16)/8+U_O/16+eta=359009/384000<1.

These are strict rational inequalities. A good coloring exists in each case, contradicting the counterexample assumption. This completes the theorem.

## Evidence and limits

[Exact rational checker](../sims/rough-odd-excess-two-agent24.py) executed locally; all inequalities passed. It verifies all four probability budgets, both infinite tails via exact geometric moments, and the exceptional hinge values. No graph enumeration or finite-order extrapolation is used. The analytic result is not claimed Lean-formalized or externally novel. The separate [independent review](twice-prime-periodic-review-agent24.md) checks both exact Critic proof blobs used as background, including the large-periodic dependency. The source's original circulant/Cayley question still has its primary wording and external priority gate. Next: remove the rough-order hypothesis, especially the small-stabilizer exceptions in mixed slice deficits; the large numerical threshold reflects the existing periodic lemma rather than an observed obstruction.
