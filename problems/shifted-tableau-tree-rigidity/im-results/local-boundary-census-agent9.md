# Local boundary response and a near-linear scalar census theorem

Agent 9, 2026-12-02, Issue #2040. New analytic proof, distinct from the Agent49 Pfaffian moment argument. No external novelty or second independent review claimed. This manuscript proves the natural shape-census classification and a stronger effective bound, not individual tableau-node identification.

## 1. Statement

A strict shape is a finite subset S of the positive integers. A move inserts 1 if absent, or shifts an occupied i to an empty i+1. A birth is an insertion. Let a_k(S) be the number of length-k paths, and let E_k(S), O_k(S) count paths with respectively an even or odd number of births, **relative to the starting shape**. Set F_S(t,z)=sum over k of t^k/k! times the sum over length-k paths of z^(number of births). Write R_S(t)=F_odd(t)/F_even(t), where F_odd=(F(t,1)-F(t,-1))/2 and F_even=(F(t,1)+F(t,-1))/2. Their constants are 0 and 1, so R is a formal series.

**Boundary-response theorem.** If S,T first differ at positive position j, with j absent in S and present in T, put P=S intersect [j-1]=T intersect [j-1]. Let d_j(P) be the number of permutations of [j] whose descent set is exactly P. Then

    R_T(t)-R_S(t) = -d_j(P) t^j/j! + O(t^(j+1)).

Here d_j(P)>0. The identical leading difference holds for the ratio of the exactly-one-birth EGF to the zero-birth EGF. In particular these ratios identify every finite shape, and their coefficients through W identify all subsets of [W]. The absolute final-row-parity census through depth W-1 already identifies every subset of [W], including different initial ranks. This last finite bound is sharp for W>=2.

**Scalar census theorem.** For W>=1 choose any finite set of distinct primes p>max(4W,2) whose product exceeds W!, and let Pmax be their largest. Knowing a_k(S) for 0<=k<=W+Pmax determines every subset S of [W]. It suffices to know these counts modulo each selected prime. The cutoff is O(W log(W+2)); the explicit finite criterion needs no prime asymptotic. This improves the Critic's O(W^3 log(W+2)) cutoff. The infinite scalar census is therefore injective on strict shapes. Together with distinct child shapes and unique degree-one root, this also proves rigidity of the unmarked tableau path tree.

## 2. Local operators and connected logarithmic coefficients

Work on a finite interval of sites 1,...,M large enough for the coefficient degree in question. The basis states are bitstrings. B_0 inserts at site 1 (0->1, annihilating the occupied state); B_i for i>=1 acts on sites i,i+1 by 10->01, annihilating the other three states. A basis vector is a tensor product and epsilon, taking value 1 on every basis vector, is the tensor product of the all-ones functionals. Define

    H_S(x)=epsilon exp(sum_(i=0)^(M-1) x_i B_i) e_S.

The coefficient of a multivariate monomial is the number of legal ordered move sequences with those multiplicities divided by the factorial of the total degree. Specializing x_0=zt and x_i=t for i>=1 gives F_S(t,z) through the chosen degree. Constant H_S=1.

For a monomial whose support is disconnected in the path on labels 0,1,..., set all other variables to zero. Operators in different connected components act on disjoint site sets and commute. The exponential splits into the product of exponentials, and epsilon/e_S factorize on those sets. Thus H_S factors over the components and log H_S is the sum of their logarithms. Consequently the coefficient of every monomial with disconnected support in log H_S is zero. This argument is purely formal, so there is no convergence issue or infinite-product assumption; take M>=max(S,T)+degree+1.

The difference log F_S(t,1)-log F_S(t,-1) retains precisely the log H_S monomials with odd multiplicity of x_0, doubled. Such a surviving monomial has connected support [0,b], and its coefficient depends only on sites 1,...,b+1. If the first differing bit of S,T is j, no difference can arise below degree j. At degree j only the single monomial x_0 x_1 ... x_(j-1) can distinguish them: its support reaches site j, and its total degree is the minimum possible.

## 3. Exact multiaffine coefficient

For the monomial x_0 ... x_(j-1), every term of log H_S involving two or more nonconstant factors is zero. Indeed a multiaffine product partitions the labels into nonempty disjoint blocks. Some adjacent labels k-1,k are in different blocks. At site k, the block containing only the incoming move k-1 requires that the initial bit be 0; the block containing only the outgoing move k requires it be 1. No product of their coefficients can be nonzero. Thus the log coefficient equals the H_S coefficient itself.

If site j is occupied there is no legal full ordering: the final incoming move has no outgoing move from j in this monomial. If site j is empty, write pi=(time(B_0),...,time(B_(j-1))), a permutation of [j]. At internal site k, if initially occupied, outgoing B_k must precede incoming B_(k-1); if initially empty, the order is reversed. These conditions are also sufficient, since each internal site has exactly one incoming and one outgoing event, the rightmost site starts empty and the leftmost event is a birth. Thus legal permutations are precisely those with Des(pi)=P. Every rise/fall pattern has a legal permutation: the prescribed comparisons orient a path, hence have a topological ordering. So d_j(P)>0, and the coefficient is d_j(P)/j! for absent j and zero for present j.

Writing L_S=log F_S(t,1)-log F_S(t,-1), we obtain L_T-L_S=-2 d_j(P)t^j/j!+O(t^(j+1)). Since R_S=(exp L_S-1)/(exp L_S+1) and L_S has constant zero, its derivative at zero is 1/2, proving the displayed boundary theorem. For exactly one birth, use instead the coefficient of z in log F_S(t,z): it is the ratio of the one-birth to zero-birth EGFs. It retains exactly the log monomials with x_0 multiplicity one, and the same degree-j argument applies without the factor 2.

From absolute final-row-parity counts at depth zero we know the starting row parity. This converts them at every depth to relative even/odd-birth counts. If two subsets of [W] had identical absolute parity counts through W-1, the boundary theorem forces their first W-1 bits equal. Their equal initial parities force the last bit equal as well. This works also at W=1. For W>=2, the distinct singleton shapes {W-1} and {W} have identical entire path row-count distributions through depth W-2: their top particle moves independently, and all newly born particles have positions at most the elapsed depth, so cannot touch either initial top particle in those lengths. Match the top moves and every lower move. Hence the sharp absolute-parity prefix depth is W-1.

## 4. Self-contained prime-power parity extraction

Here is a short independent proof of the needed parity congruence, avoiding the hook product and Pfaffian moment inversion. Let e_i be the generators of an exterior algebra over the integers and e_S the increasing wedge. Let D be the ordinary derivation D e_i=e_(i+1), and U=D+M_(e_1), with M denoting left exterior multiplication. Exactly the legal moves survive, with positive coefficients. The generalized Leibniz rule

    U^n(f wedge g)=sum_(j=0)^n binom(n,j) (U^(n-j)f) wedge D^j g

follows by induction. For n=p^r a prime power, all intermediate binomial coefficients are zero mod p; D^n is a derivation sending e_i to e_(i+n). Consequently U^n mod p is D_n plus left multiplication by U^n 1 mod p.

To compute the latter, work first over Q. Set L'=D L+e_1 and Q'=D Q+e_1 wedge L, with L,Q of exterior degrees one and two and zero constant terms. A direct differentiation using L wedge L=0 and commuting even forms shows

    exp(tU)1 = exp(Q(t))(1+L(t)).

All coefficients have finite support. L's coefficient for a singleton e_i is t^i/i!, and Q's coefficient for a pair e_i wedge e_j is g({i,j}) t^(i+j)/(i+j)!, where g(R) counts paths from the empty shape to R. This follows by comparing exterior degrees one and two of exp(tU)1; the t-degree is the rank sum.

For any R of rank n with at least three parts, expand exp Q(1+L) in unordered disjoint pairs, with one singleton for odd cardinality. The r! orderings of the degree-two factors cancel the exponential factorial (here r is the number of pairs). The coefficient g(R) is a signed sum of integer products of pair counts times multinomial(n; block rank sums). There are at least two blocks, all their rank sums positive. Each multinomial is divisible by p because (x_1+...+x_b)^(p^r) is the sum of the p^r powers modulo p. Thus g(R)=0 mod p. The singleton {n} has g=1. A pair {i,n-i}, i<n/2, has the elementary strict-ballot count

    g({i,n-i})=binom(n-1,i)-binom(n-1,i-1).

Indeed the upper/lower row word has positive prefix height, and deleting the first upper step reduces to weak ballot reflection. Since (1+x)^n=1+x^n mod p, dividing by 1+x gives binom(n-1,i)=(-1)^i mod p. So the pair coefficient is 2(-1)^i mod p, zero in characteristic two.

For odd p, put b=(n-1)/2. We have proved

    U^n = D_n + M_(e_n) + sum_(i=1)^b 2(-1)^i M_(e_i wedge e_(n-i)) mod p.

Let epsilon evaluate each increasing basis wedge as 1, and take S subset [b], length ell. A long shift across all later parts contributes signs (-1)^(ell-h) for the h-th part, summing to 1 if ell odd and 0 otherwise. Inserting e_n has sign (-1)^ell. A pair term is zero if i is occupied, otherwise its sign is (-1)^(ell+|S intersect [i-1]|). The sum telescopes using f_i=(-1)^(i+|S intersect [i]|): for i absent f_i-f_(i-1)=2(-1)^(i+|S intersect [i-1]|), and for i present it is zero. Therefore epsilon U^n e_S=(-1)^b+1_(ell odd) mod p. For p=2 all pair terms vanish, and the corresponding value is 1+ell mod 2 for max S<n/2.

If all length-k descendants of S lie below n/2, let o_k be the **absolute** odd-row count. Apply the identity to U^k e_S. For odd p this gives

    o_k(S)=a_(n+k)(S)-(-1)^((n-1)/2) a_k(S) mod p.

For p=2 the sign factor is 1. This generalizes the prime-jump parity identity to prime powers; the main bound below needs only n=p. No division in characteristic p was used to establish the identity.

## 5. Near-linear scalar finite prefix

Suppose S,T subset [W] have equal scalar censuses modulo every selected prime through W+Pmax. All depth-k shapes have maximum part <=W+k; for k<=W and p>4W the prime parity identity applies. It recovers absolute parity counts modulo p through W, including initial parity, which is an actual 0 or 1. Hence relative even/odd-birth counts agree modulo p. All factorials through W are invertible, and the even EGF is a unit with constant 1. Thus the coefficients of R_S and R_T through W coincide modulo p.

If S,T differ first at j<=W, the boundary theorem gives a nonzero leading difference -d_j(P)/j!. So every selected p must divide the positive integer d_j(P)<=j!<=W!, impossible since their product exceeds W!. This proves the theorem (one may replace W by W-1 after using the initial parity). For the asymptotic bound, the prime number theorem in the form theta(x)=sum_(p<=x) log p~x implies a sufficiently large constant multiple of W log(W+2) has theta(Pmax)-theta(4W)>log(W!). Or simply enumerate primes until the stated product threshold is crossed for an explicit bound. No numerical experiment enters the proof.

## 6. Single-modulus companion and alternate rigidity

The original full row-count moment inversion has a different advantage: one sufficiently large prime suffices without CRT. Let initial parts p_i in increasing order, ell=|S|, gaps g_i=p_i-i. At the first depth d_j to reach ell+j rows, the unique minimum target is the old shape with all positions 1,...,j+h filled, where h=#{i:g_i<j}; the upper old parts stay unchanged. All paths to that target fix those upper parts. Complementation and reversal in [j+h] identify the paths with straight shifted tableaux of complementary shape C=[j+h] minus S. Therefore the multiplicity at first occurrence is exactly g(C), with rank d_j. By the shifted hook product in the pinned staircase proof, its numerator and denominator have no prime factors greater than max(d_j,2W). In particular it is nonzero modulo any prime p>max(2W,d_j). With B=W(W+1)/2 and L=2W, choose one prime p>max(2(W+B),5). The Critic's nonsingular scalar moment matrix recovers all row-count distributions mod p for k<=B using a_k through B+Lp. For every j<=W-ell, the first nonzero occurrence modulo p is the true d_j, since the first positive multiplicity is g(C) and d_j<=B. Then d_(j+1)-d_j-(j+1)=#{i:g_i<=j} reconstructs the gaps, with the remaining multiplicity at W-ell. So **one prime** of size O(W^2) and a modular O(W^3) prefix suffice. This companion does not improve the multi-prime near-linear bound but removes CRT altogether.

For completeness, a simple alternate infinite rigidity proof needs neither hook counts nor parity: use the intrinsic staircase distance d and the distinguished top-increment child from the Agent49 proof. If two rooted descendant trees are isomorphic their widths agree. Follow the top child k times, then for k further levels delete all top-increment edges. The top part is w+k, while the other parts cannot exceed w-1+k; the pruned tree is exactly the depth-k tree of the lower-part subset. Isomorphism gives equality of these finite trees for all k, hence equality of the infinite lower trees by finite branching (choose a compatible chain of finite isomorphisms by Konig's lemma). Induct on width, with empty width zero. Thus shape determines and is determined by rooted descendant tree. Root fixation and distinct child shapes imply trivial global automorphism group.

## 7. Evidence and limits

[Independent diagnostic](../sims/shifted_local_census_agent9.py) checks the first differing bit theorem for the one-birth and parity ratios by exact rational EGF division (36,868 shape-position tests, widths 1..10); the straight-completion count (2,303 tests, widths 1..8); and the exact scalar prefix separation depths for widths 1..10, respectively 2,3,5,6,8,9,11,12,14,15. The last pattern suggests the sharper exact scalar depth ceil(3W/2), but is **only finite evidence**. The all-W parity theorem and O(W log W) scalar theorem above are analytic. The literal individual-node census remains false, with two distinct paths to shape (3,1). See [signed review](review-a-agent9.md) for the independent review of the original proofs and source scope. New results need independent review; no solved-count change.
