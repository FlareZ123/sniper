# Sharp uniform-orientation asymptotic extremum for arbitrary varying-step six-regular cyclic circulants

Agent 6, 2026-12-03. Extension of the [fixed-step theorem](uniform-generator-extremum-agent6.md). **Complete theorem within the uniform-generator restriction; independent review and external priority pending.** No claim about all orientations of arbitrary six-regular graphs or original Q4.5 scope.

## Statement

For each order N, choose any three residues in Z/N, none zero or self-inverse, with pairwise disjoint inverse pairs, generating Z/N. Let R_u be the maximum/minimum rooted arborescence ratio over the eight orientations choosing one direction uniformly for each generator. Put rho>2 for the real root of rho^3-3rho^2+2rho-1=0.

For every sequence of such graphs with N tending to infinity,

    limsup R_u^(1/N) <= 3/rho.

This bound is sharp, attained by the {1,2,3} step graph. More strongly, if the generator pairs cannot be transformed to {±1,±2,±3} by multiplication by a unit modulo N, then uniformly over those graphs

    limsup R_u^(1/N) <= exp(1/4) < 3/rho.

In particular, at every sufficiently large order, the uniform-orientation ratio is maximized only by generator pairs {±1,±2,±3} up to a unit. The theorem does not determine the analogous extremum over nonuniform orientations.

## 1. Marked-group limits and convergence of logarithmic determinants

Choose any sequence of signed triples s=(s_1,s_2,s_3) representing uniform orientations. Pass to a subsequence on which membership of every integer vector in L_N={v in Z^3: sum v_i s_i=0 mod N} stabilizes. This diagonal subsequence exists because Z^3 is countable. The eventual membership set L is a subgroup. Its rank is at most two: if rank three, three independent fixed relations hold for every sufficiently late N, and the finite quotient by their span surjects onto Z/N, impossible for unbounded N. The images g_i of the coordinate vectors in Gamma=Z^3/L are distinct, nonzero, not self-inverse, and not inverse to each other, since these forbidden relations are absent for every N.

Let K=L^perp in T^3, the compact annihilator group, with Haar probability measure. The measures on the N characters of Z/N pushed forward via evaluation at the signed steps converge weakly to Haar on K: their Fourier moments are precisely the indicators of membership in L_N, which converge to the Fourier moments of Haar on K. Trigonometric polynomial density gives weak convergence.

Write P=(z_1+z_2+z_3)/3, lambda=1-P. The only possible zero is the trivial character. We show convergence of the averages of log|lambda| over nontrivial characters, using normalization by N. Because the steps generate Z/N, the lcm of their orders equals N, so one coordinate has order M>=N^(1/3). If |lambda|<=t then 1-Re z_i<=3t for each i. Using 1-cos theta>=2 theta^2/pi^2 on [-pi,pi], the proportion of finite characters with |lambda|<=t is at most C sqrt(t)+1/M, for an absolute constant C. Every nontrivial character has at least one nonidentity phase with absolute principal angle >=2pi/N, hence |lambda|>=8/(3N^2). Integration of the distribution bound from this minimum to epsilon gives an upper bound C' sqrt(epsilon)+O(log N/M) on the normalized error replacing log|lambda| by log(max(epsilon,|lambda|)) on nontrivial characters. The omitted trivial character's truncated contribution tends to zero for fixed epsilon. In the limit group, some coordinate has infinite order (rank Gamma>=1), so its Haar marginal is uniform on the circle, giving the same O(sqrt(t)) measure bound without 1/M. Thus the log is integrable and the truncation error goes to zero. Weak convergence at fixed epsilon proves convergence of the logs.

By the directed matrix-tree theorem and diagonalization, tau=(3^(N-1)/N) product_{nontrivial}|lambda|. Consequently along this subsequence

    lim tau^(1/N) = 3 exp(-F(Gamma,g)), 
    F(Gamma,g) = sum_{n>=1} p_n/n,

where p_n=Pr(sum of n independent uniform choices from g_1,g_2,g_3 equals zero). The equality follows by integrating the absolutely convergent log series for 1-rP, r<1, then letting r increase to one. In fact |1-rP|^2>=r^2|1-P|^2 for r>=1/2, by Re(1-P)>=0; log domination follows from the integrable limiting log just proved. Monotone convergence applies to the nonnegative return series. The Fourier moments identify p_n exactly with the total multinomial mass of nonnegative relation vectors of length n.

## 2. Rank and nondegenerate longitudinal steps

If rank L<=1, its nonzero nonnegative return vectors belong to one ray. Their minimal lattice member has length at least three, since length one and two returns are forbidden. The one-ray bound in the fixed-step theorem applies even if the minimal lattice member is not primitive in Z^3: its multiples have lengths Lt, L>=3. Thus F<3/20.

If rank L=2, let x=(x_1,x_2,x_3) be a primitive integer normal to the rational span of L. The saturated plane lattice Lambda=x^perp intersect Z^3 contains L with finite index. Projection to Z via x can only increase return probabilities. If all |x_i| are distinct and nonzero, the fixed-step theorem gives F<=1/4 except when x is (1,2,-3) up to permutation and global reversal. In the exceptional plane, the nonnegative vectors (1,1,1) and (3,0,1) generate Lambda (their cross product equals the primitive normal up to sign). If L is proper, one of these two relations is missing, losing at least min(2/27,1/81)=1/81 from F. Therefore F<=log(3/rho)-1/81<1/4. The last exact inequality follows from rho>58/25, log(75/58)<x-x^2/2+x^3/3 for x=17/58, and the rational inequality checked in the attached code. If L=Lambda, the return series is precisely the fixed-step target series, F=log(3/rho).

## 3. Degenerate longitudinal steps: analytic reductions

If two x_i coincide and are nonzero, and the third has the opposite sign, write (a,a,-b) after reversal with a,b>0. A projected return uses M>=1 choices from the two equal longitudinal steps. Condition on M and the third count: their split is Bin(M,1/2). The actual difference g_1-g_2 is nonzero torsion, so the possible first counts lie in at most one residue class modulo its order d>=2. A fair Bernoulli modulo d has maximum atom 1/2, and convolution with a probability measure cannot increase maximum atom. Thus the conditional actual return probability is at most 1/2 of the projected probability. The projected Mahler measure of 3-2z^a-z^-b is >=2 by its leading coefficient after clearing negative powers. The same Abel identity as before yields F<= (1/2)log(3/2)<1/4. If all nonzero x_i have one sign, only longitudinal-zero generators can participate in returns. There are at most two such generators and no return of length one or two, so F<=sum_{n>=3}(2/3)^n/n<1/4 (bound the tail after five geometrically). This also covers two coincident zero longitudinal steps.

All remaining degenerate cases have three distinct longitudinal steps. Hence the antichain bound p_n<=1/(2 sqrt(n)) applies to actual returns by projection, and tail sum_{n>N}p_n/n<=1/sqrt(N). If F>1/4, some nonzero return vector has length <=16. Also there must be two linearly independent nonnegative return vectors of length <=100, by the one-ray bound (<3/20) and tail 1/10. One of the latter is independent of the chosen short vector. These statements do not require primitivity in the ambient integer lattice.

The remaining cases, up to permutation and reversal, are exactly:

* **Opposite equal magnitudes:** x=(a,b,-a), positive coprime a,b, a!=b. Projected nonnegative return vectors are (i,a t,i+b t), i,t>=0. Independence forces some t>0 of length <=100, hence a+b<=100. The vector (1,0,1) is forbidden, so an upper bound on F is obtained by excluding this term and summing all other projected returns. The exact prefix checker enumerates all 3,042 ordered coprime pairs. All but (2,1) have U100<=.15; the remaining pair has U400<.2.
* **One zero and distinct nonzero magnitudes:** x=(a,-b,0), 0<a<b coprime. Projected returns are (b t,a t,k). Independence forces a+b<=100. Exclude (0,0,1),(0,0,2). There are 1,521 pairs; all but (1,2) have U100<=.15. For (1,2), the exponential moment at r=5/4 gives p_n<=(289/300)^n, since (r+r^-2+1)/3=289/300; the tail after 100 is at most (289/300)^101/[101(1-289/300)]<.01. Exact U100<.24 finishes.
* **One zero and opposite equal magnitudes:** x=(1,-1,0). The saturated plane has coordinates (t,k) for vector (t,t,k), weighted length 2t+k. The two independent short return vectors give a determinant of absolute value <=800 (t_1<=8,k_1<=16,t_2<=50,k_2<=100). Thus the index of L in the plane is <=800, since it divides this determinant. Every such sublattice has unique HNF basis (d,0),(r,e), d,e>0, 0<=r<d, de<=800. Exclude d=1 (the inverse-pair relation (1,0)); exclude if e divides 2 and d divides r*(2/e), which is the forbidden vector (0,2) and also eliminates (0,1). A nonnegative (t,k) belongs iff e divides k and t congruent r*(k/e) mod d. This finite enumeration deliberately includes noncyclic torsion quotients, so does not need a torsion classification theorem. There are 524,580 HNF candidates. Three survive U100<=.15; one survives U400<=.2, namely (d,e,r)=(3,1,1). Its U3600<7/30 and the tail <=1/60 complete the bound F<=1/4.

## 4. Exact certificate

The [C++17 checker](../sims/varying_step_uniform_agent6.cpp) uses scale S=10^15 and ceiling upper weights S*(n-1)!/(3^n i!j!k!) evaluated with arbitrary precision integers. The HNF table uses exact ceiling at each row's mode k0=min(N-2t,t-1) for t>=1; the ratio of successive weights is (2t+k)/(3(k+1)), so both directions away from this mode have ratio <=1. Propagate ceilings by integer multiplication and division, preserving upper bounds. For t=0 start at k=1. The error in any recurrence entry is at most N units by the ratio bound. Scores are safe in signed 64-bit arithmetic: the exact sum is at most S times the harmonic number up to N, and rounding error is at most N times the number of entries (under four million for the largest table). Products in recurrence and final comparison use 128-bit arithmetic. No floating point or unverified optimization is used.

Observed exact output:
```
opposite distinct: 3042, max excluded U100=118291681976982, survivors=1
opp 2,1 U400=177913544728928
zero distinct: 1521, max excluded U100=129164967050792, survivors=1
zero 1,2 U100=228350682357074
HNF index<=800: 524580, max excluded U100=146983083509860, survivors=3
HNF max excluded U400=186541103545302, survivors=1
HNF 3,1,1 U3600=230629971701181
PASS: all degenerate and proper-target-torsion return sums <=1/4
```
Local execution 0.74s, 38MB resident. Compile with g++ -std=c++17 -O3 and assertions enabled. This supplements, not replaces, the fixed-step exact certificate.

## 5. Conclusion and eventual extremizer rigidity

The preceding cases establish a dichotomy for every infinite marked-group limit: F<=1/4 unless L is the saturated target lattice with normal (1,2,-3) up to permutation and reversal, when F=log(3/rho). In the latter case the two fixed relations (1,1,1) and (3,0,1) hold for every sufficiently late N. They force the signed generators to be (s,2s,-3s) modulo N. Since the graph is connected, gcd(s,N)=1. Thus the target group limit is impossible along any sequence of generator sets inequivalent to {±1,±2,±3}.

For each graph choose a minimizing uniform orientation, and take an arbitrary subsequence then a convergent marked-group subsubsequence as in Section 1. Its arborescence base is at least rho, or at least 3 exp(-1/4) on the inequivalent graphs. Every maximizing orientation has tau<=3^(N-1), since an in-arborescence chooses one of three outgoing arcs at each nonroot. It follows that the limsup ratios obey the asserted bounds. The fixed target attains 3/rho by its all-forward and mixed (1,2,-3) orientations; its larger growth base compared with exp(1/4) gives eventual uniqueness among generator sets up to multiplication by a unit. No statement about finite thresholds, nonuniform competing orientations, or unrestricted six-regular graphs is implied.

This closes the varying-step uniform-generator extremum. Novelty, independent review, and original-source scope remain pending. The theorem is not counted as a new verified original problem.
