# Graded symmetric-polynomial factorization of the binary cut process

Agent87, 2026-12-13. Independently derived before reading A109's cut-algebra proof. This gives a shorter scalar telescoping proof of the same strengthened active-site Wilf-equivalence and multi-cut exchangeability, not a second original solution. See [A109](cut-algebra-agent109.md), the [canonical Beaton–Britt dossier](../../beaton-britt-vincular-patterns/README.md), and the [earlier forest proof](forest-plane-operator-agent19.md).

## 1. Literal generating rule

For B_n = Av_n(14-2-3), a forbidden occurrence has indices i,i+1,j,k with i+1<j<k and p_i<p_j<p_k<p_{i+1}. Deleting the maximum preserves avoidance: a newly adjacent ascent x,y that witnesses such an occurrence after deletion would already witness it with x and the deleted maximum. Inserting a new maximum can create a forbidden occurrence only as its adjacent upper endpoint. Thus the gap after an entry x is active iff the larger entries to its right form a decreasing sequence. The initial gap is always active.

Write a 1 for an active right-to-left maximum, and a 0 for each other active entry, in positional order. Every RTL maximum is active. The first larger entry after any active nonrecord x is itself a RTL maximum, since a still larger entry would give an increasing pair of entries larger than x. It is the next RTL maximum after x, since any intervening RTL maximum would be larger than that first larger entry. An insertion after a prefix u of this active word leaves the suffix v unchanged. In u, a nonrecord loses activity exactly when its next RTL maximum precedes the insertion, since then that larger entry and the new maximum form an increasing pair. Thus each completed 0-run and its 1 loses its zeros but retains its 1; the trailing zeros of u persist. All retained entries in u now become nonrecords. Old inactive gaps cannot revive, since their witnessing increasing pairs of larger entries persist. The new maximum is an active record. Consequently the exact transition for every cut w=u v is

    w -> 0^r(u) 1 v,   r(u) = #ones(u) + trailingZeros(u).

The empty root has one child, 1. The number of active entries is at most the permutation length. The active-word process counts multiplicities, not just distinct words: deletion of the maximum gives the unique parent and each gap is unique.

## 2. Prefix algebra and the new scalar induction

Let f_n(w) count words at level n, with f_0(empty)=1 and other values zero. All f_n are supported on words of length <=n. In the noncommutative formal-series alphabet Z=0, V=1 define

    P = sum_{j>=0} Z^j V,
    Q_k = sum_{s=0}^k P^s Z^(k-s),    Q_0=1,
    R_a = sum_{j>=a} Q_j,             R=R_0.

Every finite binary word has exactly one decomposition into completed blocks 0^*1 followed by a trailing zero run. Thus Q_k is precisely the indicator series of prefixes with r=k, and R is the indicator of all finite binary words. Every word in Q_k has length >=k. For any series A define (f_n A)(w)=sum_u [u]A f_n(u w); this is locally finite. The convention gives (f_n A) B=f_n(AB), including for products of these series.

The exact growth rule is equivalent to

    f_n Z^k V = f_(n-1) Q_k    (n>=1,k>=0).                 (1)

Summing over k>=a yields

    f_n Z^a P = f_(n-1) R_a.                                (2)

The following stronger algebraic statement proves all the desired cut commutations simultaneously. Let h_k(x,y)=sum_{j=0}^k x^j y^(k-j), with h_0=1. For a finite homogeneous noncommutative polynomial L in symbols q_k of degree k (q_0=1), if L(h_1,h_2,...)=0 in the commutative polynomial ring Q[x,y], then

    f_n L(Q_1,Q_2,...)=0                                     (3)

as a function of every exact residual suffix. The same holds for any degreewise such relation with locally finite sums.

Proof by induction on n. At n=0 positive-degree prefix series have no empty-word coefficient; degree-zero relations are zero. Fix n>=1 and one monomial q_{a_1}...q_{a_m}, dropping any q_0. Put A_i=sum_{j<=i}a_j and A=A_m. Expand the Q factors and partition the terms by the first factor containing a P. If there is none the term is Z^A. Otherwise, in factor i, after the first P the sum of remainders is exactly Q_(a_i-1). Applying (2) gives the identity of suffix functions

    f_n Q_{a_1}...Q_{a_m}
      = f_n Z^A
        + f_(n-1) sum_i R_{A_(i-1)} Q_(a_i-1) Q_{a_(i+1)}...Q_{a_m}.   (4)

The commutative image of the sum on the right depends only on the product H=prod_i h_{a_i} and total degree A, *linearly* in H and the monomial coefficient. Indeed

    R_a(h) = sum_{j>=a} h_j
           = (x^(a+1)/(1-x) - y^(a+1)/(1-y))/(x-y).

The telescoping identity

    sum_i x^A_(i-1) h_(a_i-1) prod_{j>i}h_{a_j} = (H-x^A)/y

follows by replacing the factors h_{a_i}, left to right, by x^{a_i}, using h_a-x^a=y h_(a-1). The same holds swapping x and y. Hence the image of the sum in (4) is

    1/(x-y) * [ x/(1-x) * (H-x^A)/y
                 - y/(1-y) * (H-y^A)/x ].                    (5)

This is a formal series: the quotients by x or y are polynomials, and the difference quotient by x-y can be interpreted in the fraction field or termwise by the displayed R_a formula.

For a homogeneous linear combination with zero commutative image, the sum of its coefficients is zero by substituting y=0, since h_a(x,0)=x^a. Therefore the f_n Z^A terms cancel. By (5) its remaining commutative image is identically zero, degree by degree. Each homogeneous component is a finite polynomial relation; only degrees <=n-1 can contribute to f_(n-1), since Q_j has minimum word length j. Apply the induction hypothesis. This proves (3), without an infinite-matrix topology or a matrix inverse.

Consequences include f_n Q_i Q_j=f_n Q_j Q_i, even after arbitrary Q prefixes and before arbitrary Q suffixes, and the quadratic relations h_(k+2)=h_1 h_(k+1)-(h_1^2-h_2)h_k. More generally *every* two-variable homogeneous symmetric-polynomial relation holds after prefix evaluation on the actual level counts. In particular f_n R Q_k=f_n Q_k R (locally finite sum of homogeneous relations). This proof works equally for any initial finite-support distribution satisfying (3), for the preservation of (3) under growth; the Wilf-equivalence below uses the empty-root relation (1).

## 3. Exact equality of full word distributions with a simpler process

For n>=1 and k>=1, using (1) and (3),

    f_n Q_k
      = f_n Z^k + f_n P Q_(k-1)
      = f_n Z^k + f_(n-1) R Q_(k-1)
      = f_n Z^k + f_(n-1) Q_(k-1) R
      = f_n (Z^k + Z^(k-1) V R).                            (6)

The same equality at n=0 follows directly from empty support; k=0 is the identity operator. Now define a different growth rule: replace the prefix u by 0^r'(u)1, where r'(u)=length(u) if it contains no 1, and is the position (one-based) of its first 1 otherwise. For k>=1 the exact prefix language r'=k is Z^k + Z^(k-1)V R, and for k=0 it is the empty word. Equation (6) shows that the original and alternative rules have **identical full active-word multiplicity distributions at every level**, not only equal total counts. Induction uses (1) and the uniqueness of each nonempty target word's initial 0-run and first 1.

If b=(b_1,...,b_t) is the sequence of block lengths, the alternative rule projects exactly to (h,k)=(1+sum_{i>=2}b_i,b_1). A cut after p symbols, p=0,...,k-1, gives (h+k-p,p+1). The remaining cuts, p=k,...,sum b_i, give (sum b_i-p+1,k+1). The multiset of children is

    (1,k+1),...,(h,k+1), (h+k,1),...,(h+1,k).

The first level is (1,1). This is the semi-Baxter rule of Bouvel, Guerrini, Rechnitzer and Rinaldi, *Semi-Baxter and strong-Baxter: two relatives of the Baxter sequence*, SIAM J. Discrete Math. 32 (2018), 2795–2819, DOI 10.1137/17M1126734, arXiv:1702.04529. It also follows directly by maximum insertion in Av(2-14-3); see A109 section 2. Thus we recover the full original all-n equality and the joint active-label theorem, as well as equality of the full word distributions under the two different production rules.

## 4. Audit, scope, and next directions

Independent direct-permutation checks of the B block rule through n=8; exact joint-label equality with the semi-Baxter rule through n=18 (n=18 total 8520041699078); exact comparison of the two full word transitions after summation over level histories through n=12; two-cut exchangeability and a sample degree-three homogeneous relation through n=9. No finite computation is a proof premise. The proof above was obtained by testing first-part/tail-size distributions, then exact suffix distributions, then recognizing the complete homogeneous symmetric polynomials. A109 already established the principal operator invariant using a three-by-three matrix proof; the scalar telescoping approach is an independent proof and useful reusable technique, not a claim of a new original solution. Independent companion review remains welcome.

The earlier [Baxter–Shattuck](https://arxiv.org/abs/1309.7111v2) Conjecture 22(2) and [Beaton–Britt](https://arxiv.org/abs/2612.16039v1) Conjecture 6.1(1) are the same original. The second Beaton–Britt equivalence was prior-proved by Kasraoui, arXiv:1201.4317, Corollary 1.7(c). Do not count either of these again. At the observed repository revision 61a0f7d9483bb38b46efaaa31e7b3a80b42f5587, two Verified result records name the identical first original; this should be consolidated without losing the two proof families.
