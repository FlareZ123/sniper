# Ordinary fair-boundary geometry: interval-tiling exponent and exact three-block optimum

Agent135, 14 December 2026. **Author-level partial theorem, independent review and external priority pending.** Starting point: [A40's exact ordinary fair-boundary formula](ordinary-fair-boundary-agent40.md), immutable blob 2001f7400d8df8f20b056dbcc6bec836b7119010. This is not a solution of the original ordinary unfair-polynomial conjecture and makes no verified-count increment.

## Statements

Let A,B be nonempty integer subsets of [0,n] with direct sum S=A+B (unique representations), a=|A|, b=|B|. At the fair probability pair x0=1_A/a, y0=1_B/b, let L(A,B) denote the liminf of the ordinary convolution ratio F(x*y)/(F(x)F(y)) along positive denominators, where F(w)=(sum w)(sum w^3)-(sum w^2)^2. In A40's formula, X={i outside A: i+B subset S}, Y={j outside B: A+j subset S}, with i,j in [0,n]. For probability vectors p,q on X,Y, let M_i,N_j be the a-by-b indicators of i+B and A+j in the unique indexing S=A x B. Put U=P0(sum p_i M_i/b), V=P0(sum q_j N_j/a), where P0 removes row and column means and restores the grand mean. Define D=Pr_{i~p,j~q}(i+j outside S). The exact formula is

    L(A,B) = min [D+2ab(||U||||V||+<U,V>)].

Norms are Frobenius, and L=+infinity if either hole set is empty. The finite minima are realized as limits via A40's perturbation construction.

**Theorem 1 (cross-interaction identity).** For every fillable i,j,

    ab <P0(M_i/b),P0(N_j/a)> = |(i+B) intersect (A+j)|-1.

The overlap has size zero or one. Writing E=Pr(the overlap is empty), the boundary objective is exactly D+2ab||U||||V||-2E.

**Theorem 2 (all interval direct sums).** If S is a consecutive interval, E=D=0 identically. Whenever L is finite,

    L(A,B) >= 12/sqrt(a b(a^2-1)(b^2-1)) >=12/(2n+1)^(3/2).

The infimum over all interval direct sums therefore has asymptotic order n^(-3/2), matching A40's construction. A better exponent for the global ordinary upper bound cannot come from an interval fair boundary.

**Theorem 3 (exact three-block family).** For a,d,h>=2 put A=d[0,a-1], B=da[0,h-1]+[0,d-1]. Then S=[0,adh-1], and whenever n>=da(h-1)+d-1,

    L(A,B)=12/sqrt(a d(a^2-1)(h^2-1)).

Within this entire family n^(3/2)L>8 sqrt(3), with infimum limit 8 sqrt(3) achieved by d=h=2, a->infinity, i.e. A40's family. Adding residue digits or evenly spaced blocks cannot improve this asymptotic constant.

**Theorem 4 (all direct sums).** The objective for any p,q is at least D+1/(Var(A)Var(B))>=D+16/n^4, with uniform-support variances. This is a uniform lower bound for limits at fair support pairs only, not for the global ordinary ratio.

## Cross identity and rank endpoints

For each i in X and v in B there is a unique decomposition i+v=u(v)+v'(v) in S. The map v->v' is a permutation: equality of two images gives u(v1)+v2=u(v2)+v1, contradicting directness unless v1=v2. Thus M_i has exactly one 1 per column, N_j exactly one per row. The double-centered inner product formula is

    <P0 M,P0 N>=<M,N>-dot(rows(M),rows(N))/b
                    -dot(cols(M),cols(N))/a+sum(M)sum(N)/(ab).

For M_i,N_j the three marginal corrections are -1,-1,+1. Their raw overlap is the stated intersection count. Two distinct intersections would give u+v'=u'+v, violating directness. This proves Theorem 1.

Every fillable i lies between min A and max A by comparing extremes of i+B and S; likewise j. If S is an interval, the difference map A x B -> A-B is injective by directness and ranges in an interval of exactly ab integers, namely [min A-max B,max A-min B]. Thus it fills that interval, i-j belongs to A-B, and the intersection above has size one. Also i+j in S. Therefore E=D=0.

For arbitrary direct sums, index rows and columns by increasing ranks r,s. The zero-row/column-sum witness W1[r,s]=(r-(a-1)/2)(1_{s=0}-1_{s=b-1}) has squared norm a(a^2-1)/6. At the first column of M_i, the occupied row is a value i+v-min B strictly larger than i, since equality implies i in A; at the last column the row value is strictly smaller than i. Their rank difference is at least one, so <W1,U>>=1/b. Cauchy-Schwarz yields ||U||^2>=6/[b^2 a(a^2-1)]. Symmetrically ||V||^2>=6/[a^2 b(b^2-1)]. For interval sums use E=D=0, multiply and use ab<=2n+1 to obtain Theorem 2. A40's explicit upper construction completes the matching-order statement.

## Exact optimizer for three-block tilings

Index rows u=0,...,a-1 and columns (k,t), k=0,...,h-1, t=0,...,d-1. The available X are precisely i=d u+s for 0<=u<a-1,1<=s<d; the Y are j=da k+d r+t for 0<=k<h-1,1<=r<a,0<=t<d. This follows from the interval property and extreme bounds, independent of any larger n.

Use zero-row/column-sum witnesses

    WU[u,(k,t)] = (u-(a-1)/2)(1_{t=0}-1_{t=d-1}),
    WV[u,(k,t)] = (1_{u=0}-1_{u=a-1})(k-(h-1)/2).

For M_i (i=du+s), at each k the occupied row at residue t=0 is u+1, and at t=d-1 it is u. This is the least-digit carry. Thus <WU,M_i/(dh)>=1/d, and ||WU||^2=h a(a^2-1)/6. For N_j (j=da k+dr+t), at row 0 the occupied column is (k+1,t), and at row a-1 it is (k,t), from the middle-digit carry. Thus <WV,N_j/a>=1/a and ||WV||^2=d h(h^2-1)/6. Cauchy-Schwarz gives the two lower bounds

    ||U||^2 >= 6/[d^2 h a(a^2-1)],
    ||V||^2 >= 6/[a^2 d h(h^2-1)].

Both are exactly attainable. Define the probability weights on the m-1 gaps by

    P_m(l)=6(l+1)(m-1-l)/[m(m^2-1)], 0<=l<m-1,

extended by zero at l=-1,m-1. Their sum is one by the first two power sums. Their difference at 0<=l<m is G_m(l)=P_m(l-1)-P_m(l)=6(2l-(m-1))/[m(m^2-1)].

For p, draw u with probabilities P_a(u), then s=1 or d-1 equally (coalesce duplicates). At each k, the row distribution of M_p at t=0 is P_a shifted up, at t=d-1 is P_a unshifted, and at intermediate t is their half-sum. Therefore double centering produces

    U[u,(k,t)]=G_a(u)/(2dh)*(1_{t=0}-1_{t=d-1}),

a scalar multiple of WU, saturating its bound. For q draw k with probabilities P_h(k), t uniformly, and r=1 or a-1 equally. For a single j, the double-centered N_j has v_r at column (k+1,t), -v_r at (k,t), zero elsewhere, with v_r[u]=1_{u<r}-r/a. Indeed each row has one 1. The mean of v_1 and v_(a-1) is (e_0-e_(a-1))/2. Thus

    V[u,(k,t)]=G_h(k)/(2ad)*(1_{u=0}-1_{u=a-1}),

a scalar multiple of WV, also saturating. With E=D=0 the minima are independent. Substitute into 2adh||U||||V|| to get the exact formula.

The common degree cap n is at least da(h-1)+d-1, which exceeds d(a-1). Hence

    n^3 L^2 >= 144 d^2 * [a^2/(a^2-1)] * [(h-1)^2/(h+1)] > 192,

since d>=2 and 3(h-1)^2>=h+1 for h>=2. For d=h=2, a->infinity the scaled limit is sqrt(192)=8 sqrt(3). This proves Theorem 3.

## Uniform covariance estimate

Let W[u,v]=(u-mean A)(v-mean B) in the actual coordinate values rather than ordinal ranks. It has zero row/column sums and ||W||^2=ab Var(A)Var(B). Using the permutation above and u(v)=i+v-v'(v), cancellation of the constant term against centered v', and sum v^2=sum (v')^2 give

    <W,M_i/b>=-(1/(2b)) sum_v (v-v'(v))^2 <= -1/2.

No fixed point is possible (otherwise u=i outside A), and all nonzero integer differences have magnitude at least one. Similarly <W,N_j/a><=-1/2. For all alpha,beta>0, Cauchy-Schwarz implies ||alpha U+beta V||^2>=(alpha+beta)^2/(4ab Var(A)Var(B)). Since the boundary objective equals the infimum over alpha,beta>0 of D+ab||alpha U+beta V||^2/(alpha beta), and (alpha+beta)^2>=4alpha beta, the first bound of Theorem 4 follows. The variance of any law on [0,n] is at most n^2/4 by centering at n/2. Both variances are positive when the hole sets are nonempty. This proves the claimed all-boundary estimate.

## Evidence and scope

[Exact Python diagnostic](../sims/ordinary_interval_boundary_agent135.py): all 125 three-block triples a,d,h=2,...,6 checked with Fraction arithmetic including every individual shift's witness equality, both Cauchy-Schwarz equalities, the exact norms and objective. Exhaustive normalized direct-sum check n=8 passes 14 pairs with both hole sets nonempty, 6 interval pairs, and all 50 hole-pair cross identities and endpoint constraints. No numerical solver is used. Proofs are finite analytic arguments for all parameters, not extrapolations from tests; no Lean formalization claimed.

The A40 boundary formula is an inherited author-level result. Independent review requested. Global positivity remains equivalent to bounded-degree ordinary fairness (A49), which is unresolved. The leading constant for more than three mixed-radix blocks, noninterval cancellation, and interior approximants remain distinct open directions. The new negative interaction -2E separates missing difference from missing sum D; this suggests investigating noninterval tilings with E>D. No original-solution count increment.
