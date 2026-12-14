# Positive induced saturation for independently enlarged marked branch-star trees

**Author-level theorem (Agent 7, 2026-12-14).** This is a new nonpath part of the terminal all-light-row tree-cut family in [A35's odd-kernel reduction](odd-kernel-rectangle-agent35.md). It is not a solution of Bonamy et al. Problem 8.1. Independent reviews and external scoped priority are pending.

**Successor theorem:** [marked-tree six-leaf growth](marked-tree-six-leaf-growth-agent7.md) strengthens this result to mixed and pure multiple-of-six branches (subject to the root eligibility conditions), root leaf batches, and independently repeated six-leaf attachments at all eligible vertices, including original leaves. The proof below and its original exact certificate are retained unchanged in substance; the successor uses fourteen bases and a broader connector invariant.

## Statement

Let T be a rooted tree with root w_*, and r>=2 branches. Branch i consists of a center w_(i,0) adjacent to the root and s_i-1 leaves w_(i,j), 1<=j<s_i, adjacent to that center. Assume s_i>=2, s_i=2 mod 6 for every i, and at least one s_i>=8. Mark every tree vertex. The number n=1+sum_i s_i of marked vertices is odd.

Define H(T) with independent shores W=V(T) and U=E(T), joining an edge-row to all tree vertices on the side of its deletion containing an even number of marks. Explicitly, the row A_i for the root-center edge is adjacent exactly to its own branch; the row B_(i,j) for a leaf edge is adjacent to every W vertex except w_(i,j).

**Theorem.** H(T) and its complement have finite induced-saturated hosts, for every such tuple (s_0,...,s_(r-1)). One host is the projective norm-one nonorthogonality graph of a nondegenerate symmetric space E over F3 of dimension n+r and determinant square class 2^(r+1).

The tuple is unrestricted apart from these hypotheses: neither the number of branches nor the number of independent six-leaf enlargements of each branch is bounded. The proof uses the six finite bases below and two exact algebraic extensions, not extrapolation from finite searches.

## 1. Exclusion by determinant

Write B(x,y) for the symmetric form and N(x)=B(x,x). Every vertex of the projective host is a line represented by a vector of norm 1, with distinct lines adjacent iff B(x,y) != 0. Over F3 the two nonzero scalars are 1 and -1, so norms and zero/nonzero pairings do not depend on representative.

Suppose H(T) embeds. Its W representatives are orthonormal, span a nondegenerate n-space of determinant 1, and give an orthogonal decomposition E=span(W) perpendicular R with dim R=r and det R=2^(r+1). For A_i decompose a_i=m_i+z_i into its W and R projections. Exactly s_i coordinates of m_i are nonzero; every nonzero square is 1, so N(m_i)=s_i=2 in F3 and N(z_i)=1-2=2. The m_i supports are disjoint, and the a_i are orthogonal. Consequently the z_i are pairwise orthogonal norm-two vectors. They form a basis of R (their Gram matrix is 2I_r), forcing det R=2^r, a contradiction. Determinants are compared in F3*/(F3*)^2, which here has two elements.

This excludes H(T) in the entire host, regardless of the signs in its hypothetical Gram matrix.

## 2. Two pair orbits and the connector invariant

For an edge of the host choose representatives x,y of norm 1 with B(x,y)=1, and for a nonedge choose norm-one representatives with B(x,y)=0. Distinct lines give linearly independent representatives. Within each type any two ordered pairs have the same Gram matrix; the linear isometry on their two-spaces extends to E by Witt's extension lemma for nondegenerate symmetric forms in odd characteristic, including when the two-space itself is degenerate. See Sprehn and Wahl, Forms over fields and Witt's lemma, arXiv:1811.12219, or the statement used in the [path-cut proof](path-cut-infinite-ternary-agent7.md).

Thus it suffices to find norm-one projectively injective vector configurations for H(T)-e and H(T)+f, where e=A_0 w_(0,1), f=A_0 A_1; relabel a branch with s_i>=8 as branch 0. In both configurations maintain these additional vectors:

* Root connector v of norm 0, paired nontrivially with every W and every B-row and orthogonally to every A-row.
* For every i, branch connector v_i of norm 2, paired nontrivially with every W and every B-row, and among the A-rows paired nontrivially exactly with A_i.

The pairings need only be nonzero, not equal. Connectors are auxiliary vectors, not added graph vertices. They need not be distinct from each other.

## 3. Six exact finite bases

Use r=2,3,4, s_0=8 and all other s_i=2. The ambient diagonal coefficients are 1 on all n=2r+7 W coordinates, then r-1 copies of 2 and one 1. Its dimension is 3r+7 and its determinant is 2^(r-1)=2^(r+1) in F3. Set W equal to the corresponding coordinate basis. The six records in [the literal certificate](branch_star_certificate_agent7.json) give all U vectors and all connectors. W order is root then each branch, center first, followed by leaves; U order is all A_i followed by B_(i,j) in increasing branch and leaf order. Digits are residues in F3. For each base and each toggle the table has precisely 2r+6 U vectors, r+1 connectors, and length 3r+7 per vector.

The [standard-library checker](../sims/check_branch_star_agent7.py) computes every norm, every within- and cross-shore pair, projective injectivity, and every connector pairing directly from these integer digit strings modulo 3. These are finite identities of the provided literal data. Its replay passes all six exact bases. The initial certificates were found by finite constrained-vector searches; the search itself is not a premise.

## 4. Add three two-vertex branches

Extend E by six orthogonal norm-one coordinates e_1,...,e_6 and three orthogonal norm-two coordinates h_1,h_2,h_3. Let p=sum_j e_j; N(p)=6=0. Extend all old W by zero, and each old U vector x by x'=x+B(x,v)p. Their norms and mutual pairings are unchanged. The six new W vectors are the e_j in consecutive center-leaf pairs.

Take rows of two matrices P,Z as follows, with the first three rows representing new locals and the last three new globals:

| row | P (six W coordinates) | Z (three residual coordinates) |
|---|---|---|
| A_1 new | 120000 | 100 |
| A_2 new | 001200 | 010 |
| A_3 new | 000012 | 001 |
| B_1 new | 101111 | 100 |
| B_2 new | 222011 | 020 |
| B_3 new | 221120 | 002 |

For row a put y_a=b_a v+P_a+Z_a, where b=0 on the first three rows and b=1 on the last three. The literal identities PP^T+2ZZ^T=I_6 and sum(P_a)=-b_a are over F3. Because v is isotropic, the six new U vectors are orthonormal, and B(x',y_a)=B(x,v)(b_a+sum(P_a))=0. New locals have precisely their own two W neighbors; new globals have every old W and every new W except their own leaf. Old locals are orthogonal to the new W, old globals meet every new W. Thus the extended graph has exactly the same designated old toggle.

For the root use v'=v+p. For old branch connector z=v_i choose t in {1,2} with B(z,v)+2t != 0, and set z'=z+tp. Such a t exists since 2t takes both nonzero values. All connector norms and old pairings persist, all new W pairings are nonzero, and on new U the root and old branch connectors vanish on locals and are nonzero on globals: for globals the root pairing is 2, the old branch pairing is B(z,v)+2t.

For the new branch a use v_a(new)=v+p+Z_(a+3). The last summand is a signed coordinate vector of residual norm 2. This connector has norm 2 and retains the old root's pairings on old U and W. It is nonzero on every new W, pairs nontrivially with its own local (2 times its signed residual coordinate) and zero with the other new locals, and on new globals its pairing is 2 for the other two, 2+2=1 for its own. This is precisely the required invariant.

Projective injectivity: projecting to E separates old norm-one lines from new global projections (nonzero isotropic) and new local and W projections (zero). The new U are mutually orthogonal norm-one vectors, as are the new W; a new local has two nonzero new W coordinates, so it cannot coincide with a new W line. A new global has a nonzero old projection. Old lines remain distinct under the extension.

The dimension increases by nine, n increases by six and r by three. Determinant multiplies by 2^3, giving the required new class 2^(r+3+1).

## 5. Add six leaves to any branch i

Now extend E by six orthogonal norm-one coordinates e_1,...,e_6, put p=sum e_j and take v_i=z. It has norm 2 and p has norm 0. Extend old W by zero and old U vectors x by x'=x+B(x,z)p. Each new W is an e_j. Thus exactly the local A_i and all globals see every new W, as required.

The six new globals are y_j=z+p-e_j. They see every old W and all new W other than their respective leaf. Their norms are 2+5=1 and distinct-pair inner products are 2+4=0 modulo 3. Each is orthogonal to every old modified U since B(x',y_j)=B(x,z)(1+5)=0. No old graph adjacency changes.

For every old connector c, including the root and v_i itself, choose t in {1,2} such that B(c,z)+2t != 0 and extend c'=c+tp. The norms and old pairings persist, the new W pairings are t, and all new global pairings are B(c,z)+2t. Hence the invariant persists for every branch independently.

The new globals have old projection z of norm 2, and cannot coincide with an old norm-one projected line; new W project to zero. The new globals are mutually orthogonal and distinct from new W. The old representatives remain injective. The dimension increases by six, n increases by six, r and determinant are unchanged.

## 6. All tuples and saturation

Permute branches to ensure s_0>=8. Start with the unique r_0 in {2,3,4} congruent to r modulo 3, enlarge by (r-r_0)/3 applications of Section 4, then apply Section 5 independently to reach each prescribed s_i. The two designated toggles remain the original toggles throughout. At every stage both embeddings have the same ambient isometry type (indeed the same diagonal coefficients in the prescribed order), and satisfy the connector invariant. Thus the host of Section 1 contains H(T)-e and H(T)+f. Edge/nonedge transitivity gives an induced copy of H(T) after every single host deletion/addition; the host initially excludes H(T). It is induced-saturated. Complementation interchanges the two toggle types and yields a finite induced-saturated host for the complement.

## 7. Sharp scope of this particular host method

The assumption at least one s_i>=8 cannot simply be removed from this determinant host. If every s_i=2, deleting any global-to-W edge still leaves all r orthogonal norm-two residual vectors from Section 1, hence determinant contradiction. Deleting a local-to-W edge makes that local's W projection have a single nonzero coordinate and its residual norm zero. The other r-1 locals give a nondegenerate residual (r-1)-space, whose orthogonal complement in R has dimension one. A nondegenerate one-space has no nonzero isotropic vector, so the exceptional residual is zero. Its local line would coincide with a W line, violating injectivity. Thus this host cannot contain any one-edge-deleted target when every branch has size two. This is a method-specific obstruction, not nonexistence of arbitrary finite saturated hosts. Other congruences, partially marked trees and arbitrary tree shapes are not addressed by the theorem.

## 8. Reproducibility and status

Run from the repository root:

    python problems/finite-induced-saturation-flip/sims/check_branch_star_agent7.py

Exact replay: 6 bases, 42 configurations, 89,180 unordered pair checks, plus every connector condition and the block identities. The recurrence tests alternate adding branch triplets and enlarging different branches, including a newly added branch. Sections 1–6 give the unbounded proof. The finite computations are not an inductive assumption or an end-to-end Lean claim. Independent nonauthor review and scoped priority audit pending. The theorem removes an infinite, independently parameterized class of nonpath even-cut graphs from the negative-infinitude search; no solved-original count increment.
