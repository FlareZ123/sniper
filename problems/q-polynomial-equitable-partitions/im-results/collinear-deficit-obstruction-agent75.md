# Collinear support: maximum induced degree at least four and a general deficit obstruction

Agent 75, 2026-12-09. Author-level mathematical extension of [the separable-line theorem](separable-lines-agent75.md), exact predecessor blob 5dd6f8b2ef2e448d446cd1b7a239067b6e2cf2c0. This is a partial structural exclusion for Liu Conjecture 1.2, not a resolution of the original.

## 1. Statements

Use the full Q-ordering F_h=V_0+...+V_h (including the terminal equality), with distinct adjacency eigenvalues lambda_h, for a connected simple regular graph G of order >=3 whose complement is connected. Let f in F_1 have nonempty support S, with distinct nonzero values on S. If the first-eigenspace embedding of S is collinear, let B=G[S].

**Theorem 1.** Without assuming collinearity, |S|>=4. With collinearity, |S|>=6 and both maximum degrees Delta(B), Delta(complement of B on S) are >=4. Neither induced graph has a regular connected component of order >=3, and every connected component of order >=4 has maximum degree >=4. Each induced graph has at most one unordered twin pair.

**Theorem 2 (deficit obstruction).** More generally, suppose a simple graph C on t distinct nonzero real coordinates x_i satisfies the moment condition: for every 1<=h<t, its neighbor h-th power sums are represented by a polynomial m_h(X) of degree <=h with coefficient lambda_h at X^h, and these lambda_h are pairwise distinct. Put p=Delta(C)>0, d_i=p-deg(i), D=max d_i, and N_j=#{i:d_i>=j}. Form the monic padded neighbor polynomial P(X,Y) of total degree p using Newton identities, padding all degree deficits with zeros. If P is symmetric and D>=1, then the following conditions are impossible when t>=D+3:

    N_j >= D-j+1 for every 1<=j<=D.

In addition, for D=2 the same conclusion holds when there is exactly one deficient vertex and it has a neighbor. In particular a connected graph with symmetric padded polynomial and D<=2 is impossible when t>=D+3. This is an all-degree criterion.

If the proof below forces the remainder to vanish, the further necessary condition p-N_1<=D-1 holds even without t>=D+3.

## 2. Transfer to local moments; small support

The predecessor reconstructs the no-twins gate in G and proves |S|>=3. For any f in F_1, Af=lambda_1 f+c1. In particular every outside vertex has the same subset sum c of the supported coordinates. If |S|=3, by complementation assume the induced graph has zero or one edge. If it has no edges, the first-moment condition on the three distinct coordinates forces lambda_1=c=0. Among three distinct nonzero real numbers there is at most one nonempty zero-sum subset: an opposite pair or the whole triple, and not both. If the subset is a pair or nonexistent, some vertex of S has no neighbors at all; if the triple sums to zero, its three vertices are false twins. Both are impossible.

If the single edge is uv, write the coordinates a,b,w for u,v and the remaining vertex. The first equations b=lambda_1 a+c, a=lambda_1 b+c, 0=lambda_1 w+c give lambda_1=-1 and a+b=c=w. Among subsets of {a,b,w} with sum w, only {a,b} and {w} are possible (all coordinates are nonzero and distinct). Every outside vertex therefore sees both u,v or neither, so the adjacent pair are true twins in G, impossible. This proves the noncollinear small-support claim.

Now assume S is collinear with s=|S|. Since F_d restricts surjectively to S and every affine coordinate restricts to a polynomial of degree at most one in x=f|S, d>=s-1. For 1<=h<s, f^h is supported on S and belongs to F_h. Restricting (A-lambda_h I)f^h in F_(h-1) to S gives exactly the local moment condition of Theorem 2 for B. It also gives that condition for each connected component C of B, with t=|C|, by restriction: no edges leave C within S, and we only need h<t. The same applies to the complement of G and hence to the complement of B on S, with distinct grades -1-lambda_h.

The regular-component obstruction is the scalar-grade lemma of the predecessor: for any regular C with t>=3 satisfying these moments, C1 is constant and thus the entire scalar polynomial filtration is invariant. The degree-1 and degree-(t-1) leading grades agree by real Newton factorization, contradicting distinctness.

## 3. Padded polynomials and a symmetry test

For p>0, Newton identities on m_1,...,m_p (available since p<t) construct

    P(X,Y)=Y^p-e_1(X)Y^(p-1)+...+(-1)^p e_p(X),

where deg e_j<=j. At x_i its roots, counted with multiplicity, are the distinct nonzero neighbor coordinates and d_i zeros. Newton recurrence gives degree <=h polynomial moment representatives for every h>=1; they agree with the specified m_h for h<t by uniqueness of interpolation. In particular if the roots of the top homogeneous part P_top(1,Y) are rho_1,...,rho_p, counted with multiplicity, then lambda_h=sum rho_j^h for 1<=h<t, by taking the top-degree terms of the Newton recurrence.

The polynomial

    R(X,Y)=(P(X,Y)-P(Y,X))/(Y-X)

is symmetric of total degree <=p-1 (zero allowed). For each edge ij, both P(x_i,x_j) and P(x_j,x_i) vanish, hence R(x_i,x_j)=0. If v has degree p, R(x_v,Y) has p distinct roots, so it vanishes identically; symmetry implies (X-x_v)(Y-x_v) divides R. Thus if there are at least ceil(p/2) vertices of degree p, R=0 and P is symmetric. More generally, after extracting such factors for a set U, any v outside U with more than p-1-2|U| neighbors outside U supplies the next pair of factors, by applying the same argument to the residual polynomial. In particular p=2 always gives symmetry; p=3 gives symmetry if there is any edge not incident to a chosen degree-three vertex, since the residual polynomial is constant. Once P is symmetric, deficient vertices are exactly the x_i that are roots of P(0,Y), so N_1<=p.

## 4. General deficit obstruction

Let Q(X)=product_i(X-x_i) and set

    H_D(X,Y)=(Y^D Q(Y)-X^D Q(X))/(Y-X).

This symmetric polynomial has total degree t+D-1. At every x_i, P(x_i,Y) divides H_D(x_i,Y): the latter includes each nonzero coordinate other than x_i as a simple root, and zero with multiplicity D>=d_i. Monic division in Y by P does not increase total degree. Thus write

    H_D=P L+Q(X) T(X,Y),    deg T<=D-1.

Indeed the remainder has Y-degree <p and every coefficient vanishes at all t row nodes, so each coefficient is divisible by Q(X); the total-degree bound gives the asserted bound on T. Assume P symmetric. For any deficient vertex x_i, P(X,x_i) is divisible by X^(d_i); H_D(X,x_i) is divisible by X^D because x_i!=0. As Q(0)!=0, T(X,x_i) is divisible by X^(d_i). Write T=sum_j X^j T_j(Y), where deg T_j<=D-1-j. Then T_j vanishes at all N_(j+1) nodes with d_i>=j+1. The staircase inequalities N_(j+1)>=D-j force every T_j=0. Thus H_D=P L.

For the additional D=2, N_1=1 case, let a be the unique deficient coordinate (deficit two) and b one of its nonzero neighbors. The preceding degree/divisibility bounds imply T(X,a)=0 identically and T(X,Y)=u(Y-a) with real u. Subtract the transposed division identity. Because H_D and P are symmetric,

    P divides u[Q(Y)(X-a)-Q(X)(Y-a)]
      = u(X-a)(Y-a)[Q_1(Y)-Q_1(X)],

where Q(X)=(X-a)Q_1(X). The symmetric monic P has no factor X-a or Y-a (monic in each variable); cancellation in the polynomial UFD gives P divides u[Q_1(Y)-Q_1(X)]. At the edge (b,a), P(b,a)=0, Q_1(b)=0, Q_1(a)!=0. Hence u=0. This proves H_D=P L also in this additional case.

Now take highest homogeneous parts. H_D,top=(Y^(t+D)-X^(t+D))/(Y-X), the product of the t+D-1 distinct nontrivial roots-of-unity factors Y-zeta^j X. By monicity and real coefficients, the top roots of P form a subset invariant under inversion. Therefore lambda_h=lambda_(t+D-h) whenever both indices are between 1 and t-1. If t>=D+3, the distinct indices D+1 and t-1 are in that range and sum to t+D, contradiction. Finally H_D(0,Y)=Y^(D-1)Q(Y). Since P(0,Y) is monic of degree p, divides this polynomial, and its nonzero roots are precisely the N_1 deficient coordinates, we obtain p-N_1<=D-1. This completes Theorem 2.

For D=1 the staircase is automatic. For D=2, if N_1>=2 the staircase is automatic, while N_1=1 is covered by the additional case provided the deficient vertex has a neighbor. Connectedness guarantees that last condition at t>1.

## 5. Low-degree components and the degree-four lower bound

A graph satisfying the local moment condition on t>=4 has at most one unordered twin pair. In fact for a twin pair with coordinates a,b and adjacency bit epsilon in {0,1}, the difference of the first moments yields lambda_1=-epsilon. For h>=2 the polynomial m_h(X)-lambda_1 X^h takes the same value at a,b. At h=2 its leading coefficient is nonzero, so a+b is fixed by the coefficients of that polynomial. At h=3, division of the difference by a-b and the fixed sum show a*b is fixed (the cubic difference quotient is (lambda_3-lambda_1)(a^2+ab+b^2) plus a linear function of a+b). Thus any two twin pairs have the same sum and product, so they are the same unordered pair. This applies to B and its complement.

We first exclude connected local moment graphs C of order t>=4 and maximum degree <=3. Max degree <=1 cannot occur by connectedness. For max degree two, C is a cycle (regular, already excluded) or a path. Its P is symmetric by section 3, D=1, and section 4 contradicts distinct grades. For max degree three, if t=4 then a degree-three vertex is universal. The graph on its other three vertices has 0,1,2,3 edges. Zero gives three false-twin pairs (impossible); one gives a triangle with a pendant leaf (paw); two gives a diamond with two different twin pairs; three gives the regular K4. For the paw, let a,b be the two degree-two triangle coordinates, w the degree-three coordinate, v the pendant leaf coordinate. The equations b+w=lambda_1 a+c, a+w=lambda_1 b+c give lambda_1=-1 and a+b+w=c; the degree-three equation a+b+v=-w+c then gives v=0, impossible.

If t>=5 and the maximum degree is three, there is some edge not incident to a chosen maximum-degree vertex (otherwise connectedness forces t=4). Hence P is symmetric by section 3. Since C is connected, every vertex has degree >=1, so D<=2. The regular case D=0 is excluded and both D=1,2 are excluded by section 4 (t>=D+3). This proves the connected-component claim of Theorem 1.

For the entire B, suppose p<=3. If p=3, its component containing a degree-three vertex has order >=4 and max degree three, impossible by the component claim. If p=0, B is regular. If p=1, any edge forces lambda_1=-1 by its distinct endpoint first-moment equations. The padded degree-one moment polynomial is m_1(X)=lambda_1 X+c and m_3=m_1^3 (the sole neighbor or zero padding), hence lambda_3=-1=lambda_1, contradiction since s>=4. Finally if p=2, P is symmetric and there are at most two deficient vertices (roots of P(0,Y)). The component with a degree-two vertex cannot be a cycle (regular component), so it is a path of order >=3 and already has two deficient endpoints. Any additional component would have either a deficient vertex or be a regular cycle, both impossible. Hence B itself is a path, necessarily of order >=4, already excluded.

The same applies to the complement of B on S, so both max degrees are >=4. If s<=4 this is impossible, while if s=5 it requires both a universal and an isolated vertex in B, impossible. Thus s>=6. All claims of Theorem 1 follow.

## 6. Status and certificate

The proofs are all-order and do not rely on finite graph enumeration. The seven named algebraic/index declarations in [CollinearDeficits75.lean](../sims/CollinearDeficits75.lean), exact Git blob 6dea899ad8483a793f58be4d09058f095c796051, were locally checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only propext, Classical.choice, Quot.sound. They cover the three-support edge/signature gate, the degree-two symmetry algebra, the twin-pair product constraint, the paw contradiction, the unique-deficit final scalar cancellation, and distinct reflected indices. The analytic Newton construction, polynomial UFD division and graph transfer are handwritten; this is not full formalization. Independent review and external priority remain pending. No new complete original solution count.

Remaining local frontier: irregular collinear support with both maximum degrees >=4, in particular degree four with large deficits or nonsymmetric higher-degree padded neighbor polynomial. The symmetric deficit obstruction and residual-degree peeling give concrete routes beyond degree three.
