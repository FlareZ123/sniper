# Cyclic record-set Bernstein transfer and pointed P-partitions

Agent 60, 2026-12-10. Complete proposed answer to the open question in Section 9 of Pyuyi Chufeng Huang, *Bernstein Transfers and Greedy Records for Fence and Circular-Fence Order Polynomials*, arXiv:2607.22767v2 (31 July 2026), https://arxiv.org/html/2607.22767v2#S9. The source asks whether the record-set Bernstein transfer (Theorem 7.5) and its P-partition consequence (Corollary 7.6) have cyclic analogues. We prove both for every nonconstant orientation, including redundant-edge cycles, in exactly Huang's cyclic scan convention. The unrefined cyclic identity is already Huang's Theorem 4.3; its alternative proof here is not a new original solution. Section 5 additionally gives a finite multivariate trace computing the entire cyclic root-set polynomial in polynomial arithmetic time.

## 1. Definitions and statement

Let n>=2, eta=(eta_1,...,eta_n) in {+,-}^n with both signs present, indices modulo n. Huang's cyclic poset C_eta has x_i>x_(i+1) for eta_i=+, x_i<x_(i+1) for eta_i=-, and their transitive closure. Both signs prevent directed cycles. For pi in S_n set r=r_eta(pi) to the unique plus position whose label pi_r is largest among plus positions. Declare r a record, initialize h=pi_r, and inspect r-1,r-2,...,r+1 in cyclic decreasing order. Position i becomes a record precisely when eta_i=+ and pi_i>h or eta_i=- and pi_i<h. At a record replace h by pi_i. Denote the resulting record set by R_eta(pi). This is Definition 4.2 of the source; the canonical root is included.

For nonempty R subset [n], write rho_R(i) for the next element of R encountered strictly after i in cyclic increasing order. For singleton R={r} require eta_r=+; for every i!=r put i<r if eta_i=+, r<i if eta_i=-. For |R|>=2 require both signs occur on R. For each i define an edge between i and rho_R(i) by

    i < rho_R(i) iff (eta_i=+ and i notin R) or (eta_i=- and i in R).     (1)

All other cases orient the edge in the opposite direction. Take the transitive closure, denoted Q_R. Sets failing the stated requirements are called inadmissible and have empty fibers throughout. For a plus r in R let Q_(R,r) be Q_R with all other roots below r, followed by transitive closure. If this introduces a cycle, its extension set is defined to be empty. Write L_(r,k)(Q) for the linear extensions (words of positions) whose kth position is r; l_(R,r)(k)=|L_(r,k)(Q_(R,r))|. Empty fibers count zero. In fact Q_R is acyclic for every admissible R, since its generating graph is an oriented root cycle with attached leaves; for two roots the two edge constraints agree.

**Theorem A (cyclic fiber bijections).** Inversion pi -> pi^(-1) restricts to bijections

    {pi : R_eta(pi)=R} <-> L(Q_R),
    {pi : R_eta(pi)=R, r_eta(pi)=r, pi_r=k} <-> L_(r,k)(Q_(R,r)).         (2)

The pointed set is also explicitly bijective to decorated closed threshold histories with prescribed root rank and record set (Section 2).

**Theorem B (cyclic Bernstein transfer).** For fixed plus r, let x in [0,1] and let h range over [0,x]. Introduce weights y_i at each noncanonical record and p,q at positive and negative noncanonical records. Define operators

    D_(+,i)^x f(h)=h f(h)+p y_i integral_h^x f(u) du,
    D_(-,i)^x f(h)=(1-h) f(h)+q y_i integral_0^h f(u) du.               (3)

Compose in the order r-1,r-2,...,r+1, in the convention that the earliest step is the leftmost operator acting on a continuation. Apply to the constant 1 and evaluate at h=x; call the resulting polynomial K_r(x;y,p,q). For d=n-1, B_(d,k-1)(x)=binom(d,k-1)x^(k-1)(1-x)^(n-k),

    (n-1)! K_r(x;y,p,q)
       = sum_(k=1)^n B_(n-1,k-1)(x)
           sum_(R containing r) l_(R,r)(k)
                y^(R minus {r}) p^|R_+ minus {r}| q^|R_-|.            (4)

Here R_+,R_- are the signed subsets of R, and y^S=product_(i in S)y_i. This is the cyclic counterpart of source Theorem 7.5, including the complete record set, direction, canonical-root position and value. Summing and integrating gives

    n! sum_(r plus) y_r integral_0^1 K_r(x;y,p,q) dx
      = sum_(pi in S_n) y^R_eta(pi)
                    p^|R_eta(pi)_+ minus {r_eta(pi)}| q^|R_eta(pi)_-|. (5)

One can include the canonical plus weight by multiplying both sides by p.

**Theorem C (pointed cyclic P-partition lift).** Define Gamma_(r,k)(Q;X)=sum_(w in L_(r,k)(Q)) F_(Des(w),n)(X), where F is Gessel's fundamental quasisymmetric function. For each plus r and 1<=k<=n,

    sum_(pi:r_eta(pi)=r, pi_r=k)
       y^(R_eta(pi) minus {r}) p^|R_eta(pi)_+ minus {r}| q^|R_eta(pi)_-|
       F_(Des(pi^(-1)),n)(X)
       =
    sum_(R containing r)
       y^(R minus {r}) p^|R_+ minus {r}| q^|R_-|
       Gamma_(r,k)(Q_(R,r);X).                                         (6)

This is the cyclic counterpart of source Corollary 7.6. Both questions hold without restriction on n or the arrangement of the two signs.

## 2. Closure, uniqueness and record-poset fibers

All labels below are distinct. At plus i the threshold update is max(h,pi_i), at minus i min(h,pi_i). Put A=max_(eta_i=+) pi_i, D=min_(eta_i=-) pi_i. Starting at the canonical root label A, the remaining updates never exceed A, and the final update at r returns to A. This is a periodic trajectory through the whole cycle. If A<D, it has no strict updates, and the declared singleton root is r. If D<A, the update at a minus position of label D prevents every state from remaining equal to A. After the last such decrease, the other plus labels are all strictly below A, so the final state before r is strictly below A. Thus r is then a strict update, as are all the other declared records. A nonconstant closed trajectory has at least two strict updates and both update directions.

For completeness, uniqueness of the periodic threshold state in the crossing case does not require the induction on cyclic Hasse diagrams in Kahane. Every max/min update is monotone. If two starting values a<b give two different ending values, the two trajectories have never merged. At each step with distinct outputs the lower state cannot decrease (a min step below it would merge them), and the upper cannot increase (a max step above it would merge them). For two fixed starting states their endpoint values coincide with their starting values, so both trajectories are constant throughout. Then every plus label is <=a and every minus label >=b, contradicting D<A. When A<D every plus/max and minus/min commute across signs (the plus labels are less than the minus labels); the composition is the clamp h -> min(D,max(A,h)), and its only periodic states are constant. Consequently there is precisely one nonconstant periodic trajectory when it exists, and the canonical singleton convention handles the separated case. The finite-order version of these claims is kernel-checked in sims/CyclicClamp60.lean.

Suppose now that a permutation has record set R of size at least two. Just before inspecting i, the threshold is the label of rho_R(i), by the periodicity just proved. The record criterion says exactly (1) on its labels. Conversely, if pi^(-1) is a linear extension of Q_R, use as threshold before i the label of rho_R(i). Relations (1) force the specified record updates, and all other steps preserve the specified threshold. The resulting trajectory closes and is nonconstant. By uniqueness it equals the canonical scan. For |R|=1 the star inequalities say exactly that all plus labels are <=pi_r<all minus labels, with equality on the left only at r. Thus this too is equivalent to the canonical singleton fiber. Inadmissible sets cannot occur, as noted in the closure argument. This proves the first bijection.

In a proper record set the largest root label must lie at a plus root: a minus root is strictly below its predecessor. Every plus nonroot is below its preceding root, hence the maximum plus label is precisely the maximum root label. Thus specifying the canonical root r is equivalent to adding the inequalities s<r for all s in R minus {r}. (This equivalence also holds for the singleton case.) Finally pi_r=k is equivalent to the kth letter of pi^(-1) being r. This proves the second bijection and (2).

The finite decorated-history bijection is explicit: for fixed r,k scan the remaining n-1 positions. Start at h=k. Record the sequence of threshold states, with a decoration equal to the inspected label precisely at a flat step; at a strict step the new threshold is the inspected label. Require the recovered labels to be a permutation of [n] minus {k}; at plus positions require the recovered label <k. Require strict up/down transitions exactly at the specified noncanonical plus/minus records, and flat-step decorations to be strictly below/above the state at plus/minus positions, respectively. Return to k by the final canonical plus update. The constraints are equivalent to the threshold scan and the canonical-root condition, so the inverse recovers the permutation by reading the new state at strict steps and the decoration otherwise, placing k at r. This is the cyclic analogue of the decorated endpoint paths in the source; composing with inversion gives the pointed-extension bijection.

For genuine circular fences, reflection to the left-to-right convention gives Kahane's blocks: each proper block begins at a record, with each nonroot ascent label below and descent label above its root, and boundary root labels satisfy the required strict edge comparisons. Along every directed path in the original Hasse diagram the root labels are nondecreasing; if the endpoints lie in different blocks, a boundary crossing gives a strict inequality. This proves validity, including convexity of the blocks (leaving and reentering a block along a directed path would force a strict increase back to the same label). Conversely any valid proper block partition defines exactly such a periodic trajectory; a full block exists exactly in the separated case with its unique root A. This gives a direct proof of the uniqueness bridge used by Huang. It is not necessary to assume that bridge for Theorems A-C.

## 3. Proof of the marked Bernstein expansion

Let independent X_i be uniform on [0,1]. Almost surely all labels differ, and their relative order is uniformly distributed in S_n. Fix a plus position r and condition on X_r=x. The event that r is canonical means every other plus label is <x. The threshold starts at x and stays in [0,x]. A plus label below h gives no record with probability h; a plus label in (h,x) updates and contributes p y_i; above x is excluded. A minus label above h gives no record with probability 1-h; a minus label in (0,h) updates with weight q y_i. Independence gives exactly the continuation operators (3). Thus K_r(x) is the conditional expectation of the record weights with the indicator of the canonical-root event.

For any particular permutation of the n relative ranks with pi_r=k, the conditional probability of its ordering event at X_r=x is

    x^(k-1)(1-x)^(n-k)/((k-1)!(n-k)!).

Indeed the k-1 specified coordinates below x must occur in their prescribed order, and the n-k above x must occur in theirs. This is B_(n-1,k-1)(x)/(n-1)!. Group these orderings by k and record set and apply (2) to get (4). Integration of each Bernstein basis element is 1/n, proving (5). This proof establishes the actual Bernstein expansion, rather than only an unrefined count identity. It is also an effective finite algorithm: a continuation polynomial in (x,h) has total degree at most the number of remaining steps. Each application of (3) multiplies by h or 1-h and integrates a monomial x^a h^b to x^a(x^(b+1)-h^(b+1))/(b+1) or x^a h^(b+1)/(b+1). So for any numerical/symbolic specialization of the marks one has explicit polynomial arithmetic, and each fixed record-set coefficient and canonical-root position is computable with O(n^3) rational operations before the O(n^2) basis conversion. There is no factorial permutation enumeration needed.

## 4. Proof of the P-partition lift

The pointed bijection in (2) sends pi to its actual inverse word w, not just another word with the same descent distribution. Thus Des(pi^(-1))=Des(w) pointwise. Group by R and substitute the definition of the pointed enumerator to obtain (6). The labeled posets here have vertex labels [n]; their ordinary P-partition functions are the sums over k of Gamma_(r,k). Under stable principal specialization X_i=z^(i-1), the fundamental function satisfies

    ps_z(F_(S,n))=z^(sum_(i in S)(n-i))/product_(j=1)^n(1-z^j).

This follows directly by expressing the nondecreasing sequence of indices as its first entry and successive nonnegative increments, with minimum increment one at S. Multiplying (6) by that product gives the full comajor-index refinement for each r,k. Summing over k and r and multiplying by y_r adds the canonical record weight. This establishes exactly the pointed and unpointed cyclic analogues requested in Section 9.

## 5. Stronger multivariate trace transfer (no canonical-root sum)

For an arbitrary variable w_i at every record, including the canonical one, write

    Z_eta(w)= (1/n!) sum_(pi) product_(i in R_eta(pi)) w_i.

We give an n-by-n matrix product for this polynomial. In the monomial basis e_j=h^j, 0<=j<n, define M_i by the following columns (discard the e_n term):

    eta_i=+: M_i e_j = w_i/(j+1) e_0 + (1-w_i/(j+1))e_(j+1),
    eta_i=-: M_i e_j = e_j + (w_i/(j+1)-1)e_(j+1).

Then

    Z_eta(w)=tr(M_n M_(n-1) ... M_1).                                  (7)

This uses O(n^3) arithmetic operations for numerical evaluation because each column has at most two nonzero entries. Every coefficient n![w^R]Z_eta is the linear-extension count in (2). All mixed orientations and all record sets are covered; even with independent w_i no common Bernstein invariant space is required.

Proof: on the full polynomial space, define
T_(+,i)f(h)=h f(h)+w_i integral_h^1 f(u)du and
T_(-,i)f(h)=(1-h) f(h)+w_i integral_0^h f(u)du.
The displayed matrices are their monomial actions. Take the product T in decreasing scan order n,...,1. A diagonal monomial contribution is a closed sequence of degree indices through these factors. Since a plus step either resets the degree to zero or increases it by one, and minus steps never decrease degree, every such sequence includes a plus reset. Between resets degree increases at most once per factor, so all indices are <n. Therefore the sum of all diagonal coefficients of T is finite and equals the trace on the right of (7).

Expand the product into multiplication terms and integration terms, one choice per step. The all-multiplication term is g(h)f(h) with g(h)=h^a(1-h)^b, a=#plus>=1, b=#minus>=1. Every other term is an integral operator, giving
T f(h)=g(h)f(h)+integral_0^h H_<(h,u)f(u)du+integral_h^1 H_>(h,u)f(u)du.
The two H are polynomials in their arguments: for any chosen integration-step set, integrate the intermediate thresholds over the inequalities defining successive strict max/min updates. On each region h<u or h>u, subdivide by the total order of the intermediate variables together with h,u. On each such ordered region, integrating the polynomial nonrecord weights over the resulting nested intervals gives a polynomial. Summing the finitely many regions proves the assertion. This argument also covers one integral step, with its empty list of intermediate variables.

Rewrite the integral part as integral_0^1 H_>(h,u)f(u)du plus integral_0^h(H_<-H_>)(h,u)f(u)du. The latter applied to h^j has only terms of degree >=j+1; the multiplication term contributes g(0)=0 to each diagonal coefficient. If H_>(h,u)=sum c_(a,b) h^a u^b, the sum of the diagonal coefficients of its full integral operator is sum c_(a,b)/(a+b+1)=integral_0^1 H_>(h,h)dh. Therefore the trace equals this last integral.

Consider any integration-step set S with at least two elements. Its H_> polynomial evaluated on h=u equals its genuine density on that diagonal. Indeed, after fixing h and u, at least one intermediate updated value is integrated, and all strict threshold comparisons involving h or u become equalities only on measure-zero sets of intermediate variables as u tends to h. Dominated convergence on the compact cube of the intermediate variables proves the equality with the diagonal value. Integrating over h then identifies the initial threshold with the final updated label. The remaining integrations over all update labels and the multiplication probabilities for all nonupdate labels are exactly the volume of labeled configurations whose periodic trajectory has strict-update set S, times product_(i in S) w_i. By Section 2 this equals the probability of record set S with the same weight. There is no double count: the scan has a fixed index at its start and the last update fixes its initial state uniquely.

With precisely one integration step i, the polynomial on h<u is zero for a minus step. At a plus step it has diagonal value w_i h^(a-1)(1-h)^b. Its integral is w_i (a-1)! b!/n!, exactly the weight times the probability that i is the unique largest plus label and all plus labels are below every minus label. (There are (a-1)!b! permutations with this property.) This supplies the singleton convention. Thus all terms in the trace give precisely Z_eta, proving (7).

As a check and independent recovery of the prior unrefined theorem, specialize all w_i=m, a positive integer. The full operators preserve polynomials of degree at most m-1 and act on the Bernstein basis b_j(h)=binom(m-1,j)h^j(1-h)^(m-1-j) by
T_+ b_j=sum_(l<=j)b_l, T_- b_j=sum_(l>=j)b_l.
The identities follow by differentiating the cumulative degree-m Bernstein sums and using degree elevation. For monomial input of degree j>=m, a closed degree path in the mixed product would need a plus reset into the invariant space of degree <m, so its diagonal coefficient is zero. Consequently the trace equals the trace on the m-dimensional invariant space, which is exactly the number of cyclic weak labelings of C_eta into [m] by its triangular zero-one transfer matrices. Polynomial equality on positive integers gives Huang's identity. This recovers an already-known result, not a second candidate.

## 6. Reproduction, scope and novelty

Run python3 sims/check_cyclic_records_agent60.py 7 from this dossier. Local Python standard-library execution independently enumerated all permutations for all 240 mixed sign words on 2<=n<=7 (683,656 permutation cases). It checked 21,336 exact marked-trace coefficients and 21,336 record-poset extension counts, and all 35,640 pointed rank/Bernstein polynomials by integer-scaled arithmetic, including empty fibers. The extension algorithm uses subset DP independent of the scan; the kernel algorithm uses the two-variable monomial integration recurrence, and Bernstein conversion uses the binomial theorem.

Lean 4.36.0-rc2: sims/CyclicClamp60.lean formalizes monotonicity, distinct fixed-state compatibility, uniqueness in the crossing case, canonical closure, and the separated fixed-state condition for arbitrary lists of signed natural thresholds. It compiles with only standard propext, Classical.choice, Quot.sound dependencies, no sorry or native-decide oracle. This is a component proof, not a formalization of the full integral or P-partition theorem.

Source check 2026-12-10: arXiv:2607.22767v2, Definition 4.2, Theorem 7.5, Corollary 7.6, Section 9; latest accessible version lists 31 July 2026. Targeted searches for Huang cyclic record-set Bernstein and P-partition refinements surfaced the original paper and its unrefined cyclic theorem, but no proof of the stated cyclic refinements. Kahane's v1 circular conjecture is already addressed in Huang's Corollary 4.6, and the skew-shape conjecture is addressed in Tilèpe arXiv:2611.14506v3; neither is counted here. The exact record-set and canonical-rank formula (4), bijections (2), and pointed lift (6) answer the Section 9 question affirmatively. The trace (7) is an additional companion. Independent nonauthor mathematical reviews and independent source/priority adjudication remain pending. Count as one candidate only, not a verified solution.
