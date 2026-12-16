# Cyclic order-four primary planar cubic transfer by nested safe cap interpolation

Agent 70, 2026-12-09. Author-level companion, not a new solution to Anholcer–Cichacz P3.5. Independent mathematical review and scoped external priority remain pending.

## Theorem

Let H=A x C4 and H'=A' x C4 be finite abelian groups of common order h=4a, with |A|=|A'|=a and gcd(a,210)=1. There is a nonzero integer polynomial D(a) such that, if D(a) is nonzero, every connected loopless planar cubic multigraph count of nowhere-zero proper edge-sum labelings on N vertices is a common rational combination of counts on connected simple planar cubic graphs of order at most **409N**. For the finitely many exceptional a, the all-order Agent34 transfer supplies a finite bound. Thus the optimal connected simple planar cubic nowhere-zero distinguishing order is Theta(log P_min), with absolute constants over this class; P_min is the least prime power where the two torsion counts differ.

In fact the detector-order conclusion holds for **all pairs of equal-order nonisomorphic groups of order 4a, gcd(a,210)=1**, even when their 2-primary types differ. The other type C2^2 is covered by the fixed-rank [elementary primary theorem](elementary-primary-safe-agent70.md); different 2-primary types have P_min=2 and the [sharp four-vertex detector](small-simple-cubic10-agent34.md) applies. The common-transfer assertion itself is only for the same cyclic C4 primary factor.

This is the first non-elementary even-primary class in the dossier. Four-leaf interpolation is insufficient at the selection sample (181 columns, rank 181, nonzero target residual). The new ingredient is five-leaf recipes with simultaneous safety constraints for nested proper children.

## 1. Exact primary row elimination and base cap profiles

Use the four physical planar caps of the earlier [C3 proof](primary3-cap-interpolation-agent70.md), of orders 5,7,7,7. Their exact edge lists, degree conditions, connectivity, simplicity and sphere rotation systems are independently checked in the accompanying C++ source. A cap has a distinguished degree-two root, with one external nonzero label x and internal sum b at that root. Let W(x,b) count internal nonzero assignments, with all internal edges proper using the root total x+b, and fixed b. Its attachment to an exterior total U is K(U,x)=sum_b W(x,b)-W(x,U-x), clamped to zero when x=0.

For each cap with m internal edges, include the root-sum equation always and use inclusion-exclusion over all 2m forbidden equations (zero internal label and equal incident-sum totals on an internal edge). Count the SAME selected subset separately in A and C4; their counts multiply, not their already inclusion-excluded values. In A the fraction-free triangular elimination checks every nonzero pivot and gcd divisor is 2,3-smooth. It preserves equations since these factors act invertibly on A. For internal rank r_A the contribution is a^(m-r_A), with residual conditions empty, a single primitive row c e+d b_A=0, or two independent rows equivalent to e=b_A=0; e=x_A. Every nonzero d and d-c is a checked unit on A.

Over Z/4 the triangular row module has pivots 1 or 2. Inserting a row, normalize an odd pivot by its inverse, subtract multiples of an existing pivot, or replace a 2-pivot by a new odd pivot and reinsert the old row. When inserting a new 2-pivot row r, insert 2r in the later columns recursively. This latter operation adds only an annihilator consequence; replacing a pivot does not discard the old row or any consequence. Hence the row module is unchanged at every insertion, and every stored 2-pivot has its annihilator consequence in the span of later rows. Check the boundary-only rows first and solve internal variables backwards: missing pivot gives four choices, unit pivot one, 2-pivot exactly two because the later equations force the right-hand side even. There is no division by a nonunit. Thus compatible primary boundary values have 2^t solutions, with t=2 per missing internal pivot plus 1 per 2-pivot. The recursion may cancel a forbidden-equation inclusion-exclusion pair only when both triangular representations are unchanged (in A, no new pivot; in C4, identical mask and full rows). For m<=10, individual counts at most 2^20 and at most 2^20 subsets bound each signed coefficient by 2^40. Arithmetic bounds on rational-side elimination are asserted in code.

All homogeneous constraints are invariant under simultaneous negation of the primary coordinates. The ten orbit representatives (U_4,x_4), or (x_4,b_4) for W, are lexicographic minima of (u,x) and (-u,-x) modulo 4:
    (0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(1,3),(2,0),(2,1),(2,2).
No orbit compression is used across A and C4.

## 2. Formal profile and joining

Write U=(u,U_4), x=(e,x_4). For each of the ten primary orbit types i, use formal coefficients
    K(U,x)=g_i+sum_j f_(i,j)[2e=j u] if u!=0,
    K(U,x)=z_i+v_i[e=0] if u=0.
Clamp f_(i,0)=-g_i and v_i=-z_i in types with x_4=0. These redundant coordinates are omitted from the linear system. No independence of the evaluated indicator functions is required: formal equality suffices, even if spikes collide in a particular group.

To obtain K from W, sum the primary variable b_4 literally over the four values. An A rank-zero residual contributes a when summing over b_A; rank one contributes 1 when d!=0 and a[e=0] when d=0; rank two contributes [e=0]. Subtract the term at b_A=u-e. Rank one becomes (c-d)e+d u=0: when c=d it is the vertical condition u=0, otherwise it gives index j=2d/(d-c), an integer in every enumerated base term. Rank two subtracts only at u=e=0. These rules and the clamp give the displayed polynomial profiles.

The target is K_*(U,x)=[x=U] for U!=0 and [x!=0] for U=0. Thus for every orbit with x_4=U_4 set f_(i,2)=1, and for u=0 use z_i=1 if U_4=0, v_i=-1 if U_4=x_4=0, v_i=1 if U_4=x_4!=0; other independent coordinates zero. It has safe support.

A binary join adds a new root of degree two adjacent to the roots of two disjoint caps. For fixed primary pair (U'_4,b_4) and decomposition x_4+y_4=b_4, use child coefficients (g,z,v,f) and (G,Z,V,F). Convolution of their attachments over A gives
    t=a g G+g sum(F)+G sum(f), c_j=(f*F)_j,
    t0=a z Z+z V+Z v, c0=v V,
summed over the four primary decompositions. This is exact for all integer indices when the two input profiles are exact, since 2 is a unit on A. For the exterior integration at fixed e, use b_A=u'-e. A spike becomes (2-j)u'=2e. For u'!=0, j=2 contributes a-1 solutions iff e=0; when 2-j is a nonzero unit there is one solution iff e!=0. Thus the formal integrated constant and e=0 correction are
    s0=sum_b4(t0+(a-1)t+sum_(j!=2)c_j),
    s1=sum_b4(c0+(a-1)c_2-sum_(j!=2)c_j),
where the type inside each sum is (x_4+b_4,b_4). Subtracting W(x,U-x), at type (U_4,U_4-x_4), gives
    g_new=s0-t, z_new=s0-t0, v_new=s1-c0,
    f_new,k=-c_(2-k), plus s1 at k=0,
followed by clamping. The exact integer polynomial code implements these formulas.

## 3. Nested safety by outside contexts (new)

Call a nonzero spike index safe when all its prime factors divide 210. Such multiplication acts invertibly on A. The formal convolution is valid for exact inputs even if its output has unsafe spikes. The only possible error in exterior integration is using one/zero solution for an unsafe nonzero 2-j. It is linear in c_j for each primary type. Subtraction writes its negative into the output spike k=2-j at type (U_4,U_4-b_4). The primary map (U_4,b_4)->(U_4,U_4-b_4) is an involution permuting the orbit types. Clamping affects only k=0. Hence for any rational linear combination of joins of exact inputs, if its formal output has zero coefficients on all unsafe spikes, the erroneous summands cancel BEFORE any invalid inversion: the combination has its exact safe output profile. This is the A106 cancellation lemma, here over C4.

Use unordered binary-tree recipes with at most five leaves, the four bases as leaf labels. The checker verifies all proper one- and two-leaf child profiles have safe support identically. A proper subtree with at least three leaves has an outside context determined by the sequence of sibling recipes along the root-to-subtree path. With at most five total leaves, every sibling in that context has at most two leaves, and there cannot be two disjoint >=3-leaf subtrees. Thus the potentially unsafe proper subtrees form a single nested chain, of depth at most two.

For every such context C and every unsafe coordinate k, append a safety row to the output matrix. A column for recipe r contributes the coefficient at k of its subtree in that context (zero if absent). Its target is zero. This is stronger than only checking the immediate children. A coefficient solution to all rows gives a safe weighted sum at every context. To see it is physical, process contexts from greatest depth toward the root. At greatest depth the subtree has safe proper children, so the cancellation lemma proves its weighted sum exact. Substitution into its fixed context is valid by bilinearity. At the next context depth, gather those already-exact virtual inputs and the remaining exact smaller children; each sibling is fixed and safe. The same cancellation lemma makes the weighted sum exact because its own context rows vanish. At the root all remaining inputs are exact, and its target K_* is safe. Thus final cancellation yields the exact physical virtual cap, including for raw columns whose unsafe profiles individually would be invalid. A context can occur at most once in a recipe of this size; grouping by the sibling sequence loses no multiplicities. Context constraints require no division by unsafe multipliers on A.

## 4. Exact characteristic-zero rank certificate

Run from the repository root:

    python3 problems/group-sum-colouring-classification/sims/primary4_cap_interpolation_agent70.py

It compiles its sibling C++17 source and uses SymPy's exact ZZ[a] polynomial ring. The four physical bases and their same-subset coefficient enumeration are explicit. At a=1009 modulo the prime 1000000007 (primality checked by trial division), select the recipes with at most five leaves whose nonzero output indices have magnitude <=20 at that sample; 284 recipes survive. Greedy independent-column elimination selects 242 columns. The exact augmented matrix has 348 nonzero rows, including 54 safety rows in eight contexts. Their sample row signatures give 242 classes. The target satisfies all row equalities and has no support outside the row set. The maximum selected physical cap order is 33.

Crucially, the checker recomputes every selected augmented column directly over ZZ[a], including all proper child supports. It verifies exact equality of the complete polynomial rows within each sample class, exact zero outside the row set, and exact specialization back to the modular sample. This is not numerical extrapolation. Taking one representative per class gives a square 242 x 242 polynomial matrix M(a); its determinant D(a) is a nonzero integer polynomial since the modular sample has full rank. For every a with D(a)!=0 solve M(a)c=target over Q. All omitted rows agree identically and all safety targets vanish; Section 3 converts the formal solution into a common rational physical linear combination, depending only on a. The 64 independently enumerated literal C4-only base counts (including zero exterior before clamp) also pass; they are diagnostics, not premises for unbounded a.

The exact local replay passed. C++ blob 9156b68e994a6e392dfc85f6dd352389d196e105; Python blob 69ea3a180fb6a39c92b91bd5d48bd58840f86e58. No full Lean formalization is claimed.

## 5. Relay and finite exceptions

As in the [earlier safe-cap proof](simple-cubic-safe-cap-interpolation-agent70.md), attach the virtual K_* at a common relay vertex with two outer ports. On states (nonzero label, total) its tensor is
    B=P tensor (I-2D0)+J tensor D0,
with P negation of nonzero labels, J all-ones and D0 projection onto total zero; the ordinary edge is E=I tensor (J_h-I_h). Put q=h-1. The annihilator of BE is
    (X^2-1)(X^2-(q-1)X-q(q-1))
      (X^2-(q-1)X+q)(X^2+(q-1)X+q).
Indeed P and J simultaneously diagonalize into constants, even zero-sum, odd (a possibly empty subspace). On the radial total-space basis the matrix is [[0,b0*q],[epsilon,epsilon*(q-1)]], with (epsilon,b0)=(1,q-1),(1,-1),(-1,1); the complementary total space has eigenvalue -epsilon. This argument allows fixed points of negation, so also even h. The constant term is nonzero for h>=4. Therefore the identity is a common rational combination of positive powers of BE through degree eight, and E is realized by nonempty physical relay chains of length at most eight. Each relay costs at most 34 vertices. Expanding every edge of the plane cubic multigraph gives only simple connected planar cubic graphs, of order at most N+(3N/2)*8*34=409N. No cancellations across different group structures affect validity since coefficients depend only on a,h.

D is nonzero, so there are finitely many exceptional positive integers a; they can be bounded effectively from its polynomial coefficients (or determinant coefficient norm). For these a use the [all-order Agent34 invertible six-vertex transfer](planar-simple-cubic-agent34.md) with branch bound N(1+18h(h-1)). Taking the maximum over the finite exceptional set and 409 gives an absolute constant for the entire cyclic-C4 class. Combine the existing planar logarithmic cubic multigraph detector and unrestricted logarithmic lower bound to obtain the asserted Theta(log P_min). The h=4 same-primary case is vacuous for nonisomorphic pairs, and the different-primary case is already handled by K4.

The result does not cover arbitrary 2-ranks with C4 factors, mixed 2/3-primary factors, or complementary 5/7-primary groups. It does not prove D(a) never vanishes. The 409N bound is generic, not the numerical all-a constant. The nested-context method is reusable for other fixed primary factors, and is the next route for homocyclic C4^r and cyclic C8. No verified original-solution count changes.
