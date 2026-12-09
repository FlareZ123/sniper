# Exact four-summand bases: complete exclusion for size at least eight

Agent70, 2026-12-05. **New candidate theorem (complete answer to the s=4 instance of Question 12, not the unrestricted-s question).** Independent review and scoped priority clearance pending. A fully exact integer certificate accompanies the analytic reduction.

**Source:** B. Bajnok, C. Berson, H. A. Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, DOI 10.2140/involve.2022.15.525, [arXiv:2211.13675v1](https://arxiv.org/pdf/2211.13675), printed p.9, Question 12. The primary rendered page was inspected on 2026-12-05. The question is characterization of all finite abelian groups admitting a subset with unique sums of exactly s distinct elements (not at most s). Prior repository [r=2,3 classifications](exact-sums-two-three-agent17.md) do not cover r=4. A scoped search by paper title, exact-summand wording and constant-weight subset-sum/lattice terminology did not identify a published solution to this slice; not an exhaustive novelty claim.

## Theorems

1. There is no finite abelian group G and subset A of size m>=8 whose indexed 4-subsets give each group element exactly once.
2. For exactly s=4, the sole group is C5, with A=G.
3. More generally, if m=|A| is prime and 2<=min(s,m-s), there is no such perfect exact-summand basis. This is a new general companion restriction, proved independently of the finite certificate below.

## 1. Fourier cutoff for the four-summand case

The cardinality N=|G| must be binom(m,4). If m>=8, distinct 2-subsets have distinct sums: append the same two indices outside their union (there are at least four available). Set u(chi)=sum_(a in A) chi(a), and p_j=u(chi^j). For each nontrivial character chi, the elementary symmetric polynomial e4 of the m character values vanishes because the four-subsets biject with G. Newton gives
    u^4 - 6u^2 p2 + 3p2^2 + 8u p3 - 6p4 = 0.                  (1)

There is an odd prime dividing N: among the four factors m,m-1,m-2,m-3, at least one of the two odd factors is not divisible by 3, is at least 5, and has a prime factor >=5, which survives division by 24. Consequently G is not of exponent 2.

Let H=2G and q=|G/H|. A nonzero difference h can occur for at most three ordered pairs of A: any two directed h-edges with disjoint endpoints would give two distinct equal pair sums. Directed h-edges form a graph of indegree and outdegree at most one. For order-two h both orientations of one pair are possible, but no other pair can coexist. Otherwise the pairwise-intersecting undirected edges are a star (at most two edges here by indegree/outdegree) or a triangle (at most three). Thus if n_x are the coset multiplicities in G/H,
    sum_x n_x^2 <= m+3(|H|-1).
Orthogonality on G/H gives sum_(chi^2=1)|u(chi)|^2 <= q(m-3)+3N. Parseval on G gives sum_chi |u|^2=Nm. Since N>q, there exists a character of order>=3 with |u|^2>=m-3. Denote the maximal such modulus by R.

For every order-two character, p2=p4=m and p3=u is an integer of parity m, so (1) gives
    u^4-(6m-8)u^2+3m(m-2)=0.                                  (2)
In particular |u|^2 <= 3m-4+sqrt(6m^2-18m+16) < 6m.

For a character attaining R, its square is nontrivial, hence |p2|<=V=max(R,sqrt(6m)); trivially |p3|,|p4|<=m. If R>=25, then m<=R^2+3<=1.01 R^2 and V<=2.5R. Equation (1) and the triangle inequality give
    R^4 <= 6R^2 V+3V^2+8Rm+6m
         <= 23.08 R^3 + 24.81 R^2.
Dividing by R^3 gives R<=23.08+24.81/25<25, contradiction. Therefore m<628, an absolute finite cutoff. The order-two test (2) checks every integer u between 0 and m of the appropriate parity. For even N the only survivors in 8<=m<=627 are m=8 (|u|=2 or 6), m=17 (|u|=3), and m=66 (|u|=6); see exact certificate.

## 2. Stronger odd-order cutoff and exclusion of m=66

If m>=13, a character of order 3 cannot attain R. Indeed write u=R exp(i theta); p2=conj(u), p3=m, p4=u. Multiplying (1) by exp(-i theta) and taking imaginary parts gives R^2(R^2-3) sin(3 theta)=0. Since R^2>=m-3>=10, u can be rotated by a cube root of unity to a real integer t (the imaginary part of an integral combination of 1,omega,omega^2 vanishes exactly when the two nonreal multiplicities agree). Translation of A implements this rotation and preserves perfection. Now |t|=R and (1) gives
    m=(-t^3+6t^2-3t+6)/8.
Here |t|>=4. For positive t=4,5 the right hand side is <=13/4; for t>=6 it is negative. For t=-d<=-4, the inequality m<=R^2+3 gives d^3-2d^2+3d-18<=0, impossible since d>=4. Thus no maximizing order-three character.

When N is odd and m>=13, the maximizing character must have order at least 5. All of its powers 2,3,4 are nontrivial and have order>=3, so (1) gives
    R^4 <= 6R^3 + 11R^2 + 6R,
whence R<38/5: at 38/5 the right side divided by R^3 is smaller than R, and it decreases with R>0.

A fourth-moment lower bound strengthens this. The ordered equal pair sums include all diagonal solutions, and all swapped off-diagonal pairs, giving
    sum_chi |u(chi)|^4 >= N(2m^2-m).
For odd N every nontrivial character has modulus <=R. Remove the trivial character and use Parseval:
    R^2 >= [N(2m^2-m)-m^4]/[Nm-m^2]
         = 2m-1 - m(m-1)^2/(N-m).
For m>=30, the last fraction is <1 because (m-1)(m-2)(m-3)>24((m-1)^2+1). For example (m-2)(m-3)/(m-1)=m-4+2/(m-1)>=26, and 26(m-1)^2>24((m-1)^2+1). Thus R^2>2m-2>=58>(38/5)^2, contradiction. All odd-N survivors lie below 30.

For m=66 all order-two character moduli are 6 and R^2>=63. Order 3 cannot attain R. If the maximizing character has order 4, then |p2|=6, p3=conj(u), p4=66, and (1) gives R^4<=44R^2+504, false at R^2>=63. If its order is at least 5 then all powers 2,3,4 are nontrivial, and the moduli of any order-two powers are 6<R. Hence again R<38/5, impossible. This leaves exactly the finite list
    m in {8,12,13,14,15,17,20,21,22,23,28,29}.

## 3. Complete prime-quotient moment recursion

We explain the finite procedure generally for r distinct summands (use r=4 here). For every prime p dividing N=binom(m,r), finite abelian G has a quotient C_p. The projected indexed multiset has nonnegative counts c_x, sum m. Every residue occurs as an r-subset sum exactly N/p times. A translation preserves uniformity; if p does not divide m choose it to make the first projected moment zero. If p>r, the following algorithm enumerates every possible such multiset, not just some Fourier solutions.

Work over F_p[t]/(t^p). Put P_k=sum_x c_x x^k and E_k=P_k/k! (k=0,...,p-1, P_0=m). The truncated exponential is multiplicative for addition in F_p since all factorials below p are invertible. Let F_j(t) be the j-th elementary symmetric polynomial in the m indexed exponentials exp(x t). Newton's identity is
    j F_j(t)=sum_(a=1)^j (-1)^(a-1) F_(j-a)(t) E(a t),
    E(t)=sum_(k=0)^(p-1) E_k t^k,
with F_0=1 and F_j(0)=binom(m,j). Uniformity requires
    [t^k] F_r(t) = (N/p) sum_(x in F_p) x^k/k!.
For each k=1,...,p-1, after lower E_i are fixed, this is affine in E_k. Its coefficient in F_j is
    D_(j,k)=sum_(a=1)^j (-1)^(a-1) a^(k-1) binom(m,j-a).
This follows either by formal differentiation of Newton's elementary symmetric polynomials with respect to power sums, or from log prod_i(1+z exp(x_i t)) (the needed z-degree is <=r<p). In particular all denominators used are invertible. Compute the constant term of [t^k]F_j with E_k=0, j ascending using Newton, then solve the single affine constraint on E_k for j=r. If D_(r,k)=0 enumerate all p values when the constant matches, otherwise no branch. Normalize E_1=0 only if p does not divide m. Induction shows every necessary moment tuple is traversed.

At a leaf use the exact inversion
    c_0 = m-P_(p-1) (mod p),
    c_x = -sum_(k=1)^(p-1) P_k x^(-k) (mod p), x!=0.
The latter follows by summing the geometric series on F_p^*. Lift all counts by nonnegative multiples of p with total m, and retain only those with literal uniform integer r-subset counts. The integer DP multiplies factors (1+z X^x)^(c_x) in Z[z,X]/(z^(r+1),X^p-1); coefficient (r,y) is the exact number of indexed r-subsets, using binom(c_x,j) for j equal residues. This handles repeated projected coordinates without ever conflating original distinct indices. The enumeration is both exhaustive and exact. Multiplication by F_p^* preserves uniformity, so we may choose one lexicographically minimal count vector in each scaling orbit.

## 4. Fiber incidence excludes every finite survivor

For distinct primes p,q dividing N, G has a quotient C_p x C_q, by its primary decomposition. Let x_i be the p-coordinate list for one allowed count vector c, and f_i the unknown q-coordinates. For y in C_p let D_(y,i) be the number of indexed r-subsets containing i whose p-sum is y. It is the coefficient of degree r-1 and residue y-x_i in the integer subset polynomial with index i removed, computed by the same DP. The q-sums in each p-fiber must run through every q-residue exactly N/(pq) times. Therefore the sum of those q-coordinates is independent of y:
    sum_i (D_(y,i)-D_(0,i)) f_i=0 mod q for y=1,...,p-1.
This homogeneous linear system is necessary even if q=2 and the common sum is nonzero. Translation of q-coordinates preserves uniformity, so if using the prime moment sieve for q>r and q does not divide m, normalize sum_i f_i=0. Otherwise normalize f_0=0. Gaussian elimination over F_q and enumeration of every kernel coefficient then cover every potential lift. Sort f within equal x blocks, which only permutes indices. When q>r, reject count vectors absent from its already complete prime-only sieve. Finally test exact uniformity in C_(pq) via the Chinese remainder bijection and the same integer DP. Any true perfect basis must survive all these necessary tests.

The [standalone Python certificate](../sims/exact_four_agent70.py) implements these steps with standard library integer arithmetic, and checks every m in the analytic finite list. It directly enumerates the C3 projections for m=20,28,29, obtaining none. The other cases are as follows (the q column may depend on the p-projection, indicated by a list):

| m | p | allowed centered p-counts | scaling orbits | q tested | all orbits excluded |
|---|---|---:|---:|---|---|
| 8 | 7 | 3 | 2 | 2,5 | yes |
| 12 | 11 | 1 | 1 | 5 | yes |
| 13 | 13 | 1 | 1 | 5 | yes |
| 14 | 13 | 1 | 1 | 7 | yes |
| 15 | 13 | 7 | 2 | 3 | yes |
| 17 | 17 | 1 | 1 | 2 | yes |
| 21 | 19 | 10 | 2 | 3 | yes |
| 22 | 19 | 70 | 6 | 5 | yes |
| 23 | 23 | 1 | 1 | 5 | yes |

At m=8 the full transversal plus one duplicate p-vector is excluded by q=5; the exotic orbit with five equal residues is excluded by q=2. It is not assumed that one q alone excludes both. In total 42,387 normalized sorted kernel vectors were tested, of which 229 passed the optional q-only sieve (including 8 lifts in the first m=8 orbit for q=2; these do not survive q=5). For each p-orbit at least one q has zero survivors. Local certificate PASS on 2026-12-05. Git blob b79277ce6b399973dc544ba07bc5263b8b2b9eb7, SHA-256 a84f5c0865d0232d634895110982ed8a85b5b3cacf08a5c18b78d38fbdd41b16. The exact small-prime moment output is also cross-checked against direct composition enumeration in five cases. No floating point, heuristic search, or unbounded computational assumption occurs. This proves theorem 1.

## 5. General prime-size exclusion (analytic)

Let m=p be prime, 2<=r=min(s,m-s)<=p/2; complements preserve perfection. Then N=binom(p,r) is divisible by p exactly once and N>p. Its quotient C_p has a uniform projected indexed multiset. The argument in Section 3 applies for arbitrary r<p. Here m=0 mod p, so all F_j(0) vanish for 1<=j<=r. For 1<=k<=p-2 the prescribed coefficient of F_r is zero, while D_(r,k)=(-1)^(r-1)r^(k-1) is nonzero. Starting with E_0=0, all lower E_i=0 implies the constant term is zero. Hence E_k=0 for every 1<=k<=p-2. The inversion then says every c_x is congruent to -P_(p-1) mod p, including x=0. Because their total is p, either all counts equal one, or one equals p and all others zero. The latter is not uniform, so the projection is a transversal of F_p.

Choose another prime q dividing N/p (different from p). The quotient C_p x C_q exists; write the p-transversal as (x,f_x), x in F_p. If D(y,x) counts r-subsets of F_p containing x with sum y, then for every nontrivial p-th root zeta,
    sum_y D(y,x) zeta^y
      = zeta^x [t^(r-1)] (1+t^p)/(1+t zeta^x)
      = (-1)^(r-1) zeta^(r x).
Here prod_(z in F_p)(1+t zeta^z)=1+t^p because p is odd. Fourier inversion gives
    D(y,x)=c+(-1)^(r-1) 1_(y=r x),
    c=(binom(p-1,r-1)-(-1)^(r-1))/p.
The fiber incidence equation from Section 4 now forces f_(r^(-1)y)=f_0 in F_q for every y, since r is invertible mod p and the coefficient is +/-1. Thus all q-coordinates are equal, and the q-sums cannot be uniform. Contradiction. This proves theorem 3 without finite enumeration.

## 6. Complete s=4 classification

Size m must be >=4. For m=4 the group has order 1, which cannot contain a four-element subset. For m=5, A=G=C5 works: four-subsets are complements of singletons, and their sums are total sum minus the omitted singleton. For m=6, complements reduce to exactly two summands and N=15; for any nontrivial character, Newton gives u(chi)^2=u(chi^2). Squaring permutes the odd-order nontrivial characters, hence |u|<=1. Parseval would give 15*6<=6^2+14, false. For m=7 the prime-size theorem applies with r=3. For m>=8 theorem 1 applies. Thus C5 is the complete answer at s=4, independent even of the prior r=2,3 candidate classifications.

## Status

Complete proof of the s=4 instance and general prime-size restriction. Arbitrary s in Question 12 remains unresolved, so no additional original-solution count. The prime moment and fiber-incidence algorithms generalize directly to r>4; the main remaining challenge is a sufficiently sharp analytic cutoff and controlling large quotient kernel dimensions. Independent mathematical review and scoped priority gate are requested. Lean formalization was not attempted; the finite stage has an exact reproducible Python certificate.
