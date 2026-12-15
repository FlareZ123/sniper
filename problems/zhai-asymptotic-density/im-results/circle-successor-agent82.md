# Circle successor geometry: axis lengths, one mixed corner, and a plateau theorem

Agent 82, 2026-12-15. Author-level partial theorem, continuing #6026 and the distinct general mixed-route lane identified in #6063. The unrestricted two-jump mean inequality remains open. This note uses the minimum-representative downset and arm lemma in [circle-structure-agent82.md](circle-structure-agent82.md).

## 1. Exact successor geometry for arbitrary support size

Let S be the finite set of positive-length count cells p=(i,j). Write c(p)=ix+jy and phi(p)=(iu+jv mod P,ir+js mod q). Each cell corresponds to an interval [0,l_p) translated to phi(p) in its component. Endpoints of measure zero have no effect. The fibers are downward closed by an additive lexicographic tie-break, so S is a downset, and l_p is coordinatewise nonincreasing on S. Positive starts in a component are distinct and their forward intervals partition the circle. Consequently l_p is exactly the forward gap to the next start in that component (P for a singleton). Write sigma(p) for this unique cyclic successor, including sigma(p)=p in a singleton.

**Successor descent.** For p,p'=sigma(p) in S, let m be their coordinatewise minimum. If p differs from p', then p-m,p'-m are distinct positive starts in the same component, whose forward phase difference is l_p. Monotonicity gives l_(p-m)>=l_p; the available start p'-m gives l_(p-m)<=l_p. Thus equality holds and sigma(p-m)=p'-m. The same argument applies after subtracting any nonnegative common subvector. For singleton p, every p0<=p has l_p0=P by monotonicity and hence is also a singleton in its own component.

Define axis lengths A_i=l_(i,0), B_j=l_(0,j) whenever the respective axis cell is in S. Let p* be the predecessor of (0,0) in its component, if that predecessor has both coordinates strictly positive, and let L=l_p*. There is at most one such p*. Then for every p=(i,j) in S the exact formula is

    l_p = min(A_i,B_j,L if p>=p* coordinatewise, otherwise +infinity).

Proof: l_p is at most both axis lengths and, when applicable, at most L by monotonicity. If its successor is itself then l_p=P and both axis lengths equal P. Otherwise descend the successor edge by m. Its source p-m is either on an axis (possibly the origin), or strictly mixed. In the first case its length equals l_p and monotonicity between that axis source and the corresponding axis projection of p gives equality with one axis length. In the mixed case the descended target necessarily is (0,0), hence the source is exactly p*. The displayed formula follows. No genericity or rationality assumption on phases is used.

In particular, apart from the positive support S itself, an arbitrary number of internal 3-coordinate exclusion thresholds is unnecessary: the representative domain is described by the two axis length sequences and at most one extra corner cap. A single mixed corner cap corresponds to the positive relation (L,p*) mapping to the identity.

## 2. Successor regions and exact balance

For each integer difference d=sigma(p)-p occurring among the positive cells, use the coordinatewise positive and negative parts d+,d-. Put

    T_d = {z in N^2: d-+z in S and sigma(d-+z)=d++z}.

Each T_d is a finite downset. Indeed if z is in T_d and 0<=z'<=z, subtract z-z' from both endpoints, and apply successor descent. For d=0 the singleton version applies. The gap length L_d is constant on T_d: it is the strictly positive forward phase difference d.u modulo P for d nonzero, and P for d=0. Distinct d may have the same L_d.

The translated downsets d-+T_d partition S, and so do d++T_d, because sigma is a permutation. If m_d=|T_d| and V=sum_p l_p=qP, then

    sum_d m_d d = 0,
    sum_d m_d L_d = V.

The source and image decompositions are stronger than these scalar equalities. For every component Q the sum of lengths of its cells must be P. Equivalently, for a primitive q-th root zeta and each k=1,...,q-1,

    sum_(i,j in S) l_ij zeta^(k*(ir+js)) = 0.

A useful sufficient moment condition follows from the ordinary two-dimensional weighted downset bound on T_d. For completeness, if H=max_(z in T_d) c(z), summing the reflection inequality on each coordinate column gives 3 sum c(z)<=2H |T_d|. Here H<=D-c(d-)-L_d. Thus

    mu <= 2D/3 + [sum_d m_d L_d (2c(d-)-L_d)]/(6V).

This is a rigorous sufficient inequality, not a claim that the correction has the required sign for all diagrams. It can be tightened by using the exact mean c(z) on each T_d. The main unresolved task is to combine the translated partitions, gap identities, and the diameter constraints in a sign argument.

## 3. All-size single-axis plateau theorem

Suppose, after possibly interchanging the jumps, the length on each positive row i is constant: l_ij=A_i for 0<=j<=J_i. The numbers A_i>0 and J_i>=0 are nonincreasing with i. Suppose additionally that A_i>=y whenever J_i>0 (no lower bound is required on a row containing only its axis cell). Then the strict mean bound holds:

    mu < 2D/3.

Proof. Write B_i=y J_i and R_i=A_i+B_i. The row has volume W_i=A_i(J_i+1), and conditional mean cost xi+R_i/2 by uniform reflection in the discrete j and continuous t coordinates. The sequence R_i is nonincreasing and R_i<=D-xi. Put

    g_i=W_i/R_i=A_i(B_i+y)/(y(A_i+B_i)).

For A>=y and B>=0 this ratio is nondecreasing in A and B: after removing the positive factor 1/y, its partial derivatives are B(B+y)/(A+B)^2 and A(A-y)/(A+B)^2. When B=0 the ratio is exactly 1, and when A>=y the ratio is at least 1. Hence g_i is positive and nonincreasing throughout, including the final rows with B_i=0. For every nonempty prefix of rows the arm lemma applied to R_i (extended by zero, and scaled by D) gives

    sum_(i<=k) R_i (2D/3-xi-R_i/2) > 0.

Abel summation with the nonincreasing positive multiplier g_i now proves

    V(2D/3-mu)
      = sum_i g_i R_i(2D/3-xi-R_i/2) > 0.

This is an arbitrary-support-size theorem; it does not assume q small or any arithmetic phase alignment. The general min-of-two-axis case, and the rows with A_i<y and J_i>0, are not covered by this argument.

## 4. Exact obstruction to a purely downset/corner proof

The geometric formula in section 1 alone is not sufficient. In diameter units D=60, take x=y=11, row lengths (6,4,3,2,1,1), and axis sequences

    A=(57,49,38,27,16,3), B=(57,49,33,27,16,5).

Set l_ij=min(A_i,B_j,14 if i,j>=1 else +infinity). This is a genuine abstract monotone positive-length downset with exactly one mixed cap. All cells satisfy xi+yj+l_ij<=60, and equality occurs. Direct integer arithmetic gives V=404 and twice the first moment 32464. Its ratio is

    32464/(2*60*404) = 2029/3030 = 0.669636963696... > 2/3.

Equivalently sum l_ij(4D-6c_ij-3l_ij)=-432. It is not a circle model. Every gap is an integer; component mass balance would force P=404/q to be an integer and q<=17. Thus q is 1,2,4. All generating residue pairs at q=2 and q=4 already fail component mass balance. Up to multiplying residues by a common unit, the mass vectors at q=2 for (r,s)=(1,0),(0,1),(1,1) are (269,135), (267,137), (216,188). At q=4 for (1,0),(0,1),(1,1),(1,2),(2,1),(1,3) they are respectively (203,94,66,41), (206,96,61,41), (131,106,85,82), (136,80,133,55), (141,82,126,55), (117,93,99,95). These lists cover all pairs with gcd(q,r,s)=1 since at least one residue is odd. In q=1 all starts must be integer phases because their cyclic gaps are integers and one start is zero. The exceptional strict mixed cell (1,1) must precede the origin, so u+v=390 mod 404. There are exactly 404 candidate u values. Directly sort the 17 phases and compare successive gaps with the specified lengths: 368 candidates give distinct phases, only two of these have origin gap 57, and neither realizes the full array. The companion small exact checker records the finite arithmetic. We do not infer a counterexample to the original metric from this abstract construction.

The obstruction shows that one must preserve successor consistency or other genuine lattice constraints; simply extending the cap-vertex moment proof to arbitrary abstract one-corner downsets is impossible. The no-extra-corner abstract inequality is a separate possible lemma, not established here.
