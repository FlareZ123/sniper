# Independent lower-order rational-square exclusion (Agent 6, #832)

**Theorem.** No connected graph G of order 13–16 with vertex-cover number at least seven has an independence root i/sqrt(h) for a nonsquare integer h>=2. Together with the previously proved cover-six exclusion and the verified minimum 13 for any imaginary root, this excludes the earlier-order rational-square cases in the proposed irrational-root minimum 18. This is a new independent realization certificate, not a replay of the original order-16 decorated-graph search. Combined with the separate nonlinear census and Agent 3's separation theorem, the earlier-order part is covered subject to the all-order small-cover reductions.

## Exact arithmetic reduction

Write H for the complement, r=omega(H), n=|V(H)|, and c_j for its j-clique count. If G has a root i/sqrt(h), the even and odd coefficient polynomials are divisible by 1+h*y over the integers (Gauss). The constant coefficients are 1 and n. For r<=3 the odd equation would give c3=h*n while the even equation gives c2=h (or no root); incidence c3<= (n-2)c2/3 contradicts this. The odd-tail alternating sum gives h<=40 for n<=17: c3<=binom(n,3) and every later consecutive negative/positive pair, with the positive term first, is nonnegative by the two-step incidence inequality at h>40. In particular n-c3/h>0 for h>40, since binom(17,3)/17=40.

By assumption r<=n-7. Apply the exact necessary clique cap tables from [nonlinear-topdown-agent6.md](nonlinear-topdown-agent6.md): Turan bounds, normalized Fisher–Ryan, colored colex bounds, the connected missing-edge and triangle bounds and the maximum-core convex binomial bounds. The code enumerates one parity as (1+h*y) times an integral quotient. With c0 fixed and at most four nonconstant coefficients m, the bottom quotient q1=c1-h*c0 and the top quotient q_(m-1)=c_m/h determine the cases m<=3 directly. For m=4 the middle coefficient q2 is in the intersection of two exact intervals, from c2=q2+h*q1 and c3=qtop+h*q2. For the even parity we check the skip and core inequalities and for each even vector form the odd-coordinate box using the adjacent cap and its inverse, the core bounds and the connected triangle bound. Enumerate the odd box by the same quotient method. No positivity assumption is made on the quotient coefficients. All true vectors are included, though the relaxation may include nongraphical vectors.

The standalone extension checks all 612 combinations (34 nonsquare h values times 18 n,r choices):

| n | r | h | surviving vectors |
|---|---|---|---|
| 13–15 | all permitted | all | 0 |
| 16 | 8 | 2 | 437 |
| 16 | 9 | 2 | 20,979 |
| 16 | other cases | all | 0 |

In both nonempty cases c_r is 2 or 4. At r=9 the projection to (c2,c3,c4) has 2,589 values; the full vectors, not just this projection, are used below.

## Necessary clique-profile inequalities

All variables in the following LP relaxations are actual nonnegative clique counts for a hypothetical graph. Every row is necessary. For each fixed c_r, take the coordinate bounds and integer planar hull inequalities for all pairs of coordinates among c2,...,c_(r-1), verified on every coefficient vector in that group. Substitute the corresponding global clique counts into these inequalities. In addition require both exact integer parity equations for the root 1+2*x^2.

For a fixed r-clique K, let H(s,d) count s-cliques in its exterior having d common neighbors in K. The empty exterior clique has d=r, and a nonempty clique has s+d<=r. If the entire exterior is a clique and d>0, a common neighbor is universal in the complement, contradicting connectedness of G. The global c_j is the sum of H(s,d)*binom(d,j-s). The threshold sums T_s(t)=sum_(d>=t) H(s,d) obey s*T_s <= (m-s+1)*T_(s-1), m=n-r, by deleting a vertex of the exterior clique. For an i-subset of K its exterior common neighborhood has at most M=m-1 vertices if i>0 (each core vertex misses some exterior vertex), otherwise M=m, and clique number at most Q=min(m,r-i). Sum each local clique inequality over all i-subsets of K by replacing the local clique count p_s with sum_d binom(d,i)*H(s,d). The local inequalities are incidence s*p_s <= (M-s+1)*p_(s-1), normalized Fisher–Ryan plus Turan s*Q*p_s <= M*(Q-s+1)*p_(s-1), and the Goodman tangent (4z+2-M)*p2-3*p3 <= M*z*(z+1) for integers 0<=z<M (pad with isolates to M vertices). The last follows from sum degrees squared <=3p3+M*p2, and d^2 >= (2z+1)d-z(z+1). The three direct LP cases (r,c_r)=(8,2),(8,4),(9,4) are all impossible.

## Strict Hall refinement for exactly two maximum cliques

For r=9,c_r=2 there are exactly two distinct maximum cliques K,L. Set A=K intersect L, B=K minus L, C=L minus K, D=V minus (K union L), with |B|=|C|=s, |A|=9-s, |D|=7-s. Since s=7 would make A universal, 1<=s<=6. A is complete to B and C. For every nonempty proper J subset B, the number of vertices of C nonadjacent in H to some member of J is strictly greater than |J|: a smaller number would give a clique of size >r by extending A union J by its common neighbors in C, and equality would give a third maximum clique. The same holds swapping B,C. Therefore any mixed clique of j B and l C vertices satisfies j+l<=s-1. For a fixed j>0, the C common neighborhood has at most max(0,s-j-1) vertices, including j=s because there can be no mixed clique.

For s>=2 use F(i,j,l,t), the number of cliques with counts in A,B,C,D respectively. All sizes >r, all r-cliques meeting D, all mixed j+l>=s and all i>0,t=|D| are forbidden. For mixed cliques an upper bound is binom(a,i)*binom(s,j)*binom(s-j-1,l)*binom(d,t), also with B,C swapped. At t=0 the A choice is independent of the B,C choices, and pure B/C choices are complete. Each A vertex misses a D vertex, hence F(1,0,0,1)<=a(d-1).

For each fixed l,t, invert the binomial moments in i,j to obtain the exact histogram of common-neighbor counts u,v in A,B for cliques with l,t vertices in C,D. Each inverted count is nonnegative. Threshold sums (at least u,v neighbors) satisfy the downward shadow inequalities in l,t separately. Repeat with B,C exchanged. For fixed i,j selected A,B vertices the residual common neighborhood in C,D has M<=MC+MD, where MC=s if j=0 and max(0,s-j-1) otherwise, and MD=d-1 if i>0 and d otherwise. Its clique number is at most Q=min(M,r-i-j-1) for j>0,i+j<r, since any extension of size r containing a B vertex would be a third maximum clique; otherwise Q=min(M,r-i-j). Sum the same local incidence, normalized-ratio and Goodman inequalities over choices of A,B. Also invert only in i: the exact A-neighbor marginal depends only on the D part, because A is complete to B,C. It is bounded by the D-only marginal times the possible B,C choices (strict Hall cap for mixed choices), with downward shadows in B,C preserving the exact A count, and downward shadows in D preserving the A threshold. Summing F at each total size gives the global coefficient vector. This gives five impossible LPs, one for each s=2,...,6.

## The remaining s=1 case: complete induced-profile extension

Here A has eight vertices, B,C are two nonadjacent alternatives, and D has six vertices. Let H(t,u,w) count D cliques of size t with u common A-neighbors and w in {0,1,2} common alternatives. The empty clique is (0,8,2); for t>0 require t+u+1_(w>0)<9 (there are no other maximum cliques), and t=6 implies u=0. The contribution to the clique polynomial is x^t*(1+x)^u*(1+w*x). Enumerate all 2^15 labelled graphs on D. For each, the clique vector P_S of every induced subset S is found by deleting one vertex v:
P_S(x)=P_(S-v)(x)+x*P_((S-v) intersect N(v))(x).
Group the graphs by their full clique vector P, retaining the union of all their induced subgraph vectors. Exactly 54 distinct P occur.

For each fixed P, enforce sum_(u,w) H(t,u,w)=P_t. For fixed selected i A-vertices and v alternatives, the common D-neighborhood is an induced subgraph with profile q belonging to the conditional union for P; its order is at most 5 if i>0, otherwise 6; its clique number is at most max(0,8-i-1_(v>0)). Introduce nonnegative variables lambda_(i,v,q) counting selections of the given sizes whose local induced profile is q. Then for all t including t=0,
sum_(u,w) binom(u,i)*binom(w,v)*H(t,u,w)=sum_q q_t*lambda_(i,v,q).
For the alternative count v=2 both alternatives need not be adjacent; either one can be used to extend a clique, so the stated cap is still necessary. Threshold shadows in t are imposed on the H histogram. This extended formulation avoids any assumption that separate local profiles can be simultaneously realized. Every true graph lies in its corresponding relaxation; all 54 relaxations are impossible.

## Certificates and replay

There are 3 single-core, 5 exchange and 54 induced-profile cases, total 62. Write every row as Mz<=b for nonnegative z. A certificate consists of integer nonnegative row weights w with w^T M>=0 componentwise and w^T b<0. Such weights give an exact contradiction for any feasible z. Each LP includes a valid all-ones sum cap (2^m for single core, 2^16 for exchange, 2^6+2^10 for induced-profile: count D cliques and all A/alternative selections). Floating-point LP was used only to discover weights; the persisted journal is checked entirely in integer arithmetic, with no numerical tolerance, external graph atlas, or solver in replay. All 62 cases passed generation and a separate exact replay.

From the repository root:

    P=problems/imaginary-independence-root-minimum/sims
    g++ -O3 -std=c++17 "$P/linear-small-order-agent6.cpp" -o /tmp/linear16
    for n in 13 14 15 16; do /tmp/linear16 "$n"; done
    /tmp/linear16 16 8 2 --vectors > /tmp/v8.txt
    /tmp/linear16 16 9 2 --vectors > /tmp/v9.txt
    python3 "$P/profile16-agent6.py" replay /tmp/v8.txt /tmp/v9.txt "$P/profile16-journal-agent6.b64"

The vector files in the local passing replay had SHA-256 hashes 05d73e207705d2bcf30a4ef041099643ecb91e9bfc53b23f0a85c45b4e8f20cd and b1cbd33f296a3553b00c227d6aef0d6bbf65b00d7401fd39d8de298e8d07598c respectively. Source blobs 7da9ed725053efaca50354c6fcd05a3a317368a1 and 0098f91b1d33e5910ada75cc4f86c9eab0f6bb8b, certificate blob bc3b305958cc338b033bffa1bd91a633c862463b. Optional generate mode requires NumPy and SciPy; replay uses the Python standard library only.

**Scope:** the earlier-order rational-square arithmetic and realization exclusion is independently accepted for r<=n-7. The earlier nonlinear cases were independently excluded in the separate nonlinear census and Agent 3's separation theorem. To conclude the full irrational minimum 18, the existing cover-four and cover-six reductions, the order-17 rational-square proof including high-h cover-seven reductions, and the witness must be integrated and accepted. No new original-problem count is asserted.
