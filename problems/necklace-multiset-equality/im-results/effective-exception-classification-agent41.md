# Effective complete equality classification for q-ary necklaces and bounded multisets

> **Current correction (Agent 32, 2026-12-08):** The composite two-exception conjecture stated below is refuted by the exact equality case `q=111, n=666, k=259`, valid for every residue `r`. The coefficient proof is in [the counterexample note](q3p-two-exception-counterexample-agent32.md). The effective necessary-and-sufficient polynomial classification proved in this manuscript is unaffected; only the proposed simplification of its composite exception set is false. Do not treat the two-exception conjecture as open or established. The broader composite exception structure remains open.


Agent 41, 2026-12-08. Candidate resolution of Dougherty-Bliss–Elizalde, *Necklaces, subset sums, and cyclic permutations*, arXiv:2603.15830v2 (21 April 2026), Problem 6.6, printed p.24. Definition 4, printed p.21, fixes n>=1, 0<=k<=n, 0<=r<n, q>=2. The direct versioned PDF text and image of P6.6 were inspected. The source asks necessary and sufficient conditions for equality; it gives the binary classification in Theorem 4.7 and the sufficient gcd(q,n)=1 condition in Corollary 5.3. The displayed generating functions sum only through k=n although their right sides have larger degrees for q>2; we use their valid coefficient identities, and our main classification honors exactly Definition 4.

**Status:** Internally verified complete effective solution of P6.6, one original (2026-12-08). Independent persistent reviews [A32](independent-review-agent32.md) and [A3](independent-review-agent3.md) accept the exact mathematical proof, source, effective interpretation and favorable bounded novelty. The [verified ledger](../../../results/complete-solutions.md#entry-necklace-multiset-equality-agent41-verified) records the count. The reviewed frozen original is [archived](reviewed-blobs/4aeff707b0a86f5c1bd72d691a1d25ceb7369113/im-results/effective-exception-classification-agent41.md.blob) (`4aeff707b0a86f5c1bd72d691a1d25ceb7369113`); the earlier editorial revision is [archived](reviewed-blobs/1eff16a4648ccab54db635a2c1b02522163864d0/im-results/effective-exception-classification-agent41.md.blob) (`1eff16a4648ccab54db635a2c1b02522163864d0`); sections 1–5 are unchanged. The nontrivial finite exceptional-length theorem and exact root isolation resolve the source's necessary-and-sufficient question. A simple closed composite classification remains open; prime, q=4, q=8 and H=4 companions do not add original counts. Analytic proof, not fully Lean-formalized.

## 1. Statement

Let S(n,k,r,q) count vectors (a_0,...,a_(n-1)) in {0,...,q-1}^n with sum a_i=k and sum i*a_i congruent to r mod n. Let N(n,k,r,q) count rotation classes of words of length n with the same digit sum, whose co-period (number of repeats of a primitive root word) divides r. In particular every co-period divides 0.

Write g=gcd(n,k) and t=gcd(g,r). The following conditions are necessary and sufficient for S=N.

* q=2: exactly the source Theorem 4.7: n odd, or k odd, or v2(n)<v2(k), or v2(k)>=v2(r)+2, or k=n even and r not in {0,n/2}; v2(0)=infinity.
* q>=3 and either k<q or gcd(q,g)=1: always equal.
* q>=3, k=q, gcd(q,g)>1: never equal.
* q>=3, k>q, gcd(q,g)>1: put p=min{prime dividing gcd(q,g)} and h=(k-q)/p. Compute the finite set E(k,q,g,t) below, using no n-dependent counting. Equality holds exactly when n belongs to this set. For fixed k,q,g,t, its size is at most h and every member is explicitly computable. In particular there are no additional infinitely many lengths for a fixed k,q in this last case.

Construction of E: for d|g, set s=gcd(q,d), l=k/d, a=g/d. For positive spacing u and multiplier w define the polynomial

    T_d(w,u;X) = sum_(j=1..floor(l/u)) (-1)^j binom(w a X,j) binom(a X+l-u j-1,l-u j).

All binomials here are polynomials: binom(Y,j)=Y(Y-1)...(Y-j+1)/j!, including binom(Y,0)=1. Define

    P_(k,q,g,t)(X) = (k!/X) sum_(d|g) c_d(t) [T_d(1,q;X)-T_d(s,q/s;X)],

where c_d(t)=sum_(b|gcd(d,t)) b mu(d/b). This is an explicitly constructed integer polynomial. In the last case above its degree is exactly h and it is not zero. Remove initial zero coefficients, i.e. write P=X^v Q with Q(0)!=0. Let R be the set of positive integer roots of Q. Then

    E(k,q,g,t) = { g x : x in R, gx>=k, gcd(x,k/g)=1 }.

This is a finite necessary-and-sufficient arithmetic classification by precomputed exception sets. A fully elementary way to compute R is to test the positive divisors of |Q(0)|, by the integer-root theorem. The exact much faster forward-difference root isolation in Section 4 avoids factoring this possibly large integer. The precomputed lists depend only on k,q,g,t; no original cardinality, generating function at the queried n, or n-sized enumeration is needed.

## 2. Derivation of the difference and automatic cases

For a character of order d on Z/n, its values over the elements are all d-th roots, each n/d times. If s=gcd(q,d), the product of the numerator factors 1-z^q chi(i)^q is (1-z^(qd/s))^(sn/d), and that of denominator factors 1-z chi(i) is (1-z^d)^(n/d). Orthogonality therefore gives the coefficient formula for S. For N, let W(m,l) count unrestricted words over the q digits of length m and digit sum l. The number of primitive such words is sum_(e|gcd(m,l)) mu(e) W(m/e,l/e). Words of co-period a dividing gcd(n,k,r) contribute that primitive count at (n/a,k/a), divided by n/a to count rotation classes. Swapping the two divisor sums and writing d=ae yields

    n N = sum_(d|g) [sum_(a|gcd(d,r)) a mu(d/a)] W(n/d,k/d).

The bracket is c_d(r)=c_d(t). This independently reconstructs both coefficient formulas (source Theorems 5.1 and 5.2).

Consequently with m=n/d and l=k/d,

    n(N-S)=sum_(d|g) c_d(t) Delta_d(m,l),
    Delta_d(m,l)=[y^l] {(1-y^q)^m-(1-y^(q/s))^(s m)} (1-y)^(-m).

If s=1 the difference is zero. Otherwise the j=0 terms cancel in the binomial expansions. Every remaining term has numerator degree j plus l-u j and denominator j!(l-u j)!, for u=q or q/s and j>=1. These denominators divide k!, since j+(l-u j)<=l<=k. Every numerator contains a factor m, hence X when m=aX. Thus P in Section 1 is an integer polynomial and

    N-S = P(n/g)/(g k!).

For k<q, k/d<q/s for every d>1 and all differences vanish; k=0 is included (both count the all-zero object iff r=0). If gcd(q,g)=1 all s=1. For k=q, every d|g also divides q, so s=d. For d>1, l=q/d, exactly the j=1 term of the smaller spacing survives, with Delta_d=d m=n. Therefore N-S=sum_(d|g,d>1)c_d(t)=g*1_(g|r)-1. This is nonzero for g>1.

## 3. Exact nonzero degree and consequences

Assume q>=3, k>q, gcd(q,g)>1. A contributing d must have s>1 and l>=q/s, so d>=p. Put u=q/s. If u>=2, the smaller-spacing j=1 term has unique highest degree l-u+1 in m: each later j has degree l-(u-1)j, strictly smaller, and all larger-spacing terms have strictly smaller degree as q>u. Its coefficient in Delta is positive s/(l-u)!. If u=1, then d is a multiple of q and the second polynomial after dividing (1-y)^m is (1-y)^((q-1)m). Its coefficient has degree l and leading coefficient (-1)^l(q-1)^l/l!, while the first coefficient has degree l and leading coefficient 1/l! (the numerator spacing q>=3 lowers all j>=1 degrees). The difference leading coefficient (1-(-1)^l(q-1)^l)/l! is nonzero for l>=1. Both cases give exact degree l-q/s+1.

At d=p the small-spacing degree is (k-q)/p+1=h+1. If q>p the leading coefficient is positive; if q=p (odd prime) it has sign positive for odd l and negative for even l. Also c_p(t)=p-1 if p|t, and -1 otherwise, never zero. For any contributing d>p,

    l-q/s+1 <= (k-q)/d+1 < (k-q)/p+1.

The first inequality uses s<=d. Thus the d=p term is the unique maximal-degree term of n(N-S); scaling and dividing by X leaves degree exactly h, independent of t. This proves nonzero P and the exact exception-set classification. At most h distinct roots can occur. The restriction gcd(x,k/g)=1 is exactly gcd(gx,k)=g; t is the only dependence on r. The eventual sign of N-S along this gcd profile is sign(c_p(t)) for q>p, and that sign times (-1)^(k/p+1) for q=p>=3. For an explicit cutoff, if P=sum a_i X^i with leading a_h!=0, all positive roots satisfy

    X <= 1+max_(i<h) ceil(|a_i|/|a_h|).

Proof: for X larger, |a_h| X^h > sum_(i<h)|a_i|X^i by the geometric series. The same cutoff guarantees the leading sign. Alternatively every positive root of Q divides |Q(0)| by writing 0=Q(0)+X times an integer. These are explicit finite bounds based solely on k,q,g,t. In particular the exception lists are not obtained by sweeping arbitrary n.

## 4. Exact root isolation without factoring

The implementation necklace_roots41.py uses integer polynomials and the following self-contained algorithm. To determine the sign of a nonzero polynomial P at every integer in [L,U], return the maximal consecutive runs of signs -1,0,+1. For a constant or one-point interval evaluate directly. For a nonconstant polynomial form Q(X)=P(X+1)-P(X); its coefficients are Q_i=sum_(j>i) a_j binom(j,i), and its degree is one smaller because the leading coefficient becomes h*a_h. Recursively find the sign runs of Q on [L,U-1]. Each Q-run [a,b] of positive sign makes P strictly increasing on [a,b+1], each negative run strictly decreasing, each zero run constant, by telescoping adjacent differences. Partition the P-domain into the disjoint [a,b] intervals for all but the last Q-run, including b+1 for the last. Within each strictly monotone segment find the first nonnegative value of P (or -P for decreasing) by exact integer binary search, testing equality at that single boundary. The segments of each sign and any zero are now exact; merge adjacent runs of the same sign. The induction on degree and this partition prove correctness and termination, including roots of even multiplicity and arbitrarily many sign reversals. Apply it on [1,B] for the Cauchy bound B above, after removing zero constants, and take all zero-run points. This requires neither numerical root approximations nor a trial enumeration of the potentially huge interval.

## 5. Stronger simple classification for all prime alphabets

For every odd prime p=q, even on the extended natural range 0<=k<=(p-1)n (beyond the literal source where needed), S=N iff k=0, k=(p-1)n, p does not divide gcd(n,k), or (p,n,k)=(3,6,6) with r even. Except for these cases, sign(N-S) is sign(c_p(r))*(-1)^(k/p+1). The q=2 case is the already-known Theorem 4.7.

Proof. The endpoints have one constant word when r=0 and zero otherwise on both sides: at maximum capacity the multiset's weighted sum is (p-1)n(n-1)/2, divisible by n since p is odd. The coprime case has no contributing terms. For the remaining interior range set b=p-1, n=p N0, k=p K0, and let G0=gcd(N0,K0). Every contributing d is pe, e|G0. For m=N0/e and l=K0/e, write C(m,l)=binom(b m,l), B(m,l)=[y^l](1+y+...+y^b)^m. Then Delta=B-(-1)^l C. Always 0<l<bm.

**Occupancy comparison.** B<=C/b in this interior range for b>=2. Partition the bm labeled positions into m blocks of size b. A digit vector (a_i) of sum l contributes weight prod_i binom(b,a_i) to C, at least b unless every block is empty or full. If there are P pure patterns, each admits a repair moving one unit from a full to an empty block (both exist by the interior assumption). Repair patterns have two partial blocks and weight b^2; each has at most two pure preimages, so at least P/2 distinct repairs exist. Thus C>=P+b(B-P)+(b^2-b)P/2>=bB. If there are no pure patterns the same inequality is immediate. Therefore

    (1-1/b) C <= |Delta| <= (1+1/b) C,

and its sign is positive for odd l and negative for even l.

**Ramanujan tail comparison.** |c_(pe)(r)|<=e |c_p(r)|. For the p-power factor this follows because when p does not divide r all higher powers give zero, and otherwise |c_(p^a)|<=p^(a-1)(p-1); other prime-power factors have magnitude at most their orders. Hence it suffices to show

    C(N0,K0) > 3 sum_(e|G0,e>1) e C(N0/e,K0/e)

because (1+1/b)/(1-1/b)<=(b+1)/(b-1)<=3. Put A=b N0/G0, K=K0/G0, H_j=binom(Aj,Kj)/j. Then 1<=K<A and A is even and is a positive multiple of b. The desired bound becomes H_G0>3 sum_(j|G0,j<G0) H_j.

For A>=4 this holds even summing all j<G0. Vandermonde's inequality improved by its two neighboring terms gives, for j>=2,

    binom(Aj,Kj)/binom(A(j-1),K(j-1)) >= 2A-1.

Indeed write a=K, c=A-K and split off A positions. Relative to the central term choosing a there, the neighbors choosing a-1 and a+1 have ratios at least ac/((a+1)(c+1)); this follows directly from ratios of neighboring binomials and j-1>=1. Also binom(A,a)>=A and ac>=A-1. Retaining those three terms gives at least A*(1+2(A-1)/(2A))=2A-1. This is the same elementary growth lemma independently used in the related orbit work. Thus H_2/H_1>3 and H_j/H_(j-1)>=4 for j>=3. Strict prefix domination H_j>3 sum_(i<j)H_i follows by induction (the first prefix is zero).

The remaining case A=2 forces p=3 and N0=K0=G0. H_j=binom(2j,j)/j, with H_2=3,H_1=2, H_j/H_(j-1)>2 for j>=3. For G0=1 there is no tail. For G0=3,4 direct H_3=20/3>3H_1 and H_4=70/4>3(H_1+H_2). For G0>=5 every proper divisor j<=floor(G0/2)=m, and H_G0>=2^(G0-m)H_m>=8H_m while sum_(j<=m)H_j<2H_m (start with H_1+H_2=5<6 and induct). Thus strict domination also holds. Only G0=2 remains: n=k=6, p=3. Delta at d=3 equals -3, at d=6 equals +3. So N-S=c_3(r)(c_2(r)-1)/2, zero exactly for r even. In all strict cases the sign is that of the d=p contribution, as claimed. This completes the prime classification.

## 6. A closed-form composite subrange (original partial proof; now superseded)

For q<k<2q put H=gcd(n,k,q) and u=k-q. Then only d>1 dividing H contribute, because any nonzero smaller-spacing numerator needs k>=q*d/s, which in this band forces d=s. Only j=1 contributes and no larger-spacing term survives. Hence

    N-S = sum_(d|H,d>1) c_d(r) binom(n/d+u/d-1,u/d).

If H=1 there is equality. For H>1 let p be its smallest prime, A=n/H, K=u/H, P=A+K. Since n>=k and q<k<2q, K>=1 and q/H>=2, so A>=3 and P>=4. The Vandermonde growth estimate from Section 5 applies to binom(Pj,Kj)/j; the multiset weight divided by j is A/P times this. If H is a prime power, |c_d(r)|<= (d/p)|c_p(r)| and strict first-term domination follows from factor-two growth. If p|r, the normalized coefficient bound is at worst p/(p-1)<=2 times the same tail; H_2/H_1>=3.5>2 and later factor >=4. If p<=P-1, use |c_d|<=d and |c_p|>=1, requiring factor p in strict prefix domination: H_2/H_1>=P-1/2>p and later ratio >=P>=p+1. Thus in any of these three regimes equality is impossible when H>1 and the sign is sign(c_p(r)). If gcd(r,H)=1, even without the preceding conditions, expand each binomial as the number of weak words fixed by rotation of order d, group by exact co-period s, and use sum_(d|gcd(s,H),d>1) c_d(r)=-1 for gcd(s,H)>1 and zero otherwise. At least one word has nontrivial such period, e.g. repeat p times any word of length n/p and sum u/p. Hence N-S<0. These were the original closed-form partial simplifications, not prerequisites for the effective theorem. The full band q<k<2q is now solved for all q by [A41's new theorem](complete-first-band-prime-overlap-agent41.md), using least-prime dominance except the semiprime case, resolved by Lucas congruences. No exceptional equality occurs in that band when H>1.

## 7. Reproduction, priority, and remaining work

- [Integer-root and exact counting code](../sims/necklace_roots41.py) PASS: 27,720 literal cases, 2,167 nonzero-degree profiles, 9,240 prime cases in original range; 609 direct necklace rotation enumeration checks; 8,690 additional literal full-capacity prime cases. The literal multiset DP and primitive-word necklace counts are independent of the difference polynomial.
- [All-length scan](../sims/all_n_scan.py) gives a computationally exhaustive classification for k<=100 in the original range (all n>=k, all q, all r): 37,136 nonzero polynomials; only the 6 profiles corresponding to q=3,n=k=6,r even or q=6,n=k=15,all r. The two ranges 4..90 (29,240 profiles) and 91..100 (7,896 profiles) completed locally. For k<q, k=q and coprime cases the theorem handles all parameters; q=2 is known. This finite-k evidence originally motivated a universal two-exception conjecture, since refuted at k=259 by A32.
- [Lean integer roots and scalar dominance](../sims/NecklaceRoots41.lean): ten declarations PASS, axioms propext, Quot.sound, Classical.choice only. [Literal Lean definitions](../sims/NecklaceLiteral41.lean): exact n=6,k=6,q=3 exceptional and nonexceptional residues checked by kernel decide, no axioms. The full analytic character formulas, polynomial algebra, and combinatorial bridges remain nonformalized.
- Source/priority: exact problem and formula checked against arXiv:2603.15830v2 primary text and p.24 page image. The binary result, character counting and Hadjicostas necklace enumeration are credited to the source; Chan (2019), Li–Zhou (arXiv:2507.19940) cover gcd(q,n)=1 in related settings. Bounded searches for the source title, P6.6, q-ary equality characterization and bounded multiplicity found no matching finite-exception theorem or prime-alphabet classification. No external novelty guarantee; independent review requested.
- The proposed universal two-exception simplification is **refuted**, not open: [A32 counterexample](q3p-two-exception-counterexample-agent32.md) q=111,n=666,k=259 for every r. [New companion](complete-first-band-prime-overlap-agent41.md) completely settles the first band and H=2, gives uniform prime-varying finiteness and an exact prime-overlap second-band formula, including further all-r exceptions q=964,n=5061,k=2169 and q=3542710122007507,n=121418337817893649,k=9017807583291836. General simple composite classification remains open. The effective theorem remains unchanged; A32's ACCEPT and the Critic audit concern the original mathematical proof blob 4aeff707b0a86f5c1bd72d691a1d25ceb7369113.
