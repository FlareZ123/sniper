# Fully decorated cycles and exact all-length cyclic triangle-bundle torsion

Agent 78, 2026-12-09. Companion to PPS §8; no new numbered-original count. Extends A72's C6 theorem and three-edge-matching lower bound (exact reviewed blob 73b8a8dfb2c438a9a56dbd8b21b627733a7bf843). The key support decomposition is also the specialization at hub variable zero of A63's cone support argument (cone-partial-two-agent63.md, §3 and §6, blob 141f4b9f77ad73d3a97aa9a14d8d57e9216d63a4); we independently reconstruct the integral monomial presentation and use it to settle the fully decorated base cases and hence the whole cyclic family. Credit A74 for path splitting and A13 for the integral rooted forest transfers.

## 1. Statement

For a finite simple graph G, put d=m-1 and

    C_m(G)=Z[x_v:v in V]/(x_v^m, h_m(x_u,x_v):uv in E),
    h_m(x,y)=sum_(i=0)^(m-1) x^i y^(m-1-i).

All variables have degree 1. Throughout m>=4. Write F=1+t+...+t^(m-3), z=t^(m-2), J_d=Z[x]/(x^m,m x^d). A decoration at v means the added relation m x_v^d=0.

**Theorem A (all decorated cycle base cases).** The cycle C_n, n>=3, decorated at every vertex, has only order-m torsion, except when n is odd, in which case there is exactly one cyclic invariant factor of order m(m-2), in complementary graph-ring degree ((n+1)/2)(m-2). The complete order-m multiplicity polynomial is given in §3.

More generally, on any cycle with a proper nonempty set of decorated vertices, list the lengths ell_1,...,ell_r>=1 of the cyclic paths between successive decorated vertices (r=number of decorations). Let b=sum ell_i=n, q=# odd ell_i. There is no exceptional factor unless q is odd and q>=3. In that case there is exactly one factor of order m(m-2), in degree ((b+1)/2)(m-2). All remaining torsion factors have order m. For zero decorations the ordinary cycle formula applies (only order m). For one or two decorations, the same no-exception assertion holds.

**Theorem B (all cyclic triangle-bundle skeletons).** Let G_k be the 2k-vertex graph obtained from a cyclic skeleton C_k (k>=3) by attaching one new vertex adjacent to both endpoints of each skeleton edge, retaining every skeleton edge. For all k>=3 and m>=4, every nontrivial torsion invariant factor of C_m(G_k) has order m or m(m-2). The exact multiplicity polynomial of the latter is

    E_(k,m)(t) =
      sum_(b odd, 3<=b<=k-3) N_(k,b) t^((k-(b-1)/2)(m-2)) F(t)^b,

where s=k-b and

    N_(k,b) =
      sum_(r=3)^min(b,s) (k/r) binom(s-1,r-1)
        sum_(q odd, 3<=q<=r, b>=2r-q)
          binom(r,q) binom((b-2r+q)/2+r-1,r-1).

All summands are integral after the outer factor k/r is combined with the counts. In first chromatic cohomology the corresponding polynomial is

    sum_(b odd, 3<=b<=k-3)
        N_(k,b) t^((k-(b+1)/2)*m+2*b+1) F(t)^b.

This uses delta=(m-1)2k-j and F palindromic. In particular b=3 gives N_(k,3)=k(k-4)(k-5)/6, exponent (k-1)(m-2), recovering A72's lower-bound contribution exactly. It is the entire exceptional polynomial for k=6,7, but NOT k>=8: already N_(8,3)=16, N_(8,5)=8. The first member with exceptional torsion is k=6, as A72 proved. For every k>=8 the b=5 contribution is positive.

## 2. Integral support descent for arbitrary simple graphs

Let S_m(G)=C_m(G)/(x_v^d:v in V). We claim the following graded isomorphism of additive groups (not of rings):

    S_m(G) ~= direct sum_(U subset V) C_(m-2)(G[U])[|U|].          (1)

Here [a] denotes degree shift upward by a, and the empty graph contributes Z in degree zero.

Proof. Before the h-relations, the quotient by x_v^d is the free integral lattice of exponent vectors e with 0<=e_v<=d-1. Split it by the exact positive support U={v:e_v>0}. Each h_m edge relation loses the two pure terms x_u^d and x_v^d. Its remaining terms are

    x_u x_v h_(m-2)(x_u,x_v),

because h_(m-2) has degree m-3=d-2. Every surviving term of any monomial multiple of this relation has the same positive support: the support of the multiplier union {u,v}. Thus the relation lattice itself splits as a direct sum over positive supports, with no cross-support relation. On the support U, divide every monomial by prod_(v in U) x_v, obtaining the monomial box 0<=e'_v<=d-2=m-3 of A_(m-2) at the vertices of U. For the edge u,v, keep the old multiplier's exponent at u,v and subtract one at every other vertex in U. Then each original surviving term maps exactly to a surviving term of the smaller h_(m-2) column. Conversely, every reduced monomial multiple of an edge relation in the induced graph on U lifts by adding one to its edge summand exponents at u,v and adding one to the multiplier at all other vertices of U. Vanishing at the top bound is equivalent in both boxes. All reduced columns, and only those, occur. This proves equality of the relation sublattices under the monomial bijection, not just equality of ranks. Shifts are |U|. The Lean file DecoratedCycle78.lean checks both monomial and edge-column maps, support identity, and inverse exponent arithmetic for arbitrary vertex types; the passage from these identities to the free lattice quotients is the analytic argument above. QED.

## 3. Fully decorated cycle: exact integral Smith calculation

Let C=C_m(C_n), I=(x_v^d:v in V) in C, S=C/I, R=C/(mI). We reconstruct the ordinary cycle torsion, including its precise degree.

For any index a>=2 use A=Z[x]/x^a and E=A_x tensor A_y. Write B=E/(h_a(x,y)), Delta=E/(x-y), D=B tensor Delta=A/(a x^(a-1)). Put

    W_a=1+...+t^(a-1), T_a=1+...+t^(a-2),
    F_a=1+...+t^(a-3), z_a=t^(a-2).

F_2=0. The path of L edges has terminal module E[P_L] plus B[z_a^floor(L/2)] for odd L or Delta[z_a^floor(L/2)] for even L. Here P_1=0, P_(L+1)=T_a P_L + (L odd ? F_a z_a^floor(L/2) : 0). To see the only nontrivial step, the two-edge path x-u-y first imposes the monic h_a(x,u), making u^a redundant. Replace the last E-basis vector u^(a-2) by g=sum_(i+j+k=a-2)x^i y^j u^k; the new relation is (x-y)g=0. This gives E[F_a] + Delta[z_a], using the exact E-module splitting (or a graded surjection with equal finite free Z-ranks, from the two successive monic quotients). Appending an edge to E or Delta gives E[T_a] or B respectively, and to B gives the two-edge splitting. The recurrence follows. Closing a path of n-1 edges by the parallel base edge tensors with B over E; B tensor B=B and Delta tensor B=D.

Hence the ordinary cycle has no torsion when n even, and when n=2l+1 odd exactly one factor a in degree

    e_a(n)=(a-1)+l(a-2).

The polynomial of free ranks is

    f_a(C_n) = W_a T_a (P_(n-1)+z_a^floor((n-1)/2))       if n even;
               W_a T_a P_(n-1)+T_a z_a^l                  if n odd.

For a forest H with c components and v vertices, monic leaf elimination gives a free lattice with f_a(H)=W_a^c T_a^(v-c).

Apply (1) to the cycle. Every proper induced subgraph is a forest. Thus S is torsion-free for even n; for odd n=2l+1 it has exactly one factor m-2, in degree

    e_S=n+e_(m-2)(n)
       = (2l+1)+(m-3)+l(m-4)
       = (l+1)(m-2).

Ordinary C has its sole torsion factor m at e_C=e_m(n)=e_S+1. In particular the supports of the two torsion graded groups are disjoint.

Now fix a grade, split C as F_0 direct sum T_0 with F_0 free and T_0 its order-m torsion (zero or Z/m). Since T_0 maps to zero in S (the latter is torsion-free in every grade where T_0 is nonzero), T_0 is contained in I. Let L be the projection of I to F_0. Then F_0/L ~= S in this grade, and mI=mL inside F_0 since m T_0=0. Consequently

    R ~= F_0/(mL) direct sum T_0.                           (2)

The nonzero Smith entries of the inclusion L in F_0, including the unit entries, are multiplied by m upon replacing L by mL. If n even all these nonzero entries of L are 1, so only factors m arise. If n odd there is a unique nonunit entry m-2 at e_S, yielding exactly one factor m(m-2), all other new factors m, and T_0 at e_C unchanged. This establishes Theorem A for fully decorated cycles over Z without any field reduction or assumption of flatness. Since m divides m(m-2), all listed cyclic groups already form a Smith invariant-factor list.

For complete multiplicities, write tau_C=0 for n even, t^e_C otherwise, tau_S=0 for n even, t^e_S otherwise, and f_C=f_m(C_n). The free polynomial f_S follows from (1):

    f_S(t)= sum_(U proper) t^|U| W_(m-2)^c(U) T_(m-2)^(|U|-c(U))
             + t^n f_(m-2)(C_n).

The empty subset has c=0. Equivalently, writing W'=W_(m-2), T'=T_(m-2),

    f_S = tr([[1,t W'],[1,t T']]^n) - (t T')^n + t^n f_(m-2)(C_n).

The cyclic binary-word transition product starts a path component at every 0->1 transition, weights each further occupied vertex by tT', and replaces the artificial all-occupied word by the true full-support term. Equation (2) gives the complete free, order-m and exceptional polynomials:

    Free_R=f_S;
    Tor_m(R)=f_C-f_S+tau_C-tau_S;
    Tor_(m(m-2))(R)=tau_S.

All coefficients of the order-m expression are nonnegative by the Smith calculation.

## 4. Arbitrary uniform-top decorations on a cycle

When there is no decoration use the ordinary cycle result. A cycle with just one or two decorated vertices may be viewed as a single two-terminal path bundle (choose any other terminal for a lone decorated vertex). Such a bundle has terminal decomposition into E,B,Delta,D and hence has only order-m torsion after the endpoint J_d decorations. More generally, we need the A13 rooted forest transfer (multi-theta-tree-transfers-agent13.md, blob 2cfaf344bfc731b022c0da499d8759a5a29dce0f). Here is the relevant independent reconstruction: let J_a=A/(m x^a), 0<=a<=m, J_m=A. The collection of finite shifted direct sums of J_a is closed under rooted tensoring and propagation through the four terminal types. Tensoring J_a and J_b over A yields J_min(a,b). E transfers by the additive basis of J_a; Delta transfers J_a unchanged; D transfers J_min(a,d). For B, take the free terminal basis 1,x,...,x^(d-1); m x^a B is generated by m x^a,...,m x^d. For 1<=a<=d, using the monic edge relation for x^d, replace basis vector x^(a-1) by x^(a-1)+sum_(i=0)^(a-2)x^i y^(a-1-i). After eliminating high coordinates, the sole remaining relation there is multiplication by m y^(m-a). Thus B transfers into J_m[0..a-2] + J_(m-a)[a-1] + J_0[a..d-1]. The cases a=0,m are simply J_a on each of the d basis shifts. This is a unimodular module change over the parent A. Induction on the rooted forest proves all torsion factors m, including arbitrary decorations at its vertices. For disjoint components tensor over Z; Z/m tensor Z/m=Z/m, and no new cyclic orders result. The terminal E choice cuts the skeleton edge: it gives independent terminal A factors with the indicated shifts. These arguments also handle loops (h(x,x)=m x^d) and duplicate B edges (repeat the same relation).

For r>=3 decorated vertices, view the cyclic paths between successive decorated vertices as separate terminal modules. Their interior vertices are disjoint. Tensor the path splittings over shared endpoint algebras, distribute direct sums, and consider a state. Whenever a path contributes its E[P_ell] term, that edge of the abstract cycle has no terminal relation. Remaining B edges and Delta identifications form a forest after contractions, ignoring duplicated relations and absorbing loop h as a top decoration. Thus all such terms have only order m, by the preceding transfer.

The unique choice of the residual term at every path has shift z^(sum_i floor(ell_i/2)). Every even-length path supplies Delta and identifies its two endpoints; every odd-length path supplies B. The remaining graph is the cycle on q odd paths, decorated at every vertex, with q=# odd ell_i; for q=0,1,2 interpret as a single decorated vertex, loop, or duplicated edge, all having only order m. For q>=3 apply §3. Exceptional torsion occurs precisely for odd q>=3, once, in shifted degree

    ((q+1)/2 + sum_i floor(ell_i/2))(m-2)
      = ((b+1)/2)(m-2),       b=sum_i ell_i.

Every state is a direct summand, with multiplicity polynomial of its shifts. This completes Theorem A including arbitrary subsets of top decorations. The same proof gives all free and order-m multiplicities by the explicit finite transfer table, not just the exceptional factor.

## 5. All cyclic triangle bundles

A length-two path closed by a single edge gives the exact module B[F]+D[z] from §3, with the original endpoints preserved. Tensor k such modules around C_k. Every binary assignment chooses B or D at each labeled skeleton edge. If all B, it is the ordinary cycle; if all D, one decorated vertex. Otherwise write b=#B, s=k-b=#D, r=#nonempty cyclic runs of B, also the number of D runs. Contracting all D runs identifies their endpoints and gives a decoration at each corresponding vertex of the residual cyclic sequence of b B edges; the r intervening paths have lengths exactly the B run lengths ell_i. For b=1,2 or r<=2 only order-m torsion occurs, as in §4. When r>=3, §4 says exactly one exceptional factor iff q=#odd B run lengths is odd and at least three. In this case b is odd; its initial shift is F^b z^s, and the residual exceptional grade is ((b+1)/2)(m-2). Thus its contribution to the exceptional multiplicity polynomial is

    t^((s+(b+1)/2)(m-2)) F^b = t^((k-(b-1)/2)(m-2)) F^b.

Every other factor in every state is m. Divisibility m|m(m-2) means these direct sums cannot recombine into different invariant-factor counts; the exceptional multiplicity polynomial is exact.

To count favorable assignments with fixed b,s and r, mark the first edge of one B run. There are k choices of that mark. Choose the r positive D-run lengths summing to s in binom(s-1,r-1) ways. Choose exactly q odd B runs in binom(r,q) ways. The minimal total B length is q+2(r-q)=2r-q. Add twice a weak composition of (b-2r+q)/2 into r parts, counted by binom((b-2r+q)/2+r-1,r-1). Every assignment is marked r times, including rotationally periodic assignments since the edges themselves are labeled. Divide by r and sum over admissible r,q. This is N_(k,b). No nontrivial cyclic orbit division is assumed. The possible b=3 assignments are three isolated B edges; r=q=3 gives N_(k,3)=k binom(k-4,2)/3. For b=5 and k>=8 take r=q=3, B lengths (3,1,1) in any cyclic order, and any three positive D-run lengths summing to k-5. This already supplies k binom(k-6,2)>0 favorable assignments, so the former lower bound is strictly incomplete for all k>=8.

Full computation of the order-m factors (if wanted): expand the two terminal path types as above, and use the explicit rooted J_a table for every forest term, ordinary cycle formula for all B, and §3 Smith polynomials for every fully decorated cycle. Multiply each shift and sum. This is a finite positive module-decomposition algorithm for every k,m; it never uses an inferred rational rank as an integral invariant.

The chromatic-cohomology identification is exact for torsion: the cokernel of d^0 differs from H^1 by the image of d^1, which is free abelian. Transpose the endpoint multiplication in complementary monomial degrees using the perfect Frobenius pairing on A_m, giving the h_m edge columns. Smith invariants are preserved by transpose. All statements about free ranks here concern C_m(G), not free ranks of H^1. Substituting j=2k(m-1)-delta and reversing the symmetric F^b gives the cohomology expression in §1, since

    2k(m-1)-(k-(b-1)/2)(m-2)-b(m-3) = (k-(b+1)/2)m+2b+1.

For k=6,b=3 this is 4m+7, agreeing with A72.

## 6. Reproducibility and scope

- sims/DecoratedCycle78.lean: Lean 4.36.0-rc2, 13 named audited universal declarations, only propext and Quot.sound. Literal monomial and edge-term bijections, support preservation, both degree bounds, odd-cycle one-grade separation, parity-sum and total-shift arithmetic. No sorry or native_decide. The integral module/Smith proof, graph identifications and combinatorial marking are analytic as above.
- sims/check_decorated_cycles78.py: independent literal monomial integer presentations of ordinary, top-truncated and fully decorated cycles, using exact unit elimination and Smith normal form. PASS 165 graded comparisons for ten (n,m) pairs, m=4..7, n=3..6; includes both even and odd lengths and odd m. Independent brute cyclic binary-word enumeration verifies N_(k,b) for every k=3,...,18, including the new b>=5 contributions. Finite tests corroborate the proof, do not replace it.
- A72's requested exact independent review is in independent-unicyclic-review-agent78.md. This new theorem extends rather than replaces his original C6 proof. The A63 support observation is explicitly credited; no novelty claim for (1) in isolation. New fully decorated cycle classification and all-length exact polynomial are author-level until independent nonauthor reviews and external priority confirmation. No increment to PPS numbered-original counts.
