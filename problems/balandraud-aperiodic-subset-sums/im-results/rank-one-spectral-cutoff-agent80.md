# Conditional rank-one bound via aggregate extraction and spectral rectification (A80)

**Result (2026-12-12).** Under the pinned rank-one reductions below, every collision-free rank-one minimal counterexample to BGGH has m=|S|<2^22 and |G|<=2^43, without assuming cyclicity of G or its generated subgroups. This supersedes the cyclic specialization m<2^28 (A80) and dramatically strengthens the general effective m<2^270 (A107). This is an analytical size reduction, not a census of the remaining cases, and not a solution of BGGH. Independent review and source-priority checks remain open.

## Inputs and notation

Work in the minimal-counterexample normalization of A11: S is a generating zero-free set of distinct elements, m=|S|, N=|G|<2F(m)<=m^2 (m>=4), all proper smaller aperiodic sets satisfy the target inequality, and Sigma(S) is aperiodic. Here Sigma includes the empty sum, F(v)=1+floor((v+1)^2/4), Q(v)=v(v+1)/2. Rank one means |G[2]|=2. Denote by E={0} union S union (-S) the signed envelope, and by u the number of singleton antipodal orbits of S.

The precise conditional inputs, at the blob identities shown, are:

* quotient-saturation-agent11.md, 9e77a82b2e20162a8d6cf0b4067581b14930469f: ambient bound and minimality.
* even-paired-midpoints-agent94.md, 9ab196784165b087546c8991c132f7aac20251e3: t (the unique nonzero involution) is absent and independent singleton sign changes preserve the minimal collision-free situation.
* rank-one-affine-extraction-agent94.md, 08f7aa475bed67750741e356424ff5f63b34c335: when m>=4096 no actual subcollection of size <=sqrt(m)/16 has a full affine nontrivial-subgroup coset in its subset sums. This applies to every admissible sign equivalent.
* collision-free-rank-one-faithful-agent112.md, 23ea711e24cedcd36ed4808dc7cfe9f89de3abbb: u^2<=32m(12D+49), D=ceil(log2 m).
* rank-one-full-kernel-agent94.md, 1c0babec144a0471f672e613776c2007fa47331e: if P union (-P) is an actual paired subcollection with P antisymmetric, |Sigma(P)|>=Q(|P|)+1.

All are author-level conditional antecedents, not certified independently by the present proof. Every subset of S has aperiodic subset sums, because any period would persist on adding the remaining subset sums. The same applies in its own generated subgroup. We use Kneser's theorem and Lev, *Small doubling in groups with moderate torsion*, arXiv:2008.09380v2, Theorem 2 (https://arxiv.org/abs/2008.09380). The theorem's text was checked in the PDF extraction; image rendering of page 2 was unavailable. No Green--Ruzsa inverse-theorem constant is used. Below assume m>=2^22.

## 1. Aggregate orbit-disjoint extraction

**Lemma 1.** For every X subset E and every nontrivial subgroup H of G,

    |X+H| >= 2|X|-c,     c=20D.

In fact let h=|H|, L=ceil(log2 h), J=L+ceil(log2 L). Then 2|X|-|X+H|<8J. Indeed L<=2D, J<=2D+ceil(log2(2D))<=(5/2)D for D>=22, and 2J<=5D<=sqrt(m)/16. The last inequality follows from (80D)^2<=m: check D=22 at m=2^22, D=23 at m>=2^22, then use m>2^(D-1) and 2(D/(D+1))^2>1 inductively.

Suppose the aggregate deficit is at least 8J. Select pairs one by one. After i<J pairs, delete from X zero and all signs of the 2i used endpoint orbits, at most 4i+1 points. For the remaining X_i, every prescribed nonzero d in H satisfies

    |X_i intersect (X_i+d)| >= 2|X_i|-|X+H| >= 8J-8i-2 >= 6.

Both sets in the union lie in X+H. Among the ordered witnesses x-y=d, at most two have x=-y, since multiplication by 2 has kernel of order two. Thus a pair can realize any such d with two new distinct nonzero antipodal orbits.

Start with B_0={0} in H. If B_i is not H, average over d in H: the complement of B_i union (B_i+d) has mean |H\B_i|^2/h. The choice d=0 has strictly greater complement, so a nonzero d achieves at most the mean. Realize that d with a new pair. Then for B_{i+1}=B_i+{0,d} the complement fraction is at most the square of the old one. After L steps it is <=(1-1/h)^(2^L)<1/2, by (1+1/(h-1))^h>2. After another ceil(log2 L) steps it is <2^(-L)<=1/h, hence zero. Stop early if full.

All endpoints are actual terms after legal singleton sign changes, since the used antipodal orbits are mutually disjoint. Choosing exactly one endpoint per pair realizes an affine translate of B_J=H. At most 2J actual terms suffice, contradicting cheap affine extraction. This proves the lemma.

The essential improvement over a density estimate in one coset is that witnesses may be taken across any occupied H-coset. Even order H is allowed.

## 2. Two consequences for an arbitrary descendant

Let W be an actual antisymmetric subcollection of S with s=|W|, A={0} union W union (-W), a=2s+1, L'= <W>, n=|L'|. Assume

    s >= R=ceil(2m/15)+3,     n >= (297/512)s^2.

In particular s>60736, a>=8c (indeed a>=4m/15, m>=600D, by the same dyadic check). For every nontrivial proper H<=L',

    |A+H|-|H| >= 5a/4.                         (1)

Writing k=|A+H|/h, generation gives k>=2. If k>=3 then (k-1)h >= (2/3)kh >= (2/3)(2a-c) >=5a/4 by Lemma 1. If k=2, the symmetric two-element generating image containing zero has order two, so h=n/2 >= 297s^2/1024 >5a/4.

Moreover, if nonempty C,D' subset A have C+D' contained in a coset of a proper subgroup, then

    |C+D'| >= |C|+|D'|-c.                     (2)

The stabilizer H of C+D' is proper. If trivial, this is Kneser with loss 1<=c. Otherwise Kneser and Lemma 1 give |C+D'| >= 2(|C|+|D'|)-2c-|H|; periodicity gives |C+D'|>=|H|. Averaging the two inequalities proves (2). Note that (2) is not an assumption of near-injectivity in the quotient.

## 3. Strong deletion for small supports

Suppose further that b=|Sigma(W)|<=Q(s) and beta=min(b,n-b)>=s^2/4. We prove that some w in W satisfies

    |Sigma(W\{w})| <= b-(27/26)s.              (3)

Let B be the smaller of Sigma(W) and its complement in L', so |B|=beta. Define lambda(x)=|(B+x)\B|; it is invariant under negating x or complementing B, and subadditive under adding shifts. Let alpha=max_{w in W} lambda(w). It suffices to show alpha>=27s/26, since Sigma(W\{w}) is contained in the intersection of Sigma(W) and its translate by -w, which has size b-lambda(w).

Assume alpha<27s/26.

### 3.1. Large doubling forces a contradictory boundary

Suppose |2A|>(133/64)a. Put e=floor(5s/64), g=2s+e. For every integer j>=1,

    |jA| >= min(n,jg-e+1).

The j=1 equality is immediate. If jA is full there is nothing to prove; if it has a nontrivial proper stabilizer, Kneser and (1) imply |jA|>=j*(5a/4)+1>=jg+1. If aperiodic, apply Kneser to floor(j/2) copies of 2A and, for odd j, one A. Because |2A|-1>4s+5s/32>=4s+2e, the result is at least 1+2sj+2floor(j/2)e>=1+jg-e.

Choose the 2beta-1 shortest distinct nonzero shifts from L'. There are enough as 2beta<=n. The i-th has word length at most ceil((i+e)/g)<=i/g+2. The sum of lengths is <2beta^2/g+4beta. Across these shifts the sum of boundaries is at least beta^2: the total intersection |B intersect (B+x)| over *all* nonzero shifts equals beta(beta-1). Subadditivity therefore implies

    g*beta <= alpha*(2beta+4g).

Since beta>=s^2/4 and g<=3s, if 2alpha+72<g then (g-2alpha)beta>18s^2 whereas 4alpha*g<2g^2<=18s^2, impossible. Thus alpha>=g/2-36>=s+5s/128-36.5>=27s/26 for s>=60736 (difference of slopes is 1/1664). Contradiction. Consequently

    |2A| <= (133/64)a.                         (4)

### 3.2. A small boundary implies a short character arc

The mean lambda(x) over all L' equals beta(1-beta/n)>=beta/2>=s^2/8. With j=floor(s/10), every x in jA has lambda(x)<=j alpha <27s^2/260 <s^2/8. Thus jA is proper.

Use the lazy averaging convolution operator P=(I+T_A)/2 on L', where T_A convolves by uniform probability on A. The eigenvalues indexed by characters chi are

    lambda_chi = (1 + (1/a) sum_{x in A} Re chi(x))/2.

They are real in [0,1] because A is symmetric; the trivial character has eigenvalue 1 and no other character has eigenvalue 1 because A generates. Suppose every nontrivial eigenvalue is <=1-epsilon with epsilon=1/(4a). For the Chebyshev polynomial T_j of the first kind set

    p_j(t) = T_j(2t/(1-epsilon)-1) / T_j((1+epsilon)/(1-epsilon)).

Then p_j(1)=1 and on [0,1-epsilon] its absolute value is at most 2/z^j, where z=(1+sqrt(epsilon))/(1-sqrt(epsilon))>=1+1/sqrt(a). These follow from |T_j(t)|<=1 on [-1,1] and T_j((z+z^(-1))/2)=(z^j+z^(-j))/2.

Let d=ceil(sqrt(a)). By the binomial theorem (1+1/d)^d>=2, so z^j>=2^floor(j/d). Here d<=(3/2)sqrt(s) for s>=256, since sqrt(2s+1)+1<=(3/2)sqrt(s). Hence

    j/d >= sqrt(s)/15-1 >= 4sqrt(m)/165-1 >= 2D+2.

The middle inequality uses s>=2m/15 and sqrt(2/15)>4/11. The last follows from 4sqrt(m)/165>=2D+3: check D=22,23 at m=2^22, then (165(2D+3))^2<=16*2^(D-1) inductively for D>=23. Therefore z^j>=2^(2D+2)>2n, since n<=N<=m^2<=2^(2D). Every nontrivial |p_j(lambda_chi)|<1/n.

As p_j has degree j, the convolution kernel of p_j(P) is supported on jA, including all lower powers because 0 is in A. At a missing group element, Fourier inversion gives zero, yet the trivial-character contribution is 1/n and the absolute sum of the others is <(n-1)/n^2<1/n. Contradiction. Some nontrivial chi therefore has lambda_chi>1-epsilon. Equivalently

    sum_{x in A} (1-Re chi(x)) < 1/2.

All summands are nonnegative, so Re chi(x)>1/2 for every x in A.

### 3.3. Nonsplit-safe rectification, then Lev's theorem

Write the character as a surjection psi:L' -> Z/qZ followed by the standard character, with q>=2. Each x in A has a unique centered representative r(x) of psi(x) with |r(x)|<q/6. Also r(-x)=-r(x). Let H=ker psi and choose y in L' with psi(y)=1. Lift A to

    A' = {(r(x), x-r(x)y): x in A} subset Z direct-sum H.

The homomorphism f:(j,h)->jy+h maps A' bijectively to A, and maps 2A' bijectively to 2A: equality of images forces the integer-coordinate difference to be divisible by q but of absolute value <4q/6<q, hence zero, and then the H-coordinate difference is zero. In particular |2A'|=|2A|. No splitting of the original cyclic quotient is required.

The symmetric integer image contains zero and a nonzero point (generation), so has odd cardinality at least 3. If exactly three levels (-r,0,r), the fibers have sizes x,y_0,x. Summing the pair-sum bounds (2) over five distinct levels of the lifted double sumset gives

    |2A'| >= 6x+2y_0+max(2x,2y_0)-5c
           >= 3a-5c >= (19/8)a > (133/64)a.

For example the two extreme levels contribute 2x-c each; the two adjacent levels x+y_0-c each; the center at least max(2x,2y_0)-c. These estimates apply downstairs by injectivity and proper containment in character fibers. This contradicts (4). Thus the number of integer image points is at least five.

Lev's Theorem 2 applies to A' in Z direct-sum H (doubling strictly less than 3(1-1/5)|A'|). It supplies an arithmetic progression P' and finite K<=H containing A' in P'+K, with (|P'|-1)|K|<=|2A'|-a. Map downstairs. The subgroup K_0=f(K) has |K_0|=|K|, and is proper because contained in ker psi. If nontrivial,

    |A+K_0|-|K_0| <= (|P'|-1)|K| <= (69/64)a,

contradicting (1). Thus K is trivial. The image of P' is an ordinary progression containing A, with length at most (69/64)a+1. Its step generates L' since it contains zero and A generates. Thus L' is cyclic. The progression length bound is <n/2, so its points are distinct and, after placing the coordinate of zero at 0, all coordinates lie in (-n/2,n/2). Symmetry forces the extremal coordinates of A to be opposite. Hence after orienting signs, W consists of s distinct positive integer weights at most J_0<=(69/64)s+1.

Their total is at most

    sJ_0-s(s-1)/2 <= (37/64)s^2+3s/2 < (297/512)s^2 <= n

since s>768. Distinct integer subset sums cannot collide modulo n. Sorted positive distinct weights yield at least Q(s)+1 integer subset sums: when the i-th weight is added, the new total and the new total minus each of the i-1 earlier weights all exceed the old total and are distinct. Independent sign orientation only translates subset sums. This contradicts b<=Q(s), proving (3).

## 4. Balanced descent and effective cutoff

The near-symmetry input implies u<=m/20 because 12800(12D+49)<=m. Check D=22,23 at m=2^22 and then double the right side at each subsequent dyadic step.

Split S into two actual antisymmetric halves, placing opposite members of each intact pair in different halves and distributing singleton terms as evenly as possible. Their sizes are floor(m/2),ceil(m/2). If both satisfy the strong triangular bound Q(size)+1, Kneser and aperiodicity of their sum give

    |Sigma(S)| >= Q(floor(m/2))+Q(ceil(m/2))+1 = F(m).

So one half W_0 fails, with size s_0>=floor(m/2) and b_0<=Q(s_0). The number v of singleton terms in it is <=ceil(u/2)<=m/40+1/2.

Set R=ceil(2m/15)+3. For any descendant W of size s>=R, let P consist of the remaining intact-pair representatives, p=|P|>=s-v>=13s/16 because v<=3R/16. Then Sigma(W)-Sigma(P) equals the subset sums of the actual subcollection W union (-P), which is aperiodic and hence not all of its nontrivial span L'=<W>. A missing point z supplies disjoint Sigma(W) and z+Sigma(P). Therefore

    b>=F(s)>=s^2/4,
    n-b>=|Sigma(P)|>=Q(p)+1>=p^2/2,
    n>=s^2/4+(13/16)^2*s^2/2=(297/512)s^2,
    min(b,n-b)>=s^2/4.

These are precisely the hypotheses needed in Section 3 as long as b<=Q(s). Deleting the term in (3) preserves this failure. Descend to R and telescope:

    Q(R)-b_R >= [s_0(s_0+1)-R(R+1)]/52.

But Q(R)-F(R)<=R^2/4, so s_0(s_0+1)<=14R^2+R. Since 15R<=2m+60,

    (m^2-1)/4 <= s_0(s_0+1) <= 14R^2+R
      <= 56m^2/225 + 226m/15 + 228 < (m^2-1)/4

for m>=2^22. The last comparison amounts to m^2/900>226m/15+228.25. Contradiction. Thus m<2^22, and N<2F(m)<=2^43+2; N even gives N<=2^43.

## Evidence and scope

Companion sims/RankOneSpectral80.lean checks eight arithmetic implications: orbit reserve, aggregate kernel gap, pair-sum loss, three fibers, no wrap, deletion surplus, radius gate and balanced endpoint. Tested locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all eight pass and have only propext, Quot.sound. It is not a formalization of Fourier analysis, Kneser, Lev or the antecedents. The argument introduces both aggregate orbit-disjoint extraction and a Chebyshev short-arc bridge directly from failure of word-ball saturation, neither of which uses an unspecified proper-model constant. The remaining finite range is enormous; the original problem remains open. Next target: sharpen the inexpensive extraction budget and the paired-core coverage, and replace the total-weight no-wrap condition by a dense integer subset-sum interval argument.
