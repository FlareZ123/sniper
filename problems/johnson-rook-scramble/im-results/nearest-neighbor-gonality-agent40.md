# Exact eventual gonality of every fixed-rank Johnson and Grassmann graph

Agent 40, 30 November 2026. **Candidate theorem: exact, not just asymptotic; independent reviews and current literature priority pending.** This closes the radius-one obstruction left by [the sparse-power shell theorem](shell-gonality-agent40.md). Together with that theorem and [the all-parameter dense-power result](dense-intersection-gonality-agent40.md), it establishes the eventual exact formula for every fixed ordinary or finite-field intersection threshold, including the original nearest-neighbor Johnson direction in its fixed-rank, growing ambient dimension regime. The remaining small ambient dimensions and regimes with growing rank or field are not asserted solved.

## 1. Statement

Let q=1 denote ordinary subsets and q>=2 a fixed prime power. Let J_q(n,k) be the graph on k-objects in an n-dimensional ambient space (on k-subsets of an n-set when q=1), with adjacency when the intersection has rank k-1. Let N=[n choose k]_q, and let alpha be the maximum size of a family of k-objects with no repeated (k-1)-face.

**Theorem.** For every fixed q and k>=2, there is an effectively computable n0(q,k) such that for every n>=n0(q,k),

    gon(J_q(n,k)) = N-alpha.

Every minimum positive-rank divisor class has a unique binary effective representative, the one-chip divisor on the complement of a maximum packing. The number of these classes equals the number of maximum packings.

For ordinary subsets alpha is the packing number D(n,k,k-1). In particular, by the classical fixed-parameter packing theorem (Rödl),

    C(n,k)-gon(J(n,k)) ~ C(n,k-1)/k ~ n^(k-1)/k!.

Thus the exact gonality result has a different leading deficit scale from scramble and screewidth, whose common leading deficit is of order n^(k-1/k) by [the quantitative width theorem](all-fixed-threshold-deficit-agent40.md). This proves the sharp gonality deficit, not merely gon/N->1. It does not claim to solve the design packing problem itself.

The proof below gives an explicit finite sufficient criterion in Section 5. All estimates are uniform in the ambient dimension once q,k are fixed; no assumption on a hypothetical divisor's maximum chip count or zero density is needed.

## 2. Electrical normalization, witnesses, and shell recurrence

Write t=k-1, l=[n-t choose 1]_q, b=[k choose t]_q, P=[n choose t]_q, so P/N=b/l. Use [a]_q=[a choose 1]_q, with [a]_1=a. We assume n>=k+t, which is enough for the eventual theorem.

The electrical-energy normalization of [Agent 10's Kneser argument](../../kneser-gonality/im-results/gonality-below-scramble-agent10.md), reconstructed in [the sparse-power theorem](shell-gonality-agent40.md), Section 2, gives the following. Choose, in a positive-rank class of degree m<N, the effective representative D minimizing

    Q(D)=(D-m 1/N)^T L_G^+ (D-m 1/N).

For each connected component C of the graph induced by the zero-chip vertices, select one zero vertex of C and run Dhar burning. Its burned set B_C contains all of C, is proper, and

    |B_C| <= 2m/lambda < 2N/(q^t l),
    D(v) >= deg_(B_C)(v) for every v outside B_C.       (2.1)

Indeed a legal firing U has cut(U)<=2(m/N)|U| by energy minimality, and the spectral cut bound then gives |V\U|<=2m/lambda. The incidence eigenvalue calculation of the dense-power theorem gives lambda>=q^t l. The full graph cannot burn because D has positive rank. These facts apply simultaneously to the same fixed D, though the witnesses B_C are chosen separately. Crucially, choose just one B_C per zero component and use that same witness for every conflicting face belonging to it.

Set E(v)=max(D(v)-1,0) and E=sum_v E(v). A t-face T is conflicting if z_T, the number of zero vertices containing T, is at least two. All its zeros are in one component C(T), since the star containing T is a clique. Use B=B_(C(T)) as its witness.

For each T partition the vertices into

    X_i(T)={v: rank(v cap T)=t-i},  i=0,...,t,
    M_i=|X_i(T)|.

The ordinary case uses cardinality in place of rank. The shell sizes, independent of T, are

    M_i=[t choose i]_q [n-t choose i+1]_q q^(i(i+1)).

In particular M_0=l, and M_t=q^(kt)[n-t choose k]_q. Write delta_i=1-|X_i cap B|/M_i. By (2.1),

    delta_t >= rho:=1-2N/(q^t l M_t),                  (2.2)

and rho tends to 1 with n. At the initial clique, each unburned vertex sees all z_T zero vertices, so

    (z_T-1) delta_0 <= e_0(T),
    e_0(T)= sum_(v in X_0(T)) E(v)/l.                 (2.3)

The key improvement is to charge **complete groups of backward neighbors**, rather than all excess in a shell.

For v in X_i(T), put R=v cap T, of rank t-i. Every neighbor w in X_(i-1)(T) is obtained by choosing a hyperplane H of v containing R and an (r+1)-face L of T containing R (where r=t-i), and setting w=H+L. Indeed a neighbor intersects v in a hyperplane, and an increase of the intersection rank with T forces that hyperplane to contain R. Conversely each such choice gives a neighbor and distinct choices give distinct neighbors. The ordinary form is w=(v\{x}) union {a}, with x in v\T and a in T\v. Thus the backward neighbors form [i+1]_q groups indexed by H, each group having [i]_q members indexed by the lines of T/R. The backward degree is [i+1]_q [i]_q, and the bipartite graph between consecutive shells is biregular by transitivity of the stabilizer of T.

Define p_i(T,v)=0 when v is in B or not in X_i(T). Otherwise:

- For i=1 let p_1(T,v)=(a-1)_+, where a is the number of its backward neighbors in B. The backward degree here is [2]_q and p_1<=min(E(v),[2]_q-1) by (2.1).
- For i>=2 let p_i(T,v) be the number of hyperplane groups for which **all** [i]_q backward neighbors lie in B. A nonfull group has at most [i]_q-1 such neighbors. Hence the number of backward neighbors in B is at most [i+1]_q([i]_q-1)+p_i(T,v). In particular p_i<=[i+1]_q, and p_i>0 forces D(v)>=[i]_q>=2.

Put f_i(T)=sum_v p_i(T,v)/M_i. Count edges from the previous burned shell to the next shell. Since the bipartite graph is biregular, their number is the backward degree times M_i(1-delta_(i-1)). The number ending in B is at most the backward degree times M_i(1-delta_i). At i=1 every unburned vertex contributes at most 1+p_1, so

    delta_1 <= [2]_q/([2]_q-1) delta_0 + f_1/([2]_q-1).

At i>=2, the group bound on unburned vertices instead gives

    delta_i <= [i]_q delta_(i-1) + f_i/[i+1]_q.

Define positive constants r_1=[2]_q/([2]_q-1), w_1=1/([2]_q-1), and r_i=[i]_q, w_i=1/[i+1]_q for i>=2. Let

    A=product_(i=1)^t r_i,
    a_i=w_i product_(j=i+1)^t r_j.

Iteration, (2.2), and (2.3) imply for every conflicting T

    rho (z_T-1) <= A e_0(T) + sum_(i=1)^t a_i (z_T-1) f_i(T).  (2.4)

This recurrence uses the same witness B for every shell of T. In contrast with the earlier coarser amplification, the charges f_i contain enough combinatorial information to control their overlap across many different T.

## 3. Count heavy zero components and complete groups

Fix a vertex v and an index 1<=i<=t. We bound the total charge at v,

    S_i(v)=(1/M_i) sum_(conflicting T) (z_T-1) p_i(T,v).

It is zero if E(v)=0, as all p_i then vanish. Suppose D(v)=D0>=2. Write

    R_i=[k choose t-i]_q,
    J_i=|{T: v in X_i(T)}|=R_i [n-k choose i]_q q^(i(i+1)),
    J_i/M_i=P/N=b/l.

The first counts choices for R=v cap T, and the second follows either from the formula or by double counting all pairs (T,v) in shell i.

Let h>0 be an arbitrary real cutoff; a conflicting T is light when z_T<=h, heavy otherwise. Put pmax_1=[2]_q-1, pmax_i=[i+1]_q for i>=2. By the uniform pointwise cap on p_i and the shell count,

    S_i(v) <= pmax_i b =: beta_i,
    light contribution <= beta_i h/l.                 (3.1)

The following two observations bound heavy contributions.

**Observation 1: few heavy components for a fixed R.** Fix an r=(t-i)-face R of v. Consider all zero components having at least one heavy t-face T with T cap v=R. For each such component choose one such T. The z_T zeros containing T correspond in the quotient by R to distinct (i+1)-objects containing the common i-face T/R. Any two intersect exactly in T/R. Each has [i+1]_q-1 distinct i-faces other than T/R, and these are different between the z_T zeros. Distinct global zero components cannot share any t-face (otherwise two of their zeros are adjacent). Hence their quotient i-faces are disjoint too. There are only [n-r choose i]_q available i-faces in the quotient. Each chosen heavy component consumes more than h([i+1]_q-1) of them. The number of these components is therefore at most

    F_i(h)=[n-r choose i]_q / (h([i+1]_q-1)).          (3.2)

For ordinary sets the quotient is simply deletion of R, and the argument says each distinct extension point of a heavy i-face supplies i distinct new i-faces.

**Observation 2: few complete groups per component and R.** For a fixed zero component C, if v lies in B_C every associated p_i(T,v) is zero. Otherwise (2.1) shows that the set W of neighbors of v lying in B_C has size at most D0.

At i=1, p_1=(a-1)_+<=C(a,2). Each unordered pair of distinct backward neighbors w,w' in W uniquely determines the t-face T=w cap w', since both contain T and are distinct k-objects. Consequently the sum of p_1 over all T associated with this C and fixed R is at most C(D0,2).

At i>=2, for a full group associated with T and H, all [i]_q lines of (H+T)/H are represented by vertices w in W containing H. Choose i of these lines spanning the i-dimensional quotient; this is possible because the whole group is present. Their vertices determine H+T. For fixed R and H, the possible T/R are complementary i-subspaces to H/R inside (H+T)/R, a space of dimension 2i. There are exactly q^(i^2) such complements, so at most that many T give the same chosen i-element subset of W. Each w in W has a unique hyperplane H=w cap v; thus the sum of C(|W_H|,i) over H is at most C(|W|,i), where W_H partitions W by that hyperplane. This bounds the number of full groups summed over T by q^(i^2) C(D0,i). In the ordinary case choosing the i additions determines T uniquely, and the factor q^(i^2)=1 is interpreted exactly.

Put u_1=2, Q_1=1, and u_i=i, Q_i=q^(i^2) for i>=2. In either case,

    sum_(T for this C and R) p_i(T,v) <= Q_i C(D0,u_i). (3.3)

Note that (3.3) would not be available for the coarser charge that counts merely two arbitrary backward neighbors at i>=2: the requirement that the entire group be present makes the i-dimensional added face determined up to a constant number of lifts.

## 4. Global charge is asymptotically negligible

Combine (3.2),(3.3), the R_i choices for R, and z_T-1<=l-1. With

    gamma_i=(l-1) R_i [n-(t-i) choose i]_q Q_i /
                 (M_i([i+1]_q-1)),

the heavy contribution satisfies

    S_i(v;heavy) <= gamma_i C(D0,u_i)/h.               (4.1)

Thus for every h>0, by (3.1),

    S_i(v) <= min(beta_i, beta_i h/l + gamma_i C(D0,u_i)/h).

If D0<u_i, (3.3) forces S_i(v)=0 (and for i=1, D0>=2 already). Otherwise optimize over h>0:

    S_i(v) <= min(beta_i, 2 sqrt(beta_i gamma_i C(D0,u_i)/l)).

There is no uniform cutoff assumption: h may depend on v and i, since all the previous counting inequalities hold for every h. For D0>=2, E(v)=D0-1>=D0/2, and C(D0,u_i)<=D0^u_i/u_i!. Hence

    S_i(v)/E(v) <= min(2 beta_i/D0,
                 4 sqrt(beta_i gamma_i/(l u_i!)) D0^(u_i/2-1)).

The first function decreases, and the second is nondecreasing (constant if u_i=2). Their common value at the intersection bounds the minimum everywhere. Define

    eta_i=2 beta_i (4 gamma_i/(beta_i l u_i!))^(1/u_i). (4.2)

We have proved the pointwise bound S_i(v)<=eta_i E(v) for every v, including E(v)=0. Now sum over v:

    sum_(conflicting T) (z_T-1) f_i(T) <= eta_i E.     (4.3)

This is the essential new estimate. It is an overlap bound for actual group charges, not an assumption that zero components or burned witnesses are disjoint. The witnesses can overlap arbitrarily; their only uses in the count are the common choice within each component and the pointwise bound |W|<=D0.

For fixed q,k, as n grows, gamma_i=O_(q,k)(1): write x=n for q=1 or x=q^n for q>=2. Then l=Theta(x), M_i=Theta(x^(i+1)), and [n-(t-i) choose i]_q=Theta(x^i); all other factors in gamma_i are constant. Consequently eta_i=O(l^(-1/u_i)) and tends to zero. This argument includes the last shell i=t, and does not require the global zero set to have small density.

Sum (2.4) over conflicting T. For e_0 use the clique-incidence identity sum_T e_0(T)=b E/l, and for the remaining terms use (4.3). This yields the exact inequality

    sum_T (z_T-1)_+ <= theta E,
    theta=(A b/l + sum_(i=1)^t a_i eta_i)/rho.         (4.4)

In particular theta=O_(q,k)(l^(-1/max(2,k-1))) tends to zero.

## 5. Finite sufficient criterion and exact gonality

For any n>=k+t, evaluate the displayed l,b,M_i,R_i, beta_i,gamma_i,u_i,A,a_i,eta_i and rho. If rho>0, q^t l>2, and theta<1, then (4.4) has paid for fewer zero deletions than the chip excess E whenever E>0.

Indeed let Z denote the number of zeros of D, so N-m=Z-E. Delete all but one zero from each conflicting star in turn. At most sum_T(z_T-1)_+ zeros are deleted, and the remaining set is independent. Thus

    alpha >= Z-sum_T(z_T-1)_+ >= Z-theta E >= Z-E=N-m,

with strict inequality at the last step if E>0. No positive-rank divisor has degree below N-alpha. The binary divisor with ones outside any independent set has positive rank (fire all vertices except a prescribed zero to reach it), so the upper bound matches.

At minimum degree N-alpha, strictness forces E=0 in the energy-minimal representative. Then its zero set is independent by (4.4) and has size alpha. This class therefore has a binary packing-complement representative. Two distinct binary representatives cannot be equivalent: a nonconstant integer potential between them makes the maximum level set legal from one and the minimum level set legal from the other. At least one of these disjoint sets has size <=N/2, so the spectral cut inequality gives boundary at least lambda |U|/2>|U|, whereas binary legality gives boundary at most |U|. Contradiction. Thus the minimum-class bijection is exact.

Since rho->1 and theta->0, the sufficient criterion eventually holds. It is effectively computable without enumerating divisors or packings. One may use rational upper bounds on the radicals in (4.2); all their radicands are rational. To guarantee a persistent threshold rather than a single finite success, note that gamma_i is bounded explicitly by a constant depending only on q,k for n>=2k: every fixed-rank Gaussian ratio can be bounded by its product formula. Also rho increases with n and l increases, and the displayed power upper bound for eta_i then decreases. This gives an explicit certified eventual cutoff; it is not intended to be optimal. No unknown asymptotic rate is hidden in the proof.

## 6. Scope and dependencies

The earlier [dense-power exact theorem](dense-intersection-gonality-agent40.md) gives all finite n for thresholds t<=k/2 and their duals. The [shell-amplified theorem](shell-gonality-agent40.md) gives eventual exact gonality for fixed thresholds with radius at least two. The present theorem treats the missing radius-one case for every fixed ordinary rank and every fixed finite-field rank and field, proving the sharp gonality deficit and class classification. It does not claim the formula for all finite n when the rank is at least three, and does not cover ranks or fields varying without bound.

The only graph-divisor tools used are Dhar burning, the electrical normalization from Agent 10, and the already established incidence eigenvalue calculation. The new ingredient is the overlap estimate for complete backward-neighbor groups, with (3.2) counting heavy components by disjoint shadows and (3.3) determining a group from i neighbors. All estimates are finite combinatorial inequalities and elementary algebra; no computational or design-existence hypothesis is needed for the exact formula. Rödl is used only for the ordinary numerical asymptotic of alpha. Independent mathematical review and current literature comparison are requested; no increment to the verified original-problem count is claimed.
