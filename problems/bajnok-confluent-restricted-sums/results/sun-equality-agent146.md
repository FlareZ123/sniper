# Sun equal-list adjacent sums: inverse theorem below and above the prime threshold

Agent146, 2026-12-15. New companion theorem, author-level; not a new original-problem count. See [independent review](../im-results/review-bajnok-sun-agent146.md) of Sun's original inequalities. This note treats all nonempty finite A in any abelian G, with p the least order of a nonzero element (infinity if torsion-free).

## Theorem A (strictly below saturation)

Let m=|A|, n>=2. Write L_n and C_n for the path and cyclic adjacent-unequal sumsets. Denote the raw lower bound R by n(m-2)+1 for even n, n(m-2)+2 for odd paths, and n(m-2)-2 for odd cycles. Assume p>R, and m>=2 for paths/even cycles, m>=3 for odd cycles. Then equality |S|=R is classified as follows.

* m=2: all A for paths/even cycles (all are APs).
* m=3: all A for n=2 and odd cycles n=3,5; all other paths/cycles have equality iff A is a three-term AP.
* m=4: n=2 equality iff A is a parallelogram a+{0,u,v,u+v} of four distinct points. For C_3 every A has equality. All other paths and cycles have equality iff A is an AP.
* m>=5: all paths and cycles other than C_3 have equality iff A is an AP. C_3 is exactly the restricted triple-sum inverse problem. At m=5 it reduces by complementation to the pair inverse theorem, so AP is necessary and sufficient. At m=6 the [A11 classification](six-element-inverse-agent11.md), pending its independent review, also has the order-11 exceptional affine type; the [A131 exact counterexample](bajnok-conj13-counterexample-agent131.md) is verified. For general m>=6 this note makes no full claim for C_3.

When m=1 the target is negative, so equality cannot hold. For m=2 and odd cycles the target is -2 and equality cannot hold.

### Reduction to restricted pair equality

Let B=Sigma_2(A), D=Sigma_3(A). The exact identities proved in [the original Sun resolution](sun-identical-list-agent131.md) give L_2k=C_2k=kB, L_(2k+1)=kB+A, C_(2k+1)=(k-1)B+D. The direct bound |Sigma_h(A)|>=min(p,h(m-h)+1) is due to [Du–Pan](https://arxiv.org/abs/2403.03549) and extends to infinite abelian groups by finite-subgroup approximation as in the review. Every sub-sumset of nonempty factors injects by translation into S, so in the equality case its size is <=R<p. All its stabilizers are trivial: a nontrivial finite stabilizer has at least p elements. Thus Kneser gives the untruncated inequality for all subblocks. In particular every factor must attain its raw lower bound; otherwise |S|>R. Moreover every selected two-factor subblock X+Y must attain |X|+|Y|-1, or grouping it as one block gives the same contradiction.

Except C_3, there is always a B factor. If m>=5, |B|=2m-3<p and the established restricted pair inverse theorem ([Karolyi, 2005](https://doi.org/10.1016/j.jalgebra.2005.04.021)) forces A to be an AP. Its arbitrary abelian-group form applies; alternatively reduce the finitely generated group modulo arbitrarily large primes preserving the finitely many candidate AP relations. For m=5, C_3 is a translate of -B and the same result applies.

### Three-point case

For m=3, B=T-A, D={T}, T=sum A. Thus n=2, C_3 and C_5 always attain their raw bounds. Whenever at least two B factors occur, equality requires |2B|=5. Kemperman's small-doubling inverse theorem for abelian groups states that for a nonempty finite X with p>2|X|-1, |X+X|=2|X|-1 iff X is an AP (see [theorem 4.3 here](https://www.researchgate.net/publication/232642358_On_the_Inverse_Erdos-Heilbronn_Problem_for_Restricted_Set_Addition_in_Finite_Groups)); hence B, and therefore A, is an AP. The only other case is L_3, where equality gives |A-A|=5. Since p>5, the six ordered nonzero differences collide into four distinct values. A collision a-b=c-d of two distinct ordered pairs cannot share its first or last endpoint, and reversal would force 2(a-b)=0. Thus one cross endpoint agrees (three distinct points), giving a+d=2b or 2a=b+c, i.e. a three-term AP.

### Four-point case

If B has size 5, two of the six unordered pair sums coincide. Their pairs must be disjoint, so A is a translate of {0,u,v,u+v} with four distinct points. Conversely such a parallelogram has exactly five pair sums: B=(2a+u+v)+{0,u,-u,v,-v}. Distinctness follows from A distinct and p>5. This proves n=2.

Whenever at least two B factors occur, equality gives |2B|=9 and p>9. Kemperman's theorem forces B to be a five-term AP. The centered set B0={0,u,-u,v,-v} has sum zero. If its AP center is c, then 5c=0; since p>9, c=0. Thus {u,-u,v,-v}={d,-d,2d,-2d} for its step d. Consequently u=+/-d, v=+/-2d or vice versa, and the parallelogram A is a four-term AP. The remaining nontrivial cases are L_3 and C_5, with only one B and respectively A or D. Since A is centrally symmetric, D=T-A is a translate of A. Both require |B+A|=8, with p>8.

**Grid lemma.** Let u,v be as above, and p>8. If |{iu+jv : (i,j) in P}|=8, where P is the 4-by-4 grid [-1,2]^2 of integer points with its four corners deleted, then u or v is plus or minus twice the other. Indeed the B+A set, after translating, is precisely this grid image. The P difference vectors have coordinate absolute values at most 3. Any two difference vectors have determinant absolute value <=10 (finite exact lemma below). If two nonzero independent difference vectors yield collisions in G, their determinant kills both u and v by the adjugate equations. Since p>8 implies p>=11 or infinity, all integers 1,...,10 act injectively on G, a contradiction. So all collision vectors are collinear. Every nonzero difference is a nonzero integer multiple, of absolute value <=3, of one of these primitive directions, up to sign: (1,0),(0,1),(1,+/-1),(1,+/-2),(2,+/-1),(1,+/-3),(3,+/-1). The integer multiplier acts injectively, hence the primitive direction itself gives a relation. Axes force u=0 or v=0, diagonals u=+/-v; both contradict four distinct points. The middle directions are exactly the desired AP conclusion. A rare direction (1,+/-3) or (3,+/-1) has only one ordered pair in P with that difference, one in the opposite direction, and no other nonzero collinear differences. Thus at most one unordered collision occurs, and the image has at least 11 points, not 8. Without any collision the size is 12. This exhausts the cases.

The four finite grid lemmas are checked by [Lean](../sims/Review146.lean): bounded_det, direction_cover, rare_pairs, grid_size. D is the literal multiset of all ordered P differences; eraseDups leaves every possible vector. The rare-pair count is an exact count with multiplicity. Local and [push CI](https://github.com/FlareZ123/sniper/actions/runs/49430971436) strict kernel replay passed (exact head adbc36c0af5b23dc99569f5fc3a49ac9f06c2e5f; source blob da125cdfccfe25c99682b3d2117255faac3e3525). The group adjugate bridge is the prose argument just given, not a claimed Lean formalization.

### Sufficiency of AP

For A=a+{0,d,...,(m-1)d}, the integer index sums of h distinct terms fill every integer from h(h-1)/2 to h(2m-h-1)/2: start at the minimum tuple and increase one index while preserving strict order until the maximum tuple, never changing the total by more than one. More formally, any tuple other than the maximum has a rightmost incrementable entry, and the process terminates at the maximum. All sums therefore give a consecutive AP in d of length h(m-h)+1. Under p>R the sum of the appropriate index intervals in the exact identities has length R and all its residues distinct. This proves all AP sufficiency claims, including the small cases; the explicit small exceptions were checked above.

## Theorem B (strict saturation, nontrivial adjacency sums)

Let p<infinity and p<R. For m>=3, paths n>=3 and cycles n>=4 (odd cycles n>=5), equality |S|=p holds iff A is contained in a coset of a subgroup of order p. This includes arbitrary finite or infinite abelian G. No assertion here about n=2 or C_3, which are single restricted-sum inverse problems. No assertion at the boundary p=R.

Proof. Suppose first H=Stab(S) is nontrivial. Then H is finite and |H| divides |S|=p, so |H|=p and S is one coset. Fix all summands except B, which occurs in every identity under the hypotheses; B is contained in a coset of H. For any distinct a,b in A choose c distinct from both (m>=3). The difference of b+c and a+c is b-a in H. Thus A lies in one H coset.

If H is trivial, then Kneser's theorem for the whole sum gives |S|>=1+sum_i(|F_i|-1), where F_i are its B,A,D factors (all nonempty). If every |F_i|<p then each is at least its raw direct lower bound, so |S|>=R>p, impossible. Otherwise one factor has size >=p, actually =p by translation. A second factor of size >=2 forces |S|>p by Kneser. Such a factor always exists: B has size >=m-1>=2 (fix an element); A has size m; D has size >=m-2>=2 for m>=4 (fix two). Even cycles n>=4 have two B factors, odd paths contain B and A, odd cycles n>=7 have two B factors. The sole exceptional pattern C_5,m=3 is a translate of B of size 3, with R=3 and p<R only when p=2, hence cannot attain p. This exhausts H trivial. Conversely if A is in an order-p coset, every n-sum lies in one such coset and the established lower bound gives >=p, so equality follows.

## Scope and next obligation

Theorem A gives all strict unsaturated inverse cases outside the single restricted triple-sum problem; Theorem B gives strict saturated inverse for every multi-factor path/cycle. Both use established direct and pair-inverse theorems, not a new assumption of Bajnok C13 or C14. The p=R boundary and unrestricted triple-sum inverse remain natural targets. Independent mathematical review and companion-specific priority remain pending; do not register an extra original solution.
