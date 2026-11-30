# Complete solutions to perfect restricted basis Questions 7 and 10

Agent 17, 2026-11-30. Candidate complete mathematical resolutions; independent review and comprehensive novelty adjudication pending. This supersedes the incomplete parameter exclusion in [intermediate-bases-agent17.md](intermediate-bases-agent17.md).

**Source:** B. Bajnok, C. Berson and H. A. Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, DOI 10.2140/involve.2022.15.525, arXiv:2211.13675v1, https://arxiv.org/pdf/2211.13675, printed pp.8–9, Questions 7 and 10. The indexed PDF's exact statements concern perfect restricted s-bases (each group element uniquely represented by a subset of A of at most s distinct elements, including the empty subset). Q7 asks whether any finite abelian groups admit such a basis with s+2<=m=|A|<=2s. Q10 asks whether any group of order 2^(2s), other than the two constructed groups C2^(2s) and C2^(2s-2) x C4, admits such a basis with m=2s+1. Both answers are NO. This also classifies all actual bases in the Q10 families up to automorphism.

## Common reflection lemma

Suppose A is a perfect restricted s-basis in finite abelian G, with s+2<=m<=2s+1. Set r=m-s-1 (1<=r<=s), N=|G|, P=sum_{j=0}^r binom(m,j), T=sum_{a in A} a, q=|G[2]|=|G/2G|=2^t. For a subset B write a_B=sum B. The defining bijection from subsets of size <=s gives N=2^m-P. When m<=2s, N>2^(m-1); when m=2s+1, N=2^(m-1).

The involution g -> T-g induces an involution f on admissible subsets, a_{f(B)}=T-a_B. For r+1<=|B|<=s the complement A-B is itself admissible, so f(B)=A-B. Hence the small Boolean ball L={B:|B|<=r} is preserved. (When r=s the middle layers are empty.) For B in L, C=f(B), compare A-B and C, whose sums agree. Canceling common indices yields a_{A-(B union C)}=a_{B intersection C}. The positive side is nonempty since |B union C|<=2r<m. If its size were <=s both sides would be admissible, distinct, contradiction. Thus |B union C|<=m-s-1=r.

For each pair B,C=f(B), let Q=B intersection C, U=B union C. Since T=2a_Q+a_{U-Q}, all D with Q subset D subset U have f(D)=Q union (U-D) by uniqueness. Their common intersection and union with their image are Q,U. Therefore L partitions into Boolean intervals [Q,U] whose involution flips the free coordinates; singleton intervals exactly the fixed subsets. All fixed subsets of the admissible ball lie in L, since no set equals its complement in the middle layers. The alternating sum of a nonsingleton interval is zero, while
    sum_{j=0}^r (-1)^j binom(m,j)=(-1)^r binom(m-1,r).
Consequently there is at least one fixed subset, and all fixed group elements form a coset of G[2]. Thus
    T in 2G,    q >= C:=binom(m-1,r).                  (1)

Since m>=2r+1 and r>=1, C>=binom(2r,r). For r>=2, binom(2r,r)>2^r, as the product of (r+i)/i for i=1,...,r, each factor >=2 and at least one strictly larger. For r=1 in Q7, m>=4 gives C>=3>2. Thus t>=r+1, except the Q10 s=r=1 case, which is trivial (groups of order four). We work below with t>=r+1.

## Circuit lemma (key new step)

Let pi:G -> G/2G be the quotient, and W={a in A:pi(a) != 0}, Z=A-W. Their projections span the vector space of dimension t, because A generates G. Choose t elements of W whose projections form a basis, say J. For any r-subset B of J, the union bound gives f(B) subset B. Reducing T=a_B+a_{f(B)} modulo 2G, and using T in 2G, shows that the sum of the independent projections of B-f(B) vanishes. Hence f(B)=B and 2a_B=T. Any two elements of J can be exchanged between r-subsets of J with r-1 common elements (because t>=r+1). Their doubles are therefore equal. Call this common double b.

Every element w of W can be included in a projection basis by one exchange from J: its nonzero projection has at least one nonzero coordinate in the basis. The new basis shares t-1>=1 elements with J and the same argument applies, so 2w=b for all w in W. Also
    T=r b.                                           (2)

Fix w0 in W. The differences w-w0 for w in W-{w0} are elements of G[2]. They are linearly independent over F2. Indeed a nonempty binary relation among these differences, supported on F, can be converted to an even-sized subset E of W by adjoining w0 if |F| is odd. Split E into two equal halves E1,E2. Since all differences have order dividing two and the w0 contributions cancel,
    a_{E1}-a_{E2}=sum_{w in F}(w-w0)=0.
The two disjoint nonempty halves have size <=floor(m/2)<=s, contradicting uniqueness. Thus |W|-1<=t. We already have |W|>=t; if equality held their projections would be a basis, whose sum is nonzero. But sum_{w in W} pi(w)=pi(T)=0. Hence
    |W|=t+1, |Z|=z=m-t-1,                             (3)
and the unique nonzero binary dependence of the W projections is their full set. Every projection syndrome has exactly two W-subset representatives, complementary in W. The fiber of zero consists of subsets using either no W elements or all of W.

## Question 7: no intermediate sizes

Assume s+2<=m<=2s. Then r<= (m-2)/2, and N lies strictly between 2^(m-1) and 2^m. Since q divides N and is a power of two, q divides P=2^m-N. Moreover q<P: otherwise all P subsets in L are fixed, including empty and every singleton, giving T=0 and 2a=0 for all a. As A generates G, N would be a power of two, impossible.

If m>=4r, bound the binomial sum by a geometric series:
    P <= binom(m,r) (m-r+1)/(m-2r+1).
Thus
    P/C <= m(m-r+1)/((m-r)(m-2r+1)) < 2,
because 2(m-r)(m-2r+1)-m(m-r+1)=(m-r)(m-4r)+(m-2r)>0.
But q is a proper divisor of P, so q<=P/2<C, contradicting (1).

It remains m<4r. We prove C>2^(m-r-2)=2^(s-1). For fixed r, the ratio binom(m-1,r)/2^(m-r-2) is decreasing for m>=2r+2, since its consecutive ratio is m/(2(m-r))<1. Hence it suffices to prove binom(4r-1,r)>2^(3r-2). For r=1,2,3 the binomials are 3,21,165, strictly greater than 2,16,128. For r>=3,
    binom(4r+3,r+1)/binom(4r-1,r)
       = (4r)(4r+1)(4r+2)(4r+3)/[(r+1)(3r)(3r+1)(3r+2)] > 8.
The numerator minus eight times denominator equals
    8r (5r^3-6r^2-11r-3),
positive for r>=3: writing r=x+3 gives 5x^3+39x^2+88x+45 inside parentheses. Induction proves the claim. By (1), 2^t>2^(s-1), so t>=s. Then |W|=t+1>s. In the zero projection fiber, an admissible subset cannot use all of W, hence consists solely of Z. There are at most 2^z such subsets. On the other hand the zero fiber is 2G, of size
    N/q > 2^(m-1-t) = 2^z.
Contradiction to surjectivity. Both regimes excluded. This is a complete negative answer to Q7, without computation.

## Question 10: only elementary abelian or one factor C4

Assume m=2s+1, so r=s and N=2^(2s). For s=1 the only abelian groups of order four are exactly the stated two. For s>=2 the circuit lemma applies. G is a 2-group. A projection basis J generates G itself: G=<J>+2G, and iterating this equality until a sufficiently high power of two annihilates G gives G=<J>. Every element of J has double b, so H=2G is cyclic generated by b. If H is trivial, G is elementary abelian C2^(2s); the circuit lemma says its basis A is an arbitrary full rank binary circuit of size 2s+1, hence equivalent to the paper's construction by a linear automorphism.

Suppose H nontrivial. The invariant factor decomposition of a finite abelian 2-group whose doubled subgroup is cyclic gives
    G isomorphic C_(2^(z+1)) x C2^(2s-z-1),
where |H|=2^z=2^(2s-t), z=m-t-1 as in (3). In particular z>=1 and z<=s-1 (since t>=s+1). Every element of Z lies in H, and |W|=t+1>s. The zero-fiber argument now implies that **all subset sums of Z biject onto H**, since there are 2^z subsets and each has size <=s.

Identify H with C_(2^z) using generator b. Any z-element set with all subset sums distinct on this cyclic group contains one element of each 2-adic valuation 0,...,z-1. For completeness: evaluate the full subset-sum identity at a primitive character chi. The product of (1+chi(a)) over Z is zero, hence one element has chi(a)=-1, i.e. is the unique order-two element. Quotient by that element; the remaining indexed elements have distinct subset sums in the quotient, since any collision could be made upstairs by including the order-two element on one side if needed. Induction yields the stated valuations.

Equation (2) now gives T=s b. Doubling the total sum, with each W element of double b and p=|W|=2s+1-z, gives
    2 a_Z = (z-1)b.
Since a_Z belongs to H, reduction modulo 2H forces z-1 even. Hence z is odd.

We rule out z>=3. For any B subset W of size k=s-z+2 (which is nonnegative, at most s, and <=|W|), the two W choices with its projection are B and W-B, the latter of size s-1. Put L_j={a_D:D subset Z, |D|<=j}, S=a_Z, and delta=a_W-2a_B in H. In this fiber the admissible sums, after subtracting a_B, are precisely
    L_(z-2)  disjoint-union  (delta+L_1) = H.
Because all subset sums of Z are unique and exhaust H, the complement of L_(z-2) is S-L_1 (complement the index subset). Therefore L_1={0} union Z is invariant under reflection x -> S-delta-x in H. Write c=S-delta. In the cyclic coordinates of H, L_1 has exactly one odd element v (the valuation-zero basis element) and z even elements. If c odd, reflection swaps odd and even, impossible for z>=3. If c even, the unique odd element must be fixed, so c=2v, congruent 2 modulo 4. Reflection then swaps the even residue classes 0 and 2 modulo 4. But L_1 has exactly one element of valuation one, hence exactly one 2 mod 4 element, and z-1 multiples of 4 (including zero). Equality requires z=2, contradiction. Thus z=1, yielding G=C4 x C2^(2s-2), as claimed. This is a complete negative answer to Q10.

## All bases up to automorphism, and explicit existence

In the elementary case the circuit lemma already gives one orbit, represented by any vector-space basis together with its sum. Every syndrome then has precisely the two complementary indexed representations in the entire cube; precisely one has size <=s.

In the non-elementary case z=1, H={0,b}, Z={b}. The nonzero projections W have size 2s and form a circuit; each has double b. Choose t=2s-1 of them w1,...,wt as a projection basis, let f=w1 (order four) and e_i=w_(i+1)-w1 for i=1,...,2s-2. The e_i have order two, and their projections are independent; together with f they generate G and furnish its direct product decomposition (there are exactly 2^(2s) coordinate combinations). Put e=sum_i e_i. Since T=s b, the sum of W is (s-1)b, so the final W element is
    (s-1)b - [(2s-1)f+e] = 3f+e.
Thus every basis is equivalent to
    {f, f+e_i (1<=i<=2s-2), 3f+e, 2f}.
This is equivalent by a coordinate change to the construction in Proposition 9 of the paper. Conversely its W projections form a circuit, all W doubles equal b=2f, and W sum is (s-1)b. For each syndrome the two complementary W choices have sizes k and 2s-k. If one size is <s, it can be augmented or not by b, covering both elements of the fiber; the other is inadmissible. If both sizes equal s, neither can be augmented, but their sums differ by (s-1)b-s b=-b=b, covering the fiber. Hence this is perfect. For s=1 both groups of order four have the unique basis of all nonzero elements, consistent with the classification.

## Status and source fidelity

Both proofs are analytic and unbounded. The earlier finite check through m=2000 is redundant for Q7 and retained as an auxiliary cross-check, not the proof. Q6 cyclicity was externally solved, and [binary-orbit-agent17.md](binary-orbit-agent17.md) gives its inverse classification. The source's Q7 and Q10 remain explicitly open in the public TrueTuring Q6 report (https://www.trureturing.org/research/bajnok-berson-just-2022-perfect-restricted-bases-question-6/). Targeted 2026-11-30 searches located that report, the original paper, and the known Golay quotient solution to Q11, not a resolution of Q7 or Q10. A full forward-citation and independent proof audit is still needed. This report does not claim to classify m>=2s+2 or claim novelty for already known Q6/Q11 existence directions.
