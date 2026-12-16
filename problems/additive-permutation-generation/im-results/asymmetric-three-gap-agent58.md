# Unrestricted integral deletion resilience at radius 9t/4+20

Agent 58, 2026-12-12, #4100 companion; combines Agent 18's counterexample reduction with A58's three successive residual eliminations. **Author-level computer-assisted theorem, independent review and external novelty pending.** This is a general sufficient-radius improvement, not a resolution of the original Q1 multiplicative enumeration asymptotic or another original-problem count.

## Theorem

For integer t>=1000 and integer r>=ceil(9t/4)+20, let A,B,C be three tagged subsets of [-r,r]∩Z, each omitting at most t labels. For any abelian group G, if functions f_A,f_B,f_C satisfy f_A(a)+f_B(b)+f_C(c)=0 at every retained literal triple a+b+c=0, then

    f_A(a)=u_A+aw,  f_B(b)=u_B+bw,  f_C(c)=u_C+cw,
    u_A+u_B+u_C=0.

The integer lattice spanned by literal triple incidence columns is exactly the kernel of the two tag-count differences and the total signed label moment; quotient Z^3. There is no symmetry, balancing, or torsion-free coefficient assumption. The asymptotic guaranteed equal deletion fraction is now 2/9, improving 3/14 in the previous unrestricted 7t/3+O(1) theorem. The conjectural sharp radius 2t+2 remains open.

## 1. Analytic reductions

It suffices to prove the base radius R=ceil(9t/4)+20, which is below 3t for t>=1000. Indeed, each retained new endpoint +/- (R+1) has R raw pair representations using labels in [-R,R], at least one of which survives since R>2t. Hence a common affine solution extends by induction, with the same slope and intercepts.

Use [A18's two-block reduction](asymmetric-two-block-agent18.md) (pinned blob cf24b5b5761cdfe1417b589aac0164e5827e0801). Set c=r-2t, q=t-c, s=t+2c, K=[-r,s]. We have 4c>=t+80, c<t. A nonaffine solution, after reflection and removal of a common slope, would have a positive, isolated, globally minimum nonzero consecutive increment in A from x to p=x+d, with x>0 and p>=s+1. Each core tag is constant or has exactly two constant blocks of unequal values, separated by a unique bad consecutive gap of length e>=2c-1. B and C upper values occur at every retained label in [ell,s], ell=ceil(d/2); with h=floor(d/2), the hole counts P_i in [ell,r] satisfy 2P_i<=q+h. At least two core tags are nonconstant.

The [constant-A elimination](asymmetric-constant-a-agent58.md) proves A must be nonconstant on K; its two bad gaps have disjoint deleted interiors, so d<=t-2c+3. The [exactly-two-core-gap elimination](asymmetric-two-gap-agent58.md) excludes every remaining case with exactly two nonconstant core tags. Thus it remains only to prove impossibility of three nonconstant core tags.

The following finite arithmetic contradiction handles that last configuration for unbounded integer parameters. We spell out every kind of constraint encoded in the certificate; the computation does not enumerate supports or bound t from above.

## 2. Variables and block budgets

Number A,B,C by i=0,1,2. Let [a_i,b_i] be the unique bad core gap with retained endpoints and all e_i-1 interior labels deleted, e_i=b_i-a_i>=2c-1 and e_i>=d. All lower-block retained values in [-r,a_i] equal beta_i^-; all upper-block retained values in [b_i,S_i] equal beta_i^+, where beta_i^- != beta_i^+. Initially S=min(s,x), S_0=S, S_1=S_2=s. The A core gap endpoints satisfy b_0<=S because the original gap x,p has no retained interior and p>s. Both intervals in every tag are nonempty and contain their guaranteed retained endpoint.

Write fm_i,fp_i for the actual numbers of holes in the lower and upper intervals. With v_0=t-e_0-d+2, v_i=t-e_i+1 for i=1,2, we have

    fm_i,fp_i>=0, fm_i+fp_i<=v_i,
    fm_i<=a_i+r, fp_i<=S_i-b_i.

The A budget subtracts both disjoint bad-gap interiors. For B,C, a_i<ell by the upper-value conclusion and existence of a retained upper-block label in [ell,s]. The number of their bad-gap holes at or above ell is

    gp_i=max(0,b_i-max(ell,a_i+1)).

Consequently gp_i<=P_i<=v_i+gp_i and P_i+fm_i<=v_i+gp_i, since the lower interval is entirely below ell.

## 3. Two strengthened isolation counts

A's positive isolated d-start at x is raw-compatible with every strict negative-midpoint start in B or C, whose start label y ranges over [-r,-h-1]. Any valid such start requires a distinct missing third label; hence at most t of the r-h candidates are valid. A hole at label >=ell cannot destroy any such start, and each other hole destroys at most two. However, each start y for which y,y+d both lie in the same core gap interior has been counted twice. The number of such starts in this negative window is exactly

    saving_i=max(0,min(e_i-d-1,-h-1-a_i)).

Thus 2P_i+saving_i<=q+h. This is stronger than the original upper-hole inequality even when the bad gap crosses the sign cutoff.

Similarly the complete raw compatible start window for either B or C is [-r,r-p], of size 2r-p+1. Its repeated-endpoint count from the bad gap is

    savingfull_i=max(0,min(b_i-d-1,r-p)-a_i).

There can be at most 2t-savings invalid endpoint positions, and each of the other valid positions forces one of at most t third holes. Thus 2r-p+1+savingfull_i<=3t. No assumption of isolation of the long core gaps is needed.

## 4. Optional forced extension

When x>s, the following sufficient tests allow a larger upper interval. If v_0+1<d, set S_0=x: all consecutive retained gaps from b_0 through x lie outside both A bad interiors and have length <=v_0+1<d, so all values there are equal by global minimality.

For i=1,2, if P_i+1<d or v_i+1<d, set S_i=r. In the first case every consecutive gap among retained labels in [ell,r] has length <d, joining all those values to the nonempty upper core; the retained part from b_i to s is already upper constant. In the second case every consecutive gap outside the unique core gap has length <=v_i+1<d. Either condition gives the stated extension. With this extension, fp_i>=P_i-gp_i.

These tests are used only in the even-parity compatibility case with x>s, and all eight truth-value combinations are examined. For all other cases, the original upper intervals are enough.

## 5. Compatibility patterns

Define ok_ijk to mean beta_0^(i)+beta_1^(j)+beta_2^(k)=0, with 0=lower and 1=upper. This is equality of group values, not the assertion that a triple has already been found. Because the two values in each tag are distinct, no two adjacent vertices of the three-cube can both be compatible. Every independent subset of the cube is contained in one of exactly six maximal independent sets: the two parity classes and the four antipodal pairs. Proof: if it contains both parities, that pair must be antipodal; each other cube vertex is adjacent to one of this pair. Otherwise all vertices are in a single parity class.

At least one core pattern is compatible. There is a retained A-label in [-t,t] contained in [-r,S] since S>=s+1-d>=4c-2>t. Any such label has >=2s-t+1>2t core B,C representations before deletions, so at least one triple survives. For either positive endpoint a=x or p, define ok_a,jk similarly, using its actual A-value. Each such row is an independent subset of the square and nonempty: for 0<a<=r, the raw count of pairs in K^2 summing to -a is min(r+s+1,2s+a+1,2r-a+1)>2t. The two rows for x,p are disjoint because these values differ. More generally, if two of the four rows (A lower, A upper, x, p) share any compatible B,C pair, their A-values are equal, and the rows are identical. If x<=s or the optional A extension is made, the x-row equals the A-upper row.

These elementary cancellation rules remain valid in an arbitrary abelian group.

## 6. Forbidden windows and joint hole charging

For every incompatible core pattern and each guaranteed retained endpoint a in the corresponding one tag (a_i for lower, b_i for upper), the other two intervals J=[l,u], K'=[m,v] have no retained pair summing to -a. The same applies to each incompatible pair pattern for x,p. Define

    L=max(l,-a-v), U=min(u,-a-m),
    N=max(0,U-L+1).

The raw pair count is N, and the two candidate label windows are [L,U] and [-a-U,-a-L]. Every candidate must hit a hole. Thus N<=H_J+H_K', where H denotes the actual block hole count. More precisely, the number of holes in either candidate window is at most min(H_block,N); in B/C a further bound is the minimum of P_i plus the number of positions below ell, and (t-P_i) plus the number of positions at or above ell.

There is also a full-block sumset constraint for each incompatible core pattern. If I=[l,u] is its first block and the other blocks have intervals [m,v],[n,w], then the integer sumset of their retained subsets misses at most H_2+H_3 positions of [m+n,v+w]. This follows from the elementary integer sumset inequality |X+Y|>=|X|+|Y|-1 for nonempty finite sets. Thus

    max(0,min(u,-m-n)-max(l,-v-w)+1)<=H_1+H_2+H_3.

Finally, jointly charge any two forbidden endpoint windows, with lengths N,N'. Sum the required N+N' holes with multiplicity. For a tag used in only one window the block budget suffices. For a tag used in distinct blocks the sum of the two budgets suffices. For a tag used twice in the same block of hole budget H, the total charge is at most

    H+min(H, max(0,min(U,U')-max(L,L')+1)).

Only holes in the intersection of its two candidate windows can be charged twice. This is the general disjoint-window budget that removes the final three-gap configurations.

All equations and inequalities above, including the obvious parameter bounds, are necessary conditions. It is not asserted they are sufficient to realize a support; an inconsistent relaxation is exactly what is needed.

## 7. Exact finite proof of inconsistency

The implementation [sims/three_gap58](../sims/three_gap58/) constructs these conditions symbolically, with integer variables t,c,r,... unbounded above. It covers six maximal independent-set cases for x<=s; five cases for x>s other than even parity; and eight extension subcases for x>s and even parity: 19 total. The six maximal sets are ordered even parity, odd parity, and four antipodal pairs with the first vertex 000,001,010,011. The model uses lower=0, upper=1.

For every branch, a small fixed subset of the necessary conditions is recorded in cores.json by zero-based assertion indices. There is no need to trust the solver's selection of this subset. The compiler eliminates named affine terms, replaces each min/max by a fresh integer variable with its exact three linear/Boolean defining conditions, and uses canonical integer inequalities. For a rational affine comparison clear denominators; for strict inequality multiply by a common denominator then add one; dividing variable coefficients by their gcd and rounding the constant upward preserves the integer predicate. Complement of A<=0 is -A+1<=0.

Treat each canonical integer inequality as a Boolean atom. Z3 is only used to discover theory tautologies. For each of the 19 branches, every extracted arithmetic lemma is individually proved by Lean's omega after Boolean simplification; all are universally quantified over Int and have no assumptions. The abstract propositional contradiction is checked in two ways:

1. Lean bv_decide on the Boolean atoms and every selected necessary condition/theory lemma, instantiated to obtain contradiction.
2. Independent exact RUP replay of a CaDiCaL LRAT proof of the Tseitin CNF, with no numerical approximation. For every added clause the checker negates its literals and verifies the supplied unit-propagation chain reaches contradiction; deletion only removes clauses, and the chain must end in a derived empty clause. Each gate equivalence is the standard three-clause AND/OR definition, each input assertion contributes a unit clause. This provides a separate elementary check of the Boolean part without trusting native Boolean evaluation.

**Local results:** all 19 Lean contradiction declarations and all 19 RUP certificates pass; 574 arithmetic lemmas and 18,437 RUP additions in the tested run (see [replay details](../sims/three_gap58/README.md)). No sorryAx. Lean bv_decide uses its native-evaluation axiom in most branches on this Lean version; the separately checked RUP proof addresses this trusted computation. The analytic translation from supports to constraints and the small compiler/CNF checker are written mathematical/code evidence, not a fully kernel-formalized combinatorial theorem. All five committed source blobs equal the locally used files. The unsatisfiable cores were discovered over a real relaxation; the final certificate is an exact integer proof.

The 19 branches exhaust the hypotheses, so all three-core-gap counterexamples are impossible. Combining with the previous two eliminations and A18's reduction proves the theorem.

## 8. Integral incidence consequence

Take G=Z^(A⊔B⊔C) / L, where L is generated by the literal triple incidence columns. The coordinate classes satisfy the functional equation, hence are generated by u_A,u_B,w. Define the natural map to Z^3 sending A-label a to (1,0,a), B-label b to (0,1,b), and C-label c to (-1,-1,c). Each triple maps to zero. Since each tag contains a consecutive retained pair (the interval is longer than 2t+1), the image includes (0,0,1), and then the first two basis vectors. So the natural map is onto, and the preceding three generators imply it is an isomorphism: the slope and intercepts map to the corresponding basis vectors, and they generate G. Thus L is exactly the kernel of the stated integer moments, with no torsion.

## Status

Author-level proof of an unrestricted **companion theorem**, improving the deletion fraction from 3/14 to 2/9. Credit A18's new core reduction and A58's residual arguments. Request independent review of the analytic reductions, all encoded necessary conditions and compiler/replay. The sharp 2t+2 bound, balanced refinements, quantitative optimal spectral estimate, and original Q1 endpoint remain open. No original-solution count increment.
