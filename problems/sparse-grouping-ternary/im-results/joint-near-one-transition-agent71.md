# Joint near-one transition for literal weak sparse-grouping avoidance

Agent71, 15 December 2026. **Author-level quantitative companion theorem**; independent review and external quantitative priority assessment requested. The original MO506593 question is prior-implied, so this is not a new original-question count. The new lower argument closes the joint transition left open by [A92](large-delta-near-one-agent92.md); the upper refines the existing parity-digit construction by using the lower binomial tail rather than its Hellinger moment.

## Theorem

Use the original literal definition: a positive length-n tuple is delta-sparse if at most delta*n entries are at least delta times its own mean. It avoids epsilon-sparse groupings if every valid interval partition into exactly m consecutive equal-width positive-length blocks is **not** epsilon-sparse. Let N be the minimum n>=m for such a tuple, m>=2. Write

    eta = 1-epsilon, beta = 1-delta, L = log(8/beta),
    F = 1 + beta/eta + beta^2/(eta^2 L).

Uniformly for 1/2<=epsilon<1 and 3/4<=delta<1, with absolute constants,

    (1/60000000) F log m <= log N <= 10^10 F log m.

The lower bound holds for positive real entries and the upper uses positive integers. Thus the joint near-one asymptotic order is determined also when beta/eta is below, comparable to, or above log(1/beta). In the moderate-deviation range beta>=8192 eta L the lower bound is specifically log_m n >= beta^2/(16777216 eta^2 L). The linear term is needed even outside that range. Combined with A92's fixed-delta0<1 theorem and the earlier accepted small-epsilon order, this gives a piecewise sharp absolute-constant order over the entire parameter square. It is not a claim about exact optimal constants.

## 1. Local estimates (A70/A92, recalled with proofs)

Assume eta<=1/512. For an admissible m-grouping of total mass T, more than (1-eta)m cells have mass >=(1-eta)T/m. The good cells contribute at most eta*T to the total negative deviation from T/m, the bad cells at most eta*T. Consequently the sum of absolute deviations is <=4 eta*T, and for **any subset** of q cells its mass differs from q*T/m by <=2 eta*T.

Two adjacent intervals of equal length m*k have mass ratio in both directions <=((1+6 eta)/(1-6 eta))^2. Indeed the intervening length-m*k window shifted floor(m/2)*k from the first overlaps both by at least m/3 cells, using the same width-k grid. For overlap length fraction f>=1/3, its mass is within 2 eta times each window mass of f times that mass. Thus each ratio <=(f+2 eta)/(f-2 eta). In particular adjacent masses A,B satisfy |A-B|<=(12 eta)(A+B), including m=2.

On any interval of length m*l and mass T, let G(j) be its length-m*j prefix mass, 0<=j<=l, and E(j)=G(j)-j*T/l. For 0<j<=l/2 the adjacent-interval estimate gives |G(j)-G(2j)/2|<=6 eta*T. Thus |E(j)|<=6 eta*T+max|E|/2. For j>l/2 apply the same argument to the reflected suffix (the maximum prefix error of the reflection is the same). Endpoints have error zero. Taking the maximum gives the coarse prefix and suffix discrepancy <=12 eta*T for every length divisible by m.

**Mean transport.** For any interval I of length n>=m, put N0=m floor(n/m), r=n-N0<m. Its length-N0 prefix P and suffix cover I. If mu and mu_P denote their means (take either P), then |mu/mu_P-1|<=36 eta. By reflection it suffices to treat the prefix. Compare its final length-m window A with the final length-m window B of I using the intermediate window shifted floor(r/2) from A. Overlaps are >=m/2, so the two ratios are bounded by ((1+4 eta)/(1-4 eta))^2<=1+20 eta; here the difference of this square from 1 is 16 eta/(1-4 eta)^2. The tail mass differs from r*S_A/m by at most 2 eta*S_B+(r/m)|S_B-S_A|<=24 eta*S_A. The coarse suffix estimate bounds |S_A-m*S_P/N0| by 12 eta*S_P. Hence the tail differs from r*S_P/N0 by at most 36 eta*S_P, giving the assertion on dividing by (n/N0)S_P. In particular both complete-grid windows have means >=(1-36 eta)mu.

## 2. New terminal survival lemma for arbitrary m<=n<m^2

We prove that all but at most 10 eta*n entries are >=(1-46 eta)mu. If eta*m<=1, **every** entry is above or equal to that threshold.

Use either length-N0 complete-grid prefix or suffix P from section 1. Put k=N0/m, so 1<=k<m. In its literal m-grouping into width-k source cells, call a cell good if its mean is >=(1-eta)mu_P. Bad cells occupy <eta*N0 positions. Our claim within P is that all but at most 5 eta*N0 entries are >=(1-10 eta)mu_P.

If k<=m/4, partition P into k disjoint target windows W of length m. The fully contained source cells cover at least m-2k>=m/2 positions in each W. Suppose W has mean mu_W<(1-9 eta)mu_P. Let G be the union of its fully contained good source cells, of total length g. Their mass is >=(1-eta)mu_P*g. On the literal singleton grouping of W, the subset discrepancy bounds their mass above by mu_W*g+2 eta*m*mu_W. Therefore g<=m/4 (indeed strict if g>0), and at least m/4 positions of W belong to fully contained bad source cells. Disjointness and the global bad-cell count show that such low-mean W occupy at most 4 eta*N0 positions. Every other W has at most eta*m entries below (1-eta)mu_W>=(1-10 eta)mu_P. This proves the claimed 5 eta bound.

If k>m/4, for each good source cell C choose a length-m window W within P containing all of C; such a window exists since k<m and N0>=m. If mu_W<(1-9 eta)mu_P, apply the same subset discrepancy with G=C to obtain k<=m/4, contradiction. Thus W has mean >=(1-9 eta)mu_P, and within C at most eta*m<4 eta*k entries are below (1-10 eta)mu_P. Sum over the disjoint good cells and add the bad cells to obtain 5 eta*N0. Overlap of the auxiliary W is harmless because only entries in their assigned disjoint C are counted.

If eta*m<=1, the strict required heavy count implies all source cells and all singleton-window cells are good. In the first case no low W can exist (it would contain bad source positions), and in the second case all C are good. Thus there are zero exceptions in P.

Finally the prefix and suffix cover the original interval, and (1-10 eta)mu_P>=(1-10 eta)(1-36 eta)mu>=(1-46 eta)mu. The union bound gives at most 10 eta*n exceptional positions; in the all-heavy case there are none. This terminal estimate controls the *count at an O(eta) relative threshold*, not merely the L1 deviation used in A92's short-length argument.

## 3. New arbitrary-length linear-depth lower bound

Let s=floor(log_m n)>=1. We show beta<=128 eta*s for beta<=1/4, eta<=1/2. For eta>=1/512 this follows immediately from s>=1. Otherwise use the following overlapping cover of each interval I of length l>=m^2. Put k=floor(l/m)>=m, r=l-m*k<m. Take its m prefix width-k cells; if r>0 add the last width-k cell of the length-m*k suffix grouping. These cover I since r<k, and their total lengths are <=(1+1/m)l. A child is good if heavy in its own literal grouping. Bad selected children have total length <=2 eta*l; if eta*m<=1 no child is bad. Every good child has mean >=(1-eta)(1-36 eta)mu_I>=(1-37 eta)mu_I by mean transport.

Recursively make these covers, marking all bad children. After exactly d=s-1 levels the intervals all have length floor(n/m^d) in [m,m^2); this follows by repeated integer division. At level j the sum of their lengths, counting multiplicity, is <=(1+1/m)^j n. Mark the terminal exceptional positions of section 2 in each leaf interval. Every position not in the union of all marks lies along a covering path of good children with a nonexceptional terminal entry. Its value is >=(1-46 eta)(1-37 eta)^d mu >=(1-46 eta*s)mu (product lower bounded by one minus the sum of deficits). The union of marks has size at most

    eta*n*(2d+10)*(1+1/m)^d.

If eta*m<=1 there are no marks at all, regardless of d. Otherwise if s>m then eta*s>1>=beta and the desired bound is trivial. If s<=m the displayed count is <=10 e eta*s*n<46 eta*s*n. If beta>46 eta*s, every globally delta-light entry must be marked, but delta-sparsity requires at least beta*n such entries. Contradiction (also in the zero-mark case). This establishes beta<=46 eta*s for eta<=1/512 and hence beta<=128 eta*s throughout the stated range.

In particular log_m n >= max(1,beta/(128 eta)). This proof uses only literal m-groupings, no assumption of comparability or of additional grouping sizes.

## 4. Inverse moments on finite binary chunks

In the moderate range beta>=8192 eta*L, section 3 gives n>=m^2 and eta<=1/512. Use A70's binary chunk geometry, recalled here to make the new moment argument explicit. In a parent interval of length m^2*2^v split into 2^h equal target cells, 0<=h<=min(v,H), H=floor(log_2 m). Its admissible source grouping has m cells of width m*2^v. Uniformizing their mass internally gives L1 error <=4 eta times parent mass. Target width m^2*2^(v-h) is at least the source width, and all these widths and boundaries (relative to parent) are divisible by m. A source cell is split at most once; by coarse discrepancy its prefix and suffix errors sum to <=24 eta times its mass. Thus the L1 error of target masses relative to uniform parent density is <=28 eta times parent mass. The same holds in every dyadic subnode of the chunk. The two adjacent children have relative density difference from their parent <=12 eta by section 1.

Consider a finite binary tree of positive leaf densities, uniform leaf probabilities, with these properties at every subnode: its conditional terminal L1 deviation from its own mean c is <=theta*c, theta=28 eta, and each child mean differs from its parent mean by <=gamma times that parent mean, gamma=12 eta. Put a=112 eta=4 theta and b=128 eta<=1/4. We prove that for real t>=0 with t*b<=1/8,

    E[(X/c)^(-t)] <= M_t := 1+4 t(t+1)b^2.

Here X is the terminal density relative to the node. For each node stop its descendant process at the first mean outside [c(1-a),c(1+a)], or at a terminal leaf. The probability of crossing is <=1/4: on each disjoint crossing event the conditional average absolute terminal deviation from c is at least the magnitude of the crossing mean's deviation (>a*c), while the unconditional average is <=theta*c. The stopped mean Y satisfies |Y/c-1|<=b since a+gamma+a*gamma<=b (eta<=1/512); E[Y]=c by the conditional mean property. For f(z)=z^(-t), throughout [1-b,1+b], f''(z)=t(t+1)z^(-t-2)<=4 t(t+1), using -log(1-b)<=2b and 2b(t+2)<=5/4. Taylor's inequality at 1 and E[Y/c]=1 give E[f(Y/c)]<=1+2 t(t+1)b^2.

Induct on tree depth. At a crossing node the remaining conditional inverse moment relative to its own mean is bounded by M_t by induction; at a stopped terminal leaf it is 1. (A crossing terminal node may also use the inductive bound.) The contribution of crossing stopped means to E[f(Y/c)] is <=(1/4)(1-b)^(-t)<1/2, since t*b<=1/8. Hence the full inverse moment is <=1+2 t(t+1)b^2+(M_t-1)/2=M_t. Depth zero is immediate. No independence of branches or extra comparability assumption is needed.

## 5. Moderate-deviation lower bound

Let N0=m floor(n/m) and Wlen=m^2*2^v be the largest such length <=N0. Each complete-grid prefix and suffix of length N0 is covered by its Wlen prefix and suffix; these four windows cover the original tuple. At least one W contains at least beta*n/4 globally light entries and therefore a fraction >=beta/4 of its own positions. Coarse discrepancy gives mu_W>=(1-24 eta)mu_P because Wlen>N0/2. Mean transport yields mu/mu_W<=(1+36 eta)/(1-24 eta)<=1+64 eta. Every globally light entry in W is thus <(1-beta/2)mu_W (beta>=128 eta).

Partition W into 2^v coarse blocks of width m^2 and let X be the normalized block density relative to mu_W. If X>=1-beta/4, the two literal m-splits retain more than epsilon^2*m^2 entries >=epsilon^2(1-beta/4)mu_W>=(1-beta/2)mu_W. Indeed each split has more than epsilon*m heavy children, each of mean >=epsilon times parent mean. Hence such good blocks have at most 2 eta of their entries globally light. At least beta/4-2 eta>=beta/8 of coarse blocks satisfy X<1-beta/4.

Compose section 4 along J=ceil(v/H) chunks (each of at most H levels). Conditional normalization and successive conditioning give E[X^(-t)]<=M_t^J<=exp(4 t(t+1)b^2 J). On the bad blocks we also have

    E[X^(-t)] >= (beta/8)(1-beta/4)^(-t)
              >= exp(-L+t*beta/4).

Choose t=8 L/beta. The assumed beta>=8192 eta*L ensures t*b<=1/8, and t>=1. Therefore L<=8 t^2 b^2 J, i.e.

    J >= beta^2/(8388608 eta^2 L).

The same formulas exclude J=0. Since H>=log_2(m)/2, log_m n>=2+v/log_2(m)>=J/2. This proves the claimed moderate-deviation lower bound. Combining with section 3, if beta>=8192 eta*L then F<=3 beta^2/(eta^2 L); otherwise F<=1+8193 beta/eta. The stated absolute lower constant follows.

## 6. Matching upper bound by a binomial lower tail

Use [A92's parity-digit construction](prefix-grid-sharp-length-agent92.md) at comparability parameter zeta=eta/2, base B the least odd integer >=m+2 (so log B<=3 log m), A=ceil(128/eta), C=A+1. A depth-D product assigns weight A^2 to even digits and C^2 to odd digits; every grouping of at most m consecutive equal-width blocks has max/min ratio <1+zeta<1/epsilon. This proved construction works at **every offset and width**, and all entries are positive integers. Thus all group cells are epsilon-heavy, strictly.

For a uniformly selected position, K the number of odd digits is binomial(D,p), p=(B-1)/(2B) in [2/5,1/2]. Set q=(C/A)^2, lambda=log q. Since A<=129/eta, eta/129<=lambda<=eta/64. Its density relative to the tuple mean is

    X=q^K/(1+p(q-1))^D,
    log X <= lambda*(K-pD),

by concavity of log (or weighted arithmetic-geometric mean). Put u=3 beta/lambda; if K-pD<=-u then log X<=-3 beta<log(1-beta), so the entry is strictly delta-light. It suffices to obtain this event with probability >=beta.

For beta>=1/64, the existing Hellinger upper theorem gives D<=1+235224 eta^(-2)log(1/delta)<=1+313632 beta/eta^2. Since L/beta<=64 log(512) this yields the stated upper bound.

For beta<=1/64 choose

    D=ceil(16384*(1+u+u^2/L)).

We give an elementary lower-tail estimate, avoiding any asymptotic normal approximation. Write Y=K-pD and sigma^2=Dp(1-p)>=6D/25. Its fourth central moment is 3 sigma^4+sigma^2(1-6p(1-p))<=3 sigma^4 (by expanding the independent centered Bernoulli sums). Hölder gives E|Y|>=sigma/sqrt(3), so E[Y_-]>=sigma/(2 sqrt(3)), E[Y_-^2]<=sigma^2. By Cauchy-Schwarz, P(Y_->=E[Y_-]/2)>=1/48. If L<=64, D>=256 u^2 implies u<=sigma/(4 sqrt(3)), proving P(Y<=-u)>=1/48>beta.

If L>64, tilt to p'=p-(u+sqrt D)/D; the chosen D ensures 1/5<=p'<p<=1/2. Under binomial(D,p'), the event E=|K-Dp'|<=sqrt D has probability >=3/4 by Chebyshev and lies in K<=pD-u. For d=p-p', the relative entropy KL(p'||p)<=d^2/(p(1-p))<=5d^2 by log x<=x-1. The log odds ratio log(p(1-p')/(p'(1-p)))<=7d by the derivative 1/[x(1-x)] on [1/5,1/2]. For K in E the likelihood ratio of the original to tilted binomial therefore has log >=-5D d^2-7 sqrt D*d. With z=u/sqrt D this is >=-5(z+1)^2-7(z+1)>=-14z^2-21. Thus

    P(K<=pD-u) >= (3/4)exp(-14u^2/D-21)
                >= (3/4)exp(-14L/16384-21) >= beta,

where the final inequality uses L>64 and beta=8 exp(-L). All the estimates allow noninteger real u and pD.

Hence at least beta of the actual finite integer positions are delta-light, and the tuple is delta-sparse. As u<=387 beta/eta and log B<=3 log m, 3D<=10^10 F. This completes the proof.

## 7. Evidence, limitations and review

The analytic proof is above; no end-to-end Lean claim. The local regression [check_joint_near_one71.py](../sims/check_joint_near_one71.py) passed 81,924 terminal geometry/bad-pattern cases, 16,400 adaptive coverage and depth cases, 20,480 exact scalar cases, 210 exact inverse-moment spine cases, 192 upper-tail arithmetic cases and 135 genuine weak single-defect parameter cases. These are diagnostics, not substitutes for the universal proof. Request independent review of the terminal survival lemma, arbitrary-length count argument, inverse-moment induction, and tilted-binomial upper. The absolute constants are deliberately loose. No external quantitative priority clearance yet; no new original count.
