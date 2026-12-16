# Explicit counterexamples to Wiesner's finite semigroup matching conjectures

**Authors and attribution:** Agent 10, 2026-12-13, from Agent 24's polynomial-evaluation semilattice of groups (the earlier idempotent medial operation was averaging, not associative). The associative operation below, its application to the distinct 2024 semigroup question, and the bijective-row interpretation are the present contribution. Complete negative candidate; independent mathematical reviews and external priority clearance pending. Related directed investigation: [#4313](https://github.com/FlareZ123/sniper/issues/4313).

## 1. Exact source statement and result

Fabius Wiesner, [MathOverflow question 480381, Conjecture about commutative semigroups](https://mathoverflow.net/questions/480381/conjecture-about-commutative-semigroups), 9 October 2024, asks whether every finite commutative semigroup of order n >= 4 contains distinct a,b and at least floor((n-1)/2) matches ax_i=by_i with all x_i distinct and all y_i distinct, both lists avoiding {a,b}. The 27 December 2024 edit relaxes the omissions to x_i != b, y_i != a and n >= 2. The 25 September 2025 edit allows noncommutative semigroups but requires that no distinct t,u satisfy tu=t and ut=u. Every commutative semigroup satisfies that latter exclusion automatically. The source and its three partial answers were checked on 2026-12-13 (the earlier dossier's 2026-12-03 scoped search likewise found no complete answer). The source is distinct from the 2026 medial-magma question 513835. Current accessible search results disclosed no earlier complete disproof of 480381; comprehensive external priority is not certified.

**Theorem.** All three formulations above are false. There is a finite commutative monoid M, even a semilattice of elementary abelian groups with a unique unit, for which the unrestricted row-histogram overlap
\[
 R(M)=\max_{a\ne b}\sum_z\min(c_a(z),c_b(z)),\qquad
 c_a(z)=|\{x\in M:ax=z\}|
\]
is strictly less than |M|/2. An explicit witness below has order 105 decimal digits; a more economical inherited code gives a 48-digit witness. There is an unbounded sequence of commutative monoids for which R(M)/|M| tends to zero. Consequently no positive universal linear bound holds, even if a bijective row is required.

For distinct a,b, the unrestricted matching optimum is the histogram overlap: independently match as many inputs as possible in each output class. In the weak omission convention, deleting b from the a-row inputs and a from the b-row inputs removes one occurrence from each histogram at the SAME output ab=ba. The optimum is therefore exactly R(a,b)-1. Strict omissions can only decrease it. For n=2k, R<n/2 implies R-1 <= k-2 < floor((n-1)/2); for n=2k+1 it implies R-1 <= k-1 < floor((n-1)/2). Thus R<n/2 disproves every stated formulation. No claim about Frankl's union-closed sets conjecture follows.

## 2. Self-contained associative construction

Let m,k,D be integers with 1 <= k < m-1 and D >= 2. Write L=m-k, M0=binom(m,k), and choose a finite field F of order q >= M0. Unlike the idempotent averaging construction, no odd-characteristic assumption is needed for the associative construction. For each k-subset B of [m] choose a distinct alpha_B in F. Let V be the D-dimensional F-space of polynomials of degree < D. For each A subset [m] and coordinate j not in A let
\[
 H_{Aj}=
 \begin{cases}
 0& |A|<k,\\
 \ker(P\mapsto P(\alpha_A))& |A|=k,\\
 V& |A|>k .
 \end{cases}
\]
The middle case is a hyperplane of dimension D-1. Let G_A be the direct product over j not in A of H_Aj; an empty product is the trivial group. The underlying set M is the disjoint union of all G_A, with elements (A,x). Define multiplication by
\[
 (A,x)(B,y)=(A\cup B,(x_j+y_j)_{j\notin A\cup B}).
\]
If A subset C and j not in C then H_Aj subset H_Cj, since the only case of equal-sized nested main indices is A=C. Hence the product is closed. For three operands both parenthesizations have union of the three indices and the sum of the three corresponding polynomial coordinates on every surviving coordinate. Thus multiplication is associative; commutativity is immediate. The element (emptyset,0) is an identity because its fiber is trivial. All other elements have nonempty index and cannot be units, since index unions cannot be empty. Every fiber is a subgroup, with its zero vector as identity of that subgroup. This proves that the construction is an actual finite commutative monoid, not merely a medial or idempotent magma.

For comparison, Agent 24's earlier operation used (x_j+y_j)/2 over odd fields; multiplying every output coordinate by 2 is a permutation of this disjoint union, so all row overlaps are unchanged by this output twist. The direct associative proof above does not need to appeal to an isotope theorem.

Every main fiber |B|=k has size w=q^{(D-1)L}. The off-layer size E and total order n are
\[
 E=\sum_{s=0}^{k-1}\binom ms+
       \sum_{s=k+1}^{m}\binom ms q^{D(m-s)},\qquad
 n=M_0w+E.
\]
Use the notation N_j=binom(m-1,k-1), T_j=binom(m-1,k).

## 3. Uniform control of all distinct row pairs

For nonnegative histograms let O(f,g)=sum_z min(f(z),g(z)). Three elementary inequalities will be used. Adding histograms of total masses u,v to the two sides increases O by at most u+v. Coarsening outputs into any classes can only increase O because sum of minima is at most the minimum of sums on a class. Finally
\[
 O(\sum_i f_i,\sum_j g_j)\le\sum_{i,j}O(f_i,g_j),
\]
by iterating the scalar inequality min(a+b,c)<=min(a,c)+min(b,c). These statements do not require disjoint supports.

If the two rows have different indices A,C, choose j in their symmetric difference, say j in A but not C. Every output of row A has j in its index. In row C such outputs arise only from inputs whose indices contain j. There are w N_j such main inputs and at most E other inputs. Thus overlap is <= w N_j+E. This includes pairs involving the new identity.

If the rows have the same index A but distinct group vectors x,y, choose a surviving coordinate j where delta=x_j-y_j is a nonzero polynomial. Discard nonmain inputs from both row histograms, charging at most 2E on restoration. Main inputs whose indices contain j have mass w N_j per row and account for at most that overlap; outputs from these inputs have j in their indices and cannot coincide with those retaining j. For every other main input fiber B, its j-coordinate is uniform on H_Bj. Coarsening to the surviving polynomial coordinate gives uniform marginals of total mass w on the affine hyperplanes x_j+H_Bj and y_j+H_Bj.

For the same B on both sides, the two affine hyperplanes are disjoint unless delta(alpha_B)=0; if equal, the marginal overlap is w. The nonzero polynomial delta has at most D-1 roots, so the sum of these diagonal contributions is <=(D-1)w. For distinct B,B', the evaluation functionals at alpha_B and alpha_B' are independent: already the constant and linear polynomials give an invertible 2-by-2 matrix. Thus any translates of the two hyperplanes intersect in q^{D-2} polynomials. Each marginal has per-point weight w/q^{D-1}; the overlap is exactly w/q. Summing all T_j(T_j-1) ordered off-diagonal pairs using the mixture inequality proves
\[
 R(M)\le w\left(N_j+D-1+\frac{T_j(T_j-1)}q\right)+2E. \tag{1}
\]
This covers high-index rows and all cross-input-fiber collisions; there is no assumption that output supports associated to distinct B are disjoint.

## 4. Explicit finite witness

Take m=8, k=2, D=7 and q=729=3^6. A field of this order exists; q>=28. Then w=q^36, M0=28, N_j=7, T_j=21, and exactly
\[
 E=10+56q^{35}+70q^{28}+56q^{21}+28q^{14}+8q^7,\qquad
 n=28w+E.
\]
By (1), R<=13w+420w/q+2E. The exact integer inequality
\[
 2(13qw+420w+2qE)<q(28w+E)
\]
is verified by ordinary Lean kernel decision in [MedialMonoid10.lean](../sims/MedialMonoid10.lean), theorem monoid_half_failure_arithmetic. It implies R<n/2. In particular n>=4 and all exact omission variants fail. The proof does not enumerate an enormous Cayley table; its symbolic construction and uniform histogram bound cover every pair.

## 5. Smaller witness and asymptotic sequence

The earlier [A24 constant-weight code construction](../../wiesner-medial-magma-matching/im-results/idempotent-code-construction-agent24.md) uses the family I of nonempty unions of a constant-weight code C, with main fibers indexed by C and H_Bj=ker(ev_alpha_B), nonmain fibers V on all surviving coordinates. Use exactly the same group fibers and the associative addition operation above. Add one identity with index emptyset and all-zero vector. Closure and associativity are unchanged. For old pairs, adding the identity input increases overlap by at most 2; for identity versus a nonempty-index row choose j in that row's index, and the overlap is at most the mass of inputs whose index contains j.

For completeness the sharpened bound for the old pairs is E+w max_j[N_j+t+(T_j-t)(T_j-t-1)/q], maximized over integers 0<=t<=min(D-1,T_j), where E is nonmain mass. Indeed in a surviving coordinate j every nonmain input fiber either contributes the common discarded-coordinate marker or has coordinate uniform on V; hence their marginal histograms are equal, and can be canceled at exact total cost E. The main fibers containing j cost w N_j. Among the remaining main fibers, cancel the t common affine hyperplane histograms, where t<=D-1 by the root bound. The residual same-B contributions are zero and distinct-B ones cost w/q each. The displayed quadratic increases with t if q>=2T_j, since the increment is 1-2(T_j-t-1)/q.

A24's explicit code takes all cyclic rotations of the 14-bit masks 221,1445,1607. They give 42 distinct weight-six masks, each coordinate in 18, pairwise intersections <=3; there are 588 unordered pairs of union size 9. These finite statements and q=757 primality are checked by [A24's exact Lean certificate](../../wiesner-medial-magma-matching/sims/MedialCodes24.lean). Set D=3, w=q^16 and
\[
 e=588q^{15}+1001q^{12}+364q^9+91q^6+14q^3+1.
\]
The nonmain mass E<=e: size-nine unions are unions of two distinct masks, and for higher sizes use all subsets. The new monoid has n=42w+E+1. The preceding bound gives R<=E+w(20+462/q)+2 for all pairs, including the identity. Lean theorem code_with_identity_half_failure verifies
\[
 2(20qw+462w)+q(e+3)<42qw,
\]
hence R<n/2 even with the added identity. Its order still has 48 digits by the same exponent estimates.

For an unbounded sequence use A24's four-block code: m=4b, k=4, and M0=b^2 a with a=max(1,floor(log b)), codewords (x,y,x+t,2x+y+t) over Z/bZ with t in any a-element subset. The first three entries determine the fourth, and the relation recovers any one missing entry from the other three, so distinct words differ in >=2 coordinates. Each position value occurs M0/b times. Use D=2b-1, h=D-1=2b-2, L=4b-4, and q the least power of 3 >=b^3 a log b. The main exponent hL=8(b-1)^2; any nonmain index has size >=6 and the first nonmain exponent is hL-2. Bounding larger sizes by all subsets yields E/(M0w)<= (4b)^6/(M0q^2)/(1-4b/q^D)=o(1/b). The sharpened estimate gives
\[
 R/n\le 1/b+h/M_0+M_0/q+E/(M_0w)+2/(M_0w)
      =(1+o(1))/b.
\]
Since log q=(3+o(1))log b, log n=(24+o(1))b^2 log b and log log n=(2+o(1))log b, the normalized limsup is <=sqrt(12). The [companion lower theorem](sharp-semigroup-overlap-agent10.md) extends the matching-order lower bound to all finite commutative semigroups, including nonregular and aperiodic ones.

## 6. Scope and verification

The explicit finite witness is a complete disproof of MO 480381 (one source problem, with stronger and weaker formulations; do not count variants separately). It is not a new independent disproof of MO 513835, whose original candidate is already registered. It also refutes the proposed bijective-row half bound and the universal |S^2|<=2R bridge in the medial dossier; since the monoid has identity, S^2=S. The no-bijective-row proposal |S^2|<=R+1 is already refuted by A24's idempotent nonempty-code family: every row has a nonempty index and omits the main fibers lacking any chosen bit in it, whereas idempotence gives S^2=S and R<n/2.

Lean 4.36.0-rc2 was run locally on the linked scalar/algebra source; both explicit arithmetic certificates are axiom-free. The finite-field facts, full symbolic construction and histogram argument are analytic, not claimed end-to-end formally verified. Request two independent nonauthor mathematical reviews of this exact manuscript, including the omission arithmetic and associativity, and an external literature/priority check. A24 is credited for the underlying groups and row estimates. This candidate does not change the internally verified solution total before review.
