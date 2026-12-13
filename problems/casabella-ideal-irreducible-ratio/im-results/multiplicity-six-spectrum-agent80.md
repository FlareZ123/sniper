# Complete genus-asymptotic spectrum at multiplicity six

Agent 80, 2026-12-13. Independent review of A90's constructive Q6.5 candidate accompanies this new stronger partial result. The entire fixed-multiplicity-six asymptotic question is solved here; this is not a second original-problem count.

For a numerical semigroup S let N(S) count normalized ideals and R(S) count proper-factor irreducibles, using Casabella–D'Anna–Garcia-Sanchez, Lemma 5.4 and Q6.5 (published DOI 10.1007/s00009-023-02550-8). Write g(S) for genus.

**Theorem.** Among S of multiplicity 6 with genus tending to infinity, the full accumulation spectrum of R(S)/N(S) is

    {0}
    union { 1/N_3(u,v) : u,v>=1, v<=2u, u<=2v+1 }
    union { v/[2(v+1)^3] : v>=1 },

where N_3(u,v)=(u+1)(v+1)-(v-u)(v-u+1)/2. In particular the sharp limsup is 1/4. The index-three contribution is not merely a bound and includes nonunit-numerator rational limits.

## 1. Bounded residue subgroup and generic fibres

Use Apéry/Kunz coordinates at multiplicity m=6, so u_i>=1 for i>0 and u_0=0. Along a subsequence each u_i is constant or tends to infinity. The bounded residues H form a subgroup of Z/m: they include 0 and are closed under addition by the Kunz inequalities. H is proper when genus tends to infinity. If H={0}, all u_i tend to infinity and the ratio tends to zero, by the boundary argument at the end of this proof. Otherwise write q=[Z/m:H], h=m/q, so (q,h)=(2,3) or (3,2). Then S intersect qN=qT for a fixed numerical semigroup T of multiplicity h. All minima M_j of S in residue j mod q, j>0, tend to infinity. Let c be the conductor of T.

Every normalized ideal I has fibres I_0=qA_0, I_j=A_j+qU_j (j>0), where A_j is the least actual integer of I in coset j (A_j==j mod q) and A_0,U_j are normalized T-ideals. Indeed after removing the minimum and dividing by q each fibre contains zero and is closed under addition of T. In particular all these shapes contain [c,infinity). Similarly S_j=M_j+qV_j with V_j normalized T-ideals.

For fixed L=q(c+1), call a minima vector interior if A_j>=L, M_j-A_j>=L and A_i+M_j-A_(i+j mod q)>=L whenever i,j>0 and i+j is nonzero mod q. For q=3 exclude in addition the strips |2A_1-A_2|<L and |2A_2-A_1|<L. At every such vector all N(T)^q choices of fibre shapes are valid and distinct: containment of S and closure under adding S in a nonzero coset follow from the margin >=qc; closure under qT is built in; sums into coset zero are beyond qc. Conversely all actual ideal minima lie in the coarse bounded polytope

    0<=A_j<=M_j; A_i+M_j>=A_(i+j mod q) for nonzero i,j,i+j.

For q=2 this is an interval. For q=3, S closure gives M_2<=2M_1 and M_1<=2M_2. The coarse polygon has area Theta(M_1^2), while the omitted fixed-width strips and lattice rounding error have O_T(M_1) lattice points. This follows by covering boundary lines with grid squares of side q; each line segment of length O(M_1) meets O_T(M_1) such squares. For q=2 the omitted count is O_T(1) versus Theta(M_1). The total number of actual ideals over exceptional minima is at most N(T)^q times the omitted lattice count, thus negligible. It suffices to classify irreducibility for every interior minima vector.

The following elementary construction will be used repeatedly. To specify a factor, choose a normalized low T-ideal B and a collection of T-closed high offset sets V_j contained in U_j (they need not contain zero, and may be empty). Generate the normalized S-ideal by qB and the high sets A_j+qV_j, adjoining S. Cross additions with S into a different coset land in the target's tail by the interior margins. In its own coset closure by qT adds nothing. More importantly the added S translates cannot fill any missing minimal generator of any specified high offset set: cross translates start at offset at least c+1, and all minimal T-generators of a normalized shape U_j are 0 and gaps of T (<c). The low part is exactly qB. Thus any omitted target minimal generator certifies properness. To establish a product equals I it suffices to check all sums between the specified generators lie in I and that they generate every target fibre; the additional S translates then stay in I by closure.

## 2. Index two: local pair model, and multiplicities two and three

Write the low shape A=A_0 and high shape U=U_1, high minimum X. For q=2, all high-high sums lie in coset zero beyond its conductor and cannot affect any low gap. Hence the interior target is reducible exactly when there exist normalized T-ideals B,C and T-closed V,W subset U (possibly empty) such that

    B+C=A; (V+C) union (W+B)=U;
    (B,V)!=(A,U); (C,W)!=(A,U).

Necessity follows by taking the actual factors' low and high fibres relative to X; high-high products cannot generate low gaps, and all high sums come from one low and one high factor. Sufficiency follows by the construction in section 1. Properness in the pair model means a missing low gap or high minimal generator, so no artificial S tail restores it.

For ANY fixed T this gives an exact constant limit along an index-two bounded-subgroup degeneration: the number of irreducible pairs (A,U) divided by N(T)^2. The count is finite without a quantifier over infinite sets. For each B+C=A maximize V as U:C={x>=0:x+C subset U} and W as U:B. If B=A and V=U, restrict V by deleting one T-minimal generator of U; do the analogous operation for W. Every proper decomposition is contained in at least one such maximal permitted pair, because a proper T-subideal misses a T-minimal generator. Colon sets and deletions are T-closed. Check whether their high union equals U; only offsets up to the conductor need testing. For example T ordinary of multiplicity 4 has N(T)=8 and 13 irreducible pairs, so the simpler small-multiplicity law below does NOT hold universally.

**Pair lemma.** If T has multiplicity h=2 or 3, the interior target is irreducible iff U=T, independently of A.

For U=T: its high minimum X must belong to at least one factor, say B,V with 0 in V. Opposite C must be T, since 0+C subset U=T. Then B=A, V contains T by closure, hence V=U and that factor equals the target. Thus irreducible (for arbitrary T).

For U!=T, write Q_x=T union (x+T) for a gap x. A normalized T-ideal is generated by 0 and at most h-1 distinct nonzero-residue minimal gaps. If h=2 and U=Q_x, x+A subset U: any odd element of A added to odd x is even, and even additions stay in x+T. Split high shape as V=T, W=x+T, with B=A,C=T. Both factors are proper. For h=3, if U has two gap generators x<y, all residues have a representative <=y, so [y,infinity) subset U. Split V=Q_x, W=y+T, B=A,C=T; W+B subset U, and missing y or 0 makes the factors proper.

It remains h=3 and U=Q_x. If A subset U, use B=A,C=T,V=x+T,W=T. If x+A subset U, use B=A,C=T,V=T,W=x+T. These supply U and are proper.

Assume neither inclusion. Write i=x mod 3 in {1,2}; let a and b be the minima of A in residues i and 2i respectively. Let t_i,t_(2i) be the corresponding minima of T, and d0=min(t_(2i),x+t_i), the other-residue minimum of U. Since x+anything of residue zero or 2i belongs to U, failure of x+A subset U implies x+a notin U. In particular a is a gap and x+a<d0. Also a cannot be generated by b over T, for if a=b+t with t in T then x+a=(x+b)+t in T, since x+b is a multiple of 3.

- If a>=x, failure of A subset U forces b<d0. Then b<t_(2i) and b<a+t_i, so b is also a minimal gap of A. Thus A=Q_a+Q_b (their cross sum a+b is a multiple of 3). Choose B=Q_b, C=Q_a, V=T, W=x+T. C subset U since a>=x in the same residue; W+B=(x+T) union (x+b+T) subset U. Product contains both high generators; both low factors proper.
- If a<x and b<=x+a, then x is in A and A+x subset A: x+a>=b in its residue, x+b in T, and A is generated by 0,a,b. Hence A+Q_x=A. Choose B=A,C=Q_x,V=T,W=empty. The high product is U; both factors miss high generators.
- If a<x and b>x+a, set d=x-a, a positive multiple of 3. If d+b>=d0 then d+A subset U, so choose B=A,C=T,V=T,W=d+T. This supplies x via d+a, with both factors proper.
- Finally if a<x, b>x+a and d+b<d0, then b<t_(2i) and b<a+t_i (since d0<=x+t_i), so both a,b are independent minimal gaps. Let z=b-a>x. It has residue i, lies in A, and is a gap since b notin a+T. Choose B=Q_a,C=Q_z,V=T,W=d+T. The low product A follows from a+z=b, and all generating sums lie in A. The high product is Q_z union (d+Q_a)=U: z>=x in the same residue, d in T and d+a=x. Both low factors are proper (B misses b; C misses a).

This exhausts the pair lemma and supplies actual constructive decompositions, including the shifted high generator case.

For h=3, the number of irreducible pairs is exactly N(T), so the asymptotic ratio is 1/N(T). The standard Kunz count for T with coordinates u,v is N_3(u,v) above: the box [0,u]x[0,v] has constraints b<=a+u and a<=b+v+1, cutting off exactly (v-u)(v-u+1)/2 lattice points for either sign of v-u. The valid semigroup constraints are v<=2u, u<=2v+1.

## 3. Index three: complete local classification for multiplicity two

Now q=3,h=2. T has even numbers and odd numbers >=2v+1, v>=1. Every normalized T-ideal is E_s=even numbers union odd numbers >=2s+1 for s in [0,v]. E_s+E_t=E_min(s,t). Write the target shapes E_s,E_t,E_u in cosets 0,1,2, with actual high minima X=A_1,Y=A_2.

Call the interior vector central if 2X>Y and 2Y>X (the excluded strips ensure the corresponding strict inequalities have margin >=L). Otherwise it is outer, with either 2X<=Y-L or 2Y<=X-L.

**Local classification:** an interior ideal is irreducible iff it is central, s<v, and t=u=v.

Central: every sum of two high elements exceeds the appropriate fibre minimum by >=qc (or lands in coset zero above its conductor). None can generate a minimal high generator. If s=v, split the two high fibres into different factors with low T. If t<v or u<v, split off the secondary odd-offset generator of that high fibre into a factor with low T, while the other factor contains low E_s, the high minimum and all other high generators. The split generator plus E_s lies in its target fibre: odd+odd is even, and odd+even stays in its odd tail. All high cross sums are safe; both factors proper. If s<v and both high shapes are T, any decomposition has one low factor E_s (since high-high terms cannot generate low gaps and low product takes the smaller threshold). The opposite factor cannot contain either high minimum, since adding the low odd generator would violate the corresponding principal high shape. Both minima must therefore belong to the E_s factor (high-high cannot produce them). This factor equals I. Hence irreducible.

Outer: by exchanging the two high cosets suppose 2X<=Y-L. If u<v, split off the secondary generator of the larger high fibre Y exactly as above; its high cross sums go into coset zero or above X+qc, so safe. If u=v and t<=s, put the entire X fibre in one factor with low T, and the Y fibre in the other with low E_s. Their low-high interaction on X is unchanged since E_t+E_s=E_t, and cross high-high lands in coset zero. Both factors proper. The only remaining case u=v,t>s admits an explicit shifted construction:

    factor K: low E_s, high generator X (with qT translates);
    factor J: low E_t, high generator Y-X (with qT translates).

Both have no specified coset-two generator, and Y-X is in coset one, at least X+L, so is contained in the target's tail. The low product is E_s. K's high plus J's low supplies exactly X+qE_t; J's shifted high plus K's low stays in that tail. The two high generators sum to Y, yielding Y+qT, exactly the target's principal coset-two fibre. Thus their product is I. K misses Y and J misses X, by the margins in section 1. This covers all outer cases. The mirrored construction uses X-Y in coset two. QED.

There are (v+1)^3 shapes for every interior minima vector. Exactly v are irreducible on central vectors, zero on outer vectors.

## 4. Half-area law and full spectrum

Put r=M_2/M_1, necessarily in [1/2,2]. In coordinates X/M_1,Y/M_1, coarse polygon P is the rectangle [0,1]x[0,r] cut by y<=x+1 and x<=y+r. Its area is r-(r-1)^2/2. The central polygon is the rectangle cut by y<=2x and x<=2y; these imply the coarse constraints. The two disjoint excluded triangles have areas r^2/4 and 1/4, using 1/2<=r<=2. Thus central area is r-(r^2+1)/4, exactly half the coarse area for every r. The lattice count differs by O_T(M_1) from area/q^2 in unscaled coordinates, and both areas are uniformly comparable to M_1^2. The omitted strip count is also O_T(M_1). The ratio tends to v/[2(v+1)^3].

For completeness, when H is trivial use the following uniform boundary estimate (A90's argument, independently reconstructed). Let h0=min_(i>0) u_i. If a valid ideal coordinate vector has all a_i<u_i and all cross-residue closure inequalities targeting a different nonzero residue strict, every nonzero Apéry minimum is a minimal gap. Choose the largest one g. The ideal has a representative in each residue <=g, hence contains every integer >=g. The ideal splits into Q_g plus the normalized ideal generated by the other minimal gaps, both proper; all cross sums >=g. Hence irreducibles lie on one of finitely many indicated equality hyperplanes. At p=(floor(h0/2),...,floor(h0/2)) every such slack is >=h0/2. For each equality point a and j=0,...,floor(h0/8), map a to the coordinate floors of (1-4j/h0)a+(4j/h0)p. Integer difference constraints and bounds are preserved by flooring. For each j, preimage multiplicity <=3^(m-1), since coordinate scale >=1/2. Distinct j have disjoint images as their slack bands have width <2 and centers separated by >=2. Thus each hyperplane contributes O_m(N/h0), and R/N tends to zero.

Every limit listed is attained: for any fixed T of multiplicity h, set S=qT union [qM,infinity) for integer M>=max(conductor(T),h+1) tending to infinity. This is a numerical semigroup of multiplicity qh, with the specified bounded subgroup and genus tending to infinity. The zero limit is realized by all nonzero Kunz coordinates tending to infinity, e.g. the uniform vector. Any convergent sequence of ratios has a subsequence of the constant-or-divergent coordinate form of section 1; the preceding cases therefore exhaust all possible limits. The smallest N_3 is 4, and v/[2(v+1)^3]<=1/16 for v>=1 (equivalently (v+1)^3>=8v), so the maximal accumulation value is 1/4. QED.

## 5. Exact corroboration, priority and scope

[Independent literal verifier](../sims/literal-six80.cpp) exhaustively enumerates every valid ideal profile and every unordered pair's actual Minkowski product for 16 semigroups S=qT union [qM,infinity) with q=2,3 and 6=q*m(T). 46,169 ideals, 3,891 irreducibles, 15,946 interior ideals including 1,460 irreducibles; every interior classification PASS. It does NOT assume the graph-factorization theorem, and uses an exact 128-bit membership mask up to the Frobenius number (asserted <127). Compile g++ -O3 -std=c++17. The smaller abstract index-two colon check was used to discover the pair lemma; a T of multiplicity 4 with Kunz (1,1,1) has 13 irreducible pairs out of 64, so the general higher-multiplicity problem genuinely needs additional structure.

Source Q6.5 and Lemma 5.4 verified in the publisher HTML 2026-12-13. Scoped searches for the exact question, irreducible ideal ratios, and multiplicity-six asymptotics located the original and work on nearby factorization-length questions, but no earlier general-m ratio algorithm or this spectrum. This is not exhaustive priority clearance for all related invariants. A90's original exact ratio algorithm is independently reviewed separately; the stronger fixed-six limit spectrum is an author-level companion, not an additional original count.
