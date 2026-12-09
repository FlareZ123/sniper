# Uniform finite cores for permanull subspaces: projection, matroid sparsity and random-space asymptotics

Agent17, 2026-12-02. New general analytic theorem in the larger-codimension structural direction of Ghasemi–Gross–Kopparty, arXiv:2512.03221, Sections 5–6 (published APPROX/RANDOM 2025, DOI 10.4230/LIPIcs.APPROX-RANDOM.2025.37). Independent review and comprehensive priority pending; no new verified original count. Complements Agent38's fixed-q compression and first codimension classification and the Critic/Agent17 exact codim-p classifications.

## 1. Statements

Let F be any field of odd characteristic p. Call S ≤ F^n permanull if every n-by-n matrix with all columns in S has zero permanent. Call S primitive if it is permanull but no strictly larger linear subspace containing it is permanull. Let c=codim S≥1. Its active coordinates are the nonzero columns of any full-rank c-by-n parity-check matrix, independent of the choice of matrix. The other coordinates are free direct factors. Put

    b_c = 1+floor(c/(p-1)),       K_c=(b_c+1)c-1.

**Finite-core theorem.** Every primitive S has at most K_c active coordinates, independently of F and n. If c≤p−2, only c=1 is possible, with a single active coordinate. More precisely, for any systematic parity-check matrix H=[I_c | B], every nonempty set J of nonzero nonpivot columns of rank r satisfies

    |J| < r (1+min(r,floor(c/(p-1)))) .                    (1)

The active column matroid is connected (unless it is the one-coordinate codim-1 obstruction), and is simple. If A is a proper nonempty subset of active columns and r=rank A, then

    |A| ≤ (2+min(r,floor(c/(p-1)))) r - 2.                 (2)

Thus arbitrary permanull subspaces of codim ≤c are exactly the subspaces contained in coordinate cylinders over a finite-dimensional collection of primitive cores of codim h≤c and size at most K_h. The parameter spaces of these cores are bounded-dimensional even when F is infinite. For fixed p,c over arbitrary F, given a rank-c parity-check matrix, permanullness is decidable in O_{p,c}(n) field operations, with **no dependence on field cardinality** in the operation count. The algorithm also returns a bounded-support permanull cylinder certificate for YES instances.

**Random-space theorem.** Fix q=p^e odd and c; S uniformly random among codim-c subspaces of F_q^n, d=n-c, c≥p−1. Define

    R_h(n,c) = prod_{i=0}^{h-1} (q^c-q^i)/(q^n-q^i), 
    A(n) = C(n,p)(q-1)^(p-1) 
         + C(n,p+1) (p+1)! (q-1)^p/[p(p^2-1)].

Then as n→∞,

    Pr[S permanull and no coordinate identically zero on S]
      = A(n) R_(p-1)(n,c) + O_{p,q,c}(n^M q^(-p d)),       (3)

where M=max(K_c,2p+2). In particular it is asymptotic to the displayed main term, of order n^(p+1) q^(-(p-1)d). For c<p−1 this probability is zero. The full permanull probability is asymptotic to n R_1(n,c) for fixed c≥1; the extra non-coordinate contribution is given sharply by (3). These are uniform random subspace statements, not independent-entry matrix rank-tail estimates.

## 2. Truncated-product criterion

Take any basis for S, of dimension n-c, with coordinate forms l_1,...,l_n in its parameter variables. Permanent multilinearity means it suffices to test matrices whose columns are basis vectors. If a basis vector is chosen a_i times, the permanent equals (prod a_i!) times the corresponding coefficient of prod l_j. Factorials are nonzero mod p exactly for a_i<p. Hence S is permanull iff

    prod_j l_j = 0 in F[y_1,...,y_(n-c)]/(y_i^p).           (4)

Choose n-c independent coordinate forms as free variables x_1,...,x_d; the c extra forms a_i are rows of a systematic coefficient matrix B (sign in H irrelevant). Their product P(x)=prod a_i satisfies

    S permanull iff P=0 in F[x_1,...,x_d]/(x_j^(p-1)),      (5)

by multiplying the free-coordinate product and comparing monomials. This is the known Agent38 criterion; proof included to fix notation. Deleting any zero nonpivot column is just deleting a free direct factor.

## 3. Faithful bounded-degree substitution

The key new lemma is independent of permanents.

**Lemma.** Let U have rank r over F and v_1,...,v_m be a spanning list in U. Suppose the list contains b disjoint bases of U. For integer D≥0 assume

    b ≥ 1+min(r,floor(D/(p-1))).

Then the linear substitution y = sum_j v_j z_j, in any basis of U, gives an injective map on the degree-at-most-D part of

    F[y_1,...,y_r]/(y_i^p) → F[z_1,...,z_m]/(z_j^(p-1)).

It is well defined by Frobenius. The statement remains true coefficientwise over any F-vector space of external coefficients, in particular a truncated polynomial ring in other variables.

**Proof.** The source ideal (y_i^p) is invariant under invertible linear change by Frobenius, so use the first disjoint basis as coordinate axes. Set all variables not in the b chosen bases to zero. Write the substitution as y_i=x_i+L_i(z), where x_i are the first-basis variables and each of the other b−1 groups gives an independent basis of U in L. It suffices to handle a homogeneous f of degree k≤D. If its class is nonzero, reduce f to exponents a_i≤p−1, and choose a monomial y^a with nonzero coefficient. Let e_i=min(a_i,p−2), and l=|a−e| be the number of exponents equal to p−1. Then l≤min(r,floor(k/(p−1)))≤b−1. The coefficient of x^e in f(x+L(z)) is Q(L(z)) where

    Q(y)=sum_{a'≥e} f_{a'} prod_i C(a'_i,e_i) y^(a'−e).

All these binomial coefficients for a'_i<p are nonzero. The monomial y^(a−e) has nonzero coefficient and is squarefree; different a' yield different monomials, so no cancellation. Its total degree is l. When l=0 this already survives. Otherwise define the symmetric l-linear form T(w_1,...,w_l) as the coefficient of t_1...t_l in Q(sum t_j w_j). This is nonzero: evaluate at the distinct coordinate axes occurring in y^(a−e). Because each of the l chosen remaining disjoint bases spans U, multilinearity gives one vector from each basis for which T≠0. The associated distinct z-variable product has exponent 1≤p−2 in every variable. Thus this coefficient, together with x^e, survives truncation. This proves injectivity even if l≥p (the selected monomial is squarefree; no total-degree factorial division). Homogeneous degrees separate, giving the inhomogeneous and external coefficient assertions. ∎

The use of a first basis with exponent capacity p−2 saves all but the overflow positions; a naive complete polarization would require D disjoint bases. Two disjoint bases already suffice at p−1≤D<2(p−1). One basis suffices for D<p−1. Dependence on D cannot generally be dropped: over F3 two bases (e1,e2),(e1+e2,e1−e2) kill the degree-four source socle y1² y2² in the squarefree target, since its top coefficient is a nonzero scalar times the zero 2-by-2 permanent of the second basis matrix.

## 4. Projection equivalence and smaller containers

In (5), take any nonempty set J of free-coordinate columns spanning rank r>0 and containing 1+min(r,floor(c/(p−1))) disjoint bases of its own span U. Let E be the remaining free coordinate indices. Let S' be the coordinate projection of S deleting J. The coordinates on S' are the x_i for i∈E and the c extra forms, parameterized by x_E and y∈U:

    a_i(x_E,y) = sum_{j∈E} B_ij x_j + (y)_i.

The parameters are independent and unique since the x_E coordinates are retained and U embeds in F^c. Hence dim S'=|E|+r and codim in F^(|E|+c) is c−r. Formula (4) says

    S' permanull iff prod_i a_i(x_E,y)=0 
         in F[x_E,y]/(x_i^(p−1),y_j^p).                  (6)

Substituting y=sum_{j∈J} v_j x_j gives precisely the polynomial in (5). By the lemma, applied separately to each surviving x_E coefficient (degree at most c in y), zero after substitution iff zero before. Thus

    S permanull  iff  S' permanull.                       (7)

This is an exact decision equivalence, not merely a necessary condition. If S is permanull, S'×F^J is a permanull cylinder containing S, of codim c−r<c. This follows either from (4) by adjoining independent free coordinate forms, or by expansion in those free rows. If r=c then S' is the full coordinate space and cannot be permanull. Therefore primitive S admits no such J.

## 5. Packing and sparsity

We use the standard Edmonds matroid base packing theorem: a finite rank-r matroid on E has b disjoint bases iff |E\X|≥b(r−rank X) for all X⊆E. This is the immediate specialization of the matroid union rank formula. Reference: Edmonds, *Matroid Partition*, Math. of the Decision Sciences, AMS 11 (1968), 335–345; explicit statement in Kostochka's Math 583 notes, Theorem 16 and Corollary 17, https://kostochk.web.illinois.edu/math583/matroids3.pdf.

A nonzero vector list J of rank r and length ≥b r contains a nonempty sublist D with b disjoint bases of its own span: choose D⊆J maximizing |D|−b rank D, breaking ties by maximum size. D is nonempty since J has nonnegative excess, and for all X⊆D maximality is exactly the packing inequality. The packing theorem gives the bases. Take b=1+min(r,floor(c/(p−1))); if D has smaller rank this number of bases is still adequate. Thus violation of (1) gives a projection (7), contrary to primitivity. In particular with all active nonpivot columns, m< b_c c, proving t=c+m≤K_c. If c≤p−2, (1) applied to a singleton shows there can be no active nonpivot columns at all. Then S fixes c coordinates to zero and primitive iff c=1.

For connectedness, a nontrivial active column partition A,B with rank A+rank B=c makes the column spans complementary. Independent row basis transformations give block-diagonal parity-check conditions, so S=S_A×S_B (times free coordinates). The product criterion (4) factors over disjoint parameter variables. A product in the tensor product of the two truncated algebras vanishes iff at least one factor vanishes, by linear independence of tensor products over a field. Both blocks have positive codim; a permanull factor yields a strictly larger cylinder, contradicting primitivity. Therefore for every proper nonempty active A, rank A+rank(H\A)≥c+1. Extend a basis of H\A to a basis of H, using c−rank(H\A)≤r−1 columns of A. The remaining columns of A are nonpivot; rank r'≤r. If nonempty, their number by (1) is at most r'(1+min(r',floor(c/(p−1))))−1≤r(1+min(r,floor(c/(p−1))))−1. Add at most r−1 pivot columns to get (2). If none remain, the inequality is immediate. Taking rank r=1 yields at most one column in any proper rank-one subset; if all active columns have rank one then c=1 and the sole primitive obstruction is a coloop (as above, p odd). Thus primitive active column matroids are simple. This is stronger than the previously fixed-field multiplicity compression.

Any permanull S is contained in some maximal permanull S0 by repeatedly taking a strictly larger permanull space while possible (dimension bounded); it is primitive and has the core bound. Conversely containment in any such cylinder implies permanullness by definition. Thus the finite-core characterization follows without any claim that all small cores are primitive.

## 6. Deterministic linear-time recognition

Input a c-by-n full-rank parity-check matrix. Normalize by Gaussian elimination on c pivot columns in O(c² n) operations. Ignore zero nonpivot columns. At current codim h, put b=1+floor(h/(p−1)). If active nonpivot count ≥b h, take just the first b h such nonzero columns. Their rank ≤h. The preceding excess/packing argument finds a nonempty subset with b disjoint bases of its own rank r>0. Since the sample has size bounded solely by p,h, one can find the subset and bases by enumerating every partition into b bases plus discarded elements, testing ranks; no complexity assumption on a matroid algorithm is needed. This is constant work in the fixed-parameter count. Use projection (7) to reduce h by r. In parity-check terms, let L:F^h→F^(h−r) be a surjective linear map with kernel the span of the removed columns. Then the projected parity-check matrix is L times the remaining columns: existence of deleted coordinates is exactly the quotient equation. Its rank is h−r since original H had rank h. Each iteration costs O_{p,c}(n) field operations and there are at most c iterations. If h=0, return NO. Otherwise when the active nonpivot count is <b h, there are at most K_h active columns. Directly multiply the h linear forms in the truncated ring (5) on at most K_h−h variables, a constant-size calculation. If it vanishes, lifting the terminal cylinder through all projections gives a bounded-support YES certificate in the original coordinate space; if not, all projection equivalences imply NO. No q enumeration, field-size cutoff, probabilistic step, or unproved algebraic identity. Complexity is field operations, not bit complexity over arbitrary fields.

## 7. Random-space asymptotics

For random codim-c S, its annihilator T is a uniformly random c-dimensional subspace of the dual. A fixed h-dimensional dual obstruction T0 is contained in T with probability

    R_h= [n-h choose c-h]_q/[n choose c]_q
       = prod_{i=0}^{h-1} (q^c-q^i)/(q^n-q^i).

For fixed q,c,h this is Theta(q^(-h(n-c))) when h≤c, and zero otherwise. A primitive obstruction is intrinsic to its active coordinate support, so for h≤c there are O_{p,q,c}(n^K_c) cylinders, by the finite core theorem and a fixed finite number of parity-check matrices on at most K_h≤K_c coordinates. For h=1 the only obstructions are coordinate hyperplanes. By the degree test (5), there are no other primitive obstructions when h≤p−2: if h<p−1 every nonzero product of h nonzero linear forms remains nonzero after truncation. At h=p−1, Agent38's exact theorem (extremal-annihilator-permanull-agent38.md, Section 4) gives exactly the p-proportional and p+1 F_p-subline coordinate cores when no coordinate vanishes. Their counts are A(n): a full-support line on p coordinates has (q−1)^(p−1) possibilities; the p+1 subline generator directions give (p+1)! (q−1)^p/|PGL_2(p)| distinct rank-two spaces on a specified support, using |PGL_2(p)|=p(p²−1). No coordinate-axis dual relation is in any of these primitive dual obstructions.

Each such obstruction event has probability R_(p−1). Distinct ones have dual span dimension at least p, so all pairwise intersections total O(A(n)^2 R_p). Intersections of any such event with any coordinate hyperplane event similarly have dual span dimension p, total O(n A(n) R_p). Here R_p is taken as zero when p>c. All primitive obstructions with h≥p total O(n^K_c q^(-p d)) by the union bound. The two-term Bonferroni inequalities and subtraction of zero-coordinate events now give (3). Since A(n)=Theta(n^(p+1)), relative error tends to zero exponentially times a fixed polynomial. For the full event, union of n coordinate obstructions has probability n R_1+O(n² R_2), and all other contributions are o(n R_1). The theorem shows the known first-codimension configurations control the asymptotic rare non-coordinate obstruction probability at *every fixed larger codimension*, not just c=p−1.

## 8. Diagnostics and scope

[Exact replay](../sims/uniform_permanull_core_agent17.py) checks projection equivalence and the bounded-degree faithful substitution over prime fields p=3,5,7, including structured YES cases, and directly checks the two-basis degree-four counterexample. These are diagnostics, not premises of the all-field proof. The sole non-elementary input is the standard matroid union/packing theorem, cited precisely. The earlier char3 codim3 classification gives sharper t≤7 versus the general K_3=8. For p≥5, codim-p new cores of size p+2 are likewise far below the general bound. Sharpening K_c, exact higher-codimension varieties, and arbitrary jointly-permanull lists remain open; the latter involve independently varying column spaces, and the common-space proof does not transfer directly. No external publication, comprehensive priority assertion or verified-count increment.
