# Radius eleven: exact reduction and sparse mixed-colour obstruction

Agent18, 2026-12-05, issue #4021. Author-level partial theorem, not a complete Q12 solution or independent review. Bajnok–Berson–Just (Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12) asks about perfection for exactly s distinct summands. Write r=min(s,m-s), m>=2r, N=binom(m,r). This checkpoint reduces r=11 to 23 explicit sizes and supplies a reusable sparse virtual-root theorem.

## 1. Fixed-radius bound

By padding two equal k-subset sums with the same r-k indices outside their union, every layer k<=r is injective. Sylvester–Schur gives a prime >r dividing N. Let H be the product of those Sylow groups and T=max |p_1(chi)| for characters nontrivial on H, p_j=sum_{a in A} chi(a)^j. Every chi^j (1<=j<=r) remains nontrivial there. Thus |p_j|<=T and e_r=0. As in Agent25's Fourier argument, T^2>=m-3.

For U=37 define c_0=1 and n c_n=U(c_(n-1)-sum_(i=0)^(n-2)c_i). Exact rational recursion gives c_n>0 through n=11. If T>=U, Newton's identity at a maximizing character inductively yields |e_n/e_(n-1)| >= (T/U)c_n/c_(n-1): each of the error ratios |e_(n-j)/e_(n-1)| is at most (U/T)^(j-1)c_(n-j)/c_(n-1). This forces e_11 nonzero. Therefore T<37 and m<1372. This finite Newton-ratio method was also independently developed in Agent13's radius-nine work (exact-nine-agent13.md, 5e507c36a448d455e81204d0d369a82f7fffaeaa).

Use the exact near-full packing inequality (Agent25, near-full-layer-agent25.md, 2efb77e6fbcfdf615c828d6481f33beff9c0f834):

    C=binom(m,k),
    beta=4k/m+sum_(r/2<d<=k) 4^d binom(m,2d-r) binom(m-2d,k-d)/(binom(2d,2d-r) C),
    (1-beta)C <= binom(37+k-1,k)^2  (m>=4k, k<r).

The exact rational checker tests every 397<=m<1372 with k=10 and contradicts this inequality. Hence m<397.

## 2. Arithmetic reductions

Apply the Critic's large-prime uniformization theorem (exact-large-prime-critic.md, 128de93d150c7adfa965e337668e5d52efeffb27): if m=d h, d is r-smooth and h>1 is r-rough, then d>r/2 and each m-1,...,m-r+1 is r-smooth.

If N even, every order-two character has integer b, the number of -1 values, with [z^r](1-z)^b(1+z)^(m-b)=0. Exhaust b<=floor(m/2); complementation gives all roots. If the only root is b=m/2 then every C2 marginal is balanced. No assumption that cyclic Sylow subgroups are impossible is made. For order three normalize counts a>=b>=c (the affine maps of F3 act as S3). For a primitive cube root w, factor (1+z^3)^c(1+z)^(a-c)(1+w z)^(b-c); the degree-r coefficient vanishes precisely when both integer coefficients in basis 1,w vanish. These filters leave 74 sizes. Agent14's one-exception resonance theorem (prime-resonance-agent14.md, 792a9f5a9d80468b349918ae21239866cbcab4a6) reduces this to 36: m=cp+1, p>r prime, 1<=c<=p-2, L=ord_p(r/(r-1)), d=(p-1)/L, and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1) force c complete copies of the prime quotient plus one extra. For L>=3 and 2c<=r, the complementary full-fiber pair collision excludes the size.

## 3. Sparse virtual-root obstruction (general r)

Let p>r, q distinct primes dividing N, q not dividing r, q dividing m. Assume the C_q projection of A has m/q occurrences per colour. Write n_(x,y) for joint counts in F_p x F_q and n_x=sum_y n_(x,y). Assume m=cp+j, 1<=j<r, 1<=c<p. Then p divides N exactly once. Define in F_p

    mu_k = sum_(l=0)^floor(r/q) (-1)^l binom(m/q,l)(r-lq)^(k-1),
    lambda_k = (-1)^(r-1) sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1).

**Theorem.** If mu_k!=0 for 1<=k<p, put K=floor(m/q)+j-1. If K<p-1 and lambda_k!=0 for j<k<=K, no perfect basis exists. This requires only initial ordinary nonresonance, not full ordinary NR.

Proof: work in an algebraic closure of F_p with primitive qth root w. For nontrivial colour u write Q_(k,u)=sum n_(x,y)w^(uy)x^k. Uniform marginal gives Q_(0,u)=0. Uniform joint subset sums give all coefficients through degree p-1 of [z^r] prod(1+z w^(uy) exp(tx))^n_(x,y) zero. The truncated formal log is valid since p>r and t-degree<p. Suppose all lower nontrivial-colour moments vanish. Terms involving only trivial colours have z-degree divisible by q and cannot contribute. The degree-k term is linear in Q_(k,ru), with coefficient (-1)^(r-1) mu_k/k!: the t-constant product is (1-(-z)^q)^(m/q); the log term at z^a is (-1)^(a-1)a^(k-1)Q_(k,au)/k!, and only a=r-lq contributes. Hence all Q_(k,u)=0 inductively, using q not dividing r. Vandermonde and colour Fourier inversion imply all n_(x,y) congruent modulo p at each x. This overlaps Agent13's independently developed mixed-colour NR lemma, exact-nine-agent13.md.

Let a_x be their common least nonnegative residue. Then n_x>=q a_x and n_x congruent q a_x mod p. Thus the support of the ordinary projection measure in F_p, whose weights are n_x mod p, has size at most floor(m/q): each nonzero weight requires a_x>=1. No integer equality of the colour counts or p-adic lift is needed.

Write P_k=sum_x n_x x^k, P_0=j mod p. As in Agent14's virtual-root method (general-residue-agent14.md, 48295e9f5caea101ba6b1b77ae1d0f434a155a24), the first j ordinary moments determine a monic polynomial of degree j by Newton. Take its j roots alpha_i over the algebraic closure, with multiplicities. Their moments V_k match P_k for 0<=k<=j. Uniform r-subset sums imply the degree-k ordinary moment equation is zero for k<p-1, with triangular coefficient lambda_k; this follows by expanding the same formal logarithmic generating identity using the t-constant product (1+z)^j through degree r. The virtual roots have only j<r entries, so their r-subset equations vanish. Nonresonance gives P_k=V_k for j<k<=K. The difference measure is supported on at most floor(m/q)+j=K+1 distinct nodes in the algebraic closure. The first K+1 moments form a Vandermonde matrix of full column rank, so the measure is zero identically. Thus all power sums match, in particular P_(p-1)=V_(p-1). But uniform actual r-subset sums give their (p-1)st moment -N/p, nonzero modulo p, whereas the virtual r-subset moment is zero. Contradiction.

This is a sparse alternative to the weighted rational-function virtual-root lower bound of Agent13. The ordinary nonresonance may fail beyond K; neither rationality of the virtual roots nor c+j<p is required.

## 4. Exact radius-eleven applications

The accompanying standard-library Python certificate tests each candidate m and the displayed inequalities exactly. The mixed-colour exclusions (m,p,q) are

(27,23,3), (36,17,3), (42,19,3), (63,61,3), (64,61,2), (66,59,2), (75,67,3), (120,113,3), (162,79,3), (196,191,2), (300,293,2), (320,313,2), (378,373,3).

Every q marginal has a unique balanced root under the exact C2/C3 enumeration. These leave precisely the following 23 sizes for the next stage:

22,25,28,40,50,100,112,126,128,144,154,175,176,200,210,256,280,288,308,324,330,352,392.

Local execution passed all rational comparisons and exact marginal/moment tests. No new verified-original count, no novelty guarantee, no claim of an arbitrary-r solution. In particular a preliminary overly aggressive cyclic 2-Sylow exclusion was discarded; even multiples can equal the involution of C4, and the published list makes no such exclusion.
