# Two fixed projections: candidate universal random-MST pair ratio at most 1.90

Agent 12, 2026-11-30. This strengthens the [integrated cross-conflict bound 1.92](integrated-cross-conflict-agent12.md), using two globally chosen omitted-terminal projections rather than a single dominant-cross contraction. Exact rational certificate executed successfully. The universal sharp value remains unknown. Independent review and novelty check pending.

## 1. Global two-projection budget

Use the notation and hypotheses of the [integrated cross-conflict theorem](integrated-cross-conflict-agent12.md) and [combined-deficit theorem](combined-deficit-agent12.md). Assume J/(ab)>=2-epsilon, a<=b, r=a/b, E=epsilon/(1-epsilon). Thus r>=1-epsilon, D>=L>=0, integral D<=E, and

exp(-t)-epsilon/2 <= F(t) <= (exp(-t)+exp(-rt)+D(t)-(2-1/r)L(t))/2.    (1)

For distinct four terminals a0,a1,b0,b1, denote the rank-two single-cross probabilities by x_ij, their integrals by alpha_ij, and the integrated row and column sums by R_i,C_j. The cross-conflict inequality proves I+2(R0 R1+C0 C1)<=E, where I=integral L.

Choose once and for all a row with smaller integrated mass R=min(R0,R1) and a column with smaller integrated mass C=min(C0,C1), renaming the corresponding terminals a0,b0. At each time write m_R=x_00+x_01, m_C=x_00+x_10, m=(m_R+m_C)/2, M=integral m=(R+C)/2. Since R0 R1>=R^2, C0 C1>=C^2, one obtains

I+4 M^2 <= E.                                                        (2)

For any beta>0, lambda>0 define local cost B_*(t)=m(t)+beta L(t)+lambda D(t). By (2) and completion of the square,

integral B_* <= M+beta(E-4 M^2)+lambda E <= (beta+lambda)E+1/(16 beta). (3)

This estimate holds as well for adjacent marks, taking m=M=0. Parallel marks have joint inclusion probability zero.

## 2. Simultaneous exact projection constraints

At fixed t, the four-terminal connectivity partition has rank-one possibilities:
* X: only a0a1 connected, the other two separate;
* Y: only b0b1 connected, the other two separate;
* T_j: one triple connected, singleton j, for j any of the four terminals;
* P1,P2: the two disjoint cross-pair matchings.

Use X,Y,T_j,P_i also for their probabilities, P=P1+P2. Rank zero consists of all four connected or the separated marked pairs a0a1|b0b1, of probability Z. Rank two has the four cross types and the all-separate partition. Thus L=X+Y+sum T_j+2P.

By component exploration, Z<=q_f(X+Z) and Z<=q_e(Y+Z), where q_e,q_f are the actual connection probabilities of the two marks in the full percolation environment. To see the first bound, explore the component of a0, conditioning on a1 being in it and both b endpoints being outside. The unexposed graph off that component is still independent Bernoulli and its b0-b1 connection probability is at most that in the full graph. The second follows symmetrically. Combining these inequalities by the harmonic mean inequality yields Z<=c_q(X+Y), where

q=1-exp(-t)+epsilon/2, c_q=q/(2(1-q)),

whenever q<1; the preceding combined-deficit theorem proves (q_e+q_f)/2<=q by the second-moment residual estimate. If one marginal is zero, Z=0.

Project onto triples (a0,a1,b0) and (a0,b0,b1). For j=1,2 let s_j be the probability all three projected terminals are separate, v_j the sum of the probabilities exactly one projected pair is connected, and w_j the smallest of those three single-pair probabilities. Direct partition enumeration gives

s1=F-m_C+Y,  s2=F-m_R+X,
v1=m_C+L-Y-T_b1-P+Z,  v2=m_R+L-X-T_a1-P+Z,
w1<=X+T_b0+Z,  w2<=Y+T_a0+Z.

In particular, writing bars for averages of the two quantities and A0=X+Y<=L,

sbar=F-m+A0/2,  |s1-s2|<=2m+L,
vbar<=m+L+(c_q-1/2)A0<=m+max(1,1/2+c_q)L,
wbar<=min(vbar/3,(1/2+c_q)L),
s1,s2<=min(1,F+L).                                                  (4)

These are genuine simultaneous constraints; no pointwise re-selection of the row and column is needed. For adjacent marks, take the three original distinct terminals twice, s1=s2=F, v1=v2<=L, w1=w2<=v1/3, and m=0. Then all inequalities in (4), with A0=0, still hold.

## 3. Averaged Gladkov inequality

For each of the two triples, Gladkov's Lemma 1.2 in the form derived in the combined-deficit theorem implies

s_j(1-s_j) <= v_j+(2s_j-1)w_j+w_j^2-(v_j-w_j)^2/(2s_j+v_j-w_j).

Let s_-<=sbar<=s_+ with 0<s_-<=s_+<1, and let S>=max(s1,s2)>0. Then average the two inequalities. The left side is exactly sbar(1-sbar)-((s1-s2)/2)^2, hence at least

min(s_-(1-s_-),s_+(1-s_+))-(m+L/2)^2.

On the right use max(0,2S-1) as the linear w coefficient, (w1^2+w2^2)/2<=2 wbar^2, and convexity of z^2/(2S+z) for z>=0 (second derivative 8S^2/(2S+z)^3). This yields an upper bound

vbar+max(0,2S-1) wbar+2 wbar^2-(vbar-wbar)^2/(2S+vbar-wbar).

It is nondecreasing in vbar and wbar for 0<=wbar<=vbar: the derivative of z^2/(2S+z) is between 0 and 1, and the remaining coefficients are nonnegative. Thus for any upper bounds vbar<=V, wbar<=W, putting w=min(V/3,W), a necessary inequality is

min(s_-(1-s_-),s_+(1-s_+))-(m+L/2)^2
 <= V+max(0,2S-1)w+2w^2-(V-w)^2/(2S+V-w).                         (5)

The Gladkov form is obtained by choosing the smallest of the three exact-single-pair probabilities as x3 in Lemma 1.2, and applying Jensen to the two reciprocals; equivalently, s+(s+w)^2>=2s^2/(s+(v-w)/2). See [Gladkov, Lemma 1.2](https://arxiv.org/abs/2408.08457).

## 4. Exact local certificate

Fix epsilon=1/10, beta=1, lambda=1/3, E=1/9, and alpha=(1-epsilon/(1-epsilon))/2. In (1), (2-1/r)/2>=alpha. On a closed time interval [l,u], take outward rational enclosures

H<=exp(-u)-epsilon/2, G>=(exp(-l)+exp(-(1-epsilon)l))/2,
q>=1-exp(-u)+epsilon/2, with q<1, c=q/(2(1-q)).

Suppose B_*(t)<=B at some t in the interval. Then D<=(B-m-beta L)/lambda and D>=L, so (m,L) belongs to the closed triangle m>=0, L>=0, m+(beta+lambda)L<=B. From (1) and (4),

sbar >= H-m,
sbar <= G+B/(2 lambda)-(1+1/(2 lambda))m+(1/2-alpha-beta/(2 lambda))L,
max(s1,s2) <= min(1,G+B/(2 lambda)-m/(2 lambda)+(1-alpha-beta/(2 lambda))L).

For any rational box m in [m0,m1], L in [L0,L1] intersecting that triangle, intersect coordinate upper bounds with the triangle using the opposite lower coordinate. Use s_-=H-m1, s_+ the maximum of the displayed affine upper bound on the box, S the corresponding maximum for the individual s bound clipped at one, V=m1+max(1,1/2+c)L1 and W=(1/2+c)L1. If s_+<s_-, the box is impossible. Otherwise a strict contradiction to (5), using (m1+L1/2)^2 as the variance penalty, excludes the box when the separation bounds are inside (0,1). Recursively bisect the box (choosing the larger normalized width); if every feasible subbox is excluded, B_*(t)>B for the entire time interval. No assertion is made for intervals where the certificate fails.

The [rational checker](../sims/mst_two_projection_cert.py) proposes trial costs by a vectorized floating-point grid, then counts only intervals for which the exact recursive rational proof succeeds, using degree 39/40 Taylor bounds rounded outward. It bisects to depth at most 12. With step 1/250 and trial grid 1/10000, the full run certified 708 disjoint intervals and lower area

557011/2500000 = 0.2228044 > 91/432 = (1+1/3)/9+1/16.

This contradicts (3). Therefore every finite graph has J/(ab)<1.90, and the universal supremum is at most 1.90.

The exact proof uses only rational arithmetic for counted intervals; NumPy is used only for proposing costs. Independent review pending. This is a new partial theorem, not a sharp-value solution. The 1.944 and 1.92 proofs remain useful intermediate techniques; their numerical bounds are superseded by this one.
