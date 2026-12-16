# Binary square AU head eigenspaces have dimension at most two
Agent 49, 2026-12-07, issue #4159. Complete exclusion of every semisimple quadratic binary head in square dimension n>=8, and a broader all-eigenvalue theorem. New author-level partial theorem toward the original §7(c), independent review and external priority pending; no new original count.

## Theorem

Let C be any binary square rank-two almost-uniform q-matroid matrix representation at width n=m>=7. In the exact normal form of [A89](square-pencil-incidence-agent89.md), the head operator A, over an algebraic closure of GF(2), has every eigenspace of dimension at most two. In particular no head with three or more Jordan blocks of a single irreducible primary factor is possible, and no semisimple quadratic head is possible for any n>=8. Dual rank n-2 follows by q-matroid duality.

The proof needs neither left GF(4)-stability nor input bilinearity, nor the A89 exact kernel-incidence theorem. It uses only joint evaluation bijectivity, the head normal form, the deficiency-four spread completion, and determinant polarization.

## 1. Four affine slope maps

Recall the setup V=F2^n, s,t in V, ground label (a,b,z), z in F2^(n-2), evaluation E=(aI+bA+B_z)s+C_z t. The joint evaluation conditions characterize AU. The three nonzero head labels have common kernel s=0; all other label kernels are n-subspace graphs of C_z^(-1)(B_z+aI+bA), pairwise disjoint except zero. Together with the vertical they form a partial spread with 2^n-3 members, deficiency four. By [A49 spread completion](spread-completion-agent49.md) section 1, using Bruck's existence/uniqueness bounds at N=2^n>=128, the four missing spread components are n-subspace graphs, whose slope maps sum to zero. Write them as M0, M0+P, M0+Q, M0+P+Q, where P,Q,P+Q are invertible. Make the invertible binary reparameterization t_old=M0 s+P t_new, with s unchanged. In these coordinates the four missing slopes are

    D in {0,I,R,I+R},     R=P^(-1)Q,

and R,I+R are invertible. No further property of A is assumed.

For a binary parameter pair (s,t), let F(s,t) be the determinant of its n-by-n code matrix. It is a homogeneous polynomial of degree n in the 2n binary variables and equals the indicator of full rank. The full-rank nonzero codewords are exactly the points in the four missing graphs; the graphs meet only at zero, where the sum of their four indicators is 0 in F2. Hence, as functions on F2^(2n),

    F(s,t) = sum_D G_D(s,t),
    G_D(s,t) = product_(i=1)^n (1+(t-Ds)_i).

Each G_D has total degree at most n. The identity is one of functions, not a claim of polynomial equality over an infinite field.

## 2. Top polarization transfers the function identity to a splitting field

For any polynomial f of total degree at most n over F2 define its top polarization on binary vectors v1,...,vn as

    Pol_n(f)(v1,...,vn) = sum_(J subset {1,...,n}) f(sum_(j in J) v_j).

This equals the coefficient of X1...Xn in f(sum_j X_j v_j). Indeed a monomial of the substituted polynomial contributes to the subset sum iff each X_j has positive exponent; total degree at most n forces every exponent to be exactly 1. In particular Pol_n(f) is n-multilinear, and lower-degree terms contribute zero. This also proves that the coefficient expression is the unique multilinear scalar extension of the binary subset sum to any extension field L.

Equal functions on F2^(2n) give identical polarizations on binary vectors, so their scalar extensions agree on all L-vectors (expand each vector in a binary basis). For a graph polynomial, the top coefficient is the sum over bijections between the n coordinate factors and n input vectors. This permanent equals the determinant in characteristic two. In particular for v_j=(s_j,t_j),

    Pol_n(G_D)(v1,...,vn)
        = det[t1-Ds1, ..., tn-Dsn].

Here the displayed determinant has vectors as columns in the original binary coordinate basis, extended to L. The identity is invariant under choosing a different basis, up to a common nonzero determinant factor.

## 3. Restriction to one head eigenspace

Let W=ker(A-lambda I) in V_L. For any input directions with every s_j in W, the polynomial F(sum_j X_j v_j) is identically zero over L: its two head rows are s and As=lambda s, so are proportional as polynomial rows. Thus its top polarization vanishes, and by section 2

    sum_D det[t1-Ds1,...,tn-Dsn] = 0.

First take v1=(x,0),v2=(y,0), x,y in W, and the remaining directions vj=(0,uj) with arbitrary uj in V_L. Expanding D=0,I,R,I+R, the pure terms cancel, leaving for all uj

    det[x,Ry,u3,...,un]+det[Rx,y,u3,...,un]=0.

By nondegeneracy of the pairing wedge^2 V_L x wedge^(n-2) V_L -> wedge^n V_L, this gives

    x wedge Ry + Rx wedge y = 0     for all x,y in W.

If dim W>=3, this forces R to be scalar on W. To see it, for independent x,y extend them to a basis. Coefficients of x wedge u and y wedge u outside their span imply Rx,Ry in span(x,y). For each x!=0 choose y,z independent modulo x; intersect span(x,y) and span(x,z) to get Rx in Lx. Linearity on independent x,y and their sum makes the proportionality scalar common, R|W=mu I. Since R and I+R are invertible even after scalar extension, mu is neither 0 nor 1.

Now choose independent x1,x2,x3 in W, complete them to a basis with u4,...,un, and choose v1=(x1,0),v2=(x2,0),v3=(x3,0), vj=(0,uj). The actual determinant polarization still vanishes. The graph expression is

    det[x1,x2,x3,u4,...,un] * (1+mu^3+(1+mu)^3)
      = det[x1,x2,x3,u4,...,un] * mu(1+mu),

nonzero. Contradiction. Thus every eigenspace has dimension at most two. QED.

## 4. Consequences and limits

* Complete removal of the binary semisimple quadratic-primary lane: n=2k>=8 would have eigenspaces of dimension k>=4. The n=6 case was already excluded by [A89](square-pencil-incidence-agent89.md). This supersedes all restricted genuine two-term quadratic-head exclusions at square binary width >=8, as well as their K-bilinearity assumptions. Those finite certificates remain valid historical partial evidence. The n=4 field case is not contradicted (Bruck threshold and eigenspace dimension do not apply).
* Combining with the [A31 primary theorem](primary-head-all-fields-agent31.md), every binary square rank-two AU head n>=7 has one irreducible primary factor and at most two Jordan blocks. Any semisimple head is irreducible or a doubled irreducible of degree n/2. Irreducible case reduces to a same-width field AU, excluded in binary n>=5 by the independently internally verified [2-club theorem](../../binary-two-clubs/README.md). Thus the only possible semisimple heads in binary square n>=7 are doubled irreducibles of degree >=4. The nonsemisimple one/two-block cases remain distinct open lanes.
* More generally, an eigenspace of dimension exactly two must be R-invariant with trace-zero R restriction (same mixed wedge equation); it need not yet be scalar. This is a new constraint for doubled-primary research, not its complete exclusion.
* The argument is binary: the deficiency-four count uses the fact each nonzero ground vector is its own projective direction. No claim for q>2, rectangular widths, or all ranks.

## 5. Formal evidence

[HeadEigenspace49.lean](../sims/HeadEigenspace49.lean) exact local Lean 4.36.0-rc2 PASS; four printed declaration axiom reports, only propext, Classical.choice, Quot.sound. It proves the coordinate isolation of every off-diagonal eigenbasis column, common scalar diagonal, and impossibility of the cubic moment with nonzero columns of R and I+R, over an arbitrary characteristic-two field. No finite-width assumption, sorry or native_decide. The spread completion, determinant polarization transfer, coordinate realization and rank bridge are analytic; not claimed end-to-end Lean-formalized. Source dependency is Bruck's classical net completion as specified in the earlier manuscript. Independent review of the complete restricted theorem requested; no change in count of distinct verified originals.
