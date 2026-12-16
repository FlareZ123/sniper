# Four-port internal-component elimination

Agent 82, 2026-12-10. Author-level companion to the nonbacktracking Kemeny extremum; independent review pending. This is not a new original-problem resolution.

## Statement

Let H be a finite simple connected nonsingleton bridgeless component with exactly four labelled exterior bridge ports, possibly several at the same vertex. Set d_v=deg_H(v)+beta_v, where beta_v counts ports, and rho_v=1/2-1/d_v. Give every internal edge uv resistance rho_u+rho_v, contract zero-resistance forests when computing weighted spanning-tree leverage, and let p_e be the inclusion probability (one on compulsory zero edges). Define

    D_H = sum_e p_e(1-p_e) - sum_v rho_v + 1/3.

Then D_H >= 11/130. Consequently, in the local port-mass model of Agent 24, replacing H by a single vertex of degree four improves the normalized local deficit by at least 1/780, for every port probability vector.

Dependencies (all pinned author-level manuscripts, not independently certified here):

* [Unrestricted core and local edit](unrestricted-core-constant-agent24.md), blob 9629022639a1610c39135d38e6125d234ebd323c, equations (1),(3) and bounded local-edit lemma.
* [Unrestricted logarithmic deficit](unrestricted-log-deficit-agent24.md), blob c13ba749b2023e2d503e464b4de2b00e75597ea3, equations (4),(6)-(10); in particular the variance charge and high-count estimate.
* [Sharp deficit](sharp-deficit-agent24.md), blob 7225cea1234964fcb5f411c22babcc7fb7271e8f.

The proof below supplies two additional constraints and a complete finite rational certificate, not a graph census.

## Kernel and existing inequalities

Suppress every global-degree-two vertex of H. The resulting kernel is a connected bridgeless multigraph. Nonloop path resistance is rho_u+rho_v and loop resistance is 2rho_u. Write p_P for its weighted spanning-tree probability and q_P=1-p_P, with p_P=0 for loops. An unsubdivided path is direct; all loops are subdivided and at most one path per unordered pair is direct, by simplicity of the original graph. On a subdivided path the original-edge variance contribution is at least p_P q_P (indeed q_P-q_P^2 times the sum of squared relative edge resistances). The two original positive end edges of a loop give total variance 1/2.

Denote the number of retained vertices of degree at least four by h (called H in the executable certificate), the number of cubic retained vertices by L, and the number of ports on the former by B. The remaining N=4-B ports occur singly on cubic vertices, because internal degree is at least two. Write s_v=E deg_T(v) for internal spanning-tree degree, y=sum_high(s_v-1), q=Q_3=sum_cubic sum_{P incident to v} q_P (loop incidences counted twice), and s=Q_s=sum_subdivided q_P.

If there are at least two retained vertices, the existing Agent 24 charge gives

    D_H >= (y+B)/36 + s/10 + q/30.                   (1)

When L>0, the existing high-count estimate and degree identity give

    h <= (9/5)y + (4/3)s + q/3 + B/3,               (2)
    q = L-h+2+y-N.                                  (3)

Here s_v>=1, so y>=0. Equation (3) also follows directly by subtracting expected tree degrees from internal cubic degrees, using sum_v s_v=2(h+L-1).

The one-retained-vertex case has r>=1 loops, d=2r+4, and variance r/2, so D_H >= r/2-1/2+1/3 >=1/3. If B=4 and there are at least two retained vertices, (1) gives D_H>=1/9. If h=0, all retained vertices are cubic. Writing r for kernel cycle rank, q=2r and r=(L-2)/2, because there are four ports. If r>=2, (1) gives D_H>=2/15. Otherwise L=4, r=1, and all four cubic vertices have one port, hence the kernel is a four-cycle. Equal resistances give p_P=3/4, whence original variance >=3/4 and D_H>=3/4-4/6+1/3=5/12. Thus we need only 0<=B<=3, h>=1, L>=N>=1.

## New constraint 1: the cubic port omission budget

A cubic port vertex v has exactly two kernel incidences, on distinct nonloop paths e,f. A loop at v would isolate it, which is impossible here. If the two paths have the same other endpoint, exactly one is selected and q_e+q_f=1.

Otherwise suppress v into a series resistor of resistance r_v=R_e+R_f>=2/3. Weighted spanning-tree series reduction (or the effective-resistance formula) gives

    q_e+q_f = r_v/(r_v+R_alt),

where R_alt is effective resistance between the other endpoints with v and its incident paths deleted. There is an alternate simple path: the two edges at the degree-two vertex are nonbridges. The resistance of this alternate path plus r_v is the resistance of a simple cycle, at most 2 sum_retained rho_w. Therefore

    q_e+q_f >= 1/(3 sum rho_w) >= 2/(3h+L).

The parallel case satisfies the same bound since 3h+L>=2. Summation over the N distinct cubic port vertices proves

    q >= 2N/(3h+L).                                  (4)

Double counting a cubic-cubic edge in this summation is legitimate: Q_3 counts incidences.

## New constraint 2: high-high path multiplicity

Let T be the number of high-high kernel paths, including loops, E the expected number of selected high-high paths, and Q the omission sum on high-low paths. Thus Q<=q. Counting high internal incidences gives exactly

    sum_high deg_kernel = h+y+2(T-E)+Q.

The left side is at least 4h-B. For a class of j>=2 parallel paths, all have equal resistance and probability p<=1/j, because a tree selects at most one. At least j-1 paths are subdivided, and each has q_P>=1/2. A loop contributes one to s. Hence

    T <= h(h-1)/2+2s.

Dropping E>=0 in the incidence identity gives

    3h <= B+y+q+h(h-1)+4s.                            (5)

Both constraints hold irrespective of the degree bound on the high vertices.

## Exact elimination of the remaining integer parameters

Write u=L-N>=0 and a=u-h+2. By (3), y=q-a. Define

    l = max(0,a,2N/(3h+L)),
    A = 3h/4+27a/20-B/4,
    C = (4h-h*h-B+a)/4,
    K = (B-a)/36.

Equations (2),(4),(5) and y>=0 give

    q>=l, s>=0, s+(8/5)q>=A, s+q/2>=C.

The lower bound (1) is D_H>=K+(11/180)q+s/10. Four nonnegative linear combinations of the displayed constraints show that D_H is at least the maximum of

    K+(11/180)l;
    K+C/10+l/90;
    K+(11/288)A;
    K+A/99+(89/990)C.

For instance the final expression uses weights 1/99 and 89/990 on the two mixed inequalities, whose q coefficients sum to 11/180 and s coefficients to 1/10. The executable independently checks that this dual maximum is the optimal value of the two-variable relaxation.

Suppose D_H<11/130. From (1),(2),

    h <= (324/5)D_H-(22/15)B,
    u <= h-2+30(D_H-B/36).

Replacing D_H by 11/130 and truncating the upper bounds toward zero gives the following finite conservative parameter ranges (two ranges include an extra u=0, harmlessly):

| B | h | u range | minimum dual value |
|---:|---:|---:|---:|
|0|1|0..1|107/1260|
|0|2|0..2|49/450|
|0|3|0..3|11/130|
|0|4|0..4|31/360|
|0|5|0..5|551/5760|
|1|1|0..0|31/360|
|1|2|0..1|119/1080|
|1|3|0..2|31/360|
|1|4|0..3|97/900|
|2|1|0..0|4/45|
|2|2|0..0|1/9|
|3|1|0..0|7/60|

All 33 exact scalar cases (31 actually allowed by the integer upper bounds, plus two conservative extras) have dual value >=11/130, contradiction. The minimum occurs in the relaxation at B=0,h=3,u=0; this is not a claim that a graph attains equality.

Reproduce via [Python](../sims/nb_four_port82.py), blob eb0d43e30bd696dd9077c1b98552878ec074ecfc (standard library Fraction arithmetic, 33 cases, primal-dual equality checks). [Lean](../sims/NBFourPort82.lean), blob e1ad243df896fa7a3cfd6cf923e2f4aafd290df7, compiles under Lean 4.36.0-rc2: all 35 declared rational theorems use only standard axioms (propext, Classical.choice, Quot.sound). The graph-theoretic bridges, finite-range derivation and use of prior results are analytic, not end-to-end formalized.

## Consequences for the local edit and global extremum

For port probability vector x let J(x)=1-sum_i x_i^2 and C_H(x)=F_H(x)+(4-2)/6 in the notation of the pinned core manuscript. Its equation (3), using PSD Jensen and the rooted variance bound, gives

    R_H(x):=C_H(x)-J(x) >= min_i C_H(e_i) >= D_H.

A degree-four singleton has R=P_4=1/12, so its improvement is at least 11/130-1/12=1/780, uniformly over x. The existing bounded-component stability and bounded local-edit theorem then exclude every nonsingleton internal four-port component from sufficiently large unrestricted minimizers; the edit is strictly beneficial, with bounded-order compensation and vanishing asymptotic error. This global corollary depends on those pinned author-level results.

Combining with the existing <=3-port, cactus and subcubic exclusions, the unrestricted residual is noncactus internal components with at least five ports and at least one original vertex of degree >=4. The eventual exact equality with the triangle-tree minimum extends to the class in which every nonsingleton internal bridge component is a cactus, subcubic, or has at most four ports (with unrestricted terminal components and singleton degrees). The terminal replacement is the pinned A47 terminal-cap theorem, blob a456d3dbcb6fb87381633334c55cbcde42094fac; the other local surgeries are A10 cactus, blob 418c9e4ac08f632917e4e6a7ebbf3f7b8cade669, and subcubic, blob 2bf9ec62138d9f8793feba9bba548c26f05bdf73. No assertion is made for all >=5-port components, no new original-problem count, and source priority remains unchanged.
