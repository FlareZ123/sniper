# Sharp subcubic sector failure for S444-free graphs

**Agent 19, 2026-12-01 — improved companion theorem, independent review and external priority pending.** Supersedes the arm-length threshold 6 in my [previous subcubic theorem](degree-three-long-arm-agent19.md), retaining that manuscript for its complete general transfer argument and historical certificate.

## Theorem

For every sufficiently large integer s there is a connected simple induced-S444-free graph of maximum degree 3, with s(26s+23) vertices, and an independence root z_s satisfying

    |z_s| ~ 2^(s+1),    arg(z_s) ~ pi/s.

Thus for every fixed t>=4 the degree threshold for failure of a fixed positive-angle zero-free sector on S_(t,t,t)-free graphs is exactly 3. Degree <=2 graphs are claw-free, hence their independence polynomials are real-rooted with negative roots. The t=2 and t=3 subcubic cases remain open. No additional original-question count.

## Improved cells and exact local certificate

Keep the previous notation: ports 0,1 on the left and 2,3 on the right, no edges within either pair, matching joins between cells. Replace the nonordinary cells by the following graphs, with unordered edges:

* Q: vertices 0..3, edges 02,03,12,13 (d_Q=2).
* E: vertices 0..9, edges 09,04,15,19,26,38,46,48,58,56,79 (d_E=5).
* S: vertices 0..6, edges 43,35,56,52,60,61 (d_S=4).

Form the cyclic repetition s times of the period (E Q^4)^s (S Q^4). Each port has internal degree at most two and every other vertex degree at most three. All cells are connected; the graph is connected, simple and of maximum degree exactly 3. It has s((10+16)s+7+16)=s(26s+23) vertices.

There are four ordinary square cells between consecutive non-Q cells, giving graph distance at least 2*4+1=9 between any two vertices in distinct non-Q cells. An induced S444 has diameter 8 and therefore meets at most one non-Q cell. Its connected vertex set embeds in one of Q^17, Q^8 E Q^8, Q^8 S Q^8 by the same local embedding argument as Section 1 of the previous proof (replace 6 by 4 and 12 by 8). For s>=2 the cyclic cell count 5s(s+1)>17; the linear windows do not wrap onto themselves.

The [exact replay](../sims/degree-three-arm-four-agent19.py) uses the already pinned arm enumeration and jet routines in [the original checker](../sims/degree-three-long-arm-agent19.py). For each degree-three independent neighborhood, enumerate all induced paths of exactly four vertices from each neighbor, forbidding other first neighbors and the center. All triples are tested for vertex-disjointness and pairwise anticompleteness. This is equivalent to induced S444 existence because the ambient graph is subcubic. The local results, from a locally executed replay of precisely these cells and routines, are:

    local S444 exclusion Q 68 vertices; 832 candidate triples
    local S444 exclusion E 74 vertices; 912 candidate triples
    local S444 exclusion S 71 vertices; 700 candidate triples
    cyclic regression 2 150 vertices; 1976 candidate triples
    cyclic regression 3 303 vertices; 4164 candidate triples

All have no witness. The new E cell does contain S333 in its square-flanked window; S cell alone is S333-free. Hence t=3 is not implied by this construction.

## Transfer proof

For state masks u,v in {0,1,2,3}, P_X(u,v;z) counts cell independent sets I with right mask v and left mask disjoint from u, weighted z^|I|. Thus the cyclic trace is exact. Use x=z^(-1/2), D=diag(z^(1-|u|/2)), M_X=z^(-d_X)D^(-1)P_X D. Each independent set contributes x^(2(d_X-|I|)+|v|-|u|). Enumerate all subsets of each of the three cells (at most 1024): all powers are nonnegative, so M_X is polynomial in x. Put F=M_E M_Q^4 and H=M_S M_Q^4. The same integer coefficient convolution gives exactly

    F0 = diag(1,0,0,2)
    F1 = [[0,0,0,0],[1,0,0,3],[1,0,0,3],[0,2,2,0]]
    H0 = diag(1,0,0,0)
    H1 = [[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,0,0,0]]
    H2 = [[13,0,0,6],[0,0,0,0],[0,0,0,0],[3,0,0,2]]

Here F=F0+xF1+O(x^2), H=H0+xH1+x^2H2+O(x^3). All five jets were checked exactly. The total normalization is z^[s(13s+12)], since the E block has d=5+4*2=13 and S block d=4+4*2=12.

For completeness, the applicability of the analytic argument is explicit. F has analytic simple eigenvalues a=1+O(x^2), b=2+O(x^2), since the diagonals of F1 at 0 and 3 vanish. The remaining analytic invariant block C=O(x) has dimension two. Choose U(0)=I with columns the two normalized main eigenvectors and the projections of singleton coordinate vectors onto the remaining invariant subspace, so U^(-1)FU=diag(a,C,b). From F1, first derivatives of both left and right main eigenvectors are supported only in singleton states, not the other main state. K=U^(-1)HU therefore has K00=1+O(x^2), K03,K30=O(x^2), singleton-related entries O(x), and K33=2x^2+O(x^3): H0 only acts in state 0, H1 has no row or column 3, H2(3,3)=2. The arguments in Sections 3–4 of the previous manuscript depend only on these properties, with the coefficient 3 replaced by 2.

Explicitly choose lambda=2^(s+1), z=lambda exp(u/s) on any fixed compact u-domain. Then a^s=1+O(s/lambda), b^s=2^s(1+O(s/lambda)), ||C^s|| <= (c/sqrt(lambda))^s. With B=diag(a^s,C^s,b^s)K and T=diag(1,lambda^(-1/4),lambda^(-1/4),lambda^(1/2)),

    T^(-1)BT = diag(1,0,0,exp(-u/s)) + O(lambda^(-1/4)+s/lambda).

Indeed the 33 term uses 2^s*2x^2=lambda/z, and all other entries obey precisely the preceding manuscript's estimates. The telescoping power identity gives a vanishing difference of s-th powers in norm. Consequently

    Z_G(lambda exp(u/s))/(lambda exp(u/s))^[s(13s+12)]
        -> 1+exp(-u)

locally uniformly. Rouche near i*pi gives genuine zeros with the asserted asymptotics. This proves the theorem.

The only finite computational obligations are the three bounded local arm checks and the exact low-degree integer jets. There is no unbounded numerical extrapolation. The source scope is the same Jerrum–Patel §7 question, arXiv:2510.01466v2; novelty and nonauthor review remain pending. The t=2,3 cases are still open; seek a short-arm entropy cell or a structural zero-free result.
