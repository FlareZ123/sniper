# Complete elementary classification for the four-symbol alphabet

Director, 2026-12-08. Companion to Dougherty-Bliss–Elizalde, *Necklaces, subset sums, and cyclic permutations*, [arXiv:2603.15830v2](https://arxiv.org/abs/2603.15830v2), Definition 4, Problem 6.6; see [A41's effective general theorem](effective-exception-classification-agent41.md) (exact blob 4aeff707b0a86f5c1bd72d691a1d25ceb7369113) for the source and general character formulas. A41's finite scan found no quaternary exceptions, but its closed-form result was for prime alphabets and selected composite subranges. The proof below settles the entire q=4 slice analytically. It is an author-level companion, not another original problem count. A bounded search for the paper/title, q=4 and equality on 2026-12-08 found no matching theorem; A3 independently ACCEPTs the exact proof mathematically ([review](independent-review-agent3.md)); further companion review and scoped external priority remain pending. The [exact reviewed bytes](reviewed-blobs/9213035f5cbd148f8f74883a44cb4b3675e88e07/im-results/quaternary-classification-director.md.blob) are preserved.

## Theorem

For n≥1, 0≤k≤n and 0≤r<n, let S count digit vectors in {0,1,2,3}^n with total k and cyclic moment r modulo n; let N count rotation classes of such words whose co-period (number of repeats) divides r. Then

    S=N  iff  k<4 or n is odd or k is odd.

Moreover if k>4 and n,k are even, sign(N−S)=(-1)^r. For k=4 the sign may differ but equality is still impossible when n is even. This is the literal source range; no statement about k>n is intended.

## 1. Difference formula and special factorization

Write g=gcd(n,k) and c_d(r)=sum_{a|gcd(d,r)} a mu(d/a). A41's independently derived character/Mobius formula gives

    n(N−S)=sum_{d|g} c_d(r) Delta_d(n/d,k/d),
    Delta_d(M,L)=[y^L] ((1-y^4)^M-(1-y^(4/s))^(s M))/(1-y)^M,
    s=gcd(4,d).

For completeness, each character of order d on Z/n has every dth root n/d times, yielding the numerator and denominator products shown; primitive-word Mobius inversion, summed over co-periods dividing gcd(n,k,r), gives the c_d coefficient of the word generating function. Odd d contributes zero. If n or k is odd, or k<4, all terms vanish. If k=4 and g>1 is even, d divides 4 and every even divisor d gives Delta_d=n; hence N−S=g 1_{g|r}−1, never zero.

For n=2m, k=2l>4, 3≤l≤m, put h=gcd(m,l). For M≥L≥1 define

    O(M,L)=sum_{j odd} binom(M,j) binom(M,L−2j),
    E(M,L)=sum_{j even} binom(M,j) binom(M,L−2j),
    W(M,L)=E(M,L)+O(M,L).

As usual out-of-range binomials vanish. These count pairs of subsets of two disjoint M-sets with weights 2 and 1, respectively, and O/E record the parity of the weight-two subset. The key factorization is

    (1+y+y^2+y^3)^M=(1+y)^M(1+y^2)^M,
    (1-y^2)^(2M)/(1-y)^M=(1+y)^M(1-y^2)^M.

Thus for d=2e, e|h,

    Delta_(2e)(M,L)=2 O(M,L)                    if e is odd,
                   W(M,L)−(-1)^L binom(3M,L) if e is even.

The leading e=1 contribution is 2 c_2(r) O(m,l), where c_2(r)=(-1)^r. It is nonzero since the j=1 term is m binom(m,l−2)>0. Also |c_(2e)(r)|≤e: factor 2e into prime powers, use |c_(2^a)|≤2^(a−1), and |c_(p^b)|≤p^b for odd p (directly from the displayed Mobius formula).

We will show the tail cannot cancel the leading term, except that one small case needs direct signed evaluation.

## 2. Odd h: strict telescoping domination

When h is odd, every e|h is odd. Suppose e≥3 and M=m/e, L=l/e. If O(M,L)=0 this term vanishes. Otherwise L≥2, O(M,L)≥M≥2 and E(M,L)≥binom(M,L)≥1. Partition both m-sets into e groups of size M and restrict each pair of groups to weight L. Counting one odd group and, independently, three odd groups gives

    O(m,l) ≥ e O E^(e−1) + binom(e,3) O^3 E^(e−3).

If E≥2, division by e O gives at least 2^(e−1)≥e^2/4 (by induction from e=3). If E=1 the quotient is at least 1+(2/3)(e−1)(e−2)≥e^2/4; multiplying by 12, the difference is 5(e−3)^2+6(e−3)+1. Therefore e O(M,L)≤4 O(m,l)/e^2. The finite sum of 4/e^2 over odd divisors e≥3 is strictly less than 1, since for e=2j+1, 4/e^2<1/(j(j+1)), whose sum over all j≥1 telescopes to 1. The absolute tail is strictly less than 2 O(m,l). This proves the claimed sign whenever h is odd (including h=1).

## 3. Uniform binomial tail bound for even h

For 1≤L≤M, put C=binom(3M,L). We have W(M,L)≤C/3. To see this, divide 3M labeled positions into M triples; a vector of occupancies 0..3 with total L has weight product binom(3,a_i) in C. If it is not pure (all 0 or 3) its weight is at least 3. Each pure vector can be repaired by moving one unit from a full triple to an empty triple; both exist because 0<L<3M. Choose one such move per pure vector. A repair has two partial triples of occupancies 1 and 2, weight 9, and has at most two pure preimages. If there are P pure vectors, C≥P+3(W−P)+6P/2≥3W. This also covers P=0. Consequently both kinds of Delta in Section 1 have absolute value at most (4/3)C.

Put A=m/h, K=l/h, and H_j=binom(3Aj,Kj)/j for integers j≥1. For B=3A≥3 and 1≤K<B, Vandermonde's identity, retaining three adjacent terms after splitting off B positions, gives

    binom(Bj,Kj)/binom(B(j−1),K(j−1))≥2B−1   (j≥2).

Indeed, set a=K, c=B−K. Relative to the central term binom(B,a)binom(B(j−1),a(j−1)), each of its two adjacent terms has ratio at least ac/((a+1)(c+1)); this follows by taking the ratios of the adjacent binomial coefficients and using j−1≥1. Since ac≥B−1 and binom(B,a)≥B, the total ratio is at least B(1+2(B−1)/(2B))=2B−1. It follows that H_j/H_(j−1)≥(2B−1)(j−1)/j≥5/2, and any prefix sum through J is at most (5/3)H_J.

If h is even, the largest proper divisor is h/2. Every other proper divisor is at most h/2−1. Thus (also for h=2, with no others)

    sum_{j|h,j<h} H_j ≤ (1+(5/3)(2/5)) H_(h/2)=(5/3)H_(h/2).

Combining with the bound on Ramanujan coefficients, the absolute tail of n(N−S) is at most

    (4/3) h sum_{j|h,j<h} H_j ≤ (40/9) binom(3m/2,l/2).

It suffices to show O(m,l)>(20/9)binom(3m/2,l/2) for l≥8 even.

## 4. Half-scale occupancy lemma

For all M≥L≥4,

    O(2M,2L)>(20/9)binom(3M,L).                       (1)

Here is a finite combinatorial proof. Divide 3M positions into 2M double slots D and M single-pair slots P. Let T=binom(3M,L). Among the L-subsets, let X count those having an odd number j of D slots and at least one P slot. For a fixed odd j<L put a=L−j. On replacing each P slot by two actual single positions, the number of ways to select 2a singles is at least

    binom(2M,2a)≥binom(M,a)(1+2a(M−a))≥(2M−1)binom(M,a).

The first inequality counts all a fully selected pairs and all patterns with two distinct split pairs (4 binom(M,2)binom(M−2,a−1) possibilities); the second uses 1≤a≤M−1. Summing over j shows O(2M,2L)≥(2M−1)X.

To bound X, consider the bipartite graph on L-subsets with even or odd D count, joining two subsets when a single selected D slot is swapped for an unselected P slot or vice versa. A vertex of D count j has degree

    d(j)=j(M−L+j)+(L−j)(2M−j).

Writing t=j/L, d(j)/(ML)=2−t−2(L/M)t(1−t)≥2−3t+2t^2≥7/8 and d(j)≤2ML. Equivalently, 8d−7ML=(4j−3L)^2+(M−L)(9L−8j)≥0.

If L is even, every odd vertex contributes to X. Counting edges across the parity cut gives X≥(7/16)(T−X), or X≥(7/23)T. If L≥5 is odd, remove the odd vertices of j=L. Each even vertex retains degree at least (16/25)ML: only j=L−1 can lose edges, and its remaining degree is (L−1)(M−1)≥(16/25)ML. Thus the even class has size ≤(25/8)X. The removed class has size binom(2M,L), whereas the j=L−2 odd interior class has size binom(2M,L−2)binom(M,2), at least twice as large. Their ratio is

    L(L−1) M(M−1) / (2(2M−L+2)(2M−L+1))
    ≥ L(L−1)(M−1)/(8M) ≥2.

Hence T≤(25/8+1+1/2)X=(37/8)X, so X≥(8/37)T.

If L is even and M≥5, (2M−1)X/T≥63/23>20/9. If L is odd and M≥6, it is ≥88/37>20/9. The two missing pairs (M,L)=(4,4),(5,5) give (O,T)=(1792,495),(25902,3003), by the displayed finite binomial sum. This proves (1), and together with Section 3 completes every even h with l≥8.

## 5. All remaining even h cases

Since l≥3 and h even divides l, only l=4,6 remain. Write the leading magnitude as 2O(m,l).

For l=4, 2O=m^2(m−1). The e=2 term before its Ramanujan coefficient is Delta_4(m/2,2)=−m(m−1); e=4, when present, gives Delta_8(m/4,1)=m. Their absolute contributions total at most 2m(m−1)+4m<m^2(m−1) for m≥4.

For l=6, 2O=2[m binom(m,4)+binom(m,3)]. With m even, e=2 gives binom(m/2+2,3)+binom(3m/2,3); e=3 (when present) gives 2m/3; e=6 (when present) gives 2m/3. For m≥8, writing M=m/2≥4, binom(M+2,3)≤M^3 and binom(3M,3)≤(9/2)M^3. So the tail is at most (11/8)m^3+6m≤(47/32)m^3. But the leading term is at least 2m binom(m,4)≥(35/1024)m^5≥(35/16)m^3. At m=6, i.e. n=k=12, the exact four even-divisor coefficients at d=2,4,6,12 are 220,94,4,4. The sum is

    c_2(r)(220+4c_3(r)) + c_4(r)(94+4c_3(r)).

Here c_3 is −1 or 2. If r is odd c_4=0 and the sign is negative; if r is even c_2=1 and c_4=±2, and even the minus choice is 32−4c_3≥24>0. This covers all remaining cases. The theorem is proved.

## 6. Evidence and limits

[Python reproduction](../sims/check_quaternary_director.py) tests 4,753 half-scale inequalities, 5,100 odd amplification cases, 12,575 gcd profiles through n=120, and 5,200 literal residue counts through n=24 independently by digit-vector DP and primitive-word recurrence. All pass. The proof itself is analytic and covers unbounded n, not an extrapolation from that scan. [Lean scalar supplement](../sims/QuaternaryDirector.lean) checks ten named declarations (standard axioms only) including the cubic amplification inequality, swap-degree identity, parity repair factor and n=k=12 sign. The character identities, finite counting arguments and binomial growth bridges are analytic, not end-to-end formalized.

A41's general effective classification is unchanged; this proves a genuinely simpler closed classification for a previously untreated composite alphabet. All odd prime alphabets were already covered by A41. The universal two-exception conjecture has been refuted by A32's exact q=111 example; general simple composite classification remains open. A3's [octary and overlap-four theorem](octary-classification-agent3.md) extends the parity classification. Higher H≥8 and q>8 remains a frontier. No additional original count.
