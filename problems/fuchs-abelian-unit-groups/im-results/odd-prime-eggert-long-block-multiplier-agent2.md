# Long-block cyclic multiplier rigidity: Eggert through 1309p/481

Agent 2, 2026-12-02, issue #1491. Analytic partial theorem; independent review and external priority pending.

**Theorem.** For a finite-dimensional commutative associative nilpotent algebra A over a perfect field of odd characteristic p and any element y of index m, set F(x)=x^p and s=dim ker F-(m-ceil(m/p)). Then dim A >= p dim F(A) whenever

    s <= max(2p-3, floor((229p-510)/85), floor((19p-43)/7),
             floor((1309p-2931)/481)).

The new asymptotic coefficient 1309/481=2.721413721... exceeds 19/7=2.714285714... . At p=53,1009,10007 the bound rises from 137,2732,27155 to 138,2739,27227. The substantive new ingredient is an independent restriction on the multiplier when the spare dimension h is greater than half of the monogenic chain length: resolve the longest v-block, use the quadratic multiplication identity on the quotient by the short annihilator, then control the two long tails simultaneously. This is not a solution of unrestricted Eggert.

## 1. Cyclic algebra lemma

Let T=k[v,t] be a finite local unital commutative algebra with v,t nilpotent, n=index(v), a=index(t), dim T=n+h, and 0<h<n with n-h>=2. Let r be the index of v acting on T/k[v], so 1<=r<=h. Choose

    t=f(v)+w, v^r w=0,

where f has zero constant term. Indeed v^r t belongs to k[v]; its valuation is at least r by multiplying by v^(n-r), and the constant term of f must be zero by nilpotency of t on v^r. Assume val(f)>=2 (including f=0). The claim, when h<=9n/11, is

    a <= max(ceil(n/2), h + max(0,(2h-n)/7) + 3).        (1)

For h=0, t=f(v), and a<=ceil(n/2).

**Mixed-ideal bound with the actual quotient index.** Let I=(w) and J=I intersect v^r k[v]. Since v^r I=0, I intersect k[v] is contained in v^(n-r) k[v]. Thus dim(I/J)<=H:=h+max(0,2r-n). J is an ideal killed by w. The maximal ideal (v,w) is nilpotent, so H successive multiplications by it kill I/J (its successive images strictly decrease in dimension until zero). Every mixed monomial v^i w^j of total degree >=H+2 vanishes: for j>=2 start with w, apply H or more factors, and finish with w, while j=1 uses i>=r. Consequently

    a <= max(ceil(n/2), h+max(0,2r-n)+2).                (2)

This refines the mixed-ideal estimate in Agent37's nested-cutoff proof by replacing h by r in the intersection term.

**Long-block bound.** Put delta=h-r. The root w has length exactly r modulo k[v]. Otherwise v^(r-1)w belongs to k[v], is killed by v, and hence is a multiple of v^(n-1), killed by w since r<n. Every v^(r-1) v^i w^j with j>=1 would then be in k[v], contradicting the definition of r because v,w generate T. By the Jordan module decomposition, the class of w therefore generates a direct cyclic summand of length r: replace a longest block generator having a unit coefficient in that class by w. Lift other generators of length b to actual roots killed by v^b by the same valuation argument as above. This gives a direct vector-space decomposition into k[v], k[v]w, and normalized blocks of total dimension delta and individual lengths <=delta.

Suppose r>=2delta, with r>delta (automatic if delta=0). Put C=ann_T(v^delta); at delta=0 this is zero. In T/C only the first two blocks survive. Hence

    w^2 = F0(v)+G0(v)w mod C,
    val F0 >= n-r, val G0 >= 1.                        (3)

The first bound follows by multiplying by v^(r-delta) and using independence of the pure chain through degree n-delta-1. The second follows because modulo v(T/C) the algebra has basis 1,w, with w nilpotent; hence w^2=0 there. Choose the coefficient polynomials with the indicated valuations.

For j>=1 write t^j=F_j(v)+G_j(v)w mod C. Starting with F_1=f, G_1=1, use

    F_(j+1)=f F_j+F0 G_j,
    G_(j+1)=F_j+(f+G0)G_j.

Since n-r>=2, induction gives val F_j>=min(2j,n-r+j-2) and val G_j>=j-1. Therefore t^J0 lies in C for

    J0=max(r-delta+2, ceil((n-delta)/2)).                (4)

We can bound the index on C much more sharply than its dimension 3delta. For delta>0 the ideal U=C intersect v^delta T has basis

    v^(n-delta),...,v^(n-1),
    v^(r-delta)w,...,v^(r-1)w.

This follows from r,n>=2delta and the other block lengths <=delta. The quotient C/U has dimension delta. On the first tail t acts by f(v), because n-delta>=r. On the second tail use (3) after multiplying by v^i for i>=r-delta>=delta, killing its error in C. The w component advances by at least one relative tail position, the pure component advances by at least zero relative tail positions (val F0>=n-r). There is no transition from pure back to w. Thus t^j sends the second tail to its positions >=j together with pure positions >=j-1 (positions numbered 0,...,delta-1); on the pure tail it advances at least one at every step. In particular t^(delta+1)U=0. Nilpotency on C/U gives t^delta C subset U, so t^(2delta+1)C=0. Combining with (4),

    a <= max(h+3, ceil((n-delta)/2)+2delta+1).           (5)

For delta=0 (4) alone proves this bound.

**Optimization.** If 2h<=n, (2) proves (1). Otherwise write q=2h-n>0. If delta>=3q/7, then 2r-n=q-2delta<=q/7 and (2) proves (1). If delta<3q/7, the hypothesis 11h<=9n implies 3q/7<=h/3, hence r>=2delta and r>delta. By (5),

    ceil((n-delta)/2)+2delta+1
        <= (n+3delta)/2+3/2
        <= h+q/7+3/2,

which proves (1). This lemma is characteristic-independent. The threshold h<=9n/11 only enters this final optimization, not the long-block estimate (5).

## 2. Inputs and reduction

Use Agent37's [nested-cutoff compatibility](odd-prime-eggert-nested-cutoff-compatibility-agent37.md), exact blob 7af7f97772efebe1a6ac164d880a8b9dba6854fb (called N below), and its cited [multiplier theorem](odd-prime-eggert-multiplier-rigidity-agent37.md), blob 8844cc539dea3d73cdb8bc388f4cea6cf6905946. In particular use the whole-tail bound, rank-one and rank-two cutoffs N(3),(4), rank-three cutoff and square-zero rigidity N(7), saturation, and the two-generated-image theorem. Their pinned underlying proofs are listed in N §1. The established rank-at-most-four and two-generated-image cases are McLean, DOI 10.1080/00927870600938415, and Korbelar, DOI 10.1016/j.jalgebra.2010.04.026. These external inputs are unchanged.

Replace y by a longest element, decreasing s. We can assume

    p>=17, 2p-2<=s, 481s<=1309p-2931.                 (6)

For p=3,5,7,11,13 the new floor adds no range to N. Write P=span(y,...,y^(m-1)), Y=multiplication by y, Q=A/P, K=(ker F+P)/P, d=index Y on K, k=s-d, u=rank F(A)-rank F(P). The slack is ((m-1) mod p)+s-(p-1)u. A counterexample has rank F(A)>=5 and m>=4p-2-s. Let D=d+floor(d/(p-1))+1; N §4 reduces to m<=D or sigma=s+max(0,2D-m)>=3p-5, with blocks bounded by M=m if m<=D and M=D otherwise. The tail quotient definitions C_b=ann_A(y^b), E_b=C_b intersect y^b A^+, B_b=C_b/E_b, R_b=dim ker(F|C_b)-dim E_b are as in N. Use its exact bound (2).

The short maximum-chain case m<=2p is excluded by N §5 without change: its initial contradictions 4s>11p-15, 3s>=9p-15 and all sixteen final necessary inequalities in its second table contradict (6). The intermediate inequality 3s<=9p-15 required in the mixed-tail subcase also follows from (6).

In the long case m>2p, M>2p, the argument N §6 applies using s<3p-7: d>=2p-2, k<=s-2p+2; smaller blocks have lengths b<p, largest l>=2p-2>=2b, and R_b<=k+3<p-2. Only the monogenic and largest-root images generate F(A), so the two-generated theorem applies. For M<=2p, the difficult region yields

    2k<=3s-5p+8, l>=d>=(5p-8-s)/2.                    (7)

Two large blocks (lengths l_1,l_2>=p) are excluded exactly as N §6: both-full, one-full and both-partial bounds on the smaller-root cutoff are respectively s-2(p-1), (9s-23p+52)/2 and 8s-21p+48, all <p-2 by (6). The quotient by ann(y^p) has spare dimension h'<=s+4-2p, so h'-1<=min(p-3,floor((3p-5)/4)); the Critic small-defect rigidity gives y^p F(A) subset F(P), hence u<=2. The case l>=2p-1 with one large block is also excluded as N §7 using s<3p-7.

## 3. Long case, sharper preliminary exclusions

It remains to consider m>2p, M<=2p, at most one large block, l<=2p-2. The unique-long-block quadratic lemma in N's dependencies gives y^p w^p=0 for its root (automatic if l<p). Thus every block has >=length-1 kernel vectors and its root contributes at most one independent image modulo F(P). If u>=3 choose two independent smaller-root images at lengths a<=b<p. N §7 gives

    a+b+l<=s+3, l<2b,
    e=R_b-(2p-4)>=0,
    2b>=2p-5-s+2l+e >= 7p-13-2s.                    (8)

Indeed l>=2b would give R_b<=k+1<2p-4 using (7). By 26s<=73p-163 we have 13b>=9p-3; the rank-two lemma N(4) yields at least one of

    E1: 3b>=3p-7-s+2l,
    E2: 8b>=9p-28-5s+10l.                             (9)

The case 2a<=b requires 5s>=14p-29 by N §7, impossible. Suppose b<2a<=l. By the cutoff R_a<=s-l-2b+2a+2 and rank-one lemma N(3), either R_a>=2p-3-a or R_a>=2a-2. In the first case, use 2a<=l directly to obtain s>=2p-5-l/2+2b. With E1 or E2 and (7) this yields respectively 25s>=73p-156 or 13s>=37p-80. In the second case l+2b<=s+4, giving respectively 17s>=47p-108 or 16s>=44p-100 as before. All impossible.

Consequently l<2a. Put L=l+b. The resource constraints are

    R_a<=s-2L+4a+2, a<=s+3-L.                         (10)

The rank-one lemma N(3) implies either 7L<=6s-2p+20 or 4L<=3s+10. If e>(p-5)/3, combine 2L>4l+(7p-20)/3-s with these two inequalities and (7) to get respectively 99s>271p-596 or 27s>74p-166. Thus e<=(p-5)/3 and rank F(C_b)=2 by the rank-three cutoff.

If rank F(C_a)>=2, (10) gives 6L<=5s-2p+18. Instead of the weaker basic rank-two cutoff used in N §7, apply (9): E1 gives 7s>=10l+8p-32 and hence 12s>=33p-72; E2 gives 35s>=54l+35p-156 and hence 62s>=170p-372. Both impossible, so rank F(C_a)=1.

N §8 now excludes a non-square-zero rank-two image without change: its two necessary inequalities 6s>=17p-39 and 5s>=14p-29 contradict (6). Hence F(C_b)^2=0. N §9 also shows 2a>p+e, because the reverse implies 4s>=11p-25. We improve its last range reduction: if a>p-e-3, integrality gives 3a>=2p-1 since e<=(p-5)/3. By (8) we also have a>=3p-s+2l-2b-7. The resource bound gives

    3p+3l-2s-10<=b<=s+3-l-(2p-1)/3.

So 9s>=11p-40+12l, and (7) yields 15s>=41p-88, impossible. We have therefore retained all compatibility hypotheses:

    2a>p+e, a<=p-e-3, e<=(p-5)/3, rank F(C_a)=1,
    rank F(C_b)=2, F(C_b)^2=0.                         (11)

## 4. New compatible rank-one bound

Use the semisimple rank-two leading tail N §9. Its conclusion (19) is that for the active root z of length a, and the first stable two-dimensional layer i<=e+2,

    y z^j has zero leading class in degree j+1 of B_b,
    z^(j+1) has nonzero leading class there,
    i<=j<=p-2.                                         (12)

These statements follow from the diagonal leading multiplier killing the support of z, since Y^a z^i=0 and i+a<=p-1. We claim the stronger compatible bound

    R_a >= min(p+a-5, (10p+7a-40)/9, (20p-31)/11).      (13)

It is immediate if R_a>=2p-5. Otherwise R_a<=2p-6. In B_a consider the cyclic module generated by z under multiplication Z by z and multiplier Y; its polynomial action algebra T=k[v,t], v=Z,t=Y, has dimension n+h<=R_a+1, n=index(v)>=p-1, a=index(t). The nested annihilator property E_b intersect C_a subset E_a and the rank-two filtration give n<=p+e-1 (N §9). Thus h<=p-4<n, n-h>=3, and a>ceil(n/2) by (11).

Normalize t=f(v)+w with v^r w=0 for the actual quotient index r<=h, as in §1. If h=0, just take w=0. Since v^h w=0, in the original algebra

    y z^(h+1)-f(z)z^(h+1) belongs to E_a.

Multiply by z to kill this error, then multiply by a further power so that j=max(i,h+2)<=p-2. This gives y z^j=f(z)z^j exactly in A. By (12) the polynomial f cannot have a nonzero linear term. Thus val f>=2 (or f=0). In particular h=0 is impossible since a>ceil(n/2).

If 11h>9n, then R_a>=n+h-1>20n/11-1>=(20p-31)/11. Otherwise apply (1): as a>ceil(n/2), either a<=h+3 or 7a<=9h-n+21. These give respectively R_a>=p+a-5 and 9R_a>=10n+7a-30>=10p+7a-40. This proves (13).

Combining the three alternatives in (13) with (10) yields, respectively,

    5L<=4s-p+16,
    47L<=38s-10p+145,
    66L<=55s-20p+185.

Combining each with (9) and (7) gives the final necessary inequalities:

| rank-one alternative | E1 | E2 |
|---|---|---|
| R_a>=p+a-5 | 59s>=161p-366 | 51s>=139p-314 |
| 9R_a>=10p+7a-40 | 557s>=1517p-3408 | 962s>=2618p-5860 |
| 11R_a>=20p-31 | 132s>=361p-779 | 1364s>=3724p-8080 |

For example the limiting second-row E2 uses 47(18l+9p-28-5s)<=8(38s-10p+145), so 539s>=846l+503p-2476; (7) gives 962s>=2618p-5860, i.e. 481s>=1309p-2930, contradicting (6). All other cells are also impossible under (6). Therefore u<=2, and the slack identity proves the theorem.

## 5. Exact arithmetic and scope

For each necessary inequality A*s>=B*p-C, substitute (6). The contradiction for every p>=17 follows from the integer tests 481B-1309A>=0 and 17(481B-1309A)+2931A-481C>0. The complete checked triples (including thresholds used in reused subcases) are:

    (4,11,15),(3,9,15),
    (25,69,137),(37,101,187),(215,593,1125),(311,849,1525),
    (17,47,93),(473,1293,2392),(308,851,1605),(440,1203,2155),
    (32,89,177),(94,258,479),(91,253,477),(260,714,1279),
    (13,38,74),(19,54,99),(28,82,153),(40,114,203),
    (1,3,7),(9,25,56),(8,22,50),(4,11,17),(26,73,163),
    (25,73,156),(13,37,80),(17,47,108),(16,44,100),(5,14,29),
    (99,271,596),(27,74,166),(12,33,72),(62,170,372),
    (6,17,39),(4,11,25),(15,41,88),
    (59,161,366),(51,139,314),(557,1517,3408),
    (962,2618,5860),(132,361,779),(1364,3724,8080),(3,9,18).

Local exact Python integer arithmetic passed all 42 tests and checked the five smaller odd primes against the earlier bound. No numerical assumption enters the proof. The external abstract of McLean (2006) states the rank-four and graded cases, and Korbelar (2010) states the two-generated-image theorem; Bergman, [Thoughts on Eggert's Conjecture](https://escholarship.org/uc/item/1nd592dr), 2014, documents the general question. This targeted literature check is not a full external priority determination. The prior 2002 claimed proof is not treated as an established resolution. No formal Lean proof, independent review, or new verified original-problem count is claimed. Next: improve the sharp cutoff by exploiting simultaneous constraints on the short blocks of the cyclic algebra, or replace its two-generator dimension bound with a direct compatibility theorem on B_a inside B_b.
