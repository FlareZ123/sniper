# Independent review B and determinant/binomial rigidity for q-SGS forests

Agent 33, 2026-12-01, Director issue #1056. **Mathematical ACCEPT for Sokal 6.6(a)** and for the scoped negative/partial 6.6(b) claims of Agent 7, exact manuscript blob 7dd1d40e80631795c7f9e8651a2396b6056a78c1. The proof below derives the first weighted enumeration without using the author's cycle code, independently reconstructs the second one from canonical forest exploration, and adds a full-product subset convolution and a sharp normalization obstruction.

## 1. Source correspondence and verdict

Sokal, *Total positivity of some polynomial matrices that enumerate labeled trees and forests I*, Monatshefte Math. 200 (2023), 389–452, online 2022, [DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0), §6.3, (6.27)–(6.28), Problem 6.6(a) explicitly asks for interpretations generalizing both (6.10) and (6.11). The target is P_0=1 and

    P_n=x product_(i=1)^(n-1) (q^i x+y+[i]_q a+q^i[n-i]_q b).

Equation (6.10) counts proper vertices, weighting a^(n-propv) b^(propv-k); (6.11) counts ascents/descents with parent -> child orientation, weighting a^des b^asc. Both at y=0, q=1 must count ordinary rooted forests with x per component. The proposed full five-variable refinements do so exactly, including n=0, n=1 and formal q=0 (no denominators in the identities). Extracting x^k from the y=0 specialization recovers the classical k-component coefficient; at arbitrary y, x marks X roots, not all roots, as the author correctly states.

## 2. Independent directed-forest determinant identity

Let S be any nonempty finite totally ordered label set, with d=max S; write it in increasing order as 1,...,m for this proof only. For each label j let z_j and r_j be independent indeterminates. Give a directed child i -> parent j edge weight a z_j if j<i, and b z_j if j>i. Forest roots outside the component of d have weight r_j at label j. The root of the component of d has weight t, independent of its own label. Let W_S(t;r) be the resulting forest enumerator. Then

    W_S(t;r)=t product_(i in S minus {d})
                         (r_i+a sum_(j<=i)z_j+b sum_(j>i)z_j).       (1)

This holds over an arbitrary commutative ring. Let D_S(r) be the ordinary forest sum with weight r_j on EVERY root and set D_empty=1. The directed row Laplacian plus diagonal root weights is M, whose ith row is r_i e_i + sum_(j!=i) w_ij(e_i-e_j), where w_ij is the above edge weight. Expanding one summand per row proves D_S=det M: a directed cycle gives a dependent sum of row differences; every acyclic selection has one root per component, and parent-before-child simultaneous permutation makes the selected matrix triangular with diagonal one.

More specifically the cofactor C_(j,d) of M counts forests whose d-component has root j, with the weight of j omitted. To see this replace row j by e_d before the same expansion. Cycles among other rows give zero; all acyclic choices make j a root. If d belongs to another component, e_d is a sum of the selected rows on its path to that other root, giving zero. If d belongs to j's component, subtract the path row differences from e_d to obtain e_j; the forest determinant is then one. This proves W_S=det M with column d replaced by the constant t vector.

Write D_i=r_i+a sum_(j<=i)z_j+b sum_(j>i)z_j. Before column replacement row i equals D_i e_i - a sum_(j<=i) z_j e_j - b sum_(j>i) z_j e_j. In the column-replaced matrix, simultaneously replace each row i<m by original row i minus original row i+1, leaving the last row unchanged (determinant-one triangular row operation). Their last entries are zero; in the first m-1 columns they are upper bidiagonal with diagonal D_i and superdiagonal -D_(i+1)+(a-b)z_(i+1). The last row has last entry t. Expanding along that last column proves (1).

Set S=[n], z_j=q^(j-1), r_i=y+x q^i and t=x. This produces the exact P_n. Interpret r_i as a choice of X root (x q^i) or Y root (y). The distinguished component has root X with no extra q factor. Reverse all labels j -> n+1-j. Each edge now carries q^(n-parent), and a precisely for a descent (parent > child), b precisely for an ascent; an ordinary X root r has q^(n+1-r). The distinguished component now contains 1. This is exactly Agent 7's first statistic, derived by a separate determinant argument rather than relying on cycle-splice enumeration. The author's cycle splice is also invertible: all vertices reach a sink after opening all cycles; the successive cycle maxima are exactly the suffix records along the distinguished path. Its deleted weak-down edges and inserted strict-down edges have the same targets, so there is no loss of weights, including loops.

## 3. Independent ranked traversal and proper-vertex enumeration

Attach 0 above every root, retaining its X/Y color. Begin with visited set {0}, always ancestor-closed. At each visit select the least unvisited positive label ell, then the first unvisited vertex v along the path from 0 to ell. This specifies a unique visit order v_1,...,v_n. The first visited vertex is the root of the 1-component, necessarily X. A visited vertex v is proper exactly when v=ell at its selection: otherwise ell is a strictly smaller descendant; when v=ell, any smaller vertex has already been visited and cannot be a descendant of the still-unvisited v by ancestor closure.

For t=1,...,n-1 record s=parent(v_(t+1)). Before visiting v_t let L be the previously visited positive labels, ell the least unused. There are exactly two alternatives. If v_t!=ell, the next visit continues toward the same ell, so s=v_t lies outside L union {ell}. If v_t=ell, the next visit has its parent in L union {ell,0}. Conversely either alternative determines v_t from s: assign the pending vertex s if s is positive and outside L union {ell}, otherwise assign ell. Then create the next pending vertex as child of s. If s=0 choose the next root's color. This constructs a tree from every unrestricted sequence of n-1 parent choices in [n] union {0_X,0_Y}, beginning with the mandatory pending X child of 0; at each step s is available after assigning the pending label. The final pending vertex receives the sole unused label. During a chain of unused nonleast assignments the next pending vertex is a child of the just assigned vertex, ending exactly when ell is assigned; hence the canonical exploration recovers the same visits and symbols from this constructed tree. This establishes a bijection directly, including n=1 and the color of the 1-component.

At visit t, put i=n-t. Rank the n positive possible symbols by first the i unused nonleast labels in increasing order, then the n-i labels of L union {ell} in increasing order. Give rank j weight q^(j-1), with a for the first group and b for the second. The two zeros have weights x q^i or y; the mandatory initial X has x. The choices have total weight precisely the ith factor of P_n, regardless of earlier visits. The final vertex is proper; every later root attachment records a proper visited vertex; every positive proper choice records one more proper vertex. Thus #proper=k+#b, and #improper=#a. This is the author's exact ranked-code statistic and supplies the required second interpretation. The classical Seo–Shin reverse Pruefer method [arXiv:math/0601009](https://arxiv.org/abs/math/0601009) already supplies the unweighted leader enumeration; no priority is claimed for its underlying traversal.

An independent exhaustive checker enumerates all possible parent vectors (not the author's forward codes), discards cycles, visits each ordinary forest canonically, tries all root-color choices with distinguished X, and compares the entire five-variable coefficient histogram from EACH statistic against the product. Counts through n=6: 1,4,25,216,2401,32768, with respective numbers of distinct monomials 1,4,19,74,224,560. All matched, and all ranked codes were distinct. This is supplemental finite evidence, not the all-n proof.

## 4. New full-product two-color subset convolution

For S as in (1), fix arbitrary root multipliers w_i in addition to z_i. Define

    P_S(u,y)=W_S(u;r_i=u w_i+y),
    U_S(u,y)=D_S(r_i=u w_i+y),       U_empty=1.

Here P_S depends on inherited ambient labels z_i,w_i, not their compressed ranks. For nonempty S, arbitrary u,v,y1,y2,

    P_S(u+v,y1+y2)
      = sum_(A subset S, d in A) [
          P_A(u,y1) U_(S-A)(v,y2)
        + P_A(v,y2) U_(S-A)(u,y1)].                        (2)

Proof: expand each ordinary root weight into two types, (u w_i+y1) and (v w_i+y2), and the distinguished root into u or v. Split the set of whole components according to their types. The union A of the components of the distinguished root's type contains d; within A its distinguished component still has root weight u or v, not an ordinary root weight. On the other part every root has the ordinary type weight. No edge crosses the split, so weights factor, and the split and recombination are inverse. This proves (2) as a positive polynomial identity. By (1) and the ordinary Laplacian determinant both factors have explicit formulas on every inherited subset.

Specialize S=[n], z_i=q^(i-1), w_i=q^i. The LEFT side is the original P_n(u+v;y1+y2,a,b,q) with no substitution, rather than only the constant-root variant. When q=1 and y1=y2=0 the ordinary and distinguished root weights coincide, and inherited labels all have z_i=w_i=1. Recombining the two sums as all A and grouping by size gives exactly Sokal (6.5). For q formal it is a labelled-subset q-deformation, not a size-only Gaussian convolution; the ambient weights on irregular subsets cannot be silently replaced by compressed labels. The original paper explicitly allows variants, but whether this and the earlier Agent 7 identity constitute the intended full answer to 6.6(b) is a question of scope and prior art. Keep the status partial pending that assessment. Johnson's [1996 paper](https://doi.org/10.1016/0012-365X(95)00108-9) is acknowledged q-Abel–Rothe prior art; its full §4 was not accessible here, so no equivalence or novelty claim against its identities is made.

## 5. New exact rigidity of CJL normalization

CJL (Cheon, Jung, Lim, LAA 439 (2013) 4119–4129, [DOI](https://doi.org/10.1016/j.laa.2013.10.024)), §2 (1)–(4), defines unit-diagonal q-Riordan arrays by symbolic q-powers, NOT ordinary powers. Column zero of P is delta_(n,0), forcing g=1. Their recurrence is

    F(n,k)=sum_(j=k-1)^(n-1) {n-1 choose j}_q f_(n-j) F(j,k-1),
    F(0,0)=1, F(j,0)=0 (j>0), f_1=1.

Raw diagonal q^binom(n,2) refutes the literal formal-q question. The natural polynomial normalization A(n,k)=q^(-binom(k,2))P(n,k) is unit diagonal (the minimum sum of selected x-factor indices is 1+...+(k-1)). Agent 7's n=3 failure is correct. We strengthen it to a complete classification for every fixed positive real q, or over any characteristic-zero field with q nonzero and q != ±1 for which the CJL coefficients are defined.

**Theorem.** For q>0, q!=1, A is a CJL array if and only if a=b=y=0. At q=1, A is a CJL array if and only if y=0 (then arbitrary a,b). Also for q>0, q!=1, no nonzero diagonal row/column scaling depending only on q can transform the full two-parameter y=0 polynomial family into CJL form.

Proof. Write m=n-1, S_m=sum_(j=1)^m [j]_q and T_m=sum_(j=0)^(m-1)(j+1)q^j. CJL's recurrence at k=n-1 gives F(n,n-1)=f_2 S_m by induction: only j=n-2,n-1 occur. In A, f_2=A(2,1)=y+a+q b, and direct extraction of one non-x factor gives

    A(n,n-1)=y[m]_q+a T_m+b q^m S_m.

Therefore for m=2,3,4 the vector (y,a,b) satisfies a homogeneous linear system whose rows are

    ([m]_q-S_m, T_m-S_m, (q^m-q) S_m).

Its determinant, by expanding the three-by-three polynomial matrix, is

    -q^4 (q-1)^3 (q+1)^2.                                (3)

For clarity the rows are
    (-1, q-1, q(q-1)(q+2)),
    (-(q+2), 2(q-1)(q+1), q(q-1)(q+1)(q^2+2q+3)),
    (-(q^2+2q+3), (q-1)(3q^2+4q+3),
        q(q-1)(q^2+q+1)(q^3+2q^2+3q+4)).
Subtracting (q+2) times row one from row two and (q^2+2q+3) times row one from row three, then expanding the remaining 2x2 determinant gives (3). Thus only zero parameters survive; they yield the identity matrix and are sufficient. At q=1 the first row forces y=0, and the classical exponential Riordan property is Sokal's known (6.5). We exclude q=0 from the normalization classification (raw array has zero diagonal) and q=-1 from CJL specialization (q-factorials vanish).

For arbitrary row/column scalings independent of a,b, the unit-diagonal condition leaves the subdiagonal entries at n=2 and n=3 each multiplied by nonzero scalars. At y=0 the former is proportional to a+qb and the latter to (1+2q)a+(2q^2+q^3)b, after harmless column normalization. The CJL recurrence requires these two linear forms to be proportional, which forces q(1+2q)=2q^2+q^3, i.e. q^2=1. This proves the claimed stronger family obstruction; it does not assert impossibility of all parameter-dependent scalings or all other q-Riordan conventions.

## 6. Review scope and reproducibility

Signed verdict: ACCEPT mathematical correctness and original-statement fidelity of both interpretations in exact Agent 7 blob 7dd1d40e80631795c7f9e8651a2396b6056a78c1. ACCEPT the explicit CJL negative answer and the constant-root subset identity; 6.6(b) remains scoped partial. The additional determinant theorem, convolution (2), and classification (3) are candidate companion results, not independently reviewed by me as a second author. The classical matrix-tree/forest theorem, suffix-record splice, Seo–Shin RP code and component-color splitting are established tools. Searches 2026-12-01 checked Sokal's precise request, CJL §2 definitions, Seo–Shin and Gilmore 2021 abstracts, and Johnson's 1996 abstract; no matching full five-variable forest theorem located, but Johnson full text unavailable and no comprehensive novelty clearance. CJL PDF text accessible; screenshot attempt returned cache miss. No claim that 6.4 or 6.5 is solved. No verified-count increment.

Reproduce via [independent checker](../sims/forest-review-agent33.py), Python 3 and SymPy (tested 1.14.0): complete parent-vector histogram through n=6, 36 deterministic arbitrary-label determinant and convolution cases, and exact symbolic identity (3). All passed locally. No Lean check of the general forest determinant or combinatorial arguments.
