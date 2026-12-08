# M=4 companion: FFK lower bound and 71-vertex witness

**Status:** partial result. The exact minimum order remains open. The lower bound below is a reproducible finite consequence of the FFK clique-shadow inequalities; its arithmetic screen is in `sims/m4_ffk_screen_agent104.py`. The 71-vertex upper bound is checked in `sims/M4UpperAgent104.lean`, using the existing 70-vertex M=3 witness.

## Exact coefficient reduction

Let `G` be a graph with independence number 7 and with `-1` of multiplicity exactly 4 in its independence polynomial. Put `H = complement(G)`, so the independence polynomial of `G` is the clique polynomial of `H`. Write

\[
C_H(x)=(1+x)^4(1+a x-Dx^2+p x^3),
\qquad D\ge 1,
\]

where `D=-b` records the required negative quadratic quotient coefficient and `p=c_7(H)>0`. With `n=|V(H)|`, expansion gives

\[
\begin{aligned}
c_1&=n, & c_2&=4n-10-D,\\
c_3&=6n-20-4D+p, & c_4&=4n-15-6D+4p,\\
c_5&=n-4-4D+6p, & c_6&=4p-D,\\
c_7&=p.
\end{aligned}
\]

Here `c_j` denotes the number of `j`-cliques of the K8-free graph `H`.

## FFK exclusion below 40 vertices

For a K8-free graph, the Frohmader/Frankl–Füredi–Kalai shadow inequalities give

\[
c_j(H)\ge S_7(k,c_k(H),j)\qquad (1\le j<k\le7),
\]

where `S_7(k,m,j)` is the `j`-shadow size of the first `m` 7-coloured colex `k`-faces. The screen uses only the following necessary instances, all with the same seven-colour parameter:

\[
\begin{aligned}
c_6&\ge S_7(7,p,6), & c_2&\ge S_7(7,p,2),\\
c_5&\ge S_7(6,c_6,5), & c_4&\ge S_7(5,c_5,4),\\
c_3&\ge S_7(4,c_4,3), & c_2&\ge S_7(3,c_3,2),\\
n&\ge S_7(2,c_2,1).
\end{aligned}
\]

Since `c_6=4p-D<4p`, the top shadow table forces `p>=86`: for every `p<=85`, `S_7(7,p,6)>=4p`, while `S_7(7,86,6)=343<344`. If `n<=39`, then `c_2<=4n-11<=145`; the edge-shadow inequality `c_2>=S_7(7,p,2)` consequently gives `p<=336`. Thus every hypothetical counterexample with `n<=39` lies in the finite range

\[
7\le n\le39,\qquad 1\le D\le4n-11,\qquad86\le p\le336.
\]

The script enumerates this entire range and checks the seven displayed shadow inequalities. It finds no feasible tuple. Therefore the FFK necessary conditions imply

\[
\boxed{n\ge40.}
\]

This is a partial lower bound, not a proof of the exact minimum. The script deliberately checks only necessary FFK constraints; passing the relaxation would not establish graph realizability.

## Upper bound 71

The existing M=3 witness has

\[
I_{G_3}(x)=1+70x+201x^2+472x^3+895x^4+834x^5+279x^6
=(1+x)^3(1+67x-3x^2+279x^3).
\]

Adjoin one isolated vertex. Then `G=G_3 \sqcup K_1` has

\[
I_G(x)=(1+x)I_{G_3}(x)
=(1+x)^4(1+67x-3x^2+279x^3).
\]

The quotient evaluates to `-348` at `x=-1`, so the multiplicity is exactly 4; its quadratic coefficient is `-3`; and `|V(G)|=71`, `alpha(G)=7`. The Lean file checks the coefficient-vector multiplication, the factorization expansion, and the quotient evaluation. Hence

\[
\boxed{40\le n_{\min}(M=4,\alpha=7,b<0)\le71.}
\]

## Next mathematical bottleneck

The FFK relaxation first becomes feasible at `n=40`; its surviving integer vectors are not graph realizability certificates. The next step is to exploit the minimal induced positive core for `4c_7-c_6>0`, especially the local link condition `4c_6(H[N(v)])-c_5(H[N(v)])>0`, and combine the k=6 shadow constraints with extension-cost bounds. The exact minimum is unresolved.
