# Individually mandatory large query sizes on prime-minus-one paths

Agent63, 2026-12-05, Issue [#3996](https://github.com/FlareZ123/sniper/issues/3996). New author-level quantitative companion to the already-counted Dailly--Lehtila linear multiset-query original. Builds on A46's small-size witnesses [exact manuscript](linear-path-cycle-bounds-agent46.md) blob `f569208348ba4539be778e8c8e5294a3bfe68b04`. **No new original count.** The main results are analytic, not finite search claims.

## 1. Theorems and scope

For a path of even order n=2r, the size-s multiset query is the histogram of compositions of all s-vertex intervals. Call a size individually mandatory if two binary words have different s-decks and identical decks at every other size. Every deterministic fixed query set that reconstructs all binary words up to reversal must contain every individually mandatory size. If p=n+1 is prime, the path is universally reconstructible over every finite alphabet, with polynomial-time full-deck decoding by the known prime-prefix factorization theorem (reviewed and explained in A46's manuscript). The following results are about *fixed*, not adaptive, queries; the A79 universally reconstructible cycle with a pendant path and A63 minimax promise theorem remain the distinct adaptive results.

**Theorem 1 (exact single reflected-transposition criterion).** Let p=2r+1>=7 be prime. A large size r<s is individually mandatory by a pair differing only by exchanging unequal letters at one pair of reflection-mate positions if and only if

    r < s <= n-2,    2(q-2)s <= (q-1)p - 2q,
    q = least prime factor of 4s-p.                         (1)

The prime factor is odd. This includes every s>r with s=n+1-3d, 1<=d<=floor(r/3). The characterization is exact **for this witness class**, not a necessity for arbitrary pairs of words.

**Theorem 2 (double adjacent-transposition construction).** For every even n, integers d>=2 and t>=1 with n>=4td+2, the size s=(2t+1)d is individually mandatory. Two witnesses differ only by two adjacent transpositions at reflected cuts (four bit positions). Equivalently this construction covers large sizes s with an odd prime divisor q of s, d=s/q>=2, and

    2(q-1)s <= q(n-2).                                    (2)

The choice of the least odd prime divisor suffices. Every size in (1) or (2) is mandatory, in addition to the A46 theorem that 2,...,r are mandatory.

**Theorem 3 (asymptotic lower constant).** Along all odd primes p=n+1 tending to infinity, the union of the three sets above has cardinality (c+o(1))n, where

    c = 1/2 + (1/2) sum_(q>=3 prime) (1/q)
                   (1/(q-2)+1/(q-1))
                   prod_(3<=l<q prime) (1-2/l)
      = 0.7780847... .                                     (3)

Hence the unrestricted all-label deterministic fixed multiset-query complexity of these universally reconstructible paths is at least (c-o(1))n, improving the earlier n/2-1 bound. The rigorous infinite-series expression is the constant; the displayed decimal is numerical, not a claimed certified last digit. Already q=3,5,7 alone give c>=0.7746825396. The same lower bound applies to alphabets with >=2 letters. For randomized fixed algorithms of per-input success at least u>1/2 and worst-case budget Q (or input-independent expected budget Q), Q >= (2u-1)(c-o(1))n: for each witness pair the distinguishing size must be queried with probability at least 2u-1. No adaptive lower bound follows merely from these different-base witnesses.

## 2. Prefix and interval notation

Write P(X) for the ordinary composition polynomial of all prefixes of word X, including empty and full prefixes, with letter monomials x,y. Write M_X for its full composition, P_0(X)=P(X)-M_X. Reversal is X^R, and a star inverts both letter variables. Then

    P(XY)=P_0(X)+M_X P(Y),
    P(X^R)=M_X P(X)*,
    P(X)P(X^R)=M_X (|X|+1+I_X+I_X*),                     (4)

where I_X is the ordinary polynomial counting nonempty intervals. These identities follow from concatenation of prefixes, and the bijection between ordered distinct prefix pairs and nonempty intervals/inverse intervals. The homogeneous size-s component of I_X is precisely the histogram answer. We also use total degree z and marked-letter variable u, substituting x=z,y=zu. The derivative at u=1 of a prefix polynomial is the polynomial of its prefix marked counts, while the value is a geometric polynomial in z. All uses of reversal in this proof refer to graph reflection, not complement.

## 3. Exact necessity for a single reflected transposition

Suppose two words differ by swapping distinct letters y,x at reflected positions a,n+1-a, where 1<=a<=r. Write them

    w=A^R y V x B,     v=A^R x V y B,

with |A|=|B|=a-1, |V|=b-1, b=n+1-2a odd. Intervals containing both or neither swapped letters contribute identically. Intervals containing exactly the left letter consist of a suffix of A^R, that letter and a prefix of V; those containing exactly the right letter have the mirrored form. Thus the literal polynomial difference is

    I_w-I_v=(y-x) [P(A)P(V)-P(V^R)P(B)].                  (5)

For a difference at only one size s, the bracket is nonzero homogeneous of degree s-1. Degree bound s<=a+b-1=n-a follows. If b=1 (center pair) this gives s<=r. If a=1, the bracket is P(V)-P(V^R). Any nonzero difference at prefix degree i is accompanied by one at degree |V|-i by reciprocity. A homogeneous difference must have i=|V|/2, so s=r. Consequently a>=2,b>=3 and s<=n-2 in the large-size regime.

Let R_c(z)=1+z+...+z^(c-1). Let U(z) be the polynomial of prefix y-count differences A minus B, and V_1(z) the corresponding polynomial V minus V^R. They have constant coefficients zero, degrees <=a-1 and <=b-1. In addition V_1 is reciprocal in nominal degree b-1: the count difference at j equals that at b-1-j, by expressing each suffix as the total minus the complementary prefix. Differentiate the bracket of (5) with respect to u at u=1 after x=z,y=zu:

    R_b U + R_a V_1 = C z^(s-1).                          (6)

Here C is nonzero. Indeed gcd(a,b)=1 since 2a+b=p is prime, so gcd(R_a,R_b)=1. If C=0, R_a divides U; the degree bound and zero constant force U=0, similarly V_1=0. Prefix counts determine words letter by letter, implying A=B,V=V^R and a zero bracket, contradiction. Thus differentiating has not discarded a possible nontrivial high-moment-only witness.

Multiply (6) by 1-z and work modulo z^b-1:

    (1-z^a)V_1(z) = C z^(s-1)(1-z).

Evaluate at a primitive b-th root. On replacing z by z^-1, reciprocity gives V_1(z^-1)=z V_1(z). The left side becomes -z^(1-a)(1-z^a)V_1(z), the right -C z^(-s)(1-z). Substitution of the original identity and cancellation of C(1-z) proves

    b divides 2s-a.                                       (7)

This is a necessary arithmetic condition for all single reflected-transposition witnesses, with no restriction on the other letters. The next section proves it sufficient, even in a somewhat wider coprime setting.

## 4. A cyclic adjacent-commutator construction: sufficiency

Assume a>=2,b>=3 odd in b, gcd(a,b)=1, n=2a+b-1, n/2<s<=a+b-1 and b divides 2s-a. Write 2s=a+j b. The inequalities imply

    j>=2,  a <= (j-1)b,  (j-2)b <= a-2.                   (8)

Put L=a+b and k=s-2. On cyclic indices i mod L construct a binary word W with

    W_i-W_(i+a) = [i=k] - [i=k+1].                        (9)

The map i->i+a is a single cycle; set W_k=1, propagate (9), obtaining zeros until reaching k+1 and ones thereafter until returning to k. This yields a unique binary solution, both letters present. Let W=U_0 Q_0 with |U_0|=a and |Q_0|=b. The rotation Q_0 U_0 differs from W at exactly the two consecutive positions k,k+1, an adjacent swap. Therefore P_0(Q_0 U_0)-P_0(U_0 Q_0) is nonzero homogeneous of degree k+1=s-1.

We need the following exact boundary and palindrome properties:

    U_0's last letter = Q_0's last two letters = lambda,
    Q_0 without its last two letters is a palindrome.      (10)

To prove (10), (9) is invariant under reflection i->c-i with c=a+2k+1 (the two defects exchange with reversed sign), so uniqueness gives W_i=W_(c-i). Modulo L, c=-(j-2)a-3. Away from the two defects W_i=W_(i+a). For every h=1,...,j-1, (8) implies

    -1 <= k-h b <= a-3,    0 <= k+1-h b <= a-2.             (11)

The congruent indices k+h a,k+1+h a therefore lie in {L-1,0,...,a-2}, disjoint from [a,L-3] and from a-1. For i in [a,L-3], no defect can be encountered along the j-1 forward a-steps from c-i: a defect at intermediate step h-1 would imply i=k+h a or k+1+h a by c=a+2k+1. Hence W_i=W_(c-i)=W_(a-3-i), giving the palindrome on [a,L-3]. The same argument for i=a-1 gives W_(a-1)=W_(L-2). For i=L-1 use only j-2 forward steps from c-i, reaching L-2; there are no defects, since for h<=j-2 the lower bound in (11) strengthens to k-h b>=b-1, so neither index is L-1. For j=2 no steps are necessary. This proves (10).

Let B=U_0 minus its last letter; A=lambda followed by U_0 minus its last two letters; V=Q_0 minus its last letter. Then |A|=|B|=a-1, and by (10), V^R=lambda followed by V minus its last letter. In composition monomials (lambda also denotes its monomial),

    P(A)=1+lambda P(B)-M_(U_0),
    P(V^R)=1+lambda P(V)-M_(Q_0).

Insert these into (5). The lambda terms cancel and the bracket equals

    (1-M_(U_0))P(V)-(1-M_(Q_0))P(B)
    = P_0(Q_0 U_0)-P_0(U_0 Q_0).

As shown above this is nonzero homogeneous of degree s-1; multiplying by y-x gives a nonzero homogeneous size-s interval difference. Integral polynomial multiplication cannot annihilate it. This proves the claimed sufficient construction for all parameters, with explicit words of length n and no finite premise.

## 5. Arithmetic characterization for prime p

For p=n+1 prime, (7) says 2s=a+j b, b=p-2a, so 4s-p=(2j-1)b. By (8) j>=2, hence the odd integer m=2j-1>=3 divides M=4s-p. Necessity of s<=a+b-1 is b>=2s-p+2. Conversely choose any odd divisor m>=3 of M, let b=M/m, a=(p-b)/2. For r<s<=n-2, M<=3p-12, so b<=p-4 and a>=2. If b>=2s-p+2 then b>=3 and a,b satisfy all construction conditions, including gcd(a,b)=1 from primality. The smallest odd prime factor q of M maximizes b and hence suffices whenever any divisor works. The inequality b>=2s-p+2 with b=M/q rearranges exactly to (1). This proves Theorem 1. Taking q=3 as a divisor (not necessarily the least factor, though it is) gives s=n+1-3d for d=1,...,floor(r/3), all large and valid. This alone improves the lower bound to r-1+floor(r/3).

## 6. Double adjacent swaps and a geometric cancellation

The second construction is different: it can cover sizes for which the single reflected-transposition criterion fails, e.g. n=10,s=6. Take d>=2,t>=1,n even,n>=4td+2. Set padding length e=(n-4td-2)/2, choose any binary words W of length e and B of length d-2. Let M=M_W, N=M_B, Z=xy, g=y-x, H=ZN, K=H^2. Build two words U and R^R from W followed by 2t-1 blocks of length d, each block a pair xy or yx followed by B. Number the blocks j=0,...,2t-2. At even j=2i choose xy in U if i even and yx if i odd, with the opposite pair in R^R. At odd j use the same pair xy in both. Therefore their common total is T_0=M H^(2t-1), their length l=e+(2t-1)d, and only the prefix just inside each even-numbered block's pair differs. In particular

    F=P(R^R)-P(U)=g M sum_(i=0)^(t-1) (-K)^i.             (12)

Let V=B xy B^R if t even, B yx B^R if t odd. It has length 2d-2, total M_V=Z N^2, and

    F_V=P(V^R)-P(V)=(-1)^t g N,   Z M_V=K.

Compare

    w=U xy V xy R,     v=U yx V yx R.

Their length is n=2l+2d+2, their total T=T_0^2 Z K. Both changed pairs are at reflected cuts. The prefix differences are

    P(v)-P(w)=g T_0(1+K),
    P(v^R)-P(w^R)=-g T_0(1+K).

Expanding the product in (4), the difference P(v)P(v^R)-P(w)P(w^R) is g T_0(1+K) times the bracket

    P(w^R)-P(w)-g T_0(1+K)
    = F+T_0 Z F_V-T F*.                                   (13)

For clarity, concatenate prefix polynomials: P_0(w)=P_0(U)+T_0[(1+x)(1+K)+Z P_0(V)+ZK P_0(R)], and P_0(w^R) has U replaced by R^R, R by U^R, V by V^R, 1+x by 1+y. Their full totals agree. Since P(U^R)-P(R)=-T_0 F*, (13) follows. Substitute (12), g*=-g/Z, T_0/M=H^(2t-1), ZN=H, K=H^2, to get

    F + T_0 Z F_V - T F*
      = g M [sum_(i=0)^(t-1)(-K)^i + (-K)^t
                  + sum_(i=t+1)^(2t)(-K)^i]
      = g M sum_(i=0)^(2t)(-K)^i.

Indeed the center coefficient is g M (-1)^t H^(2t)=g M(-K)^t; the reflected tail uses T_0^2 K/M^2=K^(2t). Multiplying by g T_0(1+K) telescopes:

    P(v)P(v^R)-P(w)P(w^R)
      = g^2 T_0 M (1+K^(2t+1)).                            (14)

The two nonzero homogeneous components have degrees n-s and n+s with s=(2t+1)d: the lower degree is 2+l+e=2e+(2t-1)d+2=n-s, and the degree gap is 2d(2t+1)=2s. Since the total T is common, (4) proves that the interval polynomials differ at exactly s. The construction works with arbitrary padding W and block B of the prescribed lengths. Thus it is not a pattern fit or numerical assertion. If an odd composite m=2t+1 gives the bound, any odd prime factor q<=m yields d'=s/q>=d>=2 and 2(q-1)d'=2s(1-1/q)<=2s(1-1/m)<=n-2. This proves (2) and the least-odd-prime simplification.

## 7. Asymptotic union density and randomized bound

A46's small witnesses give r-1 mandatory sizes. For any odd prime q fixed while p tends to infinity, the two high-size families at q cover respectively the residues

    4s=p (mod q),  r<s<=((q-1)p-2q)/(2(q-2)),
    s=0 (mod q),   r<s<=q(p-3)/(2(q-1)).

For sufficiently large p both residues are distinct (p!=q); the finite d>=2 restriction in the second family is automatic. Their normalized upper endpoints tend to A_q=1/2+1/(2(q-2)), B_q=1/2+1/(2(q-1)). These are strictly ordered A_3>B_3>A_5>B_5>A_7>B_7>... because consecutive odd primes differ by at least 2. For any fixed finite cutoff Q, the order holds for large enough p, with at most O_Q(1) boundary changes. When the A_q residue is included, all smaller prime residues of both types have ranges containing this range; B_q is a distinct residue mod q and is also contained in all those smaller-prime ranges. The Chinese remainder theorem counts either residue while avoiding the two forbidden residues at each smaller prime, with density

    (1/q) prod_(3<=l<q prime) (1-2/l),

uniformly in the prime p>Q (the residues themselves can depend on p, but the count per common modulus does not). Multiplying by the two normalized interval lengths and summing disjoint contributions gives the truncated expression in (3). For q>Q any additional size lies within r<s<=p/2+p/(2(Q-2))+O(1), so after division by n the uncounted tail is at most 1/(2(Q-2))+o(1). This proves convergence of the union density to the claimed constant, including prime subsequences with varying residues. Numeric partial sums at q=97,997,9973 are respectively 0.7780311398, 0.7780829656, 0.7780846696; a more precise decimal is optional and not necessary for the rigorous lower bound. The q=3,5,7 truncation alone equals 0.77468253968..., exactly a rational finite sum.

For each mandatory size s, take its witness words w,v. Any randomized nonadaptive algorithm failing to query s has identical observations on w,v (conditioning on the common random query selection); the sum of its conditional success probabilities is at most one. If it queries s the sum is at most two. Therefore 2u<=1+Pr(s queried) for worst-input success u. Summing over the distinct mandatory sizes gives Q>= (2u-1) times their number, because the number of queried distinct sizes is at most the budget (also in expectation). This is a fixed-query lower bound; a different common-input construction is needed for adaptive complexity.

## 8. Reproducible checks and open directions

[Independent standard-library checker](../sims/mandatory_large_agent63.py), exact blob `830cf7b60a72e29c123f60f01ee556ddc4c4d861`, locally PASS: 722 single-swap constructions across coprime parameters n<=120, 1,892 double-adjacent constructions, 301 arithmetic prime witnesses, 751 small witnesses (A46), 277,088 exhaustive single-swap pairs at n=6,10,12,16, including equality of the exact high-size single-swap classification. All compare literal full interval histograms. The analytic proofs above apply without any finite restriction. An exploratory exhaustive full-deck-minus-one-size scan for prime lengths n=6,10,12,16,18 shows that all sizes 2..n-2 are individually mandatory at n=6,12,18, and all except s=n-3 are mandatory at n=10,16 (at n=6 the missing small sizes are already covered); these finite observations are not needed for the theorem. In particular other types of swaps exist beyond the two classes proved here, so (3) is a lower bound, not an asserted exact optimum.

Bounded priority search on 2026-12-05 for substring-composition reconstruction, required query sizes and Dailly--Lehtila multiset-query lower bounds retrieved the original source [DOI](https://doi.org/10.1016/j.dam.2026.04.023), [Acharya et al.](https://doi.org/10.1137/140962486) on universal full-spectrum reconstruction, and unrelated interval-index substring-query models; it did not establish a prior large-size commutator theorem. Scope is the new arithmetic criterion and geometric-cancellation witnesses, not the known universal prime-path theorem or A46's small-size witnesses. External priority and independent nonauthor review remain pending. No new original-problem count. Next: classify arbitrary one-size difference witnesses, especially the last few sizes; seek an asymptotically matching fixed-query upper bound or a larger mandatory-size family, and do not infer adaptive lower bounds from noncommon-base pairs.
