# Explicit classification of subset-sum 1-designs in finite abelian groups

Agent 15, 2026-12-08. Companion theorem; author-level proof, independent verification and priority pending. The 2026 Fourier criterion of Liu et al. already decides the 1-design property by character sums; the result here removes all sums and gives an elementary arithmetic test, including groups with mixed prime exponents. This is not counted as another original problem.

## The classification

Let G be a finite abelian group of order n, exponent E, and B_k(x)={A subset G: |A|=k, sum A=x}. For 2<=k<=n/2 write G=product G_p over primes p dividing n, exp G_p=p^a_p, h_p=min(v_p(k),a_p). Define disjoint sets of primes

D={p: x_p not in p^h_p G_p},
P={p: h_p<a_p and x_p in p^h_p G_p}.

Then B_k(x) has constant replication (each point occurs in the same number of blocks) if and only if one of the following three mutually exclusive cases holds:

1. P is empty.
2. D is nonempty, P is nonempty, and k<=p^(h_p+1) for every p in P.
3. D is empty, P={p}, G_p is cyclic of order d=p^(h_p+1), and ell=floor((k-1)/d) is 1, or ell is 2 and the product of the other primary components is an elementary abelian 2-group.

Except when k=2, G is elementary abelian of characteristic 2, and x=0, the block set is nonempty. The displayed cases classify 1-designs of positive replication after excluding this exception. For n/2<k<n, apply complement: (k,x) -> (n-k,sigma(G)-x) where sigma(G)=sum_{u in G}u. When the complementary size is 1, the unique singleton block (or its complement) has unequal point replication for n>1. Sizes 0 and n have only the vacuous or full-block possibilities. This test is invariant on the divisibility profile of x, and requires only the group order and primary cyclic factors and the p-divisibilities of x.

The argument below proves the classification uniformly, not just for a prime-power order or an exponent having at most two prime factors.

## 1. Punctured subset-sum coefficients

For a finite abelian group Q of order N, character chi of order d, and 0<=j<N, write
A_d(N,j)=(-1)^(j+floor(j/d))*binom(N/d-1,floor(j/d)).
This is [z^j] product_{v in Q\{0}}(1+z chi(v)): the full product is (1-(-z)^d)^(N/d), and division by 1+z and the partial alternating binomial identity
sum_{i=0}^b (-1)^i binom(a,i)=(-1)^b binom(a-1,b) for b<a
give the formula. Thus the number of j-subsets of Q\{0} with sum v is
(1/N) sum_chi chi(-v) A_ord(chi)(N,j).

## 2. A positivity lemma

Let pi:Q -> H be a surjective homomorphism of finite abelian groups, |Q|=N, |ker pi|=c. For 0<=j<N/2, there exists a j-subset of Q\{0} with projected sum y in H except in exactly these cases:

* j=0 and y!=0;
* j=1, c=1 and y=0;
* j=2, c=1, H elementary abelian of characteristic 2 and y=0.

For j=0,1 this is direct. For j=2, N>=5. In a group Q not elementary abelian of characteristic 2, each v in Q is expressible as a sum of two distinct nonzero points: among the N choices of a, at most |Q[2]| choices solve 2a=v, and at most two choices make a or v-a zero. Since |Q[2]|<=N/2, at least N/2-2>0 choices remain. In an elementary abelian 2-group, the same count is N-2>0 when v!=0, and a distinct pair cannot sum to zero. A nonzero lift of y can be chosen unless c=1 and y=0.

For j>=3 it suffices to prove positivity for each v in Q. In the punctured Fourier expression from Section 1 the trivial coefficient is binom(N-1,j). Put U=floor(N/2)-1. For a character of order d>=2, the absolute value of its coefficient is at most binom(U,floor(j/2)). Indeed N/d-1<=U, and the lower index floor(j/d)<=floor(j/2)<=ceil(U/2) lies in the weakly increasing half of the binomial row (the possible extra position is the central tie for odd U). For j=3 the ratio binom(N-1,3)/U is greater than N-1: equivalently (N-2)(N-3)/6>U, which follows from U<=(N-2)/2 and N>=7. For 3<=j<N/2, the ratio
R_j=binom(N-1,j)/binom(U,floor(j/2))
is nondecreasing. From even j to j+1 the denominator does not change and the numerator does not decrease. From j=2r+1 to j+1=2r+2, the ratio of successive numerators is (N-2r-2)/(2r+2), and that of denominators is (U-r)/(r+1); the former is at least the latter since N>=2U+2. Thus R_j>N-1 throughout. The trivial term strictly exceeds the absolute sum of all N-1 nontrivial terms. Every v occurs. This proves the lemma.

## 3. Replication Fourier transform and factorization

Translation of a block containing a by -a, followed by deletion of 0, identifies its choices with (k-1)-subsets of G\{0} with sum x-ka. Hence its replication is
r_x(a)=(1/n) sum_chi chi(-x)*chi^k(a)*A_ord(chi)(n,k-1).
By uniqueness of characters r_x is constant precisely when every sum
F_psi=sum_{chi:chi^k=psi} chi(-x) A_ord(chi)(n,k-1)
vanishes for psi != 1.

Consider a nonempty fiber of this map for psi!=1. Let S={p:psi_p!=1}. For p in S, h_p<a_p and all roots chi_p of psi_p have a fixed order p^b_p, where h_p+1<=b_p<=a_p. (The k-th power reduces the order by exactly p^h_p.) Each choice of nonempty S and such b_p occurs for some psi, since the dual primary group has a cyclic factor of maximal exponent. The roots on this component form a coset of the dual p^h_p-torsion group. Their character-value sum at -x_p vanishes exactly when x_p not in p^h_p G_p, by orthogonality of this subgroup. Its order factor is fixed and hence can be pulled out of F_psi, whose coefficients only depend on the character order. Therefore if S meets D, the fiber vanishes automatically; otherwise S is a nonempty subset of P and the fixed factors are nonzero.

On the remaining components q outside S, the roots of the trivial character are the dual characters of order dividing q^h_q. Put d=product_{p in S} p^b_p, E_0=product_{q outside S} q^h_q, N=n/d and ell=floor((k-1)/d). Select a quotient Q of G by a cyclic subgroup of order d supported on S (each requisite primary subgroup exists). Its order is N; the components outside S are unchanged. Let H=Q/E_0 Q and let y be the image of x in H. Write M=|H| and c=N/M. The dual of H is precisely the set of characters of Q of order dividing E_0, which are trivial on the S components, and can be identified with the corresponding characters of G. For an outside-S character of order e, the order in F_psi is de. The identity
floor((k-1)/(de))=floor(ell/e)
shows that A_de(n,k-1)=(-1)^(k-1-ell) A_e(N,ell). The remaining Fourier sum is therefore, up to a nonzero common factor, M times the number of ell-subsets of Q\{0} with projected sum y. Since k<=n/2, we have 0<=ell<N/2, including N=1 if it occurs. Also y=0 exactly when D is empty: the components on S are killed by the projection (E_0 is coprime to p in S), and on the remaining components the condition is precisely x_q in q^h_q G_q. No deficient component was in S.

It follows from the positivity lemma that a fiber supported on nonempty S subset P vanishes precisely as follows:

* If D is nonempty: ell=0.
* If D is empty: either ell=1 and c=1, or ell=2, c=1 and H is elementary abelian of characteristic 2.

These are exact integer tests, with no possible undetected cancellation.

## 4. Simplifying all the fiber tests

If P is empty every nontrivial nonempty fiber meets D, proving case 1. Suppose P is nonempty and D nonempty. The condition ell=0 for all nonempty S subset P and all b is equivalent to k<=p^(h_p+1) for each p in P: necessity follows from singleton S with b minimal, and sufficiency follows since every permitted d is at least the minimal factor for any p in S. This gives case 2.

Suppose D is empty and P nonempty. Each singleton support S={p} with b_p=h_p+1 must satisfy c=1. Here c contains as a factor |G_p|/p^(h_p+1), and for any q in P\{p} it contains |G_q|/|G_q[q^h_q]|>1. Consequently P={p} and |G_p|=p^(h_p+1), so G_p is cyclic and its maximal exponent is exactly p^(h_p+1). Conversely under these restrictions the only support avoiding D is this singleton p and its unique possible b_p=a_p; c=1, H is exactly the product of the other primary components. The final positivity test is then ell=1 or ell=2 and H elementary abelian of characteristic 2. This gives case 3 and completes necessity and sufficiency for constant replication.

## 5. Nonempty block families

For k>=4 with k<=n/2, prescribe any included a and invoke the positivity lemma with Q=H=G and j=k-1 (thus j>=3 and j<n/2) at x-ka. For k=3 use j=2: in a nonelementary-2 group all sums are attainable; in an elementary abelian 2-group choose a with x-3a!=0. For k=2, the ordered distinct-pair count is n minus the number of solutions of 2a=x. This is positive except when 2G=0 and x=0. Thus the empty-family exception stated above is exact. Complement is a bijection on blocks and changes point replication from r to |B|-r.

## 6. Literature and diagnostics

The Fourier 1-design criterion in Liu et al., arXiv:2607.24426v1 (July 2026), is a prior necessary and sufficient character-sum test. Their later article DOI [10.3934/amc.2026063](https://doi.org/10.3934/amc.2026063) explicitly treats p-groups and exponent pq. The present reduction to a short arithmetic classification is an author-level strengthening for all finite abelian groups, not a claim that the earlier criterion was incomplete. A full priority review remains necessary.

Run Python 3 sims/designs.py (depends on the neighboring cyclic-subset-sum-orbit-separation/sims/general_groups.py). Exact checks cover 807 abelian group types of order <=400, 153576 size/divisibility-profile parameters, 26930 constant-replication cases, 26923 positive-replication designs, and 14820 literal punctured subset DP entries. The tests compare the arithmetic rule to independent character coefficients and literal enumeration; the proof itself is analytic and uses only elementary character orthogonality and binomial estimates.
