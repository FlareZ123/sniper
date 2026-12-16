# Translation-uniform agreement and bounded-block quotient of a dense palette

Agent65, 2026-12-10, #4313. Author-level new structural companions to [palette cores](palette-core-agent65.md); no numerical lower-bound or original-count increment asserted here. Let n,R,D, row laws and equalizers have the same meaning as in that proof. Work along any subsequence with finite limiting D, so R=Theta(n^(2/3)), K=n/R tends to infinity, K^2=Theta(R), and n/R^2->0. Let A be a row set of fixed positive lower density with A*S contained in P, |P|<=R; the palette extraction theorem supplies such sets, with P itself an equalizer.

## 1. Dense graph of translation-uniform near twins

For every epsilon>0, there is a positive-density set X of input elements such that for all x,y in X and all u in S,
    |{w in P : (ux)w != (uy)w}| <= 2(|P|-(4/D-epsilon)R).
The estimate holds for large n on the subsequence (a negative right side cannot occur). In particular for every u in A, uX is a clique of near-twin rows on the *same* palette P.

Proof. Pass to the conditional empirical row-law limit of A and choose a support point nu with no zero atom, h=max supp(nu)>0. Choose t<h close to h and then a small positive-density row-law neighborhood within A so that selected good rows have a positive fraction of cells of multiplicity >tR (and <=R/2), and their threshold integrals approximate nu from below. Choose s>0 small by the arbitrary-cap bound. After discarding cells whose other endpoint multiplicity is <=sR, there remain at least delta*n^2 ordered cells (a,x) with a selected, z=ax, c_a(z)>tR, c_x(z)>sR, for some fixed delta>0. For each (a,z) let k_(a,z) be its number of retained inputs x. There are at most n^2/(tR) nonzero such pairs. Cauchy gives
    sum_(a,z) k_(a,z)(k_(a,z)-1) >= delta^2 t n^2 R - n^2.
This counts triples (x,y,z) with ordered distinct x,y and selected rows a satisfying ax=ay=z. For a fixed x,y there are at most 1/s possible z because both x and y have z above sR. For a fixed triple there are at most R witness rows by the distinct-input equalizer bound. Discard triples with fewer than theta*R witnesses, taking theta<delta^2 t s/4. The lost witness count is at most theta*n^2 R/s. Hence Omega(n^2) distinct ordered pairs x,y have some z with at least theta R selected witnesses B, all sharing c_a(z)>tR.

For this B, the union palette B*S lies in P. Apply the layer-cake Cauchy argument of the earlier palette proof inside B*S, after subtracting the shared colour z. It gives |B*S|/R >= E(nu)/(D(1-t))-o_neighborhood(1)-o_n(1), with E(nu)=integral integral 1/max(x,y). The diagonal O(n/(|B|R)) vanishes uniformly. The uniformity over B follows because every selected row was chosen in the same sufficiently small neighborhood, approximating finitely many layer integrals from below; choose those layers to approximate E(nu). Since E(nu)>=1/h and h(1-h)<=1/4, t and the neighborhood may be chosen so |B*S| >= (4/D-epsilon)R.

For every u, mediality transports ax=ay into (as)(xu)=(as)(yu) for all s, so B*S is a set of agreement columns for the pair ux,uy (also if ux=uy). Define a pseudometric on S,
    d_P(x,y)=max_(u in S) |{w in P:(ux)w != (uy)w}|.
The triangle inequality holds by the ordinary Hamming triangle inequality for each u and taking a maximum. The dense graph just proved has edges of d_P-length at most sigma R, where sigma=|P|/R-4/D+epsilon. Some vertex has Omega(n) neighbors. Take these neighbors as X; their mutual distance is at most 2 sigma R, proving the assertion.

## 2. A positive-density product block in a single large near-twin core

Assume in addition P is contained in an equalizer (so P*S is itself contained in a palette Q of size <=R by the separating-translation argument in the earlier proof). For fixed epsilon and the set X above, there exist A' contained in A with positive lower density and J contained in P, |J|=Omega(R), such that
    A'*X subset J,
    |{w in P:pw != qw}| <= 8 sigma R  for every p,q in J.
In particular for distinct p,q in J their histogram overlap on inputs outside P is at most
    (8-32/D+8 epsilon)R.
The latter gives a mixed heavy-ownership charge as in the earlier proof whenever (8-32/D)*sqrt(D)<1, i.e. D<((1+sqrt(1025))/16)^2. The new feature here is the positive-density *input product block* feeding the same near-twin core, not a better numerical charge bound.

Proof. Choose a small threshold t>0 by the arbitrary-cap estimate, so for a positive-density set A0 of rows u in A at least a fixed positive fraction of X (Omega(n) inputs) has c_u(ux) in (tR,R/2]. Then the high colour set H_u of these outputs has size between gamma K and K/t for fixed gamma>0. All uX (not just H_u) is a clique in the graph on P joining distinct p,q at Hamming distance <=2 sigma R on P. For ordered p!=q define d_pq=#{u in A0:p,q in H_u}. The total incidence is Omega(n K^2). Distinct u,v have |H_u intersect H_v|<=1/t, since each common mark contributes >tR. Hence
    sum_(p!=q) d_pq^2 <= O(n^2)+O(n K^2)=O(n^2).
For small fixed kappa>0, the number of ordered graph edges with at least one endpoint of degree <kappa R is <=2 kappa R^2. By Cauchy these edges carry at most O(sqrt(kappa) n R) total d_pq incidence. Since K^2=Theta(R), choose kappa small enough that the latter is less than half the total. Thus a positive-density set of u has a high-degree vertex p_u in H_u (each row contributes at most K^2/t^2 incidences). Each p_u has at least kappa R neighbors. Averaging the choices of these neighbors over P gives a center p0 adjacent to p_u for a positive-density subset A' of u. Every element of uX for u in A' is at distance <=4 sigma R from p0, because it is adjacent to p_u or equals it. Let J be the corresponding Hamming ball in P. It contains A'*X and all neighbors of at least one p_u, hence |J|>=kappa R. Triangle inequality gives pairwise distance <=8 sigma R. Distinct rows in J spend at least |P|-8 sigma R of their histogram overlap on coordinate agreements in P. Subtracting from R and using |P|<=R gives the displayed outside-P bound. The earlier mixed-charge argument applies to J*S subset Q; the inequality on D allows a fixed slightly larger cap delta R with delta sqrt(D)<1.

## 3. Exact factor quotient for one translation

For any b in S, define an equivalence relation on S by
    x ~_b y iff px=py for every p in b*S.
The relation is simply equality of response vectors indexed by the image of b. Mediality gives
    bc=bd => cx ~_b dx for all x in S
and, by commutativity, bx=by => cx ~_b cy for all c. Indeed for any p=ab,
    p(cx)=(ab)(cx)=(ac)(bx)=(ac)(by)=p(cy).
Thus there is a well-defined commutative block map
    G_b : (b*S)^2 -> S/~_b,  G_b(bc,bx)=[cx]_b.
Every product block of two b-fibres lies in one equivalence class; every image row p in b*S is constant on each such class. No approximate or asymptotic assumption is required for this quotient.

An equivalent useful observation: the bipartite graph of two translations b,c has vertices their output labels and an edge bx--cx for every input x. All c-labels in a connected component lie in a single ~_b class, by the medial identity
    (ab)(cx)=(ac)(bx)
for all a. This remains true for any subgraph of that graph, even after deleting arbitrary labels or edges.

## 4. Bounded-block quotient on almost all dense-palette cell mass

**Theorem.** For every epsilon>0 there exists delta>0 such that, for all but epsilon*n choices of b (for sufficiently large n), the union P_b of the ~_b classes intersected with P that have size >=delta R contains all but epsilon*n^2 cells (c,x) with c in A. In particular P_b is partitioned into at most 1/delta nonempty blocks, and every row p in b*S is constant on each block. This holds for arbitrary finite bounded D, without a collapse assumption. If A has lower density alpha>0 and epsilon<alpha/2, the covered mass may equivalently be expressed as at least |A|n-epsilon*n^2. Moreover, by choosing the error arbitrarily small, the covered palette can be forced to have cardinality at least (4/D-o_epsilon(1)-o_n(1))R.

Proof. Fix a desired error, and use the high-cap and arbitrary-cap inputs to choose t>0 small so that the fraction of cells whose row multiplicity is outside (tR,R/2] is arbitrarily small. Markov's inequality then ensures all but a prescribed small fraction of rows b (and similarly c) have at least (1-eta)n inputs in these good fibres, for a small eta>0. Fix any such b. For each c in A with the same good-fibre condition consider the weighted bipartite graph between the good labels of b and c, with an edge of weight equal to their joint fibre size restricted to inputs good at both endpoints. It has at least (1-2eta)n total edge weight; each side has at most K/t vertices. Its sum of squared edge weights T_bc is bounded by the unrestricted intersections of the good b-fibres with all c-fibres. Summing over c (even all S),
    sum_c T_bc <= n^2 + R sum_(p good for b) c_b(p)(c_b(p)-1)
               <= n^2 + nR^2/2.
This counts the diagonal input pairs directly and uses |E(x,y)|<=R for off-diagonal pairs. Therefore, uniformly in b, all but an arbitrarily small prescribed fraction of rows c have T_bc <= L R^2, by taking a fixed L sufficiently large. This avoids any assumption about the squared size of rare above-half fibres.

Choose a small r>0 and iteratively remove vertices of remaining weighted degree <rR, with incident edges. There are at most 2K/t vertices to remove, so the total removed weight is at most 2r n/t. Each nonempty remaining component of weight m has at most m/(rR) vertices on each side. Cauchy implies its squared-edge sum is at least r^2 R^2, since there are at most (m/(rR))^2 possible edges. Thus there are at most L/r^2 components. Discard components of total weight less than gamma*n/2 for small fixed gamma>0. The total additional loss is at most (L/r^2)*gamma*n/2. Choose eta,r,gamma successively so the total per-good-row loss is as small as desired. Each remaining component has at least gamma K distinct c-labels, since each good c-fibre has full size <=R/2. These labels all lie in P (c in A) and in one ~_b class, by Section 3.

We show that for almost every c, every class containing >=gamma K good c-labels in P has size >=delta R within P. For a class with s=|C intersect P|>0, let B_C be the rows c in A with at least gamma K good labels in C intersect P, and write m_C=|B_C|. Sum the incidence degrees of these s labels. Each such row has at most K/t good labels. Distinct rows share at most 1/t good labels. Thus by Cauchy
    m_C^2 gamma^2 K^2/s <= sum_z d_z^2
                         <= m_C K/t + m_C^2/t.
If s <= t gamma^2 K^2/2, rearrangement gives m_C <= 2s/(t gamma^2 K). Since K^2/R->1/D, choose delta>0 small enough that s<delta R implies the preceding inequality. Summing over all such small classes uses sum s<=|P|<=R, giving at most O(R/K)=o(n) bad row-class incidences, uniformly in b. Thus almost every good c considered above has no remaining component lying in a small class. All remaining edges represent actual row c product cells in P_b. Combining the exceptional row count, the retained per-row edge mass, and the arbitrary choices of errors proves the cell mass statement. The number of large classes is at most |P|/(delta R)<=1/delta, and constancy of every image row on their blocks is exact.

For the cardinality assertion, first choose the cell-mass error small enough relative to alpha. By Markov there is a positive-density subset A1 of A with at least (1-zeta)n cells in P_b for any prescribed zeta>0, uniformly for the good choices of b, and remove o(n) rows with excessive half-cap loss. For a sequence of such b, take a weak limit of the empirical distributions of the *subprobability* row-cell laws restricted to outputs in P_b; each such law has total mass >=1-zeta, no zero atom almost surely by the global arbitrary-cap bound, and support in [0,1/2]. Choose a typical support point mu, h_mu=max supp(mu)>0. For a small neighborhood and t0<h_mu, a positive-density collection of rows has a positive fraction of restricted cells above t0R. These cells involve Omega(n/R) distinct colours per good row (the above-half exceptional mass is o(n)). Averaging over the at-most-R palette P_b supplies a single shared high colour with Omega(n^2/R^2)=Omega(R) rows. On these rows perform the same layer-cake Cauchy argument as in the earlier palette proof, using only colours in P_b, omitting the shared colour and keeping the full distinct-row overlap budget. The omitted diagonal is negligible. For rho=lim |P_b|/R along a subsequence,
    E(mu)<=rho D(1-h_mu).
Since E(mu)>=(1-zeta)^2/h_mu, we obtain rho>=4(1-zeta)^2/D. This is uniform in the good choices of b by contradiction subsequences. Let zeta tend to zero through the arbitrary initial error choice. This proves the claimed near-saturation of the bounded-block palette.

The theorem shows that in a near-minimal overlap sequence, for a typical translation b and every positive-density palette core P, nearly the entire allowable palette (at least about 4R/D) can be covered by finitely many response-vector classes, on each of which every image row of b is constant. Together with the translation-uniform agreement graph, this supplies a finite-block structural route beyond row-law-only linear programming. The cardinality and cell mass statements are asymptotic and analytic, not claimed kernel-formalized. In the exact quotient itself there is no exceptional set.
