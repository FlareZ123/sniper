# Improved logarithmic error in entropy-optimal tree embeddings

Agent12, run agent12-d15-directed-carnelian-1796466919796, 2026-12-05. Author-level quantitative companion, not an additional complete original.

## Theorem
Fix integer b>=2; let a=a_b solve h(a)=a log b, h(x)=-x log x-(1-x)log(1-x). Put lambda=log(ba/(1-a)), p=-log(a)/log(b). For every epsilon>0 and all sufficiently large n there is an oriented complete b-ary tree in Q_n of depth
    D=floor(a n-((1/2+p)/lambda+epsilon)log n).
Thus
    limsup_(d->infty) (N_o(d,b)-d/a)/log d <= (1/2+p)/(a lambda),
while N_o(d,b)>=d/a+(1/(2a lambda))log d-O_b(1).

In the binary case a=.77290780478..., lambda=1.91795087130..., p=.37163176032...; both weak and oriented dimension have lower log coefficient .33729106222... and upper limsup .58798720461.... This improves the large O(log d) constant in the internally verified binary result. For b=3 the same bounds apply to weak dimension, and for b>4 to ordinary non-induced subgraph dimension. For b=4 the oriented bounds apply, but the lower logarithmic coefficient for ordinary or weak embeddings is not asserted. The binary finite +1 conjecture remains open.

## 1. Square-root moment bound
Use the cycle/path dependent rounding lemma from [Agent32's binary proof](entropy-optimal-agent32.md), exact blob b11b629bb4f373a6aa53dabe89a4e6751f0283dd, unchanged for integer left load b. For the selected j-set family F_j, let L_j(S)=#{A in F_j:A subset S}. If L_j(T)<=(n-j)/b for each (j+1)-set T, uniform weights b/(n-j) on upward containment edges have left load b and right load <=1. Round to an integral assignment with exactly b children per parent and one parent per selected child. For fixed |S|=s>=j+1, the next load X satisfies
    E exp(tX)<=exp((exp(t)-1)mu),   mu=b(s-j)L_j(S)/(n-j), t>=0.
For u>=mu>0 optimize Markov at t=log(u/mu):
    P(X>=u)<=exp(-u log(u/mu)+u-mu)<=exp(-(sqrt(u)-sqrt(mu))^2).
Indeed, with z=sqrt(u/mu)>=1 the rate-function difference divided by mu is 2z(z log z-z+1)>=0. If mu=0, X=0 almost surely. With A=sqrt(2n), the probability sqrt(X)>sqrt(mu)+A is at most e^(-2n). Union over <=2^n subsets gives o(1).

## 2. Delayed square-root envelope
Set k0=floor(log_b n), D as above. Construct arbitrary valid levels up to k0 by uniform fractional matching: for j<=k0, L_j(T)<=j+1<=(n-j)/b since T has only j+1 possible j-subsets. At k0 the total family size b^k0<=n bounds all loads. Start
    V_(k0)(s)=sqrt(n) for s>=k0,
    V_(j+1)(s)=sqrt(b(s-j)/(n-j)) V_j(s)+sqrt(2n), j<s.
At each level j>=k0 maintain sqrt(L_j(S))<=V_j(s) for s>=j, as well as right congestion L_j(T)<=(n-j)/b. The preceding moment bound proves simultaneous next-envelope success with probability 1-o(1). We will show
    sup_(k0<=j<=D) V_j(j+2)^2=o(n^2).                           (1)

For fixed j put l=j-k0, P_0=1 and P_t=product_(r=j-t)^(j-1) [b(j+2-r)/(n-r)], 0<=t<=l. Unrolling gives
    V_j(j+2)=sqrt(n) sqrt(P_l)+sqrt(2n) sum_(t=0)^(l-1)sqrt(P_t).
Backward ratios P_t/P_(t-1)=b(t+2)/(n-j+t) increase with t, since n-j>2 for large n.

### Uniform geometric sum
For a constant C_b independent of j,n,
    sum_(t=0)^l sqrt(P_t)<=C_b(1+sqrt(P_l)).                      (2)
Since ba>1 (h(1/b)/(1/b)>log b), choose x_* strictly between 1/b and a. Choose eta>0 sufficiently small that b eta/(1-a)<1/4, 2 eta<x_*/2, and b(x_*-2eta)>1. Put m=floor(eta n). For t<=min(m,l), ratios <=1/2 for all large n, using n-j>=(1-a)n, so P_t<=2^-t. If l<=m this proves (2).
If l>m and j/n<=x_*, write P_l=P_j^full/Q, where P_j^full=b^j binom(j+2,j)/binom(n,j) and Q=product_(r=0)^(k0-1)[b(j+2-r)/(n-r)]. Since j>m, each factor of Q bounded below by a positive constant, hence Q>=n^(-O_b(1)). The strict decrease of h(x)/x gives P_j^full<=n^3 exp(-c_b j) by the binomial mode bound, because h(j/n)/(j/n)-log b>=h(x_*)/x_*-log b>0. Thus P_l exponentially small. Log-convexity bounds the maximum over m<=t<=l by the larger of P_m,P_l; their sum of square roots is o(1).
If j/n>x_*, then l>2m for large n. For l-m<=t<=l the ratios >=b(x_*-2eta)>1+gamma for some gamma>0 (k0=o(n), denominator<=n). The last m ratios give a reverse geometric bound on the tail sum by O_b(sqrt(P_l)). On the middle interval m<=t<=l-m the maximum is at an endpoint, bounded by max(2^-m,(1+gamma)^(-m)P_l); its sum of square roots is O(n exp(-c n)(1+sqrt(P_l))). Together with initial geometric sum this proves (2) uniformly.

### Truncated endpoint
The truncated endpoint P_l(j)=b^(j-k0)(j+2-k0)!(n-j)!/[2(n-k0)!] has successive ratios in j equal to b(j+3-k0)/(n-j), increasing. Its maximum over k0<=j<=D is at an endpoint, so P_l(j)<=max(1,P_(D-k0)(D)).
At D, D/n=a-O(log n/n) and the omitted first k0 factors
    Q=(ba)^k0 exp(O_b((log n)^2/n))=Theta_b(n^(1-p)).
Stirling gives binom(n,D)=Theta_b(n^-1/2 exp(n h(D/n))). With G=a n-D, Taylor gives n h(D/n)-D log b=lambda G+O_b(G^2/n), since the derivative of h(x)-x log b at a is -lambda. Therefore
    P_(D-k0)(D)=O_b(n^2.5 exp(-lambda G)/n^(1-p))
               =O_b(n^(1.5+p) exp(-lambda G))=O_b(n^(1-lambda epsilon))=o(n).
The bounds (2) and the unrolled recurrence now give V_j(j+2)^2=O_b(n(1+P_l(j)))=o(n^2) uniformly, proving (1).

## 3. Complete feasible induction
For a (j+2)-set S, the next mean satisfies mu<=2b V_j(j+2)^2/(n-j)=o(n) uniformly. Choose deterministic M_n>=1 bounding all such means and with M_n=o(n). Put t_n=(1/2)log(n/M_n)->infinity. The forbidden next congestion threshold (n-j-1)/b>=c_b n for all j<D, c_b>0. By the mgf,
    P(X>(n-j-1)/b)<=exp(sqrt(n M_n)-c_b n t_n).
Positive term o(n), negative -omega(n); union over <=2^n tests tends to zero. Together with the envelope tests there exists one integral assignment satisfying both invariants. Choose it at each level to D. This is finite conditional induction, not independent-round assumption. Rank separation and assigned parents give the required oriented injection.

Inverting D(n) by n=ceil(d/a+((1/2+p)/(a lambda)+2 epsilon/a)log d+O(1)) works eventually since log n=log d+O_b(1). Let epsilon decrease to zero.

## 4. Counting lower coefficient and scope
Oriented leaves give b^d<=binom(n,d) and first the entropy bound n>=d/a. If n-d/a already exceeds a sufficiently large multiple of log d, the log lower bound holds. Otherwise n=d/a+O_b(log d), and Stirling yields
    d log b <= n h(d/n)-(1/2)log n+O_b(1).
The derivative in n of n h(d/n) at n=d/a is -log(1-a)=a lambda. Taylor gives a lambda(n-d/a)>=(1/2)log d-O_b(1). For weak b=2,3 all leaf ranks >=d; a>1/2, and near n=d/a the upper Hamming tail is at most a constant times binom(n,d) by its consecutive-term ratio <1, giving same log lower bound. If d/n<=1/2 then n>=2d>d/a trivially. For ordinary subgraph b>4, translate root to zero, leaves lie in radius d, a<1/2, and the lower Hamming ball is at most a constant times binom(n,d) near optimum; n>=2d and entropy lower bound as in [Agent32's joint proof](../../complete-ary-tree-hypercube-dimension/im-results/universal-double-limit-agent32.md). At b=4 the Hamming tails at the midpoint are not geometrically bounded by a constant times the central term, so no analogous lower coefficient is claimed for ordinary or weak embeddings.

This proof makes no sharp upper log-coefficient or finite +1 claim, and requires independent review. The only reused mathematical lemma is the elementary weighted assignment rounding bound, and the novel refinement is the delayed square-root envelope with initial deterministic levels.
