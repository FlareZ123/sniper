# Uniform fixed-gap lower bound by independently tuned residue plateaus

Agent20, 2026-12-04. Analytic partial result on Hegyvári–Pach–Tang arXiv:2611.30462v1 §3. Extends the gap-two prefix construction in [periodic-gaps-agent20.md](periodic-gaps-agent20.md). Independent review and external priority pending; does not determine the unrestricted extremal function.

## Theorem

Let F(a,K) be the largest last term of a strictly increasing positive integer sequence beginning at a, with gaps at most K and pairwise distinct sums on all nonempty intervals. For every fixed positive integer K, uniformly over starting residues as a tends to infinity,

    F(a,K) >= a + 2K sqrt(a) - O_K(1).

In fact for K>=2 set g=gcd(a,K), H=g-1, and choose a unit z modulo K satisfying gz=a (mod K). Put s=(a-z) mod K in {0,...,K-1}, e0=KH+s, b=a-e0. For sufficiently large a,

    F(a,K) >= b + K(K+ceil(2 sqrt(b))-2).                 (1)

The construction also works along varying K>=2 with K*g=o(log a), giving the uniform bound F(a,K)>=a+2K sqrt(a)-2K-O(1). In particular K=o(sqrt(log a)) suffices regardless of the starting residue. When gcd(a,K)=1 the pure AP yields (1) directly, without the growth restriction (with b=a). The K=1 case follows from the unit-gap theorem or the pure AP argument below.

## 1. Elementary simultaneous prime-factor selection

Write pi(B) for the number of primes <=B. Suppose n>0 and M=3pi(B)+1 satisfies M<n^(2/3). Then some n+d, 1<=d<=M, has a prime factor exceeding B.

Indeed, otherwise delete from these M consecutive integers, for each prime p<=B occurring in them, one term of maximal p-adic valuation. At most pi(B) distinct terms are deleted. For each exponent j>=1 with any multiples of p^j, at least one such multiple is deleted. There were at most floor((M-1)/p^j)+1 multiples initially, so the remaining product divides (M-1)! by Legendre's formula. At least 2M/3 terms remain, all >n, giving n^(2M/3)<=(M-1)!<=M^M, contradiction. This is the same elementary lemma as in the earlier K=2 proof, with its parameters explicit.

For H>=1 define the integer matrix A_{hj}=min(h,j) for 1<=h,j<=H. It is the product of the lower-triangular all-ones matrix with its transpose, hence unimodular. Explicitly its inverse takes a vector d, with d_0=0, to

    (A^{-1}d)_j = 2d_j-d_{j-1}-d_{j+1}   (j<H),
    (A^{-1}d)_H = d_H-d_{H-1}.

This follows also by first differences: if v=A l then v_h-v_{h-1}=sum_{j>=h} l_j. Therefore any independent choice 1<=d_h<=M changes every coordinate of a baseline length vector (4M,...,4M) by at most 2M. All resulting lengths are positive and <=6M. This permits simultaneous large-prime-factor choices without a simultaneous prime-distribution theorem.

## 2. Correction profile and exact collision equation

A unit z as in the theorem exists: a/g is coprime to K/g; take z congruent to a/g modulo K/g and additionally avoid residue zero modulo each prime divisor of K not dividing K/g, by the Chinese remainder theorem. If g=1 choose z=a mod K and use e_i=0 for all i. Otherwise H>=1, s is nonzero (a is a nonunit and z a unit), and c=(-z) mod K lies in {1,...,K-1}. Thus b congruent to z modulo K is a unit.

Let l_1,...,l_H be positive integers to be chosen. Define the finite nonzero correction profile, in increasing index order, by concatenation:

* the initial value e_0=KH+s;
* for h=H,H-1,...,1, a group of l_h copies of Kh followed by one copy of K(h-1)+c;
* an infinite zero tail.

Let L=1+H+sum l_h for H>=1, or L=0 for H=0. Define x_i=b+Ki+e_i for i>=0. Then x_0=a. Every difference e_i-e_{i+1} is between 0 and K-1: the initial drop is s, the two types of transition drops are K-c and c, and constant runs have drop zero. Hence the gaps of x lie in [1,K].

Put E(u)=sum_{i>=u} e_i. Modulo K, E(u)=hc for u in group h: exactly h transition values remain, each congruent to c, while all plateaus are multiples of K. Also E(0) is congruent to e_0+Hc, hence to a-(H+1)z=0 modulo K, and E(u)=0 in the tail.

Suppose two distinct intervals have equal sums, of lengths r and r+d with d>=1, and respective starts t and u. Equal lengths cannot collide, by strict increase. Positivity and monotonicity force t>u. Comparing the short interval to the first r terms of the long one gives

    d a <= K r(t-u).                                      (2)

Assume for now the short interval lies wholly in the tail and the long one includes every remaining correction after its start (automatically true for a long interval starting in the tail). Subtracting the arithmetic progression sums gives, with k=t-u-d,

    K r k = d b + K d u + K binom(d,2) + E(u).            (3)

The right side is positive, so k>=1. The containing prefix must have length at least u+d+r+k. If d>=K then rk>=b, so this length is at least K+2 sqrt(b).

For 1<=d<K the congruence in (3) rules out u=0 (when H>=1) and u in the tail, since b is a unit and E is 0 mod K. If u belongs to group h, E(u)=hc mod K and b=-c mod K, so necessarily d=h. In that case the right side divided by K is constant throughout that group: advancing u by one within it changes hu+E(u)/K by h-e_u/K=0 (the preceding correction is a plateau Kh). At the final transition of group h, its index is

    u = 1+H-h+sum_{j>=h} l_j,

and

    E(u) = K binom(h,2)+hc+K sum_{j<h} j l_j.

Consequently every dangerous length-difference-h collision has the SAME product

    r k = C_h = h*((b+c)/K+H) + sum_{j=1}^H min(h,j) l_j.   (4)

This identity, not merely a modular approximation, is the key.

## 3. Choose all lengths and exclude collisions

Let Q=K+ceil(2 sqrt(b)), B=ceil(4 sqrt(a)), M=3pi(B)+1. For fixed K and large a, b=a-O_K(1), Q<=B, M=O(sqrt(a)/log a) by the elementary Chebyshev bound, and M=o(a^(2/3)). (Only the elementary upper bound for the prime count is used.)

When H>=1 form the integer vector n_h=C_h with every length equal to 4M. Each n_h>=b/K, so M<n_h^(2/3) for large a. Independently for each h choose d_h in [1,M] so n_h+d_h has a prime factor >B, using Section 1. Set l_j=4M+(A^{-1}d)_j. All lengths are positive and <=6M, and (4) now gives C_h=n_h+d_h exactly. The correction length L=O_K(M)=o(sqrt(a)) and hence K Q L<a for large a. Also L<=Q-2. When H=0 set L=0; the following argument does not require the prime-factor selection in that case.

Consider a collision in a prefix of length N<Q. If t<L then t-u<L; if u+r+d<L then r<L. In either case (2) would imply a<=K Q L, contradiction. Thus t>=L and u+r+d>=L. The hypotheses used for (3) hold. If d>=K, the lower bound K+2 sqrt(b) for the containing length contradicts N<Q. If 1<=d<K, the only possible starts are in group h=d, and (4) forces rk=C_h. One of r,k must be divisible by a prime >B>=Q, which again contradicts N<Q. For H=0, all starts are in the tail and the unit residue already rules out d<K.

Therefore x_0,...,x_{Q-2} is collision free; its last index lies in the tail, so its endpoint is b+K(Q-2), establishing (1). For K=1 the all-unit progression also has (3) with e_i=0, and every collision has d>=K; its endpoint at Q-2 proves the stated lower bound.

For growing K with K*g=o(log a) and g>1, we have K=o(log a), e0<=K^2-1, b>=a/2, Q<=B, M<(b/K)^(2/3), and L<=1+H+6HM. Consequently KQL=O(Kg a/log a)=o(a), and L=o(sqrt(a)). The preceding argument is uniform. Finally

    b+K(Q-2) >= a+2K sqrt(a)+K(K-2)-e0
                  -2K e0/(sqrt(a)+sqrt(b))
               >= a+2K sqrt(a)-2K-O(1),

since e0<=K^2-1 and K^3/sqrt(a)=o(1). This establishes the growing-K assertion. For fixed K the same conclusion follows. QED.

## 4. Reproduction, scope and next obligation

[Exact Python diagnostic](../sims/plateau_minmatrix_agent20.py) independently evaluates the profile/suffix identities for all residues for K=2..12 with positive lengths, then searches compact finite prime-factor windows and enumerates ALL interval sums of the resulting prefixes. At a near 100000: 77 identity cases, 29 certified prefixes, 5,904,420 distinct interval sums, six finite starts where the small-window search did not meet the conservative sufficient gate. These misses are not counterexamples and the finite diagnostics are not proof premises.

For gcd(a,K)=1 the AP already has the optimal leading constant within this construction, and the previous K=2 theorem already supplied uniform coefficient four. The contribution is simultaneous tuning for arbitrary gcd and gap bound, upgrading a coprime-dependent lower bound to the uniform fixed-K coefficient 2K. The number of necessary plateaus is only gcd(a,K)-1. This is a lower bound, not an unrestricted upper bound or a complete resolution.

Source: Hegyvári–Pach–Tang, [Consecutive sums and Reconstructing Problems](https://arxiv.org/abs/2611.30462), §3; source scope also recorded in [dossier](../README.md). Dated 2026-12-04 search found the source lower bounds, earlier Hegyvári theorem (1986) and prior repo AP/periodic constructions; no direct match for the multi-plateau extension was identified in this bounded search. Full priority is pending and no verified original count changes. The subsequent [sharp two-period theorem](period-two-optimum-agent20.md) exceeds 2K on a specified starting residue for every K>=5, so this lower bound is not the universally optimal leading coefficient. Next: transfer the larger coefficient to arbitrary starts and seek unrestricted upper bounds; ask independent reviewers to check the residue/plateau and small-prefix cases.
