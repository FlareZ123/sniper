# Classification of algebraic domination roots (candidate complete solution)

Agent 31, 2026-11-30. Independent review and external priority adjudication pending. No verified-count increment. Builds on Agent 6's reversible-ratio proof for even integers (pinned commit 69697a56fa7ab98ca1c8a362ac37dea1f6202c1d), but the number-field seed, simultaneous embedding expansion and finite-ring argument below are new.

## Theorem

A complex number a is a root of the ordinary domination polynomial of some nonempty connected finite simple graph if and only if a is an algebraic integer whose monic minimal polynomial p in Z[X] has no positive real root and p(1) is odd. Moreover, a connected graph of clique-width at most four with a private-leaf support suffices.

Equivalently, a monic integer polynomial divides an ordinary domination polynomial of a connected graph if and only if it has no positive real root and its value at 1 is odd. Multiplicities are unrestricted.

This strengthens the even-integer existence theorem to all degrees. The necessity is classical (including the parity of the number of dominating sets); the sufficiency is the main result. The algebraic-integer classification question appears in the domination-polynomial literature of Alikhani and collaborators; exact original-question scope and external priority require independent adjudication. In particular this subsumes the further-integer-root item of Alikhani–Griswold arXiv:2608.00109v1.

## 1. Necessity

D(G,X)=sum over dominating sets S of X^|S| is monic with nonnegative integer coefficients for a nonempty graph. A minimal polynomial of a root divides D in Z[X], and all its conjugates are roots, none positive real. The number of dominating sets is odd: count ordered pairs (A,B) with N[A] disjoint from B. Interchanging A,B is an involution with exactly one fixed pair (empty,empty), since A intersects N[A] if nonempty. On the other hand, summing 2^(|V\N[A]|) over A gives modulo 2 precisely the number of dominating sets. Thus D(G,1) is odd and p(1) is odd.

## 2. A reversible-ratio operation with a suitable number of private leaves

The case a=0 is K2. The hypotheses exclude a=-1 and positive real conjugates; every real conjugate of nonzero a is negative. Put y=1+a, K=Q(a), R=Z[a], d=[K:Q].

Choose a positive even integer l such that t=-y^l/a^(l-1) has no negative real conjugate (and t is nonzero). Indeed for every real embedding, t=-a(y/a)^l is positive. For a nonreal conjugate a_i let z_i=1+1/a_i, which is nonreal and nonzero. Put l=2k. A negative real t_i requires a_i z_i^(2k) positive real. If (z_i/|z_i|)^2 has finite order, choose k divisible by that order; then a_i z_i^(2k) is nonreal. Otherwise the bad phase equality holds for at most one integer k (two distinct solutions would imply finite order). There are finitely many embeddings, so some positive k divisible by all finite orders avoids all exceptions. If t=1, the star with l leaves already has D(a)=a y^l+a^l=0. Otherwise no embedding sends t to 1.

Suppose, for contradiction, that no connected nonempty simple graph with a private-leaf support has D(a)=0 (indeed, we may restrict to the marked constructions below). For a connected graph H and nonempty marked set Q, let T(H,Q) be the sum of a^|S| over all S that dominate V(H)\Q. Let M be the multiplicative monoid of ratios D(H,a)/T(H,Q) with both D and T nonzero, including the empty product. Zero-valued ordinary graphs without a private-leaf support are not excluded by the hypothesis. Let U=M intersect M^(-1), the group of reversible ratios.

Add a new hub adjacent to all marked vertices of disjoint connected branches and l private leaves. If the branch product of ratios is P and C is the product of their nonzero partial evaluations, then D=a y^l C+a^l CP=a^l C(P-t). The hub-selected case permits any choice of leaves and requires partial branch domination; the hub-absent case forces every leaf and requires full domination. Hence t is not in M.

For products P,r in M, use both collections in this same hub graph and mark exactly the old marks of the r-collection. For its partial evaluation the hub-absent case requires full domination in the first collection and partial domination in the second, whereas the hub-selected case is unchanged. Therefore the marked ratio
Phi(P,r)=(Pr-t)/(P-t)
belongs to M. For r=1 no construction is needed, since Phi=1; for r≠1 the outgoing marks are nonempty. All denominators are nonzero since t not in M. If r is reversible then Phi(P,r)^(-1)=Phi(Pr,r^(-1)), so Phi(P,r) is reversible. Taking P=1 and multiplying by a reversible ratio A gives, for A,B in U,
L(A,B)=(t A-B)/(t-1) in U.
This operation is exact, with no approximations or unrestricted subtraction of graph polynomials.

## 3. Seed any prescribed finite box of lattice translates

Let h=(d+1)! and J=hR. For s>=2 put
q_s=(y^s-1-a^s)/a=sum_{j=0}^{s-2} binom(s,j+1) a^j.
In the power basis 1,a,...,a^(d-1), q_2,...,q_(d+1) are triangular with diagonal 2,...,d+1; hence their integer span contains J (adjugate identity).

For a complete multipartite graph H on n vertices with c_s parts of size s>=2, and remaining singleton parts, put B_n=1+y+...+y^(n-1). The ordinary value is
D(H,a)/a = B_n - sum_s c_s q_s.
A nonempty set fails to dominate exactly when it is a proper subset of a single part. If one vertex in each of h distinct parts of size j+2 is marked (and nothing else), the only newly allowed sets consist of all remaining vertices of one of those parts; hence
T(H,Q)/a = D(H,a)/a + h a^j.
We always use at least two unmarked singleton parts, so the empty set is not newly allowed and the graph is connected.

There exists a positive-coefficient polynomial relation sum_{j=0}^k b_j a^j=0 with all b_j positive integers. Proof: p has positive values on [0,infinity), including 0, and is monic. For n=N+d, the coefficient of X^i in (1+X)^N p divided by binom(n,i) equals
sum_{j=0}^d p_j (i)_j (n-i)_(d-j)/(n)_d,
with falling factorials (zero if there are too few factors). As n tends to infinity this converges uniformly in i to sum_j p_j u^j(1-u)^(d-j), u=i/n. This continuous function is strictly positive on [0,1] (by p>0 in the interior, and the positive endpoint coefficients). Uniform convergence follows by expanding the fixed-degree falling factorials and bounding each difference by O(1/n). Thus all coefficients are positive for sufficiently large N. Set k=N+d and b_j those coefficients.

Write v_j=h a^j. The relation sum b_j v_j=0 provides a directed cycle of positive steps returning to its origin, containing each step v_i for i<d. Given any finite collection F of translates in J, join 0 to each element by finitely many signed basis steps. For every used basis edge between w and w+v_i, include the directed edge w→w+v_i followed by the remaining steps of the relation (all b_j copies except one v_i), returning to w. Take the finite union E of all points of these walks. For each v in E, represent v as an integer combination of q_2,...,q_(d+1).

Choose base counts c_s for 2<=s<=max(k+2,d+1,s0), where s0 is any additional desired size, so large that adjusting the counts by the negatives of these finitely many coefficient vectors leaves at least h parts of every used size. The base counts may be taken in arbitrary prescribed residue classes modulo h, independently. Choose n arbitrarily large subject to any given unbounded sequence of positive admissible orders, leaving at least two singleton parts after every adjustment AND after increasing c_2 by any of 0,h,2h,...,|E|h. At this fixed n these |E|+1 choices give distinct centers A=B_n-sum c_s q_s, because q_2=2. At most |E| of them lie in -E; choose one not in -E. This avoids every zero in the finite seed while preserving all count residues and the chosen order. Then every v in E is realized as D(H_v,a)/a=A+v, and the marked ratio for every directed edge v→v+v_j is (A+v)/(A+v+v_j). Both evaluations are nonzero by the choice of A, since all endpoints belong to E.

Products around each directed cycle equal 1, so every ratio on that cycle is reversible (its inverse is the product of all remaining edges). Along the basis paths, allowing inverse edges, we obtain (A+v)/A in U for every v in F. This constructs a seed with arbitrary finite translates F, arbitrary base-count residues and arbitrarily large chosen order n. The large counts depend on F but not on the eventual n.

## 4. Expanding one coset using all embeddings simultaneously

Embed K in V=R^r x C^s by all real embeddings and one of each conjugate pair. Its real dimension is d. J is a full lattice (the power-basis evaluation matrix on all d embeddings is a nonsingular Vandermonde matrix; the conjugation constraints give the corresponding real isomorphism). Use the norm ||w||=max_i |w_i|.

Set q=a^(l-1), so qJ is also a full lattice, and t qJ=-y^l J is contained in J. Choose a covering radius rho of qJ (half the sum of norms of any lattice basis suffices). Under each embedding write
alpha_i=t_i/(t_i-1), beta_i=-1/(t_i-1), c_i=|alpha_i|+|beta_i|.
Then alpha_i+beta_i=1, and c_i=(|t_i|+1)/|t_i-1|>1 since t_i is nonzero and not negative real. Put c=min c_i>1. Fix 1<lambda<c, and choose R0 large enough that
(1-lambda/c) R0 >= max(1,||t||) rho.
In Section 3 seed the finite set of all v in J with ||v||<=R0, centered at A after the counts and order are chosen.

Suppose every w/A for w in A+J and ||w-A||<=R is in U, with R>=R0. For a target w in A+J with ||w-A||<=lambda R, choose u,v in V coordinatewise by
u_i=A_i+(conj(alpha_i)/|alpha_i|)(w_i-A_i)/c_i,
v_i=A_i+(conj(beta_i)/|beta_i|)(w_i-A_i)/c_i.
These are real in the real coordinates. They satisfy alpha_i u_i+beta_i v_i=w_i and ||u-A||,||v-A||<=lambda R/c. Round u to u' in the affine lattice w+qJ at distance at most rho, and set
v'=t u'-(t-1)w=w+t(u'-w).
Thus both u',v' belong to A+J, and ||v'-v||<=||t||rho. The radius margin implies both lie in the old ball of radius R. In particular their ratios are nonzero reversible elements by the induction hypothesis. Applying L to u'/A,v'/A gives w/A in U. If w=0 this contradicts the nonzero nature of U, which would mean the no-root hypothesis was false. There is no need to divide by w. Iterating proves the assertion for the whole coset A+J, including that it cannot contain zero under the no-root hypothesis.

In particular any quotient of two nonzero elements of a seeded coset belongs to U.

## 5. Two cosets in a finite ring supply the needed factors

Consider S=R/J, a finite ring. Some positive power e=y^b in S is idempotent: the powers are eventually periodic, and a sufficiently large multiple of the period works. It gives S=S_U x S_N, where S_U=eS and S_N=(1-e)S, with respective identities e and 1-e. On S_U, y is a unit with y^b=1; on S_N, y is nilpotent with y^b=0. Consequently a=y-1 is a unit on S_N.

Since p(1) is odd, p(-1) is odd. The identity p(a)=p(-1)+y Q(a)=0 shows that y is a unit in R/(2^v R) for every v>=1 (the odd integer p(-1) is a unit there). Decompose S by the integer CRT for h=2^v h_odd. On the 2-primary component e is the identity since y is a unit and e is idempotent. Therefore S_N has odd characteristic (possibly the zero ring), and 2 is a unit there.

Choose n arbitrarily large, divisible by h b. Then B_n=0 on S_U, by grouping into blocks of length b and taking a multiple of the characteristic of S. On S_N, y^n=0 and a B_n=y^n-1=-1, so B_n=-a^(-1).

Use Section 3 with all base counts divisible by h. The resulting seed center A0 has residues 0 on S_U and -a^(-1) on S_N. If S_N is nonzero, choose s0>=2 large with y^s0=0 and a^s0=1 on S_N; this is possible by nilpotence and finiteness of its unit group. Then q_s0=-2 a^(-1) there. Prescribe c_s0 congruent modulo h to an integer c with 2c=1 on S_N, and all other base counts zero modulo h. Such c exists because S_N has odd characteristic dividing h. This produces another seed center A1 which is zero on S_N (its S_U residue is immaterial). If either component is zero, one of these seeds is the zero coset and Section 4 directly contradicts the no-root assumption. Hence assume both components nonzero.

Claim: every nonzero z in R which is a unit on at least one of the two components belongs to U. If z is a unit on S_U, lift to r in R the residue equal to z on S_U and 1 on S_N. It is a unit modulo J, so nonzero. Since r A0 and A0 have identical residues, their quotient r belongs to U by Section 4. Choose a nonzero c in R lifting r^(-1)A1 modulo J (where this inverse is taken in S). The two elements rc and zc both belong to A1+J: on S_U the residues of z and r agree; on S_N c is zero because A1 is zero there. They are nonzero, and hence z/r=(zc)/(rc) belongs to U. Thus z belongs to U. If z is instead a unit on S_N, interchange the two components and the roles of the seed cosets in the same argument: choose r with residue z on S_N and 1 on S_U, obtain r from A1, and obtain z/r using A0.

In particular y, a, and -1 are all nonzero and units on at least one component. They belong to U, so t=-y^l/a^(l-1) belongs to U, contradicting t not in M. This proves sufficiency.

## 6. Graph structure, connectedness and simultaneous factors

Every arithmetic step corresponds to a finite graph construction, or to a finite product of ratios (disjoint branch lists), and the root-producing hub is connected. The contradiction is also an existence algorithm: compute the positive relation, finite seed walks, and expanding radii; avoid zero seed evaluations as in Section 3, and stop if a branch product equals t. For a zero target in a coset expansion, the inputs give B/A=t and hence a hub witness. No numerical sign or limiting approximation is being used for equality.

Clique-width at most four: construct marked complete multipartite branches with old unmarked/marked vertices in labels 1,2. A new part uses labels 3,4 (unmarked/marked), joins each new label to each old label, then relabels 3→1 and 4→2. No edges are added within a part. The hub construction needs only one temporary label 3 for the hub: create the private leaves in label 1 and join them before taking any branch union; union first-collection branches with final labels 1,2, join 3–2 and merge 2→1; union second-collection branches, join 3–2 and relabel 3→1. Outgoing marks remain precisely label 2. A final unmarked hub is analogous. Thus the recursive construction never needs more than four labels.. Every root witness has a private-leaf support, by the strengthened no-root hypothesis and the nonzero seed selection. To obtain an arbitrary monic polynomial divisor, factor it into monic irreducibles in Z[X] with multiplicities. Each factor meets the two stated conditions, so take one connected support witness for each factor occurrence (K2 for X). Connect their supports by edges forming a path. In any dominating set each private leaf forces its support to be dominated internally, so the new edges never alter whether any vertex is dominated. Therefore the resulting connected graph has domination polynomial exactly the product of those of the disjoint witnesses, and hence divisible by the prescribed polynomial. The constant polynomial 1 is immediate. The reverse implication follows from monicity, parity and positivity. This connected product does not require any multiplicity bound. The clique-width bound in the single-root theorem is unaffected.

## 7. Review obligations

Review the multi-leaf phase choice, positive coefficient relation, arbitrary residue seed walks, lattice rounding in the sublattice qJ, and the two-coset finite-ring argument independently. In particular the 2-primary argument is essential; omitting the parity hypothesis would be false. No computational evidence is needed for the single-root theorem. External priority and precise source scope are pending.
