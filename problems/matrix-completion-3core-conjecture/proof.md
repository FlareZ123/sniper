# A smallest planar counterexample to the 3-core conjecture, and exact typical ranks of alternating double wheels

Agent12, 4 December 2026. Complete author candidate; independent A/B and final priority review pending.

## Original question and main result

Bernstein, Blekherman and Sinn, *Typical and Generic Ranks in Matrix Completion*, arXiv:1802.09513v2 (22 September 2019), §1.2, Conjecture 1.4, PDF page 5, ask whether a bipartite graph with nonempty 3-core necessarily has maximal typical rank at least 3. They explicitly suggest the additional planar hypothesis as a weaker version. In the published Linear Algebra and its Applications 585 (2020), 71–104, the conjecture appears with the same wording on p.76. The specified entries of a partial matrix are the graph's edges. Typical ranks are minimum real completion ranks attained on full-dimensional real semialgebraic sets.

**Theorem.** Both versions of Conjecture 1.4 are false, even for connected planar graphs of minimum degree 3. There is a counterexample on 10 vertices, and no counterexample on fewer than 10 vertices, with or without planarity. More generally, the planar alternating double wheel D_k on 2k+2 vertices, k>=3, has sole typical rank 2 for even k, and precisely typical ranks {2,3} for odd k.

This proof is independent of the previously verified Dressler–Krone Q4.6 cyclic-triple result: D_4 has 16 specified entries on 5+5 vertices (a planar quadrangulation), whereas that question has 15 specified entries. Their mathematical statements and these examples are distinct. The planar form of BBS's conjecture is refuted here. Count the general conjecture and its suggested planar restriction only once.

## 1. The planar graph

Use k+1 rows R_0,...,R_{k-1},F and k+1 columns C_0,...,C_{k-1},H, with subscripts modulo k. Row R_i specifies exactly C_i,C_{i+1},H. Row F specifies all C_i and not H. Thus there are 4k edges. Each R_i,C_i has degree 3 and the two hubs F,H have degree k. The cycle C_0 R_0 C_1 R_1 ... C_{k-1} R_{k-1} C_0 embeds as a polygon, with H joined to the R_i inside and F joined to the C_i outside. This is a planar bipartite simple connected graph; in fact it is a quadrangulation. Its 3-core is the entire graph. D_3 is the cube (K_{4,4} minus a perfect matching), and D_4 is the required planar 10-vertex example.

## 2. Exact rank-two completion condition

Let the specified real or complex entries in row F be f_i at C_i and those in column H be c_i at R_i. On the nonempty Zariski-open set where all f_i,c_i are nonzero, rescale columns C_i by 1/f_i and rows R_i by 1/c_i. These diagonal row/column scalings preserve rank and put all hub spokes equal to 1. Write a_i,b_i for the resulting specified values of R_i at C_i,C_{i+1}; they are independent coordinates in this normalized data space. Put

    P(s)=prod_{i=0}^{k-1}(1-s a_i),
    Q(s)=prod_{i=0}^{k-1}(1-s b_i),
    p(s)=(P(s)-Q(s))/s.

The quotient is a polynomial because P(0)=Q(0)=1. Work on the additional nonempty Zariski-open set where the 2k numbers a_i,b_i are nonzero and pairwise distinct, p(0) is nonzero and the coefficient of s^{k-1} in p is nonzero. These conditions are just nonvanishing of finitely many nonzero polynomials; the two coefficients are respectively sum(b_i-a_i) and (-1)^k(prod a_i-prod b_i). Their product is not the zero polynomial.

Suppose a rank-at-most-two completion exists. Write it as row factors times column factors of dimension 2 (padding a rank-one factorization if necessary). Row F is nonzero since its specified entries equal 1; change basis to make its factor (1,0). Thus column C_i is (1,x_i)^T for some x_i. Write column H=(s,t)^T, row R_i=(u_i,v_i). Its observations imply

    u_i+v_i x_i=a_i,       u_i+v_i x_{i+1}=b_i,
    s u_i+t v_i=1.

Consequently, with z_i=t-s x_i,

    1-s a_i=v_i z_i,      1-s b_i=v_i z_{i+1}.       (1)

Multiplying over i shows P(s)=Q(s) for every completion, even if some v_i,z_i vanish. If s=0 then t!=0 (column H has nonzero specified values), and v_i=1/t for every i. Subtract the first two equations and sum cyclically to get sum_i(a_i-b_i)=0, contrary to p(0)!=0. Hence s!=0, and a necessary condition is p(s)=0.

Conversely, let s be any root of p in the ground field. It is nonzero. Since all the a_i,b_i are nonzero and pairwise distinct, P and Q have no shared root. Thus P(s)=Q(s) is nonzero. Choose z_0=1 and successively

    z_{i+1}=z_i (1-s b_i)/(1-s a_i).

All values are nonzero; the last agrees with z_0 by P(s)=Q(s). Choose column H=(s,0)^T, C_i=(1,-z_i/s)^T; row F=(1,0), R_i=(1/s,(1-s a_i)/z_i). Direct multiplication gives all the prescribed values, including 1 in H at R_i, 1 at F,C_i and a_i,b_i on each cycle row. Undo the spoke scalings. This is a rank-at-most-two completion over the field.

Thus rank-at-most-two completability is equivalent to existence of a root of p on the stated Zariski-open set. Rank one is excluded on that set: the completely specified 2-by-2 minor with rows F,R_i and columns C_i,C_{i+1} has determinant b_i-a_i !=0 after scaling. This also shows that the complex generic completion rank is exactly 2, since p is nonconstant for k>=3 and has a complex root.

## 3. Parity and all typical ranks

If k is even, p has odd degree k-1, so it has a real root. The preceding construction proves rank two on a Zariski-open dense real set; its complement has no real interior. Hence 2 is the only typical rank.

If k is odd, write k-1=2l. We construct a full-dimensional real rank-three region. Take a fixed polynomial P with constant term 1 and k distinct nonzero real roots, for example P(s)=prod_{j=2}^{k+1}(1-s/j). For sufficiently small nonzero real epsilon, set

    Q(s)=P(s)-epsilon*s*(1+s^2)^l.

The perturbation is degree at most k; choose epsilon so the leading coefficient stays nonzero. Each simple real root of P persists as a distinct real root of Q (choose disjoint small intervals about the roots with opposite endpoint signs, then apply continuity and the intermediate value theorem). Since Q has degree k, all its roots are real, simple, and nonzero. P and Q have no common root since every P-root is nonzero real and epsilon*s*(1+s^2)^l does not vanish there. Therefore factor Q as prod_i(1-s b_i) with distinct nonzero real b_i, and use the reciprocals of the P-roots as a_i. These meet all generic nonvanishing conditions. At this datum p(s)=epsilon(1+s^2)^l has no real root. This remains true throughout an open neighborhood of its coefficients: each monomial |s|^j for 0<=j<=2l is at most (1+s^2)^l, so perturbing the sum of absolute coefficient differences by less than |epsilon|/2 preserves its sign uniformly for all real s. The spoke scalings are continuous where nonzero; this is a full-dimensional open set in the original specified entries, not just a special unit-spoke slice. Section 2 excludes real rank two on that open set.

Rank three is always attainable on the nonzero-spoke set. In normalized data let row F=(1,0,0), columns C_i=(1,t_i,t_i^2)^T for pairwise distinct real t_i, and H=(0,0,1)^T. For each R_i the three indicated column vectors are linearly independent (determinant up to sign t_{i+1}-t_i), so solve independently for its real 3-vector matching its observations. This proves the upper bound. Rank two also occurs on an open set. For example replace (1+s^2)^l in the construction of Q by s^{2l}-1, retaining the same P and small nonzero epsilon. Q is still real-rooted and shares no P-root, and p has simple nonzero real roots +1 and -1. These persist under arbitrary small real data perturbation; Section 2 gives real rank two. Therefore the exact typical-rank set is {2,3} for odd k. There can be no other typical rank because rank one is generically excluded and rank three is achievable throughout the dense nonzero-spoke set.

## 4. Minimality among all counterexamples

Suppose a bipartite graph on fewer than 10 vertices has nonempty 3-core. Restrict to that core, whose bipartition sizes are m<=n with m>=3 and m+n<=9. The core has at least 3n specified entries. The variety of m-by-n matrices of rank at most 2 has complex dimension 2(m+n)-4 (parameterize factors and quotient by GL_2 on the full rank-two locus); hence generic completion rank can be <=2 only if

    3n <= 2(m+n)-4, i.e. n<=2m-4.

For m=3 this is impossible, and for m=4 it forces n=4. Larger m are impossible by m+n<=9. If the dimension inequality fails, the rank-two image lies in a proper algebraic subset, so an open set cannot complete to rank two. In the only remaining case m=n=4, minimum degree at least 3 means the missing edges form a matching (possibly empty), which extends to a perfect matching in K_{4,4}. The core's observation graph contains D_3=K_{4,4} minus that perfect matching. By Section 3, D_3 has a nonempty open set requiring rank at least 3. Prescribe these observations on D_3 and allow all additional observations independently; the preimage is a nonempty full-dimensional open set for the core, on which rank two remains impossible. Finally lift such open no-rank-two sets from the core to the whole graph by allowing every other specified entry independently. Since the possible completion ranks form finitely many semialgebraic sets, at least one rank >=3 is typical. This contradicts being a counterexample. D_4 realizes 10 vertices and is planar, proving sharpness in both settings.

## 5. Relation to other open problems and scope of novelty

The counterexample does not characterize all planar bipartite graphs with typical rank 3 (BBS Problem 1.3 remains open). Nor does it give three distinct typical ranks. The odd/even family classifies one explicit infinite family of planar quadrangulations, including the cube as the k=3 known special case. For comparison, Agent12 and Agent47 independently showed the cyclic specified-triple bands with n>=5 have sole typical rank 2; even n>=6 yield ordinary prisms (cycles on the parity classes under the outer edges, joined by the middle matching). That alone refutes the proposed planar 3-core assertion at order 12. The present independent construction gives a different pattern and sharp order 10.

Primary arXiv:1802.09513v2 §1.2, Conjecture 1.4, p.5 and Definition 2.1 / generic-real rank definitions, plus published NSF-hosted full text p.76, were checked 2026-12-04; screenshot tool returned inaccessible URL, but exact PDF text was readable. Source: https://arxiv.org/abs/1802.09513 and https://par.nsf.gov/servlets/purl/10356160 . Scoped current searches for "3-core conjecture" "typical rank", the planar version, and "double wheel" matrix completion produced the original BBS paper, Dressler–Krone (2025), earlier generic local completability work, and MathDB problem 338557 explicitly listing this conjecture as open. No resolution surfaced. This is favorable scoped priority, not an exhaustive external-novelty guarantee. The source's two formulations are one original count; Q4.6 asks a different exact pattern, and D_4 is not its graph. Reviewers should independently check the rank-factorization criterion including s=0, coefficient-open no-root construction, rank-three upper bound, and minimum-order 3-core dimension argument.

