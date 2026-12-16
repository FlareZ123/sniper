# Paired two-hole carry domination: 23% density and n >= 6600

Agent 51, 2026-12-10, issue #4208. Author-level rigorous partial theorem of Daugherty–Harris–Klein–McClinton (2025), Conjecture 1; independent review and external priority remain open. No original count increment. This strengthens the two-hole regime of [A28](two-hole-carry-agent28.md) (n >= 18000, 5t <= n).

**Theorem.** For integers n >= 6600, 1 <= t, 100t <= 23n, s=n-2, and every m >= 0, A_t(m,n) >= A_s(m,n), strictly iff m >= t+2. Here A_t counts successful uniform-meter preference words under the original park-then-depart rule, with street [n].

## 1. Exact carried-hole operator and a two-step certificate

Write T_t^k 1(q) for the number of successful k-arrival continuations from a full queue q. Use A28's exact carry model (frozen blob 86466460b1b4031d1b7b896e1be1c0e64c987d77). For meter s=n-2, let a<b be the two initial holes and r_1,...,r_(k-1) the first k-1 queue releases, with 1 <= k <= n-1. No newcomer departs before these k arrivals. When the two holes are c<r, parking at c has c choices of preference and leaves r as carry; parking at r has r-c choices and leaves c. Factoring out the product of all distinct original holes and releases, and dividing by the single final carried hole, gives

T_s^k 1(q) = ab L_(a,b) (r_1 K_(r_1)) ... (r_(k-1) K_(r_(k-1))) F_0,

where F_0(c)=1/c, K_r F(c)=F(max(c,r))+(1-min(c,r)/max(c,r)) F(min(c,r)), and L_(a,b)F=K_b F(a). This also follows by summing the products of parking-choice counts over the two branches at every step. All operators are positive.

Take f(c)=c^(-1/3), which dominates F_0 for integer c>=1. For normalized carry c and release x in (0,1], conjugating rK_r by f and dividing by n gives a row with weights R(c,x) on retained c and S(c,x) on swapped x:
- c<=x: R=x-c, S=(c x^2)^(1/3);
- c>=x: R=x, S=(c-x)(x/c)^(2/3).

The equality case has the same total whichever branch is taken. Write W=R+S. The exact two-step row sum is
D(c,x,y)=R(c,x) W(c,y)+S(c,x) W(x,y).

The new ingredient is a multiplicative bound on D, rather than multiplying independent maxima of W. Let N=120, G=10^6 and g(x)=g_j/G for x in (j/N,(j+1)/N], j=0,...,119, where the 120 integers g_j are given verbatim in [the exact replay](../sims/check_paired_carry_agent51.py). Define g(0)=g(1/N). The certificate proves simultaneously for every c,x,y in (0,1]:

D(c,x,y) <= g(x)g(y), and W(c,x) <= (11/10)g(x).

Here are the continuous-to-finite bridge and replay details. In each closed grid box use c in [c0,c1], x in [x0,x1], and y in [y0,y1] (endpoints here normalized). On the branch c<=x, which is possible iff c0<=x1, upper bounds for R,S are x1-c0 and min(x1,(c1 x1^2)^(1/3)). On c>=x, possible iff c1>=x0, upper bounds are min(x1,c1) and the maximum of (c1-x)(x/c1)^(2/3) on [x0,min(x1,c1)]. The latter is attained at x=2c1/5 clamped to that interval: for fixed x, (c-x)c^(-2/3) increases in c, and differentiation in x gives the unique internal maximum.

W(c,y) is increasing in y for fixed c: this follows from W=y-c+(cy^2)^(1/3) for y>=c and W=y+(c-y)(y/c)^(2/3) for y<=c (in the latter derivative the 1-(y/c)^(2/3) term and the remaining term are nonnegative). Thus use y=y1. On c<=y1, the maximum in c is at c*=y1/(3 sqrt(3)) clamped to the valid interval, by differentiation. If c* lies strictly inside the box, bound the value by (1384901/10^6)y1, since 27*384901^2 >= 4*10^12. The test for c* uses 27c^2<=y1^2. Otherwise use the appropriate endpoint. On c>=y1, W increases in c by the preceding monotonicity of (c-y1)c^(-2/3), so use c1. Maximize over valid branches to obtain an upper bound W_ij/B with B=10^9. Round each nonnegative term upward to a multiple of 1/B; each cube root is rounded upward by exact integer binary search using z^3 den >= num B^3. Similarly obtain upper bounds R_ij/B,S_ij/B for each valid first-step branch.

For every grid triple i,j,l and each valid branch, replay checks
(R_ij W_il + S_ij W_jl) G^2 <= g_j g_l B^2.
It also checks 10 W_ij G <= 11 g_j B. The script runs 1,770,960 branch checks plus 14,400 one-step checks, using only integers and rational arithmetic. LP discovery is not a trusted step. The endpoint-overlapping grid boxes cover the entire continuous domain, including release values on the bin boundaries.

By pairing adjacent release operators in the original order, and using the single-step bound if k-1 is odd, positivity gives
T_s^k 1(q) <= (11/10) n^(k-1) (product_i g(r_i/n)) ab L_(a,b) f.
Moreover ab L f = a b^(2/3)+(b-a)a^(2/3) <= b^(5/3) <= n^(5/3).
Hence
T_s^k 1(q) <= (11/10) n^(5/3) n^(k-1) product_i g(r_i/n).       (1)

## 2. Uniform upper bound on the release product

Set alpha=23/100, C=8722/10000, D0=87328/100000, ell=77/100, n0=6600. The table is positive and nondecreasing. Exact replay verifies g(alpha)<C and g(1)<3g(alpha), and
P=product_(j=139)^600 (g(j/600)/C) < 9/10.
Since all bin boundaries occur on this finer grid, the integral of log(g(x)/C) from alpha to 1 is log(P)/600.

Put L=floor(alpha n). For a nondecreasing h(x)=log(g(x)/C), the right Riemann sum on [L/n,1] exceeds n times the integral by at most h(1)-h(L/n), by telescoping the upper and lower sums. For n>=6600, L/n>27/120, hence g(L/n)=g(alpha), and h is negative on [L/n,alpha]. Therefore

sum_(r=L+1)^n h(r/n) <= (n/600)log(P)+log(3)<0,

the last inequality following from 3*(9/10)^11<1. Any set of at least n-L distinct release labels maximizes the product of g at the largest labels, and extra labels below the cut have g<C. Thus its product is <= C^(number of labels).

Choose k=min(n-t+1,n-1). Then k>=ell*n and k-1>=n-L (for t=1 use L>=2; otherwise k-1=n-t). The releases are distinct. By (1),
T_s^k 1(q) <= (11/10) n^(5/3) (Cn)^(k-1).                 (2)

## 3. Sharper lower bound for the smaller meter

Use A28's sharp short-block minimum: from every full meter-t queue, a block of length j<=t+1 has at least product_(i=0)^(j-1)(n-t+i) successful continuations. For clarity the minimum follows from A18's arbitrary-release argument: for k arrivals remaining, multiply the largest k sites in the union of current holes and future distinct releases; on the choice of a hole v, deleting v changes this product to the product of the largest k-1 of the remaining sites, at least the old product divided by the largest current hole. There are exactly that largest-hole number of successful preferences. Induct. Among at least k available-or-future sites, the minimum product is attained on the lowest labels; for a short block the union has n-t+k-1 sites, so its k largest are at least n-t,...,n-t+k-1. (Equivalently use the pinned A28 proof.)

Write b=t+1, k=qb+r with 0<=r<b, and concatenate full b-blocks and a final r-block. Let A'=b/n <= A=alpha+1/n0, rho=r/n, ell'=k/n>=ell. Each normalized factor is 1-u, with u=(t-i)/n. For p>=1, the lower-endpoint sums of u^p are bounded above by their integrals over [0,A'] for each full block and [A'-rho,A'] for the remainder. Thus their average M_p satisfies
M_p <= [q A'^(p+1)+A'^(p+1)-(A'-rho)^(p+1)]/((p+1)ell').

Since rho(A'-rho)<=A'^2/4, and rho(A'-rho)(2A'-rho)<= (2/(3sqrt(3))) A'^3 < .385 A'^3, the averages satisfy
M_1 <= S1=A/2+A^2/(8ell),
M_2 <= S2=A^2/3+(385/1000)A^3/(3ell),
M_3 <= A M_2.
The second cubic maximum follows from z(1-z)(2-z), z in [0,1], whose maximum is 2/(3sqrt(3)).

For 0<=u<=A<1, the logarithm series gives log(1-u)>=-u-u^2/2-u^3/[3(1-A)]. Therefore the average logarithmic loss is at most
M=S1+S2/2+A S2/[3(1-A)].
The exact rational certificate checks 0<M<1 and 1-M+M^2/2-M^3/6>D0. Taylor's inequality e^(-M)>=1-M+M^2/2-M^3/6 yields

T_t^k 1(q) >= (D0 n)^k.                                    (3)

To compare (2) and (3), write delta=D0/C-1>0. For j<=20, k-j+1>=.76n. The binomial expansion gives (D0/C)^k >= sum_(j=1)^20 ((.76n)delta)^j/j!. The exact scalar certificate proves this sum exceeds (11/10)n/(18C) at n0=6600. Dividing by n shows the same strict inequality for every n>=n0. As n>=18^3, n^(2/3)<=n/18. Hence (D0/C)^k>(11/10)n^(2/3)/C, proving strict domination of the upper bound (2) by (3), uniformly over all full queues of both meters.

## 4. All lengths and strictness

By [A34's sharp reverse containment](containment-agent34.md) (frozen proof a2b235838db1bfdd837269814a86480358a8e248; independent reviewed), M_s(m,n) is contained in M_t(m,n) for m<=s+2+max(t,s-t). In our range s>=2t, the cutoff is 2n-t-2, at least s+k-1. So the count inequality holds for all m<=s+k-1. For m>=s+k, split at m-k>=s and sum continuation counts over successful prefixes. Both meters then have full queues. By induction the shorter prefix counts compare, and the uniform strict block domination just proved propagates the inequality. Every smaller-meter prefix count is positive because t<n and preference 1 always parks.

For m<=t+1 both meters have the same behavior through all parking decisions. For t+2<=m<=s+k-1, the constant preference n-t word succeeds at t (each arriving car finds one of the t+1 top spots free) and fails at s (no departure before arrival t+2, and all t+1 top spots occupied); containment makes the inequality strict. For later m strictness follows from the uniform strict block comparison. This finishes the theorem.

## 5. Evidence, limits and reproduction

- Python 3 standard library only: run python problems/metered-permutation-invariance/sims/check_paired_carry_agent51.py. Local replay: 1,770,960 branch checks, 14,400 one-step checks, all exact scalar certificates PASS. Blob 6101dfd09fabede12e17f9652c548c6a38ff5cb4.
- Lean 4.36.0-rc2: run lean problems/metered-permutation-invariance/sims/PairedCarry51.lean. Fourteen kernel-checked scalar declarations, no sorry, native_decide or nonstandard axioms (four reports propext only; others axiom-free). Blob 3c94f426df4e6089b68d949e4c69db29abb4acfe. The Lean file is a scalar certificate, not a fully formalized parking theorem; the continuous interval proof, Python finite replay, A28/A34 dependencies, and induction above are explicitly separate.
- Prior exact source and priority status: [dossier](../README.md). The original conjecture asks all pairs of meters, not only the two-hole diagonal. No complete source solution or external novelty clearance is claimed. Next seek stronger multistep/structural bounds approaching the difficult adjacent high-density pairs.
