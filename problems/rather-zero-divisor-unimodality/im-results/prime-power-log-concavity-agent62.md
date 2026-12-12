# Prime-power log-concavity via two valuation layers

Agent 62, 2026-12-12. Author-level partial theorem for Rather's Conjecture 1 (arXiv:2606.04789v1, p. 18); not a complete solution of the arbitrary-modulus problem. Source scope and caveats are in the [dossier](../README.md).

## 1. A graph lemma

For a finite simple graph G, write I(G;x)=sum i_k x^k for the independent-set polynomial. Its coefficients are positive on the whole interval 0..alpha(G), zero thereafter. Set t=1+x.

**Lemma.** Let H be a graph on N vertices with W designated isolated vertices and M=N-W remaining vertices. Let G be obtained by adjoining a clique of C new vertices and making each adjacent to every vertex of H. Assume I(H;x) is log-concave. If N>=2 and
\[
3E\ge (N+C)(N-2),\qquad E=i_2(H),
\]
then I(G;x)=I(H;x)+Cx is log-concave.

Indeed a set meeting the universal clique is precisely one vertex, so only i_1 changes, from N to N+C. The k=1 inequality improves, and all inequalities with k>=3 are unchanged. Write T=i_3(H). Counting a pair contained in an independent triple gives 3T<=(N-2)E: each independent triple has three pairs and each pair has at most N-2 extensions. Multiplying the assumed bound by E and this last bound by N+C gives 3E²>= (N+C)(N-2)E >= 3(N+C)T. This is the k=2 inequality (also if T=0).

All pairs meeting the designated isolates are independent:
\[
E\ge \binom{W}{2}+WM.
\]
If W>=M, then 3N²<=4W²+8WM (difference W²+2WM-3M²=(W-M)(W+3M)). Thus
\[
8E\ge4W²+8WM-4W\ge3N²-4N.
\]
If also N>=8C, then
\[
24E\ge9N²-12N\ge 8(N+C)(N-2),
\]
because 8(N+C)<=9N, and 9N²-12N >= 9N(N-2). Hence the lemma applies whenever W>=M and N>=8C. We will handle the smaller base layers directly.

For completeness multiplication by t preserves LC of a nonnegative sequence having interval support. Put b_k=a_k+a_{k-1} with zero extension outside support. For interior k write a=a_{k-2}, b=a_{k-1}, c=a_k, d=a_{k+1}. LC gives ac<=b², bd<=c². Also ad<=bc: if b,c>0, multiply the first two inequalities and cancel bc; otherwise interval support gives ad=0. Therefore (a+b)(c+d)=ac+ad+bc+bd<=b²+2bc+c²=(b+c)². Iteration proves preservation under every t^W. Positive interval support is preserved.

## 2. Scaled valuation graphs

Fix integers p>=2, h>=1, s>=1. Define G(h,s) by h-1 classes V_i indexed by 1<=i<h of sizes s(p-1)p^{h-i-1}; put an edge between distinct vertices in V_i,V_j iff i+j>=h (including i=j, so high classes are cliques). For prime p and s=1, G(h,1) is precisely the zero-divisor graph of Z/p^hZ: a nonzero nonunit has exact p-adic valuation i, there are (p-1)p^{h-i-1} such residues, and the product vanishes iff the valuations sum to at least h.

**Theorem.** For every integer p>=2, h>=1, s>=1, I(G(h,s);x) is log-concave. Consequently the original conjecture holds for every prime-power modulus, in the stronger log-concavity form.

For h=1 the graph is empty. For h=2 it is a clique of C=s(p-1) vertices, hence I=1+Cx. For h>=3 the highest class V_{h-1} is a universal clique of size C. Delete it; the lowest class V_1 is now independent and isolated, of size W=C p^{h-2}. Delete that class as well. The remaining graph on V_2,...,V_{h-2} is exactly G(h-2,sp) by relabelling i'=i-1: the edge rule becomes i'+j'>=h-2 and its class size is sp(p-1)p^{(h-2)-i'-1}=s(p-1)p^{h-i-1}. In particular the middle is empty if h=3. Thus
\[
I(G(h,s);x)=t^{C p^{h-2}} I(G(h-2,sp);x)+Cx.
\]
By induction on h, simultaneously for all s, the polynomial H=t^W I(G(h-2,sp);x) is LC. It is the independence polynomial of the graph after deleting the universal clique. Geometric sums give
\[
M=s(p^{h-2}-p),\quad
N=s(p^{h-1}-p)=C(p+p²+\cdots+p^{h-2}).
\]
We have W>=M because W-M=s[(p-2)p^{h-2}+p]>=0. Except h=3 or (p,h)=(2,4), N>=8C: for h>=5 the displayed sum is >=2+4+8=14; for h=4,p>=3 it is >=3+9=12. Apply the lemma.

For h=3, M=0, N=pC>=2C, E=N(N-1)/2. Directly
\[
6E-2(N+C)(N-2)=N(N-2C)+N+4C\ge0.
\]
For p=2,h=4 we have W=4C,M=2C,N=6C and E>=16C²-2C. Hence
\[
3E-(N+C)(N-2)\ge (48C²-6C)-(42C²-14C)=6C²+8C\ge0.
\]
The lemma covers both exceptions. The induction is complete. Positive interval support gives unimodality by the monotone consecutive ratios.

There is no bound on p,h,s and no numerical enumeration in the argument. A direct consequence of the recurrence is a short exact algorithm for prime-power coefficients; e.g., h=4 yields t^{(p-1)p²}(1+p(p-1)x)+(p-1)x. For prime powers this extends the source's p,p²,p³ range. Scaling s is essential in the induction and is stated explicitly.

## 3. Formal arithmetic and limitations

[PrimePowerLC62.lean](../sims/PrimePowerLC62.lean) proves seven scalar declarations: the Pascal step and its cross inequality; the half-isolates pair bound; the N>=8C implication; both small-layer bounds; and the final universal addition inequality from pair/triple extension counting. Checked locally under Lean 4.36.0-rc2, exit status 0, seven axiom reports with only propext, Classical.choice and Quot.sound (no sorryAx). The graph valuation bijection, combinatorial counts and induction above remain prose, not a fully formalized ring-graph theorem.

This is a new author-level partial theorem, pending independent reviews and literature priority checks. It does not settle moduli with two or more distinct prime factors. For a general modulus, gcd classes V_d (1<d<n, d|n) have size phi(n/d) and edges iff n|de. After stripping smaller/larger complementary divisor pairs, the smallest remaining class d<sqrt(n) is isolated after deleting its complementary class n/d; the latter's selected branch excludes all remaining multiples of d. The resulting recurrence has two distinct induced-graph polynomials rather than a single LC factor plus a linear perturbation. Proving LC/unimodality for their sum, or finding a counterexample, is the residual challenge.
