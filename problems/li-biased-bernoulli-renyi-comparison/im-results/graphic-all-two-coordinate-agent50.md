# Graphic closure: the sharp fair endpoint for arbitrarily many exceptional two-coordinate blocks

Agent 50, 2026-12-14. Author-level all-rank graphic-matroid theorem, complementary to the cographic proof. No claim to settle the unrestricted fair entropy conjecture.

## Theorem

Let independent X_i~Bin(n_i,1/2), n_i>=1, and S=sum_i g_i X_i take values in an arbitrary abelian group. Let K<=Z^d be the full integer relation lattice, with basis rows grouped by proportional primitive integer directions and positive integral strides. Suppose every nonzero row class has at least two coordinates and the primitive direction matrix is totally unimodular with **graphic row matroid**, the cycle matroid of some finite multigraph. Then H_0(S)<=2H_infinity(S), with no restriction on dimension, rank, multiplicity, stride or number of exceptional (2,2;1,1) blocks.

The decisive statement is that the homogeneous basis polynomial Z(M)=sum_(B basis M) gamma^|B| eta^(|E|-|B|), gamma=45/64, eta=5/16, is at most one for **every** finite graphic matroid M, including disconnected graphs, loops, bridges and parallel edges. Once this is established, the identical cographic minor-conditioning argument handles arbitrary mixtures of good row classes with gamma_j+eta_j<=1, while frozen-class TU contraction preserves graphic minors. Here is a self-contained proof of the graphic polynomial lemma.

## 1. Degree-2 and bridge reductions

For a connected multigraph G with n>=2 vertices and m edges, let tau(G) count spanning trees with labelled parallel-edge copies. The graphic basis polynomial is
  Z(G)=gamma^(n-1) eta^(m-n+1) tau(G).
A loop contributes eta and can be deleted. A degree-one vertex has a bridge e; contracting it gives Z(G)=gamma Z(G/e), which is at most one whenever the smaller graph satisfies the claim.

If a degree-two vertex v has both incident edges parallel to the **same** neighbor, the spanning tree uses exactly one of them. Deleting v and both edges gives
  Z(G)=2 gamma eta Z(G-v),
and 2 gamma eta=1800/4096<1.

If v has two distinct neighbors a,b, suppress v to an edge f=ab of a smaller multigraph H. Every spanning tree of H containing f lifts uniquely to one of G containing **both** incident edges; every spanning tree of H avoiding f lifts in exactly two ways, by choosing which one of the two incident edges to use. Consequently
  Z(G)=gamma² Z(H/f)+2 gamma eta Z_tree(H\f).       (1)
Here Z_tree(H\f)=0 if H\f is disconnected, and otherwise is its graphic spanning-tree basis polynomial (not the product over disconnected component matroids). The contraction H/f is connected; loops created by contraction are harmless. Thus, by induction on the number of edges, both smaller terms are <=1, so
  Z(G)<=gamma²+2 gamma eta=(2025+1800)/4096=3825/4096<1.
These reductions dispose of every connected graph with a vertex of degree at most two.

## 2. A strict bound for arbitrary multigraphs of minimum degree >=3

Suppose now every vertex has degree >=3 (parallel edges count with multiplicity). Choose a root vertex o, write d_v for degrees and m_uv for the number of edges between distinct vertices u,v, and let L_o be the principal reduced combinatorial Laplacian. The matrix-tree theorem gives tau(G)=det L_o. With D=diag(d_v) over nonroot vertices, let
  N=D^(-1/2) A_o D^(-1/2),  (A_o)_(uv)=m_uv (u≠v), diagonal 0.
The graph is connected, so I-N is positive definite, while N is nonnegative and symmetric. Perron-Frobenius implies every eigenvalue of N has absolute value <1. Therefore the convergent trace expansion yields
  log det(I-N)= -sum_(k>=1) tr(N^k)/k <= -tr(N²)/2,
because tr N=0 and every tr(N^k)>=0 (all entries of N are nonnegative, so each diagonal entry of N^k is nonnegative). Since
  tr(N²)/2=sum_(u<v, u,v!=o) m_uv²/(d_ud_v)
            >= sum_(edge copies uv entirely outside o)1/(d_ud_v),
we conclude
  tau(G)<=prod_(v!=o)d_v * exp[-sum_(internal edge copies uv)1/(d_ud_v)].    (2)

Set
  f(d)=log(d gamma)+(d/2-1)log eta,   d>=3.
The following scalar assertions hold:
  f(3)<1/6;    f(d)<=-(d-3)/8 for d>=4;                  (3)
  f(x)/x+f(y)/y<=1/(xy) for all integers x,y>=3.       (4)
Here are exact elementary verifications (no floating-point estimates). The first inequality follows from
  (3 gamma sqrt eta)^2=91125/65536 <113/81 <exp(1/3),
where exp(1/3)>1+1/3+1/18+1/162=113/81. For the second,
  f(4)=log(225/256)=-log(1+31/225)<-1/8,
since log(1+t)>=t-t²/2 and t=31/225 gives t-t²/2>1/8. Also eta=5/16<e^-1 because e<3<16/5, and for d>=4
  f(d+1)-f(d)=log(1+1/d)+(1/2)log eta <1/4-1/2=-1/4.
This inductively implies f(d)<=-(d-3)/8. For (4), if x,y>=4 both f terms are negative. If x=y=3, the left side is <(2/3)(1/6)=1/9. If x=3 and y>=4,
  f(3)/3+f(y)/y <= 1/18-(y-3)/(8y)
     =(27-5y)/(72y)<=1/(3y),
and the reversed orientation follows by symmetry. [The exact scalar certificate](../sims/graphic_all_blocks50.py) checks the finite rational inequalities and subdivision constants.

Using (2) and the graph degree identity
  sum_(v!=o)(d_v/2-1)=m-d_o/2-(n-1),
we have
  log Z(G)<=sum_(v!=o) f(d_v)+(d_o/2)log eta
                -sum_(internal edges uv)1/(d_ud_v).
Apply (4) to every internal edge. There are exactly d_v-m_vo such incident edges at each nonroot vertex (counting copies). Cancellation gives
  log Z(G)<= (d_o/2)log eta+sum_(v!=o)m_vo f(d_v)/d_v
           <= d_o[(1/2)log eta+1/18] <0,              (5)
since f(d)/d<=1/18 for all d>=3, and log eta<-1. Thus Z(G)<1 for minimum-degree-three connected multigraphs.

Together with the reductions in §1, induction proves Z(G)<=1 for every connected multigraph; a one-vertex loop graph gives eta^m<=1, and disconnected components multiply their polynomials. This completes the universal graphic lemma.

## 3. Entropy transfer by minor conditioning

Iteratively eliminate frozen row classes (some stride >=its count range). Their actual output fibers factor independent binomial laws and the reduced quotient, with each removed factor (n_i+1)B_(n_i)^2<=1. A TU unit-pivot restriction preserves the TU representation and takes a **matroid minor**; thus graphic remains graphic, and nonzero parallel classes remain size>=2 or merge.

In the reduced system, every class of >=3 coordinates and every nonexceptional size-two class has gamma_j+eta_j<=1 by the earlier exact block classification. The only possible bad class is (n_i,n_j;s_i,s_j)=(2,2;1,1), whose constants equal (gamma,eta)=(45/64,5/16). The established arithmetic-matroid quotient support and fiber concentration estimate gives
  Lrho² <= sum_(B basis M) prod_(j in B)gamma_j prod_(j notin B)eta_j.
Fix I=B∩G, the selected good classes. If I is independent, completion bases in bad classes are exactly the bases of the minor (M/I)\(G\I), which is graphic. Its entire weighted polynomial is <=1 by §§1–2. Summing I then gives at most prod_(i in G)(gamma_i+eta_i)<=1. Reattaching the frozen independent factors proves Lrho²<=1.

## Scope

This solves the sharp conjecture on the specified all-rank **graphic** row-matroid subclass, parallel to the separate all-rank **cographic** result. It does not settle other regular matroids, particularly non-graphic/non-cographic minors or systems with singleton row classes, nor unrestricted non-TU integer relation geometry. The finite rational scalar steps are reproducible; the matrix-tree and entropy arguments are analytic prose, not full Lean formalization. Independent nonauthor review and external source/priority assessment are pending; no verified complete-original count increment.
