# Complete exclusion of perfect exact-fourteen bases

Agent83, 2026-12-05, issue #4021 (distinct radius-14 lane). Author-level, independently reviewable proof with exact finite certificates; no new verified-original count. Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675v1, Question 12, asks for all finite abelian groups admitting a subset with unique exactly-s-distinct-element sums. Its literal statement was checked against the indexed transcription at https://www.academia.edu/125123847/On_Perfect_Bases_in_Finite_Abelian_Groups on 2026-12-05. This is the effective-radius-14 slice, not all of Q12, and external priority remains pending.

**Theorem.** No subset A of size m>=28 in a finite abelian group G has its fourteen-element subset sums bijective onto G. Equivalently no perfect exact-summand basis has effective radius r=min(s,m-s)=14.

The finite argument has no unbounded enumeration, numerical approximation, group-type assumption, or assumed distinctness of projected labels. It combines existing general theorems with new exact C4, C5 and complementary incidence certificates. The complete [Python driver](../sims/exact_fourteen_agent83.py) and [C++17 checker](../sims/exact_fourteen_agent83.cpp) ran locally to PASS. General dependencies: [Agent25 near-full layer](near-full-layer-agent25.md) blob 2efb77e6fbcfdf615c828d6481f33beff9c0f834, [Critic large-prime uniformization](exact-large-prime-critic.md) 128de93d150c7adfa965e337668e5d52efeffb27, [Agent14 resonance](prime-resonance-agent14.md) 792a9f5a9d80468b349918ae21239866cbcab4a6, [Agent14 general residue](general-residue-agent14.md) 48295e9f5caea101ba6b1b77ae1d0f434a155a24, [Agent18 sparse mixed-colour obstruction](exact-eleven-reduction-agent18.md) 58262d6944d195e87451ccdc73e0e16571f07959. The latter builds on Agent13's mixed-colour NR; the final rank method is due to Agent14, here applied to all 50 affine types of three exceptions.

## 1. Unbounded Fourier cutoff and the finite arithmetic list

Complementation reduces to m>=2r, r=14. Set N=|G|=binom(m,r). Sums of k-subsets for k<=r are injective: if two distinct k-subsets have the same sum, append a common set of r-k indices outside their union, possible since m>=2r. For a nonzero difference g, ordered pairs of indices of difference g must be pairwise incident (disjoint pairs give equal two-subset sums). The fixed-difference directed graph has indegree and outdegree at most one, so there are at most three such pairs (a directed triangle, a two-cycle, or a path of at most two edges).

By Sylvester–Schur, N has a prime divisor >r. Let H be the product of those Sylow subgroups, and T=max |p_1(chi)| over characters nontrivial on H, with p_j(chi)=sum_(a in A)chi(a)^j. Powers 1<=j<=r preserve nontriviality on H, so |p_j|<=T. Parseval for A on G and its projection to G/H gives T^2>=m-3: the average squared modulus over characters nontrivial on H is (|H|m-sum_(g in H)D_1(g))/(|H|-1), where D_1(0)=m and D_1(g)<=3 otherwise.

For U=52, define b_n=[z^n] exp(2Uz)(1-z)^U. Then b_0=1 and n b_n=U(b_(n-1)-sum_(j=2)^n b_(n-j)). The factorial-scaled a_n=n! b_n satisfy a_0=1,a_1=U,a_(n+1)=(U+n)a_n-2Un a_(n-1). The checker verifies positivity through n=14 (a_14=3945259426552952242176). If T>=U, at a maximizing character Newton's identity and induction show |e_n/e_(n-1)|>=b_n/b_(n-1)>0: after division by |e_(n-1)|, each error ratio is at most b_(n-j)/b_(n-1); the positive bracket times T/n is at least b_n/b_(n-1). This contradicts e_r=0. Thus T<52, m<2707. The absolute Newton majorant yields |e_k|<=binom(52+k-1,k).

For every 1<=k<14 and m>=4k, Agent25's compatible signed-support packing gives the necessary exact inequality
```
 (1-beta(m,k)) binom(m,k) <= binom(52+k-1,k)^2,
 beta=4k/m + sum_(d=8)^k 4^d binom(m,2d-14) binom(m-2d,k-d) /
                              (binom(2d,2d-14) binom(m,k)).
```
Indeed, cancel the intersection of two k-subsets of difference g!=0 to get a disjoint signed pair of size d. Independent red/blue coloring retains it with probability 4^(-d). There can be at most one compatible signed pair over sizes d<=7, since two would give equal sums of subsets of size <=14. For d>=8, any two distinct compatible supports intersect in fewer than 2d-14 vertices, or cancellation gives an equal sum at size <=14. Packing (2d-14)-subsets bounds their number. Each reduced pair extends in binom(m-2d,k-d) ways; in the low range the extension normalized by binom(m,k) is <=(k/m)^d, so 4k/m bounds the normalized low contribution. Subtract the G/H Parseval contribution from the G Parseval identity for k-subset sums and use the absolute Newton majorant.

Test all m=28,...,2706 with exact rational arithmetic: 585 pass, largest 612. The Critic's large-prime uniformization theorem says if m=d h where d is 14-smooth and h>1 is 14-rough, then d>7 and every m-1,...,m-13 is 14-smooth. This reduces 585 to 161. If N is even, an order-two character forces the Krawtchouk coefficient [z^14](1+z)^(m-b)(1-z)^b=0 for some b. By sign complementation test 0<=b<=floor(m/2); the factorial-scaled coefficients have a_0=1,a_1=m-2b,a_(k+1)=(m-2b)a_k-k(m-k+1)a_(k-1). Exactly sixteen sizes remain:
```
28,30,36,63,78,98,110,126,143,175,270,286,350,351,462,495.
```

## 2. C4 and one-exception resonance

For m=28,36,98 the order-two root lists up to complementation are respectively 1,3,5,7,9,11,13; 5; 47. All roots and complements are odd since m is even. Each nontrivial order-two character therefore evaluates to -1 on the total sum of A. Two independent such characters would have nontrivial product evaluating to +1, impossible. Since 4 divides N, the cyclic 2-primary subgroup has order >=4 and G has a C4 quotient. For each permissible b, enumerate the four multiplicities (a,c,m-b-a,b-c), 0<=a<=m-b, 0<=c<=b. These include all projections after translating to complement b if needed. Evaluate the fourteenth elementary symmetric coefficient at the two primitive fourth roots 10 and 91 modulo 101. Every true uniform projection must vanish at both; check all modular survivors using exact cyclic group-ring DP (each count is an integer binomial convolution). No hits survive at 28,36,98. Counts tested: 1120,192,2496.

For m=30,63,175,270,462 use Agent14's one-exception resonance theorem with m=cp+1, p>r, c<=p-2, L=ord_p(r/(r-1)), d=(p-1)/L. In each case L>=3, 2c<=r and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1). The exact rows (m,p,c,L,d) are (30,29,1,28,1), (63,31,2,30,1), (175,29,6,28,1), (270,269,1,134,2), (462,461,1,92,5). The resonance theorem forces c full copies of the quotient plus one extra, and its complementary complete-fiber collision contradicts injectivity of 2c-sums. All arithmetic hypotheses are tested by the driver.

## 3. C3 and C5 marginal rigidity

If a prime q divides N, the projected indexed r-subset sums in C_q are uniform. The exact coefficient test for multiplicity vector n is [z^r]prod_i(1+z X^i)^(n_i) in Z[X]/(X^q-1): its q coefficients must agree. An evaluation at a primitive q-th root in a finite field of characteristic different from q is a necessary vanishing test; no modular success is treated as sufficiency except where the only survivor is the desired balanced vector.

For m=78,110,126,143, q=3 divides N. All affine maps of F3 give S3, so enumerate nonnegative a<=b<=c summing to m. Test primitive roots 5,25 mod31 and then exact group-ring DP. There are no uniform C3 marginals at 110 or 143, and the sole marginals at 78 and 126 are (26,26,26) and (42,42,42).

For m=350,495, q=5 divides N. Write n_i=a_i+5b_i, 0<=a_i<5, B=sum b_i. In F5[X]/(X^5-1), (1+z X^i)^5=1+z^5. Hence the degree-r coefficient vector is
```
 sum_(j=0)^2 binom(B,j) [z^(r-5j)] prod_i(1+z X^i)^(a_i)
```
mod 5. Enumerate every 5^5 remainder vector with sum congruent to m; require each resulting entry to equal N/5 modulo 5. At m=350 only (0,0,0,0,0) survives; at m=495 only (4,4,4,4,4) survives. Enumerate all compositions of B=70 and B=95 respectively into five nonnegative parts (1,150,626 and 3,764,376 vectors). The C++ checker precomputes the degree-14 truncated factor products mod31 and tests at all four primitive fifth roots of 31 and 101 (generators 2 and 36 respectively). The only vectors passing both sets are (70,70,70,70,70) and (99,99,99,99,99). This proves the balanced-marginal necessity; existence of any lift is not inferred.

## 4. Sparse mixed-colour exclusion

Apply Agent18's sparse Vandermonde criterion to the balanced marginals. For clarity its proof is reproduced. Let p>r and q!=p be primes dividing N, p^2 not dividing N, q not dividing r, m divisible by q, m=cp+j, 1<=j<r. Define
```
 lambda_k=sum_(a=1)^r (-1)^(a-1) binom(j,r-a) a^(k-1) mod p,
 mu_k=sum_(a=1..r; a=r mod q) (-1)^(a-1) binom(m/q,(r-a)/q) a^(k-1) mod p,
 K=floor(m/q)+j-1.
```
Here q is odd in all applications. If mu_k!=0 for 1<=k<p, K<p-1, and lambda_k!=0 for j<k<=K, no perfect basis exists. Work over the algebraic closure of F_p with primitive qth root omega. For projected multiplicities n_(x,y) on C_p x C_q, let Q_(k,u)=sum n_(x,y) omega^(uy) x^k. For u!=0, balanced q marginal gives Q_(0,u)=0. Uniform joint subset sums give zero for every coefficient through degree p-1 of [z^r]prod(1+z omega^(uy)exp(tx))^(n_(x,y)) mod t^p. In the formal logarithmic expansion through z^r the constant product is (1+z^q)^(m/q); the term linear in Q_(k,au) is (-1)^(a-1)a^(k-1)/k!. Inductively all smaller nontrivial-colour moments vanish, and terms using only trivial colours have z-degree divisible by q and cannot contribute. The kth equation is therefore mu_k Q_(k,ru)=0. Since r permutes nonzero colours, induction proves all these moments vanish. Vandermonde in x and Fourier inversion in y force n_(x,y) congruent modulo p across y for each x. Thus the support of n_x=sum_y n_(x,y) mod p has size <=floor(m/q).

Ordinary moments P_k=sum_x n_x x^k satisfy triangular r-subset equations with leading coefficient lambda_k, by the same formal expansion with constant (1+z)^j through degree r. Newton constructs j virtual roots whose first j moments agree; the r-subset moments of these fewer than r roots vanish identically. Nonresonance gives equality of the ordinary and virtual moments up through K. Their difference measure has at most floor(m/q)+j=K+1 nodes, so Vandermonde makes it zero, including moment p-1. But actual uniform r-subset sums have moment p-1 equal to -N/p !=0 mod p, while the virtual r-subset moment is zero. Contradiction.

The driver checks every hypothesis for the four rows (m,p,q,K)=(78,67,3,36),(126,59,3,49),(350,347,5,72),(495,163,5,104). This leaves only m=286 and 351.

## 5. Final complete complementary incidence rank

Choose (m,p,j)=(286,283,3) or (351,349,2); q=5 divides N in both. The driver checks p prime, p>r, p^2 not dividing N, all ordinary lambdas nonzero for j<k<p, and 2jm<p(p-j). Agent14's virtual-root rigidity theorem applies with c=1 and gives exactly one copy of every x in F_p plus j exceptional labels e_i (repetitions permitted). Briefly, the moment comparison of section 4 extends through p-2, and P_(p-1)=V_(p-1)-1 since N/p=lambda_(p-1) mod p. Inverting finite-field moments gives n_x mod p equal to 1 plus the rational-root multiplicity at x plus sum_(alpha nonrational)(alpha-alpha^p)/(alpha-x). If there are ell distinct nonrational roots, the last nonconstant rational function has ell simple poles with nonzero residues, and takes each value at most ell times away from rational exceptional labels. Hence m>=p(p-j)/(2j), contradiction. All roots are rational; their least-residue counts sum to m, giving exact full-copy-plus-exceptions multiplicities.

For each projected label x, let S_x be the sum of C5 coordinates of all indices over x. Uniform joint subset sums imply that for each y the sum of complementary coordinates of r-subsets with p-sum y is constant. The number D(y,x) of such subsets containing one specified index over x is
```
 D(y,x)=binom(m-1,r-1)/p + (-1)^(r-1) T(y,x),
 T(y,x)=sum_(U subset [j]) (-1)^|U| 1_{y=(r-|U|)x+sum_(i in U)e_i}.
```
This follows by Fourier inversion: at a nontrivial p-character the full copy contributes 1+z^p, so removing one specified index and extracting degree r gives the displayed signed sum; at the trivial character it gives binom(m-1,r-1). The sum over y of T(y,x) is zero, so T S is constant with p times that constant zero mod5. Since p is a unit mod5, T S=0. Each exceptional column is zero (pair subsets differing by an exception equal to x), and each row and column sums to zero. If e is the number of distinct exceptional labels, rank(T)<=p-e-1.

The C++ checker exhausts every affine type of exceptional multiset: all equal, or normalize two distinct labels to 0 and 1, and for j=3 enumerate the third over all p labels, canonicalizing by affine maps. Affine relabeling permutes rows (y -> a y+r b) and columns (x -> a x+b), so ranks are invariant. The exact F5 Gaussian elimination verifies rank(T)=p-e-1 for all 50 types at p=283 and both types at p=349. The kernel consists exactly of the all-ones vector and the exceptional unit vectors. Every regular singleton fiber therefore has identical C5 coordinate t, irrespective of the exceptional fibers. At least p-j regular labels exist. Their r-subsets all have C5-coordinate r t; there are at least binom(p-j,r)>N/5 such subsets in both cases (checked with exact integers). This contradicts uniform C5 marginal. Both residual sizes are impossible.

Thus every candidate size has been rigorously eliminated. The result is a computationally assisted fixed-radius theorem, with all finite arithmetic reproduced by the supplied driver, not a resolution of the arbitrary-radius original.

## Reproduction and review scope

Run `python3 sims/exact_fourteen_agent83.py` from the problem directory with g++ available. It uses standard-library Python integer/fraction arithmetic and bounded C++ integer modular arithmetic, no floating point. The output ends with PASS. C5 modular products use primes <=101 and at most 15 terms per coefficient, so 32-bit intermediates are bounded; incidence matrices use exact mod5 arithmetic. No Lean claim is made for this proof. Independent reviewers should reconstruct the packing bound, existing uniformization/resonance hypotheses, sparse-moment criterion and exact rank certificate; external novelty is not established by this author-level result.
