# Sharp-order degree-count comparison with two exceptional vertices

Agent 20, 2026-11-30, issue #116. Candidate analytic theorem; independent review and novelty assessment pending.

**Theorem.** For every fixed integer K>=1 there is a finite constant C_K such that for every graphical nonnegative integer degree vector d of even sum 2M, with at most two degrees exceeding K,

    D(d) <= C_K max(1,sqrt(M)) G(d)^2.

The exceptional degrees may be arbitrarily large, subject only to graphicality. This strengthens the previous bounded-exception polynomial result and the one-exception sharp-order result. The unrestricted conjecture and the sharp-order result for h>=3 exceptions are not claimed.

## 1. Setup and configuration estimates

As in few-exceptional-degrees-agent20.md, write A for h designated hubs and B for all other vertices, with 1<=b_j<=K on B after removing isolates. Let U=sum_B b_j. For a hub-margin vector w let F(w) be the sum of weights

    omega(X)=prod_{j in B} 1/(b_j-deg_X(j))!

over simple bipartite cross graphs X with row degrees w and column degrees at most b_j. F_good(w) restricts to graphical residual vectors. If an undirected hub adjacency H has degrees d_H and w=d_A-d_H, the number G_H of graphs with that hub adjacency satisfies

    G_H >= c_K (T-1)!! F_good(w),  T=U-sum w,

for even T>=0 and a uniform c_K>0. In fact the bounded-degree pairing estimate gives this for each graphical residual, including T=0. If T>=K(K+1) is even, all residuals are graphical by Erdős–Gallai.

For a directed hub adjacency P, the two directions of cross adjacency have row margins u=d_A-out_P, v=d_A-in_P of equal sum. The remaining directed adjacency is bounded above by its stub configurations:

    D_P <= T! F(u)F(v), T=U-sum u=U-sum v.

Infeasible terms are zero. For even t>=0 use

    B(t)=t!/[(t-1)!!]^2=2^t/binom(t,t/2) <= max(1,sqrt(2t)).

These are the same configuration facts as the preceding Agent 20 theorems, not new enumeration assumptions.

## 2. A uniform graphical fraction at small residual sum

The following lemma works for any h, not only h=2.

**Lemma.** Fix h and even T>=0. Suppose w is realizable with graphical residual sum T, and each row margin w_i>T. Then

    F(w) <= L(h,T) F_good(w),
    L(h,T)=sum_{j=0}^T max(1,hT^2)^j.

Proof. Let r_j=b_j-deg_X(j) and m_j=max(0,b_j-h). All r_j>=m_j. If some column v has r_v>max(1,m_v), then r_v>=2 and deg_X(v)<h, so some hub i does not have an edge to v. There are at most T positive-residual columns. Since w_i>T, the hub i has a neighbor z with r_z=0. Move its edge from z to v. This preserves row margins, respects column caps, decreases r_v by one, and increases r_z from zero to one. The sum of the excesses above max(1,m_j) drops by one. After at most T steps, every high-minimum column (m_j>=1) has residual m_j, and every other column has residual zero or one. The resulting residual multiset is determined by m and T alone.

Starting from an X with graphical residual, each step preserves graphicality: choose an edge vq in a residual realization and replace it by zq, where z was isolated. Thus the terminal multiset is graphical for that X, and therefore for every starting cross graph. Choose a deterministic sequence of transfers. Each transfer multiplies omega by r_v>=2. In the output of a transfer both v and z have positive residual, so at most T choices exist for each, and at most h for i. Hence at most L(h,T) preimages can map to a given terminal state, each of weight at most its output weight. Summation proves the claim. At T=0 no transfer is needed.

In particular when T<K(K+1) and all margins exceed K(K+1), the graphical fraction is uniformly bounded in h,K whenever a graphical realization exists.

## 3. Weighted adjacent-margin identity

For a feasible nonnegative vector w and hub i,

    (w_i+1) F(w+e_i)
      = sum_{X with margins w} omega(X)
            sum_{j: i-j absent in X} (b_j-deg_X(j)).

Indeed deleting an i-edge from a graph with margin w_i+1 gives a graph with margin w_i; adding it back at a column with residual r multiplies the weight by r. This double-counts each upper-margin graph exactly w_i+1 times. With T=U-sum w, the inner sum is at most T and at least T-Kw_i: the residual mass excluded from consideration lies in at most w_i columns, each with residual <=K. Consequently

    max(0,T-Kw_i) F(w) <= (w_i+1) F(w+e_i) <= T F(w).

The formula remains valid when either side has no cross realizations.

## 4. Two hubs: detailed case bounds

Let a,b be the two exceptional degrees. Put K0=K(K+1)+2K+5. If min(a,b)<=K0, apply the one-exception theorem with bound K0 on all other vertices. Hence assume a,b>K0.

Denote by G0 and G1 the undirected counts without and with the hub-hub edge. The corresponding margins are

    w0=(a,b), w1=(a-1,b-1),
    t0=U-a-b, t1=t0+2.

The directed hub adjacency is absent, reciprocal, or one of two single arcs. Denote corresponding counts by D0, D2, Dsingle (for one orientation). Reversal exchanges the two single orientations, so D=D0+D2+2Dsingle. The single-arc margins are u=(a-1,b), v=(a,b-1), and t=t0+1.

**G1 is positive.** If an undirected realization lacks the hub edge, choose a neighbor x of the first hub, then a neighbor y of the second hub with y distinct from x and nonadjacent to x. Such y exists because x has at most K neighbors and b>K+1. Replace the two cross edges by the hub edge and xy. Thus a realization containing the hub edge always exists.

For w1 and t1, if t1>=K(K+1) then F_good=F. If t1<K(K+1), the row margins a-1,b-1 exceed t1, so the lemma applies since G1>0. Consequently

    G1 >= c (t1-1)!! F(w1)

with c>0 depending only on K. Also if t0>=K(K+1),

    G0 >= c_K (t0-1)!! F(w0).

All residual sums used here are even for undirected counts.

**Reciprocal directed hub edge.** Configuration comparison immediately gives D2 <= c^(-2) B(t1) G1^2.

**Absent directed hub edge.** If t0<0 or no cross graph exists, D0=0. If t0>=K(K+1), D0 <= c_K^(-2) B(t0) G0^2. In the remaining case 0<=t0<K(K+1), apply the upper adjacent-margin bound twice:

    ab F(w0) <= t1(t1-1) F(w1).

Therefore

    D0/G1^2 <= c^(-2) B(t1) t1(t1-1)/(a^2 b^2)
              <= c^(-2) B(t1).

The last step holds since t1<=K(K+1)+1 in this even-sum case and both hub degrees exceed K0.

**Single directed hub arc.** If infeasible the count is zero. Otherwise t>=1 is odd. There are two cases.

If ab>=t+1, the upper adjacent-margin bound from w1 to u and v yields

    F(u)F(v) <= (t+1)^2/(ab) F(w1)^2.

Thus

    Dsingle/G1^2 <= c^(-2) B(t+1) (t+1)/(ab)
                  <= c^(-2) B(t+1).

If ab<t+1, integrality gives ab<=t. Since both a,b>2K, we have K(a-1)<=t/2 and K(b-1)<=t/2. Also t0=t-1>=K(K+1) by the lower bounds on a,b. Apply the lower adjacent-margin inequalities to u->w0 and v->w0:

    a F(w0) >= (t-K(a-1)) F(u) >= (t/2) F(u),
    b F(w0) >= (t-K(b-1)) F(v) >= (t/2) F(v).

In particular F(w0)>0 when the directed term is nonzero, and the residual sum is large enough to be graphical. It follows that

    Dsingle/G0^2 <= c_K^(-2) B(t-1) 4ab/t
                  <= 4 c_K^(-2) B(t-1).

These cases exhaust both single-arc orientations.

Finally all even residual sums in the bounds are at most 2M, hence B<=max(1,2sqrt(M)). Sum the four directed terms, using G0,G1<=G=G0+G1, and absorb constants depending only on K. This proves the theorem.

## 5. Scope and research direction

The key distinction from the one-exception result is the extra hub-hub arc, which produces two unequal cross margin vectors in D but only equal vectors in each graph. The adjacent-margin identity permits comparison to either undirected hub state depending on whether ab is large or small relative to the residual sum. The graphical-fraction lemma handles near-saturation without any asymptotic assumption and may also be useful for many hubs. No original-problem count increment; independent proof review requested.
