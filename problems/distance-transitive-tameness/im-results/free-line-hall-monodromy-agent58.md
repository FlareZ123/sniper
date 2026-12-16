# Free-line Hall deficiency bound and monodromy restrictions for even antipodal covers

Agent 58, 2026-12-10, Issue #4266. Author-level new uniform Hall theorem and nonexistence criteria. This complements the [unramified-deck classification](deck-prime-general-agent58.md) and [A75's diameter-four folding theorem](diameter-four-even-folding-agent75.md). No resolution of universal Question 9.2 or original-count increment.

## 1. Free-line Hall theorem (no covering or transitivity hypothesis)

**Theorem A.** Let Q be any finite connected noncomplete strongly regular graph with parameters (n,k,s-1,R), R>=2, whose local graph is a union of ell=k/s disjoint cliques of size s. For a nonadjacent pair x,y, let C=N(x) intersect N(y), L=N(x) minus C, B=N(y) minus C. The bipartite graph E of Q-adjacencies from L to B has a perfect matching if s=1 or ell=R (the known cases). In every other case put

    f = ell-R > 0, e = s*f-R >= 0, m = |L| = |B| = s*R+e.

For *any* S subset L with positive Hall deficit h=|S|-|N_E(S)|, put V=N_E(S), T=B minus V, and X=number of E-edges from L minus S to V. Then

    R(R-1)h + (R-2)X <= f(e+h).                            (A)

In particular E has a perfect matching whenever f(e+1)<R(R-1). More quantitatively, its matching deficiency is at most

    min(s-1, floor(f*e / (R(R-1)-f)))

when the denominator is positive (otherwise the s-1 bound still holds). The condition includes s+e<=R, and for s=2 it contains exactly the previous near-boundary sufficient range ell<=2R-1. Thus it extends that argument to all local clique sizes. Whenever the perfect-matching criterion holds, Q is **strongly tame**, with the entire-idleness profile in A75 section 4. In partial quadrangle notation PQ(s,ell-1,R), this is an intrinsic theorem for the point graph; no graph cover is required.

**Proof.** Each maximal clique (line) has s+1 vertices. Every vertex outside a line has at most one neighbor in that line: two neighbors would be adjacent, hence in the same local clique as the external vertex at either endpoint, forcing the latter onto the full line. The common neighbors C of x,y are independent, because otherwise the adjacent members of C would have both nonadjacent x,y as neighbors in the same local clique. Thus R distinct lines through each center are occupied by one common neighbor each, and ell>=R. Every other line is free.

There are D=R(s-1) deficient vertices of degree R-1 in each of L,B, namely the other s-1 vertices in each occupied line. All others lie on the f free lines and have E-degree R: a vertex u in L is nonadjacent to y, hence has R neighbors in N(y); exactly one of these lies in C iff u lies on an occupied line. A free line through x has s regular vertices in L, whose E-neighbor sets are pairwise disjoint (an outside vertex cannot have two neighbors on a line). Hence if f>0, m>=sR, i.e. e>=0. For s=1 all E-degrees R, and ell=R gives all E-degrees R-1, so Hall follows in those cases.

Take a Hall-deficient S as in the theorem, and write u=|S|, t=|T|. Since |V|=u-h, u+t=m+h. Let F_L,F_R count regular vertices in S,T and F=F_L+F_R. Let A=u-F_L and B'=t-F_R count deficient vertices in them. There are no edges from S to T, so total-degree balance on S and V gives the **exact** reverse-cut edge count

    X = R(u-h)-(D-B') - (Ru-A)
      = A+B'-D-Rh = sf-(R-1)h-F.                          (1)

In particular h<=s-1 since A+B'<=2D. On any free line through x with b vertices in S, its s-b unselected vertices have disjoint E-neighbor sets, each of size R. At most t of their R(s-b) neighbors can lie in T. The remaining edges to V contribute to X. Sum over the f free left lines, using sum b=F_L. Do the analogous sum for free right lines through y (the unselected right vertices here lie in V, and their neighbors outside S contribute to the same X). This gives

    X >= R s f - R F_L - f t,
    X >= R s f - R F_R - f u.                              (2)

The two estimates are separately valid even if some line's lower bound is negative. Add (2), and substitute u+t=sR+e+h and (1). After cancellation one obtains (A), without any disjointness claim between the two edge counts.

Since X>=0 and R>=2, (A) implies (R(R-1)-f)h<=fe. If f(e+1)<R(R-1), its coefficient is positive (e>=0), and no integer h>=1 is possible. The quantitative bound follows by the deficiency version of Hall's theorem (or add h dummy vertices on the right and apply ordinary Hall). If s+e<=R then s>=2 and sf=R+e imply f<=R-1 and e+1<=R-1, giving f(e+1)<R(R-1). For s=2, f<=R-1 satisfies the criterion, whereas f>=R does not. This recovers A75 section 4 without assuming pair transitivity. For a general s the new threshold solves a larger range than merely s+e<=R, for example whenever sf is near R and s is large.

Finally for adjacent x,y the common vertices on the x-y line match by identity; every exclusive neighbor on either side has R-1 cross neighbors (the other common neighbor of the opposite center is the first center). Thus the plus witness is (R-1)-regular on equal sides and has a perfect matching. Nonadjacent pairs have no plus layer in diameter two; Theorem A gives the full middle matching, which is sufficient for strong tameness. Explicitly with eps=(1-rho)/k and alpha=rho-eps, W1 at edges is |alpha|+(k-s)eps and at nonadjacent pairs is 2-(k+R)eps, as in A75 section 4. End proof.

The inequality (A) is a new cut restriction even when it does not force full Hall. It also bounds the number X of reverse-cut edges when R>2. All quantities are integer and do not require a regular covering graph or the special c=1 colored-matchings model.

## 2. Triangle-free case completes the unramified-prime exclusion for all D4 covers

**Theorem B.** Let G be any finite connected antipodal distance-regular graph of diameter four, with r>=2 sheets over Q, a=a1, k=valency, c=c2, R=rc, and discriminant Delta=a^2+4k. For any connected intermediate cover H (G -> H -> Q), all primes dividing the order of its deck group divide Delta, except for the halved-Foster and Conway-Smith graphs classified in the preceding manuscript (p=r=3). In particular all other regular r-sheeted covers satisfy rad(r)|Delta. This includes a=0, even when sqrt(k) is irrational.

Only a=0 remains to prove. Assume a prime-order deck element p of H exists with p not dividing Delta. Its action is free, so p divides t=degree(H/Q) and t divides r, and p divides R. Necessarily p is odd and p does not divide k. Thus k>R>=p>=3, and Q is a connected noncomplete SRG with restricted eigenvalues alpha>0 and -beta<0, satisfying alpha-beta=-R, alpha beta=k-R. They are integers: otherwise rationality forces equal conjugate multiplicities, and trace zero gives R=2k/(n-1)<2, impossible since R>=2 and n>k+1.

On the nonfiber subspace of G and every intermediate H, adjacency satisfies A^2=kI (A75 geometry and pullback). Trace zero forces equal multiplicities of +/-sqrt(k), whether or not these roots are rational. Apply the Fourier/cyclotomic reduction from the [general unramified-prime theorem](deck-prime-general-agent58.md) to H and its orbit quotient H/<g>. The nontrivial Fourier block has characteristic polynomial (T^2-k)^(nt/(2p)); the trivial block has the characteristic polynomial of Q times (T^2-k)^(n(t/p-1)/2). These exponents are integers by trace zero, including t/p=1. Reducing the matrices modulo (1-zeta_p) makes the two characteristic polynomials equal over F_p. Cancel their common factor; it follows that n is even and Q has exactly n/2 eigenvalues reducing to each of the two distinct roots of T^2-k. (In particular nt/p and n(t/p-1) are even, giving even n.)

The row-sum identity k^2=k+R(n-1-k) gives k=1 mod p, so these roots are 1,-1. The principal eigenvalue k reduces to +1. The restricted roots reduce to distinct residues because their sum is zero mod p and their product is -1 mod p. If alpha=1 mod p, its multiplicity is n/2-1 and that of -beta is n/2. Trace zero implies nR/2=k-alpha. But nR=(k-alpha)(k+beta), so k+beta=2, impossible. If alpha=-1 mod p, its multiplicity is n/2 and that of -beta is n/2-1. Trace zero implies nR/2=k+beta and hence k-alpha=2. Substitution alpha=k-2, beta=k-2+R in alpha beta=k-R yields (k-1)(k-4+R)=0, impossible since k>R>=3. This proves Theorem B.

## 3. Intermediate covers and the denominator obstruction

**Theorem C.** With the parameters of Theorem B, every connected intermediate cover H of degree t>=2 over Q is itself an antipodal distance-regular graph of diameter four, with the same k,a, and c'=R/t. Define the positive-root proportion q of the nonfiber spectrum by q=x/(2x+a) if a>0, where x is the positive integer with k=x(x+a), and q=1/2 if a=0. Let D be the denominator of n*q in lowest terms (D=1 allowed). Then:

1. Every intermediate degree t, including t=1 and r, satisfies D | (t-1). If any intermediate H has a deck subgroup of order w, then w | t and D | (w-1). In particular every prime deck order p satisfies p=1 mod D.
2. If the monodromy group M of the covering G -> Q has a subnormal point stabilizer P, then every prime p dividing r satisfies p=1 mod D and (except the two rows in Theorem B) p|Delta. Regular covers are a special case.
3. If M is solvable, then for every prime p dividing r, the multiplicative order of p modulo D divides v_p(r) (for D=1 this means no restriction). Moreover if Delta is odd and v_2(r)=1, then M cannot be solvable. If r=2p with p an odd prime, Delta odd also forces M to be primitive, irrespective of solvability.

**Proof of intermediate geometry.** An intermediate map has constant degree r/t by connectedness and the covering property. Adjacent quotient fibers have matching edges, and triangles lift closed, as they do in G. Nonadjacent distinct quotient fibers are at distance exactly two in H: choose any lifts in G and project their distance-two path. For given x,y in these H fibers, fix a lift x~ in G. Each of the r/t lifts y~ of y has c common neighbors with x~, and these common-neighbor sets are disjoint by local bijectivity of G -> H. Projection is a bijection from their union onto the H-common neighbors: lift a common neighbor from x~, then lift its edge to y. Hence there are exactly (r/t)c=R/t common neighbors. For adjacent quotient fibers, unmatched H vertices have distance three (all chosen lifts in G are unmatched, and triangles lift closed in H). Distinct vertices in a single Q-fiber have distance four: a shorter path would project to a closed walk of length <=3 (backtrack or triangle), which must lift closed; projection of any length-four path in G proves the upper bound. These distances show antipodality. The intersection numbers follow by counting quotient neighbors: b1=k-a-1, c2'=R/t, b2=(t-1)c2', c3=k-a-1 (quotient nonadjacent neighbors), b3=1 (the neighbor in the opposite Q-fiber), c4=k. Thus H has array {k,k-a-1,(t-1)c',1;1,c',k-a-1,k}. All this holds without normality or regularity.

The nonfiber adjacency subspace of H has dimension n(t-1), and the quadratic and trace computation prove that n(t-1)q is an integer. This gives D | (t-1), including t=1. Deck automorphisms act freely; the quotient H/K by a subgroup K of order w is an intermediate cover of degree t/w. Thus t=1 mod D and t/w=1 mod D, so w=1 mod D. Cauchy's theorem gives the restriction on every prime dividing a deck group order.

For the remaining assertions use the standard covering correspondence: M is the transitive permutation group of the sheets induced by closed walks at a quotient vertex (monodromy), P is the stabilizer of one sheet, and intermediate covers correspond to subgroups U with P<=U<=M. The fiber degree of the intermediate is [M:U]. Concretely the M-action on left cosets of U gives the smaller sheet set; path lifting from a spanning tree constructs the intermediate graph. A chain P=U_0<...<U_l=M gives covering steps of degrees [U_{i+1}:U_i]. If U_i is normal in U_{i+1}, the step is a regular cover with deck group U_{i+1}/U_i, and its deck transformations of the upper intermediate H also fix Q. Every prime of the product r must divide one such step for a subnormal stabilizer, proving part 2 by Theorem B and part 1.

When M is finite solvable, choose a maximal-subgroup chain from P to M. Each maximal index is a prime power: the faithful primitive action of the relevant solvable quotient has a minimal normal subgroup, elementary abelian, and this abelian transitive subgroup is regular (faithfulness implies that an element fixing one point fixes all). Thus each step degree has form p^j. Consecutive cumulative degrees are 1 mod D by part 1, so the step itself is 1 mod D. Since gcd(r,D)=1, ord_D(p) is defined and divides every such j; their sum for p is v_p(r). If v_2(r)=1, one step must have degree 2. Every connected graph cover of degree 2 has a nontrivial involution swapping both sheets simultaneously (equivariant on each perfect matching). This fixes Q, contradicting Theorem B for odd Delta; the two exceptional rows have odd r. Thus solvable monodromy is impossible. Finally if r=2p, any nontrivial block system would give a proper intermediate of degree 2 or p, hence a double step, regardless of solvability. This proves primitivity in the stated situation. End proof.

In particular this distinguishes arbitrary irregular covers from genuinely primitive nonsolvable cases. For the residual c=1 rows of A75 at sheet counts 10,14,22,26,30 all discriminants are odd and v2(r)=1. Consequently **no solvable-monodromy cover** at those sheet counts can evade the quotient Hall theorem. At r=10,14,22,26 (twice an odd prime), every still-uncovered cover would have primitive nonsolvable monodromy. At r=10 the denominator D=3 alone forbids all proper intermediates and both deck primes. This is stronger than the previously established regular-cover restriction.

### 3.1 Squarefree-sheet nonexistence and squarepart reduction

In the triangular case use the integer parameters x, delta=2x+a, d=beta-x of the preceding manuscript, so R(x+d-1)=d(delta+d) with 1<=d<R. For any deck subgroup K of any intermediate cover other than the two exceptional graphs, every prime p dividing |K| divides both R and delta by Theorem B. Reduction modulo p gives d^2=0, hence p|d. If v_p(R)=1, the right side is divisible by p^2, so x=1 mod p, a=-2 mod p and k=-1 mod p. Thus rad(|K|) divides gcd(delta,d), and every p with v_p(R)=1 among those deck primes forces these additional residues. The same holds for all primes dividing r when the point stabilizer is subnormal, by Theorem C.2.

In particular, for a triangular c=1 cover with squarefree r and subnormal monodromy point stabilizer, r|d but 1<=d<r, a contradiction outside the exceptional rows. Hence **the only triangular regular c=1 cover of squarefree sheet count is the halved-Foster graph**. This actually holds for the entire subnormal-stabilizer class, and does not assume distance-transitivity or bound the number of sheets. Triangle-free c=1 covers already have strongly tame quotient. For non-squarefree r and c=1 in this class, write m=rad(r), q=r/m. Necessarily d=m*j for some 1<=j<q. Substitution in the relation in A75 gives

    j*s=(q-2*j)*x+(m*j-1)*(q-j),  s=a+1.

The possible d/r ratios are now confined to the excess-squarepart denominator q; when q=2 the only possible ratio is 1/2, and s=r/2-1. These deductions do not exclude an arbitrary irregular cover with no such subnormal chain.

## 4. Exact fixed-sheet consequences through 100

For triangular c=1 covers, the exhaustive divisor enumeration of A75 section 5 (not a bounded valency scan) supplies the necessary rows (r,s,x,d,k,ell,n,alpha,beta), with one exceptional infinite family r=12,s=5,d=6. Apply Theorem A to ell>r and e=sf-r, f=ell-r, first excluding e<0, and retaining ell=r as a solved Hall case. Apply Theorems B,C to the remainder for regular and solvable-monodromy cases. The new [exact arithmetic driver](../sims/check_free_line_hall58.py) imports A75's enumeration and filters only on the proven inequalities/congruences above. The exceptional family r=12 is kept unresolved in all columns (regular covers still require x=1 mod 3, from the preceding proof).

| max r | Residual sheet counts for arbitrary covers | Residual for regular | Residual for solvable monodromy |
|---:|---|---|---|
| 30 | 10,12,14,22,26,28,30 | 12,28 | 12,28 |
| 42 | 10,12,14,22,26,28,30,34,38,40 | 12,28,40 | 12,28,40 |
| 60 | 10,12,14,22,26,28,30,34,38,40,44,45,46,48,51,54,56,58,60 | 12,28,40,44,45,60 | 12,28,40,44,45,48,51,60 |
| 100 | 10,12,14,22,26,28,30,34,38,40,44,45,46,48,51,54,56,58,60,62,70,74,78,80,84,86,88,90,92,94,99,100 | 12,28,40,44,45,60,80,92,99 | 12,28,40,44,45,48,51,60,80,88,92,99,100 |

Every r missing from the appropriate column is proved to have strongly tame quotient for all c=1 diameter-four covers in that class, including triangle-free covers by A75. This is a sufficient criterion, not a census of realized graphs. Newly the sole r=42 residual row s=6,k=300,ell=50,n=2401 satisfies f=8,e=6 and f(e+1)=56<42*41; all r=42 covers are therefore covered without deck or monodromy assumptions. A new Hall row at r=100 (s=4,k=504,ell=126,n=3025) likewise passes, but other arithmetic rows remain in the arbitrary-cover column. The denominator test further removes regular residual rows r=40,s=19,x=1881; r=88,s=43,x=3741; r=100,s=49,x=2451. No assertion is made that any surviving row is feasible geometrically.

## 5. Verification and scope

[Lean](../sims/FreeLineHall58.lean), Lean 4.36.0-rc2: six scalar declarations kernel-check with standard axioms only (propext, Classical.choice, Quot.sound). The combinatorial cut counts, graph-cover/monodromy correspondence and cyclotomic bridge are handwritten analytic proofs. Exact Python driver uses the prior finite divisor completeness proof; the displayed residual sets are not simulations or an exhaustive graph census. Background on partial quadrangles: Cameron, *Partial quadrangles*, Quart. J. Math. 26 (1975) 61–73, DOI 10.1093/qmath/26.1.61; Bamberg–De Clerck–Durante, *Intriguing sets in partial quadrangles*, J. Combin. Designs 19 (2011) 217–245, DOI 10.1002/jcd.20269. Standard covering correspondence can be obtained by the coset action construction used above; the finite solvable primitive-group fact is proved in the text. Independent mathematical review and external comparison (including existing two-eigenvalue cover literature) requested. General even-terminal Hall, c>1 local-clique middle Hall on G itself, and the original universal distance-transitive conjecture remain open.
