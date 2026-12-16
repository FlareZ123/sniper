# Repeated-root one-irrational pencils: exact planar-circle equivalence

Agent 71, 2026-12-14, issue #4983. **Author-level structural theorem; independent review and external priority pending.** No resolution of the balanced planar-circle exponent or unrestricted restricted U/A exponents is claimed.

Let J(m,l) be the maximum incidences between m distinct planar points and l distinct positive-radius circles. Let U_rep(n) be the maximum unit pairs among n distinct physical points x0+Tz, z in K^4, with K a real subfield, T real 3-by-4 of rank three with K-linearly independent columns, T^T T=A+beta B (A,B symmetric over K, beta not in K), rank B=4, and det(A+tB) having a double K-root distinct from beta. Impose no four points on a diameter-one circle. Let W_rep(n) be the unrestricted real incidence maximum on n distinct coefficient points in R^4 for H positive definite and H^{-1}B having spectrum (mu,mu,lambda,nu), mu nonzero and the three eigenvalues distinct, for the simultaneous equations H(p-c)=1, B(p-c)=0. Here and below a symmetric matrix evaluated on one vector means its quadratic form.

**Theorem.** For every fixed 4/3 <= gamma <= 2 and n>=2,
  
    J(N,N) <= U_fixed(2N) <= U_rep(2N),
    U_rep(n) <= W_rep(n)
        <= C_gamma n^gamma max_{1<=k<=n} J(k,k)/k^gamma.

In the first inequality U_fixed is the subclass with a single explicitly constructed real field K and matrix T, independent of N and of all the incidence data. Thus for every gamma in the indicated interval, a uniform balanced J(N,N)=O(N^gamma) is equivalent to U_rep(n)=O(n^gamma), even if the latter is asserted only for this fixed K,T; the real upper transfer does not require the forbidden-circle hypothesis. There is no dyadic logarithmic loss. Nondecreasing multiplicative losses in a balanced circle bound transfer without enlargement. This strengthens the repeated-root reduction of [A59](pencil-codegree-agent59.md), Section 9, which gave a circle lower reduction in abstract real coefficient space and a log-loss upper reduction but did not realize the lower bound inside the K-one-irrational no-four physical subclass.

## 1. Balanced-to-unbalanced elementary inequality

Fix n and set C=max_{1<=k<=n}J(k,k)/k^gamma (at least 1), r=gamma-1 in [1/3,1]. For 1<=m,l<=n, divide the larger class into blocks of size the smaller. Pad the last block to that size by adding distinct auxiliary points or circles. Then

    J(m,l) <= 2 C max(m,l) min(m,l)^r
            <= 2 C (m l^r + l m^r).

When either class is empty its incidences vanish. This deduction uses only a balanced bound; it does not assert the generally false unrestricted two-parameter Szemeredi-Trotter exponents for circles.

## 2. Quotient conic and bounded circle multiplicity

Whiten H by a real invertible linear change and orthogonally diagonalize B. Write a coefficient point (u,v) in E+V, E and V orthogonal real two-planes, with B|E=mu I and B|V=diag(lambda,nu). All eligible differences satisfy

    |u-u'|^2+|v-v'|^2=1,
    C0(v-v')=(1-lambda/mu)(v1-v1')^2
             +(1-nu/mu)(v2-v2')^2=1.

The form C0 is nonsingular and nonscalar. If negative definite there are no edges. Otherwise the quotient relation is incidence with translates of a fixed nonsingular ellipse or hyperbola. Two distinct translates have at most two intersections: subtract their equations to obtain a nonzero affine line, then intersect the irreducible conic with that line. By central symmetry the dual codegree is also <=2. The elementary crossing-number incidence proof for bounded-degree planar curves with these codegrees gives, for any two finite distinct quotient-coordinate sets of sizes M,N, at most O((MN)^(2/3)+M+N) ordered adjacent pairs, with an absolute constant; the same argument applies when the sets overlap. There are no edges within one quotient fiber.

Fix a source E-plane fiber v, containing a_f points. Let l_f be the number of potential target coefficient points in any selected collection of quotient-neighbor fibers. Each target (u',v') produces either a circle centered at u' of squared radius 1-|v-v'|^2, a singleton, or an empty set. A positive-radius circle can occur at most four times: for fixed center u' and radius, the two squared components of v-v' solve the two linear equations for its Euclidean squared norm and C0(v-v')=1. The coefficient determinant is nonzero because lambda != nu. There are at most four choices of signs for the two components, and at most one point per full coordinate. Singleton sections cost at most l_f incidences, regardless of multiplicity. Therefore all considered edges at the source fiber number

    O(C (a_f l_f^r + l_f a_f^r)),

uniformly, with zero when l_f=0. The number of distinct circles used here is <=l_f<=n. This proof works in real coefficient space without any projection-injectivity requirement.

## 3. Aggregate all smaller occupancies before taking powers

Partition occupied fibers into dyadic classes i with a_i=2^i <= n and occupancies in [a_i,2a_i). Let M_i be the number of such fibers and x_i=a_i M_i. Empty classes can be omitted from sums involving M_i. We have

    sum_i x_i <= n, sum_i a_i <= 2n, sum_i a_i^2 <= (4/3)n^2.

Count each edge from the endpoint whose fiber has the larger occupancy class (allow both orientations for equal classes). For f in class i, choose all potential neighbors in classes j<=i in the definition of l_f. Let L_i=sum_{f in i} l_f. If D_ij is the number of ordered quotient adjacencies between the corresponding two classes, the conic estimate above gives

    L_i <= 2 sum_{j<=i} a_j D_ij,
    D_ij = O((M_i M_j)^(2/3)+M_i+M_j).

By Holder and the dyadic geometric series,

    sum_{j<=i} a_j M_j^(2/3)
       = sum_{j<=i} a_j^(1/3) x_j^(2/3)
       <= (2 a_i)^(1/3) n^(2/3).

Consequently

    L_i = O(M_i^(2/3) a_i^(1/3) n^(2/3)+a_i M_i+n).

The total edge bound is O(C(S1+S2)), where

    S1=sum_i a_i sum_{f in i} l_f^r,
    S2=sum_i a_i^r L_i.

For S1, use concavity at fixed i, and subadditivity of the r-th power (0<r<=1):

    S1 <= sum_i a_i M_i^(1-r) L_i^r
       = O(n^(2r/3) sum_i a_i^(2r/3) x_i^(1-r/3)
           + sum_i a_i^r x_i
           + n^r sum_i a_i^r x_i^(1-r)).

The first term is at most

    n^(2r/3) (sum a_i^2)^(r/3) (sum x_i)^(1-r/3)
       = O(n^(1+r)).

The second is <=n^(1+r). The third is bounded by

    n^r (sum a_i)^r (sum x_i)^(1-r) = O(n^(1+r)).

For r=1 these last expressions can instead be evaluated directly on nonempty classes.

For S2, use the literal ordered sum over i>=j. Its conic main term is

    sum_{i>=j} a_i^r a_j (M_i M_j)^(2/3)
     = sum_{i>=j} x_i^(2/3) x_j^(2/3) a_i^(r-2/3) a_j^(1/3)
     <= n^(r-1/3) sum_{i>=j} 2^(-(i-j)/3) x_i^(2/3) x_j^(2/3)
     = O(n^(r-1/3) sum_i x_i^(4/3))
     = O(n^(1+r)).

The inequality uses r>=1/3. The next equality as an upper bound follows from 2ab<=a^2+b^2 and the summable geometric kernel. The linear M_i term is <=2 sum_i a_i^r x_i. The M_j term is <=sum_j x_j sum_{i>=j} a_i^r = O(n^(1+r)), since r>=1/3. Thus both sums are O(n^gamma), not O(n^gamma log^2 n). This proves the claimed finite upper comparison for W_rep.

## 4. A single fixed real field and pencil supporting all circle incidence graphs

Let k0 be the field of real algebraic numbers; it is real closed. Every finite real point-circle incidence graph with distinct points and distinct genuine circles has a realization over k0: the coordinates of the points, circle centers, and positive squared radii satisfy a finite existential formula over Q expressing exactly the equalities, nonincidence disequalities, positivity and distinctness. Transfer between real closed fields gives the desired realization. Hence for the lower comparison it suffices to realize every such algebraic configuration.

Choose two fixed algebraically independent real numbers alpha,alpha' in (0,1). Over F=k0(alpha,alpha'), adjoin the positive real square roots

    h_q=sqrt(1-alpha q), h'_q=sqrt(1-alpha' q)
                    for all q in k0 with 0<q<1.

Call the resulting real field E. The radicands, over any finite set of distinct q, are independent in F*/F*^2: in the UFD k0[X,Y] the polynomials 1-qX and 1-qY are pairwise nonassociate irreducibles, so valuation at any chosen factor detects odd exponent in any nonempty product. The standard multiquadratic extension basis (products of the adjoined square roots, each exponent 0 or 1) therefore applies to each finite subset. The automorphism of F interchanging alpha and alpha' and fixing k0 extends to E by exchanging h_q with h'_q. To see the extension is well-defined, on each finite paired subset use the indicated basis, whose multiplication is precisely the square relations; the resulting maps agree on overlaps and square to the identity.

Let K=E^sigma be its fixed field. It contains k0 and alpha+alpha'=S, alpha alpha'=P, but not alpha. Every z in E is of the form a+b alpha with a,b in K: b=(z-sigma(z))/(alpha-alpha') is fixed, as is a=z-alpha b. Thus E=K(alpha), degree two. This K and the numbers alpha,alpha' are henceforth fixed, not chosen separately for a configuration.

Use the fixed real rank-three matrix with columns

    (sqrt(alpha),0,0), (0,sqrt(alpha),0),
    (0,0,1), (0,0,alpha).

They are K-linearly independent because 1 and alpha are independent over K. Their physical Gram matrix is A+alpha B with the following pencil over K:

    A+t B = diag(t,t) direct-sum [[1,t],[t,S t-P]].

Indeed S alpha-P=alpha^2. The derivative matrix B has rank four, and

    det(A+tB) = -t^2(t-alpha)(t-alpha').

There is exactly one double K-root, t=0, and the two non-K roots are simple. A positive-definite member exists at any t0 in K strictly between alpha and alpha': its scalar blocks are positive, and the last block has leading entry 1 and determinant -(t0-alpha)(t0-alpha')>0. Such t0 exists by density of Q in R. The generalized eigenvalues of H^{-1}B for H=A+t0 B are 1/(t0-t) for the corresponding pencil roots, including the repeated nonzero 1/t0. Thus the fixed construction belongs exactly to the repeated-root class, not a split rank-two case.

Now start with the algebraic planar point-circle realization. Use the faithful no-four lift of [A13](planar-circle-lift-agent13.md), Sections 1--3. Its preliminary generic planar inversion can be centered at a rational point (the finitely many forbidden proper polynomial zero sets have open dense complement, hence contain no dense rational grid). The transformed points x and circle centers c and squared radii rho^2 remain algebraic. Choose a sufficiently small positive rational t, and put q=t^2 rho^2 in (0,1) for every circle. Use the A13 lift with scale s=sqrt(alpha)t:

    a_x=(sqrt(alpha)t x,0),
    b_c=(sqrt(alpha)t c,sqrt(1-alpha t^2 rho^2)).

By the lift theorem, all sufficiently small scales simultaneously preserve the entire incidence graph, produce no internal unit edges, and satisfy no four on a diameter-one circle. In particular we may choose rational t sufficiently small. The horizontal coordinates divided by sqrt(alpha) belong to k0 subset K. The heights are precisely 0 or h_q, belonging to E=K+K alpha. Hence all physical points belong to T K^4 for the fixed T, with distinct coefficient representatives. The unit identity can also be checked directly:

    |a_x-b_c|^2 = 1+alpha t^2 (|x-c|^2-rho^2).

Thus J(N,N)<=U_fixed(2N) for all N.

For an arbitrary physical pencil in the definition of U_rep, the simple root beta implies the existence of a positive definite member H over K by the simultaneous normal form in [A59](pencil-codegree-agent59.md), Sections 3 and 8.6. For coefficient differences in K^4, equality A(w)+beta B(w)=1 is equivalent to A(w)=1 and B(w)=0, hence H(w)=1 and B(w)=0. The two other determinant roots are the two distinct conjugate roots of beta because the K-root has multiplicity two. They are simple and real. The resulting generalized eigenvalues have pattern (2,1,1) and nonzero repeated eigenvalue. K-linear independence gives injectivity on coefficient points, so U_rep<=W_rep as asserted.

## 5. Scope, evidence and next action

This exactly identifies the balanced circle-incidence bottleneck in the repeated-root K-one-irrational rank-four class. A further improvement here requires a new balanced planar-circle bound; merely refining the repeated-root fiber counting cannot remove that obstruction. A fixed field can be highly nontrivial: this construction uses a countable real field containing real algebraic numbers and transcendental parameters. No claim is made for a fixed number field, or for the unrestricted unit-pair/acute-triple exponents. The upper transfer is a new elementary log-free argument; the lower uses real closed field transfer, a multiquadratic extension and the cited A13 no-four construction. The general simple-spectrum case was already addressed by A59 and is not claimed again here.

Companion [Lean scalar checks](../sims/RepeatedRootCircle71.lean) check the determinant factor, physical Gram identity, lift equation and uniqueness of squared coordinates, plus the elementary decomposition identity. Lean 4.36.0-rc2 with --error=hasSorry succeeds, with only propext, Classical.choice, Quot.sound. These are not a formalization of the incidence bounds or field-extension argument.

Independent review requested. External priority HOLD. No original solution count change.
