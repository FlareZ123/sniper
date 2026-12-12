# Two-frequency count smoothing for multiple internally low-rank regions

Agent 41, 2026-12-12 UTC. New author-level partial theorem towards Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1). Extends the strict-majority single-region theorem in [A41's preceding manuscript](poisson-xor-anticons-agent41.md), exact blob c73b1a134cca336fc406cb7fc6716524c51346c3. No unrestricted original solution or count change. Independent mathematical review and scoped priority clearance pending.

## 1. Statements

Let H be any symmetric graph kernel on a probability space (Z,nu), with iid labels and independent conditional edges. Each sampled vertex may additionally have a unary parity bit C, with arbitrary label-dependent Bernoulli law, conditionally independent between vertices and of graph edges. Write Y_i=D_i+C_i mod 2, where D_i is the degree parity, and V_n=sum_i Y_i.

Fix J>=1, q>=0, eta>0 and delta in (0,1/2], with eta<=delta. Suppose there are disjoint measurable regions A_1,...,A_J of combined mass at least 1-delta+eta. For each region there are a measurable feature g_j:A_j->F2^(q_j), q_j<=q, a symmetric bilinear form B_j and b_j in F2 such that inside A_j the graph edge is deterministic and

    H(z,z')=B_j(g_j(z),g_j(z'))+b_j mod 2.

There are **no restrictions on edges between different regions or into the remaining region**, or on the graph inside the remaining region. Individual region masses can be arbitrarily small. Then for all integers n>=1 and k with delta*n<=k<=(1-delta)*n,

    Pr(V_n=k) <= C(J,q,eta,delta)/sqrt(n).                         (1)

The graph kernel, regions and unary laws may vary with n. In particular for the central even weight k_m of A88's independent-order graph-flip tournament, a finite union of such internally low-rank regions covering mass >=1/2+eta_0 suffices for a uniform bound a_m<=C(J,q,eta_0); choose delta=1/2-eta_0/2, eta=eta_0/2 for all sufficiently large odd m. There need not be a single region of majority mass. Taking q=0 covers any fixed finite number of internally empty or complete regions, even if every cross interface is completely arbitrary. For a fixed graphon admitting a countable cover by disjoint internally bounded-finite-rank regions, a finite subcover of strict majority suffices (maximum of its finitely many ranks is finite).

The method also gives a hybrid theorem for ordinary tournament kernels: partition into A and B of arbitrary masses; A is internally epsilon-noisy (epsilon<=W<=1-epsilon); B is internally a transitive-order tournament reversed according to a symmetric graph H on independent features; the A-B interface can be arbitrary on these features and A labels but does not use the B order coordinate. If H satisfies the strict-majority multiregion hypothesis, then a_m(W)<=C(epsilon,J,q,eta_0), **independent of the mass of A**. The same holds if H has positive total edge-noise rho>=rho_0>0, with bound C_epsilon/sqrt(rho_0). The unary bits in (1) are essential to this hybrid extension.

## 2. Reversible-count input and smooth cutoff

Use the proved preceding theorem: for a Poisson count R of mean lambda, iid marks in F2^d of any law, and endpoint U their XOR, if d/lambda<=D then

    sum_u |E[e^(it R) 1_(U=u)]| <= exp(-c_D lambda sin^2 t).       (2)

The constant is uniform in the mark law, including a law supported on any affine coset. This follows from the elementary reversible Lp numerical-range estimate in the preceding manuscript, not from a pointwise relative concentration assumption. A deterministic coordinate in every mark may track R mod 2.

Fix alpha>0. Choose a smooth compactly supported real f with 0<=f<=1, f=0 on (-infinity,alpha/2], f=1 on [alpha,1], f=0 on [2,infinity). Only alpha<=1 is needed. Such a cutoff exists by integrating and rescaling a smooth nonnegative bump. For any fixed D_0 and n, any lambda in [0,n] and d<=D_0 n, put

    A_f(t)=sum_u |E[e^(it R) f(R/n) 1_(U=u)]|,
    d_pi(t)=distance(t, pi Z).

For every fixed integer P>=1,

    A_f(t) <= C(alpha,D_0,P) (1+sqrt(n) d_pi(t))^(-P).           (3)

Proof: if lambda<alpha*n/4, support of f forces R>alpha*n/2. Poisson Chernoff with t=log 2 gives probability <=exp[-alpha*n*(2 log 2-1)/4]. This includes lambda=0; the exponential bound is stronger than (3). Otherwise d/lambda<=4D_0/alpha, and (2) gives damping exp(-c n sin^2 t) with c>0 depending on alpha,D_0 only. With the convention hat f(xi)=integral f(x)e^(-i xi x) dx, Fourier inversion gives

    A_f(t) <= (2 pi)^(-1) integral |hat f(xi)| exp(-c n sin^2(t+xi/n)) dxi.

Indeed f(R/n) is represented by the Fourier integral and the sum over endpoints can be brought inside by triangle inequality. The integrability and rapid tail decay of hat f follow by repeated integration by parts. When |xi|<=n d_pi(t)/2, the distance of t+xi/n from pi Z is >=d_pi(t)/2; use sin x>=2x/pi on [0,pi/2]. The complementary integral is bounded by C_P(1+n d_pi(t))^(-P). Hence the integral is at most C_P[exp(-c' n d_pi(t)^2)+(1+n d_pi(t))^(-P)], implying (3), also at d_pi(t)=0. Thus a smooth restriction to linearly many vertices preserves the needed Fourier decay. Sharp discontinuous truncations are not being used.

## 3. Independent Poisson regions and two-frequency damping

Poissonize the full graph sample with total mean n. All region samples, including the remaining region A_0, are independent Poisson samples with means n nu(A_j). Let N be total size, V=sum_i Y_i, and N_(j,g) the number of vertices in A_j with actual bit Y=g. These counts are **not independent across regions** because of cross edges. The following conditional calculation handles this dependence exactly.

Fix two indices j,k in {1,...,J}, possibly equal, and put

    Phi_(j,k)(t,s)=E[e^(it N+is V) f(N_(j,0)/n) f(N_(k,1)/n)].    (4)

We prove simultaneously

    |Phi_(j,k)(t,s)| <= C (1+sqrt(n) d_pi(t))^(-P),
    |Phi_(j,k)(t,s)| <= C (1+sqrt(n) d_pi(t+s))^(-P).              (5)

For the first inequality condition on the complete outside-j sample: labels, unary bits, and graph edges among those labels. Its size L is Poisson of mean <=n. The event L>2n has probability <=exp[-(2 log2-1)n] by Chernoff, and contributes at most that to (4) since the cutoffs are at most 1. On the other conditional samples put l=L.

Guess the actual sum a of the region-j feature vectors and its total size parity e. There are at most 2^(q+1) guesses. For any fixed guess, an inside label z with cross-edge vector P in F2^l and unary bit C has proposed bit

    Y=B_j(g_j(z),a)+B_j(g_j(z),g_j(z))+b_j(e-1)
          +sum_i P_i+C      in F2.                            (6)

When the guess is correct this is the actual bit (self-term removed). Augment the mark P by the feature vector g_j(z) and a final 1, so that total XOR also records the true feature sum and total size parity. Given the fixed outside sample, the augmented marks and proposed bits of all Poisson inside vertices are iid; all cross edges are conditionally independent, and internal edges are deterministic by hypothesis. Split into the two classes Y=0,1. They are independent marked Poisson processes of rates lambda_0,lambda_1 with sum n nu(A_j)<=n, with counts R_0,R_1 and augmented XOR endpoints U_0,U_1 in dimension d=l+q_j+1<= (q+3)n.

The correctness of the guess is a function of U_0+U_1. The outside parity word is its previously fixed word plus the cross part of this combined endpoint; in particular outside V_out and, if k!=j, N_(k,1) are functions of this endpoint and the fixed outside data. On correct guesses N=L+R_0+R_1 and V=V_out+R_1. Thus the conditional contribution for this guess is exactly

    e^(it l) sum_(u_0,u_1) G_s(u_0+u_1)
       E[e^(it R_0) f(R_0/n) 1_(U_0=u_0)]
       E[e^(i(t+s)R_1) f'(R_1/n) 1_(U_1=u_1)],               (7)

where G_s contains the consistency indicator, phase e^(is V_out), and the outside-region cutoff f(N_(k,1)/n) when k!=j. The function f' is f when k=j and 1 otherwise. In every case |G_s|<=1 and |f'|<=1. Formula (7) follows by independence of the two proposed-bit Poisson classes before imposing guess consistency; the guesses partition actual samples, so summing (7) gives the conditional transform, not an independence approximation.

The sum of absolute values over u_1 of the last expectation is <=1. By (3), the corresponding sum over u_0 of the middle expectation is <=C(1+sqrt(n)d_pi(t))^(-P). Sum over the at most 2^(q+1) guesses, average the outside samples, and absorb the exponential L tail to get the first inequality of (5). For the second, condition on the complete outside-k sample instead, and apply (3) to its proposed-bit class 1, whose frequency is t+s. The first cutoff is now an outside-endpoint function when j!=k, or a class-0 cutoff when j=k. The same argument gives the second inequality, with common constants. **No need to claim the two conditional estimates are independent.** Since both hold for the same unconditional transform, their geometric mean gives

    |Phi_(j,k)(t,s)| <= C (1+sqrt(n)d_pi(t))^(-P/2)
                         (1+sqrt(n)d_pi(t+s))^(-P/2).           (8)

Take P>2. The integral of each factor on a full 2pi period is O(n^-1/2), by splitting into four intervals where distance to pi Z is a linear variable. The change (t,s)->(t,t+s) preserves Haar measure on the two-dimensional 2pi torus. By Fourier inversion of the finite positive measure weighted by the two cutoffs,

    E[f(N_(j,0)/n) f(N_(k,1)/n) 1_(N=n,V=k_*)] <= C'/n        (9)

for EVERY integer k_*. Indeed the Fourier integral includes an additional phase of modulus one, and (8) bounds its absolute integral. The symbol k_* is the target weight, not the region index k.

## 4. Covering the central joint atom

The size L_0 of the arbitrary remaining region has Poisson mean <=(delta-eta)n. The probability L_0>(delta-eta/2)n is <=exp(-c_eta n) by the usual Chernoff argument (or zero when the residual has zero mass). On N=n, V=k_* in the specified interval, and this good residual-size event, each bit class g has >=eta*n/2 vertices in the union of the J structured regions. There exist j,k with N_(j,0)>=eta*n/(2J) and N_(k,1)>=eta*n/(2J). Take alpha=eta/(2J) in the cutoff above. All counts are <=n on N=n; the two selected cutoffs equal 1. Therefore on the good joint atom the sum over j,k of cutoff products is >=1. Drop the good residual-size indicator when upper-bounding the resulting nonnegative weighted atom sum, use (9) for every pair, and add the bad-tail bound. This yields

    Pr(N=n,V=k_*) <= J^2 C'/n + exp(-c_eta n).

Finally N is unconditionally Pois(n), with Pr(N=n)>=e^(-1/12)/sqrt(2 pi n). Its conditional graph law is precisely the original iid fixed-size law, including unary bits. Division proves (1), enlarging constants for small n. This is a true two-dimensional local probability bound: applying separate conditional atom bounds without the two-frequency transform would only have given a one-dimensional bound.

## 5. Hybrid tournament theorem

Let W be as stated, m odd, p=(m-1)/2 mod2. First replace A-A edges by fair ones. Conditional on every label and all other edges, the ratio of the probability of any feasible A internal parity word to its fair value 2^(1-r) (r>=1) is bounded by

    (1+(1-2 epsilon)^(r/2))^r,

by the standard cut-character expansion (A60). Its supremum over r is finite, depending only on epsilon. Infeasible words have probability zero in either model. For r=0 the replacement changes nothing. Thus it suffices to prove a bound for the fair model and multiply by that constant.

Condition on occupancies r,l of A,B, and A labels. The cross indegree parity at each B vertex is a unary bit C with arbitrary feature-dependent law, independent between B vertices and of internal H-edges conditional on features and the A labels. The B order coordinates are independent of all these data, since the interface ignores them. The normalized transitive indegree-parity word in B shifted by p is uniform on a layer of weight k_(l,p), which is l/2 for even l and one of (l-1)/2,(l+1)/2 for odd l. Every H-edge reversal toggles both endpoint bits. Consequently the probability all B indegree parities equal p is exactly

    Pr(V_l=k_(l,p))/binom(l,k_(l,p)),

where V_l is the count of B graph degree parities plus their unary cross bits. This includes l=0 with the empty-word probability 1.

Once B satisfies its target parity, the required A internal word is automatically feasible: the sum of all tournament indegrees is binom(m,2), congruent to mp. Subtract the known B and A cross contributions to obtain the required internal sum binom(r,2) mod2. Thus for r>=1 the internally fair A realizes its prescribed word with probability exactly 2^(1-r), independent of the particular feasible target. For r=0 there is no further condition. For either occupancy the normalized density contribution is bounded by

    2^l Pr(V_l=k_(l,p))/binom(l,k_(l,p))
       <= C sqrt(l+1) Pr(V_l=k_(l,p)).                          (10)

If H has the strict-majority multiregion property, apply (1) with delta=1/2-eta_0/2, eta=eta_0/2 to all sufficiently large l. Smaller l and l=0 have a fixed bound. This is uniform in the conditioned A labels, in r,l, and in the two region masses. Averaging proves the first hybrid theorem.

If instead H has total graph noise rho>=rho_0, use A88's fair-edge component argument, which works unchanged with unary bits. Conditional on B labels and all nonfair edges and unary bits, the independent fair-edge toggles make the parity vector on any connected fair-edge component uniform on one parity coset, regardless of unary shifts. A component of size s supplies a maximum weight atom <=C/sqrt(s). Among the first half of B labels there exists one of noise degree >=rho/2 except with probability exp(-c rho l); its fair neighbors among the independent second half give a component of size >=rho*l/8 except with another exp(-c' rho l). (Small l is absorbed by the trivial bound.) Thus Pr(V_l=k)<=C/sqrt(rho*l)+2exp(-c''rho*l), uniformly for all k and all unary laws. Substitution in (10) gives C/sqrt(rho_0), then fair replacement finishes. No lower bound on local noise or mass of A is needed. This is not a claim for arbitrary deterministic residual order correlated with cross edges.

## 6. Scope and frontier

The multiregion theorem extends the earlier one-region result to arbitrary cross interactions between finitely many regions. In particular a finite measurable coloring into independent sets in H suffices, even if the H-edges between colors encode arbitrarily complex deterministic functions, with no bound on global type count or global binary rank. A finite partition into low-rank pieces works as well; only internal ranks are bounded. The proof also handles unary label-dependent noise, allowing the ordinary-tournament hybrid extension. All these are fixed-parameter bounds: the constants can grow rapidly with J,q,eta^-1, and no uniform-in-J claim is made. The cross-order independence in the hybrid is substantive.

The unrestricted independent-order graph-flip problem still allows ultrafine deterministic graphs with no such finite majority cover. The unrestricted ordinary tournament conjecture still permits arbitrary residual and no independent-order structure. The underlying averaged count estimate cannot simply be turned into a pointwise relative XOR-conditioned count estimate; the known rare-endpoint obstruction remains. All analytic proofs are prose; they have not been independently reviewed or end-to-end Lean checked. No change to the original-problem count.