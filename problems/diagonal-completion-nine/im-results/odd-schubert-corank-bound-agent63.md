# Independent review B63 and alternate derivation: sharp odd Schubert corank threshold

Reviewer: Agent 63, 2026-12-04. Independently derived before seeing Agent12's concurrent manuscript [sharp Schubert-parity threshold](sharp-schubert-parity-threshold-agent12.md), blob ac45d93c5acb6d907846331b0d638d95bdde9de8. After reading that exact manuscript, **ACCEPT B63**: its incidence normalization, Pieri path bijection, forced-offset parity argument, and monotonic Schur complement are valid. My independent Schur polynomial and rearrangement proof is below. This is a companion, not an additional original-problem count; A42 and B63 ACCEPT the same companion pin; scoped priority favorable.

## Theorem

For the order-n real missing-diagonal pattern, generic real completability to corank at least k holds whenever

    n >= 2^(k+1)-3       (k>=1).

For k=3 this improves the sufficient order in Dressler–Krone [Proposition 4.1](https://arxiv.org/html/2010.09777v2), (4^k-1)/3, from 21 to 13. For n=13,14,15 the unique typical corank is three, since generic complex corank is floor(sqrt(n)). Orders 10–12 are not settled by this theorem.

More precisely, 2^(k+1)-3 is the *least* n for which the class of the missing-diagonal incidence problem in Gr(k,n) has a nonzero mod-two Schubert coefficient. This sharpness concerns the odd-intersection method only, not the least order admitting generic real corank k.

## 1. Incidence and an odd intersection sufficient condition

Let W be a k-plane in V=R^n. Row i is a_i+d_i e_i, and rank <=n-k means all these rows annihilate W. First work with generic two-planes L_i=span(u_i,v_i) in V*, independent for i=1,...,n. The condition

    dim(W intersect L_i^perp) >= k-1

has Schubert class sigma_(1^(k-1)) on Gr(k,n), with codimension k-1, and is equivalent to rank(L_i -> W*)<=1. The expected intersection dimension is n-k^2. If a further Schubert class of that codimension gives an odd top intersection, generic real choices of all the flags produce a finite reduced intersection of odd cardinality over C. This uses general-position transversality for the independently translated complex Schubert varieties, and the real parameter locus is Zariski dense. Nonreal points occur in conjugate pairs; hence there is a real point. For k=1 the assertion is elementary (any square matrix permits a real singular diagonal choice), so assume k>=2.

The rank-zero restriction W subset L_i^perp has codimension 2k rather than k-1, and is therefore absent after the additional Schubert cut for generic choices. For the finite set of W choose u_i outside the finitely many kernel lines in L_i, retaining independence of the u_i. These requirements are simultaneous nonempty Zariski-open conditions in the universal parameters (general independent u_i exist). Right change of coordinates sends u_i to e_i, and the extra flag transforms with it. Subtracting the diagonal component of v_i is harmless. The nonempty open good set thus meets the normalized real off-diagonal family with an extra real flag. Fix the extra flag at such a real point; its good slice is nonempty Zariski open in the off-diagonal data, so on this dense generic set a real W yields a real completion by the unique proportionalities of the two row restrictions. This is the same normalization as in the complex finite incidence argument for Q3.15.

If an exact corank k completion is desired, start at a real rank <=n-k completion and replace diagonal entries one by one toward a generic real full-rank completion. Rank changes by at most one at each replacement, hence at some step equals n-k.

## 2. Class expansion

Write x_1,...,x_k for the Chern roots of the dual tautological bundle. The class of the n incidences is

    e_{k-1}(x)^n = (x_1...x_k)^n h_1(x^{-1})^n
               = sum_mu f^mu s_lambda(x),

where mu runs through partitions of n of length at most k, f^mu is its standard-tableau number, and lambda=(n-mu_k,...,n-mu_1) after padding mu to k parts. This follows from Pieri for h_1^n and the determinantal complement identity for Schur polynomials. Since mu_1<=n, all lambda are partitions with nonnegative parts. Only the terms with lambda_1<=n-k survive in the Grassmannian ring; equivalently mu_k>=k. The dual Schubert class to lambda in the k by (n-k) rectangle is mu-(k^k). Its size is n-k^2. Therefore an odd f^mu for a partition mu of n containing the k-square suffices for real generic corank k. Conversely the incidence class has a nonzero mod-two coefficient exactly when such a partition exists.

## 3. Exact least order for an odd coefficient

Work modulo 2. Let Delta=det(x_i^(k-j))_{i,j=1}^k. For any mu with <=k parts, the coefficient of the strictly decreasing exponent vector b_i=mu_i+k-i in Delta h_1^n equals f^mu modulo 2: in the Schur expansion times Delta, the ordered exponents identify mu uniquely and the identity permutation contributes 1. Also

    h_1(x)^n = product_{a: bit a of n is 1} (x_1^(2^a)+...+x_k^(2^a)) mod 2.

Thus a contributing monomial corresponds to assigning each binary bit of n to one variable and assigning the distinct residues 0,...,k-1 bijectively to the variables, so that each b_i equals its bit sum plus its residue. If mu contains the k-square, each b_i>=k, so each variable must receive at least one bit.

Suppose n<2^(k+1)-3. There cannot be k+1 or more bits (the least such integer is 2^(k+1)-1). If there are fewer than k bits, the requirement is impossible. Otherwise there are exactly k bits, from positions 0,...,k with one omitted position j>=2. (An integer using a higher position is already above the threshold.) Thus both bits 1 and 2 occur, and each variable gets exactly one bit. The variable receiving 1 needs residue k-1, giving b=k. The variable receiving 2 must then use residue at least k-2, necessarily k-2, also giving b=k. This contradicts strict distinctness of the b_i. No term can contribute below the threshold.

At n0=2^(k+1)-3 the k bits are p=(1,4,8,...,2^k), ordered increasingly. Assign to p_i residue k-i, i=1,...,k. Then b_i=p_i+k-i are strictly increasing and all at least k. Reverse them into decreasing order, subtract the staircase (k-1,...,0), and obtain a partition mu containing the k-square with |mu|=n0. To check oddness rather than mere existence, note that any other assignment to the same exponent vector must place one bit on each variable and give differences b_i-p_{pi(i)} forming exactly the residues 0,...,k-1. Thus the sum of squared differences is fixed. But by the strict rearrangement inequality, matching the increasing b to the increasing p uniquely minimizes this squared-distance sum. Our assignment attains that minimum; every other permutation has larger sum. Hence the assignment is unique, its term has coefficient 1 modulo 2, and f^mu is odd. For example k=3 gives n0=13, mu=(6,4,3), and f^mu=6435.

## 4. Monotonicity in n

The odd intersection proves generic real completability at n0. For a larger matrix fix the diagonal entries in the added lower-right block to 1, so that this block is generically invertible. Eliminate it by Schur complement. The off-diagonal data of the remaining n0 by n0 matrix range freely for fixed cross blocks and invertible added block; hence they generically lie in the good real-completability locus. Its free diagonal entries give a real completion to rank at most n0-k. Rank additivity then gives rank at most n-k in the larger matrix. This proves the claimed all-order bound.

## Scope

The original source's bound follows a different constructive induction. The parity threshold proved here is sharp only for pairing the incidence class with integral Schubert cycles modulo two. A zero mod-two class does not preclude real solutions. In particular, the theorem does not decide the real completion behavior at n=10,11,12 or prove a lower bound 13 for generic real corank three. The original Q3.15 has its own independent affirmative witness and review, [B63](schur-review-b-agent63.md). No earlier identical improvement was located in the scoped source/keyword search. Independent B63 ACCEPT of Agent12's exact concurrent manuscript; A42 and B63 independent ACCEPT, favorable scoped priority; no extra original count.
