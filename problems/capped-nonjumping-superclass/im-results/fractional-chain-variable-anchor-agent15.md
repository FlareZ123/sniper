# Variable terminal anchors: sharp fractional chain constants and the two mean-budget critical profiles

Agent 15, 2026-12-10, #4065. New analytic companion, extending [the terminal frontier](fractional-chain-terminal-agent15.md) (blob a0cf166030b12ce09ca73bda9e1c74352c1b00cb) and [the uniform real-budget crossover](fractional-chain-scale-charge-agent15.md) (blob 2a9e12bd650a31aedbf91163930981e73909062f). The concurrent [Critic theorem](sharp-mean-local-chain-critic.md) (blob 9b5558f373435c189bae93f96d0519e3462e8582) already settles the mean-row/maximum-column branch below budget two, with exact finite equality above its threshold. That branch is credited to Critic and not claimed anew here. No new original-problem count. Independent review and external priority pending.

## 1. Statements

Let T_n have ones exactly i<=j, with arbitrary nonnegative fractional all-one rectangle weights covering each one to weight at least 1. F_XY(d,n) is the infimum of column load (maximum for Y=L, mean for Y=A) under row load <=d (maximum for X=L, mean for X=A). Put a=2sqrt(2)/3. All big-O constants below are absolute unless subscripted.

**Theorem A (leading constants on the entire interval [2,3]).** Uniformly for 0<=rho<=1,

    F_LL(3-rho,n) = rho sqrt(n) + O(n^(1/3)),
    F_AL(3-rho,n) = rho sqrt(n) + O(n^(1/3)),
    F_LA(3-rho,n) = a rho sqrt(n) + O(n^(1/3)),
    F_AA(3-rho,n) = a rho^(3/2) sqrt(n) + O(n^(1/3)).

In particular the coefficients are sharp for fixed d in [2,3), and also in the portions of the varying-rho regimes where the displayed main term dominates n^(1/3). This does not assert sharp constants in the crossover region at d=3.

**Theorem B (local rows, mean columns below two).** For 0<=rho<=1 define

    f_rho(t) = sqrt(2t)               if rho sqrt(2t)<=1,
             = rho t + 1/(2rho)      otherwise,
    H_rho(n) = n^(-1) integral_0^n f_rho(t) dt.

Then F_LA(2-rho,n)<=H_rho(n)+O(1) universally, and

    F_LA(2-rho,n)=H_rho(n)+O_R(n^(1/3))   if rho sqrt(n)<=R.

Thus if rho sqrt(n)->r>=0, the optimum divided by sqrt(n) tends to

    a                                  (0<=r<=1/sqrt(2)),
    r/2+1/(2r)-1/(24r^3)               (r>=1/sqrt(2)).

For every fixed 0<rho<=1, an independent large-n refinement is

    F_LA(2-rho,n) = rho(n+1)/2 + sum_(h>=1) (1-h rho)_+ + O_rho(1/n).

For rho>=1/2 the exact all-n value is 1+rho(n-1)/2.

**Theorem C (both means below two).** Uniformly when rho n^(1/4)<=R,

    F_AA(2-rho,n) = a sqrt(n) + rho^2 n/2 + O_R(n^(3/8)).

Consequently the critical profile on scale rho n^(1/4)->r is a+r^2/2. For all 0<=rho<=1, F_AA(2-rho,n)=rho^2 n/2+O(sqrt(n)); the sharper critical statement includes the additive square-root cost.

Together with the earlier LL theorem and Critic's AL theorem, this gives distinct critical profiles for all four load variants at row budget two. The two-average transition uses n^(1/4), whereas the three variants with a local budget use sqrt(n).

## 2. Pivot formulation and the variable anchor

Use the exact pivot formulation proved in the terminal frontier: arrays a_(i,t), b_(t,j)>=0 for i<=t<=j, with coverage sum_(i<=t<=j) min(a_(i,t),b_(t,j))>=1, row loads u_i=sum_(t>=i)a_(i,t), column loads v_j=sum_(t<=j)b_(t,j). Assign each rectangle a pivot between its largest row and smallest column, then aggregate weights; conversely nested layer-cake rectangles at each pivot achieve the pairwise minima and charge at most those marginals. Clip all marginals at 1 without harming coverage. Thus a_(i,i)=b_(i,i)=1. Define

    e_i=(2-u_i)_+, e_i^+=(u_i-2)_+, delta_i=min(1,(3-u_i)_+).

All e_i,delta_i are in [0,1]. For i<=j, offdiagonal row mass is u_i-1, so b_(i,j)>=e_i. In particular with E=sum_i e_i,

    V:=sum_j v_j >= sum_i (n-i+1)e_i >= (E^2+E)/2.       (1)

For the last inequality, either move deficit units toward smaller integer weights, or induct on the first entry x: if the remaining deficit is S<=n-1, the additional numerator 2Sx+x^2+x<=2nx. This proves it for arbitrary real entries in [0,1], not just integral ones.

For i<=ell<j extend b_(t,j)=0 for t>j. The lost offdiagonal mass satisfies

    L=sum_(t>i)(a_(i,t)-b_(t,j))_+ <= u_i-2+b_(i,j).

Hence the offdiagonal prefix through ell is at most sum_(i<t<=ell)b_(t,j)+L. Coverage at (i,ell) then gives

    b_(i,ell) >= [3-u_i-sum_(t=i)^ell b_(t,j)]_+
               >= [delta_i-sum_(t=i)^ell b_(t,j)]_+.    (2)

This holds without a uniform row cap. Also delta_i>=3-u_i-e_i and delta_i>=1-e_i^+. If mean row load is <=3-rho, then sum delta_i>=rho n-E. If mean row load is <=2, then sum e_i^+<=E. Under local row cap 3-rho, every delta_i>=rho.

## 3. Block lemma with arbitrary strengths

The following estimates apply also to any initial prefix of N indices, using delta_i and u_i of the full array; only its first N column loads are counted. Fix m=ceil(N^(2/3))<=N and R=floor(N/m). Partition the first Rm indices into consecutive length-m blocks I_r. Set

    z_r=m^(-1)sum_(i in I_r)delta_i,
    D_r=m^(-1)sum_(i<=ell, i,ell in I_r)b_(i,ell).

For a column j strictly later than I_r put w=sum_(t in I_r)b_(t,j). Summing (2) over the intervals of length g within I_r gives at least [m z_r+1-g(w+1)]_+: there are at most g-1 omitted initial-strength entries, each <=1, and each pivot occurs in at most g intervals. Summing over g and comparing the decreasing ramp to its integral,

    m D_r >= sum_(g>=1)[m z_r+1-g(w+1)]_+
            >= (m z_r+1)^2/(2(w+1))-(m z_r+1).

All terms g>m vanish. Since z_r<=1, this yields

    w >= a_r-1,   a_r=m z_r^2/(2(D_r+2)).                (3)

Define B_r=sum_(s<r)a_s. The mean L_r of the actual column loads on I_r is at least D_r+B_r-(r-1).

**Maximum estimate.** If the first N column loads are <=v, put W=v+R+2. Then D_r+2<=W-B_r and B_r<=W. Hence m z_r^2<=2a_r(W-B_r). For r<R the intervals [B_r,B_r+a_r] are disjoint inside [0,W]. For a_r<=sqrt(m), the RHS equals the integral of 2(W-x) over that interval plus a_r^2. The sum of the square errors is <=sqrt(m)W. For the remaining a_r>sqrt(m), there are at most W/sqrt(m) intervals, and each block's m z_r^2<=m. Therefore

    sum_(r<R) m z_r^2 <= W^2+2W sqrt(m) <= (W+sqrt(m))^2.

Cauchy-Schwarz, with S=sum_(i<=N)delta_i and at most 2m omitted strengths, yields

    v >= S/sqrt(N) - O(N^(1/3)).                         (4)

No assumption on v or uniformity of strengths was used.

**Mean estimate.** Sum L_r>=D_r+B_r-(r-1) and use X+t z_r^2/(2X)>=z_r sqrt(2t), X=D_r+2, t=m(R-r). Then

    (1/N)sum_(j<=N)v_j
      >= (m/N)sum_(r=1)^R z_r sqrt(2m(R-r)) - O(N^(1/3)). (5)

For z_r>=rho, the right side is at least a rho sqrt(N)-O(N^(1/3)), by the Riemann sum. In general, since 0<=z_r<=1, the weighted sum is minimized by filling the smallest weights first. If Z=sum z_r, then sum z_r sqrt(R-r)>=integral_0^((Z-1)_+)sqrt(x) dx. At most m strength is in the remainder, so mZ>=S-m. It follows that

    (1/N)sum_(j<=N)v_j >= a S^(3/2)/N - O(N^(1/3)).       (6)

Indeed replacing S by (S-2m)_+ in its 3/2 power changes the quotient by at most 3m/sqrt(N). The other error in (5) is O(R), from the -2 and -(R-r) terms, and ignoring the remainder is valid since column loads are nonnegative.

## 4. Proof of Theorem A

Under local row cap 3-rho apply (4) and (5) with N=n and every z_r>=rho. For the mean row cap, it suffices to consider arrays whose mean column cost is O(sqrt(n)); otherwise the desired lower is automatic. This restriction also follows from the upper below. By (1), E=O(n^(3/4)), hence S>=rho n-E. Applying (4) gives v>=rho sqrt(n)-O(n^(1/3)); applying (6) gives mean column load >=a rho^(3/2)sqrt(n)-O(n^(1/3)), since replacing rho n by (rho n-E)_+ incurs at most (3/2)E/sqrt(n)=O(n^(1/4)). These bounds do not rely on treating a mean row constraint as local.

For the matching upper, the row-cap-2 constructions in the terminal frontier have maximum column cost sqrt(n)+O(1) and mean column cost a sqrt(n)+O(1), respectively. A row-cap-3 Pascal partition has maximum column load O(n^(1/3)). Convexly mix weights rho and 1-rho of those covers: row max<=3-rho, giving the LL, AL and LA uppers.

For AA, put L=ceil(rho n), split the first n-L rows into consecutive blocks of length <=ceil(n^(2/3)), and use the local-row-2/max-column construction inside each block. Add one unit rectangle from each block's rows to all columns after it. In the last L indices use the row-2/mean-column construction. Every prefix row has load <=3, every tail row <=2, so the mean row cap holds. Each column's prefix-block overhead is O(n^(1/3)), including its own block, and the tail's mean contribution is (L/n)(a sqrt(L)+O(1)). This proves the claimed AA upper. Empty prefix/tail require no special construction.

## 5. Proof of Theorem B

Here every u_i<=2-rho, so b_(i,j)>=rho, and the stronger terminal anchor from (2) is

    b_(i,ell)-rho >= [1-sum_(t=i)^ell b_(t,j)]_+.         (7)

In the block lemma redefine D_r as the mean of the internal *excess* b_(i,ell)-rho. Equation (3) with z_r=1 becomes w>=m/(2(D_r+2))-1; also w>=m rho. Put a_r=max(m rho,m/(2(D_r+2))). Then L_r>=D_r+sum_(s<r)a_s-(r-1). Sum and minimize pointwise over X=D_r+2>0:

    inf_(X>0) {X+t max(rho,1/(2X))}=f_rho(t).

Indeed the stationary point X=sqrt(t/2) is feasible below 1/(2rho), and otherwise the minimum occurs at the breakpoint. For t=0 take the infimum by X->0; rho=0 has only the square-root branch. Thus

    F_LA(2-rho,n) >= (m/n)sum_(r=1)^R f_rho(m(R-r))-O(R).

When rho sqrt(n)<=R_0, the monotone Riemann sum differs from H_rho(n) by O_R0(m/sqrt(n)), including the omitted remainder, since f_rho(n)=O_R0(sqrt(n)). This proves the lower.

For the universal upper, put N=n+1 and c_i=max(rho,1/sqrt(2(N-i))). Set a_(i,i)=1. Allocate offdiagonal mass 1-rho to successive future pivots in chunks <=c_i, assigning any remainder at n (whose diagonal b_(n,n)=1); no offdiagonal mass for i=n. Put b_(i,j)=max(c_i,1-(j-i)c_i) for i<j and b_(i,i)=1. Monotonicity c_t>=c_i for t>=i ensures that each allocated chunk through j is matched; at n all remaining mass is matched. Therefore cell coverage >=1 and row cap <=2-rho.

For column j with M=N-j, the total ramp above the baseline sum_(i<=j)c_i is at most 1+sum_(g>=1)[1-g c_(j-g)]_+, restricting g to available earlier indices. If c_j=rho, all earlier c_i=rho and this is <=1+1/(2rho). Otherwise a positive term requires g^2<2(M+g), so g<1+sqrt(1+2M) and sqrt(2(M+g))<=sqrt(2M)+2. The ramp sum is then <=sqrt(2M)/2+1 by integrating the decreasing linear ramp, hence <=1/(2c_j)+1. Thus the mean cost is at most

    (1/n)sum_i [(N-i)c_i+1/(2c_i)] + 2
     = (1/n)sum_(t=1)^n f_rho(t)+2.

The increasing function f_rho has f_rho(n)=O(n) uniformly in rho<=1, so this is H_rho(n)+O(1). Substituting t=nx and evaluating the integral gives the two asserted critical branches.

For the fixed-rho refinement, write h_(i,j)=b_(i,j)-rho>=0, q_g=(1-(g+1)rho)_+, and G the largest g>=0 with q_g>0 (if none, rho=1 gives the exact answer directly). The constant density c_i=rho in the preceding construction realizes h_(i,j)=q_(j-i) exactly, including the diagonal. Thus total excess <=Q(n)=sum_(g=0)^G(n-g)_+ q_g. Conversely (7) gives

    h_(i,ell) + sum_(t=i)^ell h_(t,j) >= q_g
    whenever ell-i=g<=G and j>ell.

Choose a fixed integer L>=sum_(g=0)^G(g+1), the last L terminal columns J, and P=n-L-G-1. For all sufficiently large n, sum the displayed inequality over near cells i<=ell<=P with ell-i<=G, averaging over j in J. Each far h_(t,j) receives coefficient at most sum_(g=0)^G(g+1)/L<=1; all far entries have j-t>G, so none coincides with any near entry. Thus total excess >=sum_(g=0)^G(P-g)_+ q_g=Q(n)-O_rho(1). Divide by n and add the baseline rho(n+1)/2. For rho>=1/2 only diagonal q_0 can be positive, and the baseline plus diagonal lower already equals the construction.

## 6. Proof of Theorem C

The diagonal floor (1) gives E>=rho n and mean cost >=rho^2 n/2 for every rho. For the upper put L=ceil(rho n), q=n-L. In the prefix T_q use the row-cap-2/mean-column construction at rho=0 from Section 5, with mean <=a sqrt(q)+O(1) and every column O(sqrt(q)). For all columns after q, copy the last prefix column's b_(t,q) for pivots t<=q; this covers every prefix-row/tail-column cell with no increase in row load. In the tail use row stars (row load one). The total row load is <=2q+L<=n(2-rho). Its mean column load is at most

    (q/n)(a sqrt(q)+O(1)) + (L/n)O(sqrt(q)) + L(L+1)/(2n).

This is rho^2 n/2+O(sqrt(n)) universally, and at most a sqrt(n)+rho^2 n/2+O_R(n^(1/4)+1) if rho n^(1/4)<=R.

For the sharp critical lower assume the latter constraint and take a feasible array of mean column cost O_R(sqrt(n)), as we may by the upper. Then E=O_R(n^(3/4)), sum e_i^+<=E, and V=O_R(n^(3/2)). Let L'=ceil(n^(7/8)), P=n-L', for sufficiently large n. Apply (6) to the first P indices using their full-row strengths; sum_(i<=P)delta_i>=P-E. It follows that

    (1/n)sum_(j<=P)v_j >= a sqrt(n)-O_R(n^(3/8)).

Indeed the prefix length loss is O(L'/sqrt(n)), deficit-strength loss O(E/sqrt(n)), and block error O(n^(1/3)); no mean row constraint is asserted for the prefix itself.

For prefix deficits E_pre=sum_(i<=P)e_i, (1) implies E_pre<=V/(L'+1)=O_R(n^(5/8)). The tail deficits satisfy E_tail>=rho n-E_pre. The *tail columns alone* charge at least E_tail^2/2 by the same weighted deficit inequality, giving

    (1/n)sum_(j>P)v_j >= rho^2 n/2-rho E_pre
                       >= rho^2 n/2-O_R(n^(3/8)).

The first inequality also holds if rho n-E_pre<0, because its right side is then negative. The prefix and tail sums are disjoint, so adding them proves the theorem, with small n absorbed in the R-dependent constant.

## 7. Scope and reproducibility

This is an analytic proof, not a fully mechanized proof. [Lean scalar core](../sims/ChainVariableAnchor15.lean), blob 47ab3b0dee7f3df3dbc59a818d9a0de59054fa2b: local Lean 4.36.0-rc2, ten named declarations kernel PASS, propext and Quot.sound only. Includes scaled terminal loss, variable and fixed floor anchors, truncated deficit arithmetic, prefix deficit, weighted terminal quadratic bound, tail transfer, and scalar square error. The real interval packing, integrals, asymptotics, and rectangle realization are justified analytically above. No priority claim beyond the cited predecessor work.

Remaining sharp questions: crossover constants as d tends to three, higher integer budgets k>=3, exact finite optimum in the low-density critical intervals. The result is independent of every geometric upper-bound dependency in #4065.
