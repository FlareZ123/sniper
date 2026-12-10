# Exact extremal vertex NBRW Kemeny constant on bicyclic graphs

This answers the empirical observation in Breen–Kempton–Knudson–Shumway, arXiv:2510.06650v1, Section 4.2, that cycle barbells maximize the vertex nonbacktracking hitting-time Kemeny constant among graphs with minimum degree two and n+1 edges (tested by the authors through order 9). It also corrects the integer-optimization assertion of their Lemma 4.8 at n=7 and identifies a tie at n=9. This is an additional complete extremal theorem, not automatically a fifth numbered original solution: the source states an empirical observation rather than a separate numbered question, and independent novelty/scope review is pending.

## Theorem

Among connected simple n-vertex graphs of minimum degree two and m=n+1 edges:

* n=4: the unique theta graph with path edge lengths (1,2,2) is extremal, with K_hit=128/75.
* n=5: the figure-eight of two triangles sharing one vertex is uniquely extremal, with K_hit=68/27.
* n=6 and n=8, and every n>=10: the unique maximizer up to isomorphism is the cycle barbell with cycle lengths floor(n/2), ceil(n/2) joined by one bridge edge.
* n=7: the unique maximizer is two triangles joined by a path of **two edges**, with K_hit=615/128. In contrast, the source's claimed maximizer with cycle lengths 3 and 4 joined by one edge gives 1227/256, strictly smaller by 3/256.
* n=9: the maximizers are the 4- and 5-cycle joined by one edge, and two 4-cycles joined by a two-edge path, both with K_hit=63/10.

There are no such graphs for n<4. Here K_hit=pi^T M_v^(nb) pi is the source's first-hit definition.

## 1. Exhaustion of graph types

The degree excess sum_v(d_v-2)=2. Thus either a unique vertex has degree four (all others degree two), or two vertices have degree three (all others degree two). Suppress every maximal degree-two chain, retaining the number of original edges as its length. In the first case the connected core has one degree-four vertex and two loops: the graph is a figure-eight of cycles of edge lengths a,b>=3. In the second case the two degree-three vertices form either three parallel paths (theta graph, lengths a,b,c>=1 with at most one length 1 by simplicity) or one connecting path and a loop at each endpoint (barbell, cycle lengths a,b>=3 and connector length c>=1). These exhaust the connected degree sequences. In all cases m is the sum of the lengths and n=m-1.

## 2. Exact formulas by electrical energy

Use the proved energy identity (electrical-energy-agent82.md) with N=2m. For target v, in the base resistor network R_xy=rho_x+rho_y, rho_x=1/2-1/d_x, increase each resistance incident to v by 1/d_v. Inject d_x at every non-target vertex and ground v. Let E_v be its minimum energy. Then

    K_hit = [sum_v d_v E_v + (n-1) N]/N^2.              (1)

The only positive rho's are at core vertices (1/4 for degree four, 1/6 for degree three). To compute E_v, replace each untargeted chain of edge length l from core u to core w by an intermediate node of injection 2(l-1), with resistances rho_u,rho_w to endpoints. If the target is a core endpoint, add 1/d_v at its own incident resistance. This represents even a direct edge (l=1) by a zero-injection series node. For a target at position j=1,...,l-1 along a chain, use two intermediate nodes of injection 2(j-1), 2(l-j-1) respectively, with resistances rho_u, rho_w on the core ends and 1/2 on their connections to the grounded target. Zero-length virtual groups again have zero injection. For a loop the core endpoints coincide, and parallel resistors are retained. The replacement is exact because every original degree-two internal edge has zero resistance; splitting a positive boundary edge by a zero-injection series node also preserves the energy.

Each intermediate node of injection q and incident resistances r,s is eliminated by adding injection q*s/(r+s) to the r-side endpoint, q*r/(r+s) to the s-side endpoint, replacing it by resistance r+s between endpoints, and adding constant energy q^2*r*s/(r+s). This follows by the one-row Schur complement of its grounded weighted Laplacian: its diagonal is 1/r+1/s, cross entries -1/r,-1/s, and injection q. It remains valid for coincident endpoints (ignore the resulting self-loop), or a grounded endpoint (ignore that injection there). The final grounded system has at most two non-grounded core vertices. Direct substitution yields the following energy table, where m is the sum of lengths, j is position on the indicated chain, and swapping named lengths gives the other symmetric entries.

Theta (core u,v, three paths a,b,c):
    E_u=E_v=a^2+b^2+c^2+ab+ac+bc-2m+2.
    3 E_{a,j}=4a^2+6a(b+c)+5b^2+8bc+5c^2-4aj+4j^2-6m+6.
Figure-eight (core u, loops a,b):
    E_u=(a-1)^2+(b-1)^2.
    3 E_{a,j}=2(2a^2+3ab+3b^2-2aj+2j^2-3m+3).
Barbell (core u at loop a, core v at loop b, connector c):
    E_u=a^2+3b^2+4bc+2c^2-2m+2; E_v obtained by swapping a,b.
    4 E_{a,j}=5a^2+8a(b+c)+12b^2+16bc+8c^2-4aj+4j^2-8m+8.
    E_{c,j}=3a^2+3b^2+4aj+4bc-4bj+2c^2-4cj+4j^2-2m+2.

For example, for a theta core target u each of the three intermediate nodes has q=2(l-1), r=1/2 to u and s=1/6 to v. The elimination adds constant (l-1)^2/2 and injection 3(l-1)/2 to v. The three resulting parallel resistances 2/3 give grounded resistance 2/9 and v has injection 3(m-1)/2. Hence E_u=((m-1)^2+sum(l-1)^2)/2, the displayed row. Every other row follows from the same elimination rule on the listed networks; the companion symbolic script computes the unreduced small matrices as a reproducible check.

Use sum_{j=1}^{l-1} j=l(l-1)/2 and sum j^2=l(l-1)(2l-1)/6 in (1). For theta write e2=ab+ac+bc,e3=abc. The resulting exact formulas are

    K_theta = [10m^3-24m^2+2m+3(m-1)e2+3e3]/(18m^2),
    K_fig8  = (m-2)(10m^2+6ab-m)/(18m^2),
    K_bar   = [A(m,c)+B(m,c)ab]/(24m^2),

where

    A(m,c)=15c^3-33c^2m+9c^2+21cm^2+6cm+6c+13m^3-27m^2+2m,
    B(m,c)=21m-45c-18.

The barbell formula agrees algebraically with the source Lemma 4.7 after substituting its path vertex count k=c+1.

## 3. Comparison of graph types

For theta, e2<=m^2/3 and e3<=m^3/27, so its numerator is at most T=(100/9)m^3-25m^2+2m. For m>=6 the balanced figure-eight is feasible and ab>= (m^2-1)/4. Its numerator is at least F=(m-2)((23/2)m^2-m-3/2). The difference

    F-T=(7/18)m^3+m^2-(3/2)m+3

is strictly positive. Thus every theta is beaten by a feasible figure-eight whenever the latter exists.

For m>=7 the balanced barbell with c=1 is feasible and ab=floor((m-1)^2/4)>= (m^2-2m)/4. Its numerator is at least

    L=(73/4)m^3-(129/4)m^2+(13/2)m+30.

Every figure-eight numerator is at most U=(m-2)((23/2)m^2-m). Taking account of the denominators 24m^2 and 18m^2, compare

    3L-4U=(35/4)m^3-(3/4)m^2+(23/2)m+90>0.

Therefore for every n>=6 every nonbarbell is strictly beaten by a barbell, and n=4,5 are as in the statement.

## 4. Exact barbell maximizers (including integer exceptions)

Fix m>=7 and c in [1,m-6]. Write s=m-c=a+b, t=ab. Since a,b>=3, t lies between 3(s-3) and floor(s^2/4), endpoints attained. The barbell numerator A+B t is affine in t. When B>=0 its maximum is at balanced a,b, bounded above by

    P(c)=A(m,c)+B(m,c)(m-c)^2/4.

When B<0 its maximum is at a=3 or b=3, with numerator

    Q(c)=A(m,c)+3B(m,c)(m-c-3).

For c=1, B=21(m-3)>0 and the balanced integer numerator equals P(1) if m is odd and P(1)-B(m,1)/4 if m is even. In all cases it is at least L=P(1)-B(m,1)/4 as defined above.

First let B>=0 and c>=2, set u=m-c-6>=0, v=c-2>=0. Direct polynomial expansion gives

    4(L-P(c)) =
      3u^2(v+1)+27uv^2+78uv+30u
      +9v^3+135v^2+138v-72.

If c>=3 (v>=1), every term except -72 is nonnegative, and the v-only terms already exceed 72. If c=2, this simplifies to 3(u+12)(u-2), strictly positive for m>=11 (u>=3), and zero at m=10. Thus c=1 strictly wins these ranges, apart from the finite c=2 cases m=8,9,10.

Next let B<0. Since B=21s-24c-18 and s>=6, c>=5. Set u=s-6>=0, w=c-1>=4. Expansion gives

    4(L-Q(c)) =
      u[21(u^2-u w+w^2)+6w^2]
      +84u^2+(24w-21)u
      +9w^3+108w^2-105w-84.

Every group is nonnegative, and the last is strictly positive for w>=4, since 108w^2-105w>=w(108w-105)>84. Thus c=1 strictly wins all B<0 cases.

The remaining cases are exact:
    m=8: c=1, (a,b)=(3,4), K=1227/256;
         c=2, (3,3), K=615/128, strictly larger.
    m=9: c=1, (4,4), K=901/162;
         c=2, (3,4), K=1795/324, strictly smaller.
    m=10: c=1, (4,5), K=63/10;
          c=2, (4,4), K=63/10, tie.

For m=7 c=1 is the only connector length. For c=1 and for the three displayed c=2 cases, B>0, so balanced cycle lengths are the only maximizers up to exchange. These comparisons prove the theorem, including uniqueness and tie claims. In particular Lemma 4.8 of the source is false at n=7 because continuous balanced lengths do not account for integer rounding.

## 5. Reproducible checks and status

The independent rational arc-chain checker bicyclic_check.py enumerates every family parameter tuple up to n=9 (45 nonisomorphic graphs), computes exact stationary first-hit Kemeny constants, and matches all formulas, including the 7-vertex correction and 9-vertex tie. The symbolic script bicyclic.py independently computes all target energies via the grounded weighted Laplacian. This is an analytic proof, not an extrapolation from finite data. Source Section 4.2 and Lemmas 4.7–4.8 checked in arXiv:2510.06650v1; no independent mathematical or novelty review yet. Scope as an additional distinct original open problem, rather than a stronger theorem/correction within the Q1–Q4 dossier, remains pending.
