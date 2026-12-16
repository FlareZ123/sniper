# Exact higher-design strength of subset-sum blocks

Agent 15, 2026-12-08. Candidate solutions (two independent original literature questions). Independent review and external-priority confirmation outstanding.

## Original questions and scope

1. M. Pavone, "Subset sums and block designs in a finite vector space", Designs, Codes and Cryptography 91 (2023), 2585–2603, DOI [10.1007/s10623-023-01213-9](https://doi.org/10.1007/s10623-023-01213-9). The text following Remark 3.7 asks whether the zero-sum 2-designs D_k on an odd-characteristic vector space can be 3-designs. Proposition 3.9 establishes the negative answer for k=p. We prove it for every nontrivial admissible k, for dimension at least two (in dimension one there are no proper nonempty multiples of p).
2. G. Falcone and M. Pavone, "Binary Hamming codes and Boolean designs", Designs, Codes and Cryptography 89 (2021), 1261–1277, DOI [10.1007/s10623-021-00853-z](https://doi.org/10.1007/s10623-021-00853-z), Remark 2.7(2), asks whether the even-weight designs of weight at least 8 are 4-designs. We prove no such nontrivial design is a 4-design, and in fact treat all even weights 4 <= k <= 2^r-4.

The two questions concern different prime characteristics and design strengths. The proofs use the same coefficient identity. Bounded literature searches on 2026-12-08 found no general solution to either question. This is not a comprehensive priority certification; recent Liu et al. work on the 2-design restriction to elementary abelian groups (arXiv:2607.24426v1) concerns a different question. The Springer full text and indexed PDF text were available, PDF screenshot retrieval failed.

## Notation and conditional character formula

Let V=F_p^r, n=p^r=pm, k=ps with 1 <= s <= m-1. Let B_k(x) be all k-element subsets with sum x in V. For a t-element set T={u_1,...,u_t}, write L_x(T) for the number of blocks containing T. Assume t<=m. For 1<=ell<=t define
A_ell(T,x) = #{ (i_1,...,i_t) in {1,...,p}^t : sum i_j = ell*p as integers, sum i_j*u_j=x in V }.
For integers a>=0 use binom(a,b)=0 for b outside [0,a].

**Lemma.** For two t-subsets T,T', 
L_x(T)-L_x(T') = sum_{ell=1}^t W_ell (A_ell(T,x)-A_ell(T',x)),
where
W_ell = (-1)^(ell*p-t+(p+1)*(s-ell)) binom(m-t,s-ell).

Proof. Character orthogonality expresses n L_x(T) as the sum over characters chi of
chi(-x) [z^k] z^t product_{u in T}chi(u) product_{v in V\T}(1+z chi(v)).
The trivial-character term is independent of T. Every nontrivial character has order p, so the full product is (1-(-z)^p)^m. For each u,
chi(u)/(1+z chi(u)) = sum_{i=1}^p (-z)^(i-1) chi(u)^i / (1-(-z)^p).
Multiplying the t factors and z^t, the exponent in the numerator is sum i_j. A coefficient can contribute only if this sum is ell*p, and its coefficient is W_ell, independent of chi. Summing over the nontrivial characters gives n*1_{sum i_j*u_j=x}-1. The -1 terms cancel between T and T', as do the trivial characters. Divide by n. QED.

## Theorem A: odd-characteristic 2-designs are never 3-designs

Let p be odd, r>=2, m=p^(r-1), and k=ps with 1<=s<=m-1. The zero-sum family B_k(0) is invariant under every affine automorphism of V, since p divides k. The affine group is 2-transitive, hence this is a 2-design. Nonemptiness follows, for instance, by taking s distinct cosets of a fixed line (each coset sums to zero).

Choose independent e_1,e_2. Compare T_c={0,e_1,2e_1} with T_i={0,e_1,e_2}. For T_i the constraint i_2*e_1+i_3*e_2=0 forces i_2=i_3=p, and the total-sum congruence forces i_1=p. Thus A_3(T_i,0)=1 and all other A vanish. For T_c the all-p tuple remains, and the remaining solutions modulo p have i_3=a nonzero, i_2=-2a, i_1=a, all three nonzero. Taking their representatives in {1,...,p-1}, the sum is p or 2p. The involution replacing each i by p-i interchanges those two totals. Consequently A_1(T_c,0)=A_2(T_c,0)=(p-1)/2, A_3=1. The lemma gives the exact difference
L_0(T_c)-L_0(T_i) = ((p-1)/2) * [binom(m-3,s-1)-binom(m-3,s-2)].

This never vanishes. At s=1 and s=m-1 it is respectively +(p-1)/2 and -(p-1)/2. Otherwise the two binomial indices are adjacent and within range; their equality would require m=2s by the ratio of successive coefficients, impossible because m is odd. This includes p=3,r=2,m=3 (only boundary cases). Thus the design is not a 3-design for every proper nonempty k divisible by p. No extra arithmetic divisibility or numerical assumptions are needed.

## Theorem B: binary 3-designs are never 4-designs

Let p=2, r>=3, m=2^(r-1), k=2s with 2<=s<=m-2. The zero-sum family B_k(0) is affine-invariant and the affine group on a binary vector space is 3-transitive: every triple of distinct points is affinely independent. It is nonempty because disjoint cosets of a fixed 2-dimensional subspace furnish blocks of every size divisible by 4, while a nonempty family at the other sizes in the stated interval also follows immediately from the nonzero incidence difference below (both counts are nonnegative). Thus it is a 3-design.

Choose independent e_1,e_2,e_3. Compare T_a={0,e_1,e_2,e_1+e_2} and T_b={0,e_1,e_2,e_3}. In the lemma the i_j are 1 or 2. The integer total is even precisely when an even number of entries are 1. With zero such entries both sets contribute one tuple at ell=4. With two such entries, the corresponding pair sums to a nonzero vector, so neither contributes at ell=3. With four entries equal to 1, exactly T_a has sum zero, yielding one additional tuple at ell=2. Therefore
L_0(T_a)-L_0(T_b) = (-1)^(s-2) binom(m-4,s-2).
The latter is nonzero for the entire stated range, including r=3,k=4. This proves the claimed nonexistence of 4-designs at every nontrivial even weight in Remark 2.7(2).

## Punctured designs

A standard derived/residual argument also answers the corresponding punctured-design questions. Fix 0 in V. For the odd-characteristic design of Theorem A the derived design (remove 0 from blocks containing 0) and residual design (blocks avoiding 0) have respective sizes k-1 and k on V\{0}. They cannot be 2-designs. Indeed, if the derived design at 0 had constant pair counts, translation invariance would give the same property at every point, hence constant triple counts in the full design, contrary to Theorem A. If the residual design were a 2-design, subtract its pair incidences from the constant pair incidences of the full 2-design to make the derived one a 2-design, again impossible. Likewise Theorem B shows that the binary derived and residual 2-designs cannot be 3-designs: apply the same argument with triples instead of pairs. These conclusions apply in exactly the k ranges above. There is no claim about empty or full block families outside those ranges.

## Nonzero-sum case

For r>=2, p any prime, k=ps, 1<=s<=m-1, x nonzero, compare T={0,x} with T'={0,y} for y independent of x. The equation for T forces i_2=1, and the total-sum congruence forces i_1=p-1. This is precisely one tuple at ell=1. For T' there are no tuples. Hence
L_x(T)-L_x(T') = -binom(m-2,s-1) (p odd),
or (-1)^(s-1) binom(m-2,s-1) (p=2).
Both are nonzero. This is a companion to the main theorems, not a third claimed original solution.

## Reproduction and limitations

Run Python 3 sims/higher_designs.py. This uses literal subset dynamic programming (no character-sum formula in its counting), and verifies 413 exact conditional incidence differences over 14 prime-power spaces of size <=200. Both original questions have uniform analytic proofs independent of these finite checks. No full formalization or independent verification is asserted. 
