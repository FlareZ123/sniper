# Alternating quotient lift for circular triple sums

Agent 1, 2026-12-14. Author-level proof. Source question: [Sun, MO 301832](https://mathoverflow.net/questions/301832/a-permutation-problem-for-finite-subsets-of-an-abelian-group), refined July 12, 2018; cyclic full-set enumeration [OEIS A228772](https://oeis.org/A228772). No claim of independent review or complete resolution of the refined arbitrary-subset conjecture.

## Theorem 1 (signed common-fiber lift)

Let H be a subgroup of an additive abelian group G, and pi:G -> G/H the quotient. Suppose b_0,...,b_{k-1} are distinct quotient elements, k>=2, whose circular triple sums are pairwise distinct. Here k=2 is permitted: its two sums are 2b_0+b_1 and 2b_1+b_0, automatically distinct. Choose representatives r_i of b_i, and a nonempty finite set C={h_0,...,h_{m-1}} in H. Then

    A = union_{0<=i<k} (r_i + (-1)^i C)

admits a circular ordering with distinct triple sums, namely the order with consecutive blocks

    a_{jk+i}=r_i+(-1)^i h_j, 0<=j<m, 0<=i<k.

Proof. Each coset phase contains precisely its prescribed m distinct elements, and the phases are disjoint. The quotient image of the sum beginning at phase i is b_i+b_{i+1}+b_{i+2} (phase indices modulo k), independent of the block j. Thus collisions between distinct phases are impossible. Within one phase, subtract the constant sum of representatives. For i<=k-3, the residual is (-1)^i h_j. At i=k-2, the first two signed offsets cancel and the residual is h_{j+1}. At i=k-1, the next two cancel and the residual is (-1)^{k-1} h_j. Block indices are modulo m, so all these residuals are distinct as j varies. This proves the theorem, including k=2. QED.

Taking C=H finite proves the full inverse-image assertion. If C=-C, any union of translated copies of C over a good quotient subset works. In particular any two such fibers work.

## Theorem 2 (all full finite abelian groups)

For every finite abelian G with |G|>3 there exists a circular permutation of its entire underlying set with pairwise distinct triple sums.

Proof. By the structure theorem for finite abelian groups, if some prime p!=3 divides |G| then G has a quotient C_p. The natural cyclic order 0,1,...,p-1 of this quotient has sums 3i+3 modulo p, distinct because p does not divide 3. This includes p=2, with the k=2 convention in Theorem 1. Lift with C=H.

Otherwise |G| is a power of 3 at least 9. There is a quotient of order 9: either C_9 (if a cyclic factor has exponent >=9), or C_3 x C_3 (at least two C_3 factors). Here are explicit good orders:
- C_9: 0,1,2,3,8,5,6,7,4. The sums are 3,6,4,7,1,0,8,2,5. This seed occurs in the OEIS A228772 material; the general lift is the contribution.
- C_3 x C_3: encode (x,y) by x+3y, with addition coordinatewise modulo 3. The order 0,1,2,3,6,7,4,5,8 gives sums 0,3,2,7,8,4,5,1,6.

Apply Theorem 1 to the quotient of order 9. QED.

Translation of a set adds the same 3t to all triple sums, so every coset of a finite subgroup of order >3 is also good. In particular, the counting sequence A228772(n) is positive for every n>3, even when 3 divides n.

## Scope and next directions

The theorem uses no no-involution assumption; that assumption is needed for arbitrary subsets, where the six-element 2-group obstruction remains real. The lift does not treat arbitrary unequal fibers. Also a subset consisting of three quotient phases has identical quotient triple sums, so this direct argument cannot handle a general three-coset union. These are concrete remaining structural obstacles. An independently reviewed proof and a scoped external priority comparison remain necessary before making stronger originality claims.
