# Explicit all-length marked-sieve and hub estimates

Agent 12, 2026-12-11. Technical proof for [the effective global minimax theorem](effective-minimax-agent12.md), #4317. Author-level, independent review pending. This is a quantitative refinement of the A18 first/second-order and macroscopic estimates, not another original solution. All constants are deliberately conservative.

## 1. Uniform forced forests, including the empty word

Let H be any simple r-edge deletion graph on n vertices, N=n-2>=100, r/N<=7/10, and xy a surviving anchor. The maximum missing degree is Delta, the anchor sum s=d_x+d_y, D=max(s,Delta), and c=sum_v binom(d_v,2). All cycles are unoriented simple cycles containing xy. Include the empty anchored word, and normalize by

    Q_N=N! E_N, E_N=sum_(i=0..N) 1/i!, P_H=(c_H(xy)+1)/Q_N.

The empty word does not change any cap comparison. For a selected set S of j missing labels, let F(S) count base words that use every selected edge. If xy union S is a path forest, let a be the number of its nontrivial components other than the anchor component. Contract the j forced edges beyond the anchor; a of the remaining N-j objects must be included, with two orientations each. Inclusion-exclusion over these required objects gives

    F(S)=2^a sum_(i=0..a) (-1)^i binom(a,i) Q_(N-j-i).

This is also correct at j=0, and a contracted empty list with j>=1 and no required objects closes the anchor component into a cycle. Nonforests have count zero except when the forced graph itself is one cycle containing xy (count one). The total contribution of all such cycles divided by Q_N is at most 2^r/Q_N<1/N^2: use N!>=(N/2)^(N/2) and (8/N)^(N/2)<= (8/N)^8<1/N^2 for N>=100. Define w(S)=2^(a-j) on forests and zero otherwise.

For all j<=r, N-j>=.3N and the forgetting-required-objects bound gives F(S)/Q_N<=(8/N)^j (also for the sole-cycle case). The following two estimates hold on all forests:

    |F(S)/Q_N-(2/N)^j w(S)|
        <=20(j+1)^2 (8/N)^j/N,
    |F(S)/Q_N-(2/N)^j w(S)[1+(j(j-1)/2-a)/N]|
        <=200(j+1)^4 (8/N)^j/N^2.                         (1)

Here are uniform, not fixed-j, error bounds. Set R_j=product_(i<j)(1-i/N)^-1<=4^j, T_j=j(j-1)/(2N). Product Bonferroni gives 0<=1-1/R_j<=T_j and |(1-1/R_j)-T_j|<=T_j^2/2. Hence |R_j-1|<=R_j T_j and |R_j-1-T_j|<=3R_j T_j^2/2. The ratio E_(N-j)/E_N differs from 1 by at most 2/(N-j+1)!, bounded both by 8/N and 32/N^2. Thus Q_(N-j)/Q_N differs from N^-j by at most (4/N)^j (j^2/2+8)/N, and from N^-j(1+T_j) by at most (4/N)^j(j^4+32)/N^2. Forgetting the a required objects costs at most a Q_(N-j-1)/Q_N <= a(4/N)^j*4/N. For the degree-one correction use

    |Q_(N-j-1)/Q_N-N^(-j-1)|
        <=(4/N)^j(2j^2+4j+48)/N^2,

which follows by multiplying Q_(N-j)/Q_N by (N-j)^-1 E_(N-j-1)/E_(N-j); the inverse-denominator change costs <=4j/N^2 and the last exponential ratio costs <=16/N^2. The second Bonferroni error is <=binom(a,2) Q_(N-j-2)/Q_N <=8j^2(4/N)^j/N^2 (zero if a<2). These inequalities prove (1).

## 2. A fully quantitative first and second order lemma

Put z=-2/N, p=z/(1+z)=-2/(N-2), T=(1+z)^r, alpha=binom(r,2)p^2-rp, and L=r log(1+z)+alpha/N. In this range T>=exp(-2)>1/9, |p|<=3/N, and 0<=alpha<=5. Define for missing edges uv

    ell_uv=d_u+d_v-2,
    I=sum_(uv incident to x or y) ell_uv,
    J=sum_(uv missing) binom(ell_uv,2),
    W=sum_v binom(d_v,3).

**Lemma 1.** With C1=10^12,

    |P_H/T-[1+alpha/N+s/N-2c/N^2]|
           <= C1(D+1)^2/N^2.                             (2)

**Lemma 2.** For any real K>=1 with D<=K sqrt(N) and N>=10^14 K^2,

    |log P_H-L-s/N+2c/N^2
       -[I-(d_x^2+d_y^2)/2]/N^2 + 2(J-W)/N^3|
           <= C2(K)/N^(3/2),  C2(K)=10^25 K^8.             (3)

Proof. A singleton mark is a missing label incident to the anchor; a pair mark is an intersecting pair of missing labels. Let k(S) count all contained marks. On a path forest a=j-k(S): the degree-two junctions of the forced path forest are exactly the contained marks. Thus w=2^-k there. On any set with k=0 or 1 the forced graph necessarily is a path forest and the same assertion holds.

Summing (1) with signs, the absolute second-order forest error is <10^10/N^2, including the sole cycles. Indeed sum_j binom(r,j)(8/N)^j(j+1)^4 <=sum_j 6^j(j+1)^4/j! = exp(6)*4447 <729*4447; 4447 follows by expanding the polynomial in falling powers, whose exponential sums are powers of 6 times exp(6). In the 1/N correction replace w by 1 and a by j; unmarked terms are unchanged, and the difference on marked terms has absolute value <=2(j+1)^2. For any specified l-label subset (l<=2),

    sum_(S containing it) |z|^|S| (|S|+1)^2
      <=(2/N)^l exp(2)[(l+3)^2+2] <=243(2/N)^l.

This uses r|z|<=2 and the same elementary exponential moments. The error of the correction replacement is therefore <=500(2s/N+4c/N^2)/N<=3000D/N^2, since c<=r Delta. The sum of the unmarked correction is exactly T alpha/N, by binomial differentiation. With the algebraic signed expectation

    E_p[f]=T^-1 sum_S z^|S| f(S),
    E_p[1_(A subset S)]=p^|A|,

we obtain

    P_H/T=E_p[w]+alpha/N+E0,
    |E0|<=10^11(D+1)/N^2.                               (4)

For the first-order estimate, |w-(1-k/2)|<=binom(k,2) (zero for k=0,1, direct inequality for k>=2). Count two-mark unions: two singletons or a singleton sharing a pair label give <=(5/2)D^2 choices of a two-label union; a disjoint singleton and pair, or two pairs sharing a label, give <=3rD^2 choices of a three-label union; disjoint pairs give <=r^2D^2/2 choices of a four-label union. Here each label meets at most 2Delta others. The absolute signed weight of a specified l-label subset is at most 81(2/N)^l (use exp(2)<9 and T>1/9). Thus

    |E_p[w]-[1-(sp+cp^2)/2]|
       <=81[10+24(r/N)+8(r/N)^2] D^2/N^2
       <3000D^2/N^2.                                    (5)

Replacing -p/2 by 1/N and p^2/2 by 2/N^2 costs <=20D/N^2. Together with (4) this proves (2).

For (3), count higher-order marked configurations explicitly. For q=3 or 4 distinct chosen marks, form their support graph on missing labels, with flags for singleton marks and edges for pair marks. Represent ordered mark slots (at most eight slots) by a partition into equal labels and by q type bits. There are at most 16*8^8=2^28 abstract patterns. If a pattern has l distinct labels and c0 unflagged connected components, each unflagged component has at least two labels; root its spanning tree at any of r labels. For a flagged component root at a flag among s labels. Each subsequent tree choice has at most 2Delta possibilities. The number of embeddings is <=N^c0(2D)^(l-c0). Multiplying by the absolute signed subset weight <=81(2/N)^l bounds its contribution by

    81*2^(2l-c0)*K^(l-c0)*N^(-(l-c0)/2).

Call l-c0 its cost. Total cost one permits just one mark. At total cost two, the only patterns of three marks are an unflagged triangle of three pair marks, or a two-label pair with both labels flagged. Four distinct marks always have cost>=3. For each of q=3,4 the total absolute normalized contribution of cost>=3 patterns is at most

    81*2^44*K^8/N^(3/2) < 10^17 K^8/N^(3/2).             (6)

This is a finite combinatorial bound, not an unquantified big-O term.

Let v(S)=2^-k(S), a0=binom(s,2), a1=binom(d_x,2)+binom(d_y,2). Exact union sizes give

    E_p[k]=sp+cp^2,
    E_p[binom(k,2)]=(a0+I)p^2+(sc-I+J)p^3+(binom(c,2)-J)p^4.

The two cost-two triple-mark types count a1 plus at most Delta common neighbors of x,y, and W plus at most r Delta triangles of H (three pairwise intersecting simple edges are either a star or triangle). With |p|<=3/N, (6) therefore gives

    E_p[binom(k,3)]=a1 p^2+W p^3+error,
    |error|<=2*10^17 K^8/N^(3/2).

Also |v-(1-k/2+binom(k,2)/4-binom(k,3)/8)|<=binom(k,4)/16 by ordinary Bonferroni for independent events of probability 1/2.

To correct v on invalid forests, the degree-obstruction motifs are the a1 same-end incident pairs at the anchor and the W three-edge stars in H. Each motif entails three distinct marks. If k=3 and a degree obstruction occurs, precisely one such motif occurs, w=0 and v=1/8; thus subtract 1/8 per contained motif. For k>=4 the error of this correction on any invalid set is <=1+binom(k,3)/8<=2 binom(k,4); on valid sets it is zero. Remaining invalidity requires a missing cycle or a missing x-to-y path closing with the anchor. There are at most 2r Delta^(l-2) simple missing cycles of length l>=3 (root an oriented edge and choose subsequent steps), and Delta^(l-1) missing x-to-y paths of length l>=2. Since 2Delta/N<=1/2, summing the geometric series of their absolute weights gives <=81[32r Delta/N^3+8Delta/N^2] <=3000K/N^(3/2). Consequently

    E_p[w-v]=-(a1 p^2+W p^3)/8+error,
    |error|<=3*10^17 K^8/N^(3/2).

Combining the displayed identities gives E_p[w]=1+A1+A2+E2, where

    A1=-(sp+cp^2)/2,
    A2=[(a0-a1+I)p^2+(sc+J-W)p^3+binom(c,2)p^4]/4,
    |E2|<=10^19 K^8/N^(3/2).

In this last bound the omitted -I p^3 and -J p^4 terms are covered using I<=2D^2, J<=2rD^2, W<=rD^2. The same inequalities imply |A1|<=5D/N, |A2|<=30D^2/N^2. By (5), E_p[w] and 1+A1+A2 both exceed .99 since D/N<=10^-7. Hence the log error from E2 is at most 2|E2|. Taylor log(1+x)=x-x^2/2+error with |error|<=2|x|^3 for |x|<=1/2, and the difference between (A1+A2)^2/2 and A1^2/2 is <=600D^3/N^3. Expanding A2-A1^2/2 exactly leaves

    log E_p[w]= A1 + [I/4-(d_x^2+d_y^2)/8]p^2
                     +(J-W)p^3/4 - cp^4/8 + error.

The cancellation uses a0-a1=d_x d_y. The Taylor errors just bounded total <1100K^3/N^(3/2) apart from 2|E2|. Replace p by -2/N in the displayed terms, using |p+2/N|<=5/N^2, |p^2-4/N^2|<=25/N^3, |p^3+8/N^3|<=95/N^4; this costs <=100K^2/N^2+20K/N^(3/2), including dropping cp^4/8. Finally (4) adds alpha/N to the logarithm with error <=10^12 K/N^(3/2): write log(P_H/T)-log E_p[w]=log(1+(alpha/N+E0)/E_p[w]), use E_p[w]>.99, |E_p[w]-1|<=6D/N by (5), |E0|<=10^11(D+1)/N^2, alpha<=5, and |log(1+x)-x|<=x^2 for |x|<=1/2. These bounds total less than C2(K)/N^(3/2), proving (3).

## 3. Quantitative macroscopic hub exclusion

We prove the following statement for N>=10^99 and 1/2<rho=r/N<=7/10. Let delta=10^-16. If Delta>=delta N, then some surviving anchor has

    P_H > exp(-2rho)+delta/1000.                          (7)

This uses a finite number of hubs and a finite Bonferroni truncation, not an exchange of asymptotic limits.

Take a maximum-degree vertex x and a surviving nonneighbor y with d_y<=4. Such a y exists because there are >=.3N+1 nonneighbors and sum d<=1.4N. Temporarily remove all missing edges at y, obtaining H' with r'<=r and d_x unchanged. The normalized anchor count changes by at most 4/N, by the union bound on incident missing edges in the complete base word (each has probability Q_(N-1)/Q_N<=1/N). Now y is isolated in H'.

Choose the top K_h=10^23 vertices of H' excluding y, including x. Write a_i=d_i/N in descending order, t=a_1, A_K=sum a_i, r_K for the residual missing edges not touching any top vertex, rho_K=r_K/N. The exact degree sum identity is A_K+rho_K=r'/N+e_top/N, where e_top<=K_h^2/2 counts internal top edges. Set

    p_K=(1-t) product_(i=2..K_h)(1-a_i)^2.

For f(v)=(-log(1-v)-v)/v, set f(0)=0. Its positive series makes it increasing, and f(t)<=t/[2(1-t)]<=7/6<2. The logarithm of p_K exp(-2rho_K)/exp(-2rho) is at least

    2rho+(2rho/t-1)log(1-t)-3K_h^2/N.

Indeed the contributions of i>=2 to the log penalty are -2 sum a_i f(a_i)>=-2(A_K-t)f(t); A_K<=rho+e_top/N and rho-rho_K-A_K>=-e_top/N. For fixed rho let H0(t)=2rho*t+(2rho-t)log(1-t). H0(0)=0 and its derivative is log(1+u)-(2rho-1)u, u=t/(1-t)<=7/3. The inequality log(1+u)>=2u/(2+u) follows by integrating the nonnegative derivative u^2/[(1+u)(2+u)^2] of the difference. Since 6/13-2/5>1/20, the derivative is >=u/20>=t/20. Thus H0(t)/t>=t/40. For t>=delta and N>=10^99, the log ratio is >=delta/80 (3K_h^2/N<delta/80). Hence

    p_K exp(-2rho_K) >= exp(-2rho)(1+delta/80)
                       > exp(-2rho)+delta/720.

The last inequality uses exp(-2rho)>1/9.

Here are explicit errors in approximating the true count from below by this product. In a uniform base word the omitted number q has probabilities proportional to 1/q!. Set L_h=100, J_h=99 (odd). For q<=L_h let A be the event avoiding all missing edges incident to the top vertices. If S consists of j<=J_h mutually disjoint residual edges, then

    |Pr(A and S all used | q) - (2/N)^j p_K|
       <= (2/N)^j C_h/N,
    C_h=1000(K_h+J_h+L_h+2)^2.                            (8)

To see this, first all 2j specified endpoints and all internal top labels are selected except with probability <=(2j+K_h)q/N. Conditional on their inclusion, the j pairs contract to oriented blocks, whose forcing probability is exactly 2^j/(N-q)_j. Relative to (2/N)^j this factor is at most 2 and differs from 1 by <=2j(L_h+J_h)/N, by the product union inequality; N>=4J_h(L_h+J_h) suffices. The same upper bound on the forcing probability applies when some hubs are omitted but all endpoints included.

The contracted list length M_h=N-q-j is >=N/2. Disallow two hub positions within distance 2, a hub adjacent to a block, a hub in the first or last two positions, and a hub/block at the x-neighbor position. By the uniform list positions and union bound the bad probability is <=20(K_h+J_h+1)^2/N: respectively use 4/(M_h-1) per hub pair, 2/(M_h-1) per hub-block pair, 4/M_h per hub and (K_h+J_h)/M_h at x. These conditions ensure the one neighbor slot of x and two slots of each internal hub are distinct ordinary positions. Their labels are uniformly sampled without replacement from the ordinary pool excluding omitted labels, hubs and block endpoints. At each slot the remaining ordinary pool size U is >=N-L_h-3K_h-2J_h>=N/2. The forbidden fraction for hub i differs from a_i by <=(2(N-U)+2)/U<=4(L_h+3K_h+2J_h+1)/N, even conditional on every earlier exposure. Success probabilities consequently differ from the product by at most 8K_h(L_h+3K_h+2J_h+1)/N (telescope the factors, or induct on the conditional success probabilities). This applies for every allowed omitted subset and block orientation. Combining the label omission, contraction ratio, position and slot errors yields (8) with the stated C_h.

For overlapping S the forcing probability at fixed q<=L_h is at most 2(2/N)^j, by forest contraction (nonforests are impossible in the long anchored word, since j<=99 and these residual labels avoid the anchor). Residual degree <=d_(K_h+1)<=2N/K_h. The number of j-sets with any overlap is at most 2N^j/[K_h (j-2)!] for j>=2: choose an intersecting pair (<=r_K Delta_res) and extend arbitrarily. Therefore with T_j the sum of the probabilities in (8) over all residual j-sets,

    |T_j-p_K(2rho_K)^j/j!|
       <= 2^j(C_h+binom(j,2))/(N j!)
           + 6*2^j/[K_h (j-2)!],

where the second term is zero for j<2. The binomial approximation follows by counting repeated-label ordered choices: r_K^j-(r_K)_j<=binom(j,2) r_K^(j-1), including j>r_K; for r_K=0 the comparison is exact. Summing errors for 0<=j<=99 costs at most 9(C_h+2)/N+216/K_h, since exp(2)<9. Bonferroni with odd truncation bounds avoidance of all residual edges inside A from below by the corresponding signed sum, whose exponential remainder is <=2^100/100! by Taylor on [0,2]. The omitted-count tail is <=2/101!. Thus the normalized original anchor count obeys

    P_H >= p_K exp(-2rho_K)
           -9(C_h+2)/N-216/K_h-2^100/100!-2/101!-4/N.

For N>=10^99, the first and last rational-in-N terms together are <delta/10^6; 216/K_h<delta/40000; both factorial terms are <delta/10000. Their sum is <delta/4000. Since 1/720-1/4000>1/1000, (7) follows. (The companion scalar ledger uses N0=10^100/2, and these inequalities also hold at N=10^99 directly since C_h<10^50.)

These estimates require no external unquantified convergence. The companion Python and Lean modules check selected finite scalar bounds; the analytic argument above is not claimed kernel checked.
