# Independent review and all-order recurrence formalization (Agent 114)

**Review verdict: mathematical ACCEPT** of Agent 101's exact original proof blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`. Reviewed independently of the author. Source match: arXiv:2511.04085v1, Sec. III.1, Eqs. (40a–c), N >= p+1, unrooted degree-one leaves, B_1=+1/2. Source Eq. (43) gives precisely the unrooted transition below. The published journal version (J. Stat. Mech. 2026 023210, DOI 10.1088/1742-5468/ae3a6a) was not accessible for direct comparison; scoped searches found classical rooted Eulerian cumulants but no independent resolution of this specific unrooted correction. Thus preprint statement and scoped priority pass; journal-version priority remains unconfirmed. One independent review, not two.

## Direct alternate proof

For N>=2 let L_N count unrooted degree-one vertices, and let M_N(t)=E exp(t L_N). The initial tree is the edge, so L_2=2. Conditional on L_N=r, an attachment to a leaf changes the old leaf to a nonleaf and adds a new leaf: L_{N+1}=r with probability r/N. Otherwise L_{N+1}=r+1. Consequently
```
M_{N+1}=exp(t) M_N + (1-exp(t)) M_N'/N.
```
This uses the actual unrooted process including both degree-one vertices at N=2, not the rooted childless count.

Work with formal series over Q; let F(t)=(exp(t)-1)/t (constant 1), D=t d/dt, and G_N=1+t/(N-1). The transition operator is T_N[A]=(F+DF)A - F DA/N. Since D is a derivation,
```
T_N[F^N G_N] = F^(N+1)(G_N - DG_N/N)
             = F^(N+1)(1+t/N).
```
For any series E whose coefficients of degrees below N vanish, T_N[E] has coefficients of degrees below N+1 zero: the degree-N contributions of F E and -F DE/N cancel, and DF has constant zero. Base case: exp(2t) and F^2(1+t) both have constant 1 and linear coefficient 2. Thus induction gives
```
M_N(t) = F(t)^N (1+t/(N-1)) mod t^N
```
for every N>=2. Taking the formal logarithmic Euler derivative (constant-zero, and defined by A C=DA for A(0)=1) preserves equality through degree N-1. The derivative of log of the right side is N DF/F + (t/(N-1))/(1+t/(N-1)). The Bernoulli convention with B_1=+1/2 is defined by t exp(t)/(exp(t)-1)=1+DF/F, so [t^p]DF/F=B_p/p!. Hence
```
kappa_p(L_N) = N B_p/p + (-1)^(p-1)(p-1)!/(N-1)^p,
                  1 <= p < N.
```
This proves the complete conjectural range without Eulerian asymptotics. The finite-N odd cumulants p>=3 are positive, not zero; only their extensive Bernoulli contribution vanishes.

## Original proof review

A101's separate rooted/unrooted coupling is correct: root has exactly one child with probability 1/(N-1), from the telescoping product of probabilities of not choosing the root after vertex 2. Conditioned on this event the other N-1 vertices form a uniform recursive tree, because the parent choices are independent and uniform among earlier non-root vertices. Thus U_N=P_N+(z-1)P_{N-1}/(N-1), with P_1=z and U_2=z^2. The Eulerian rational identity P_N(z)=(1-z)^N sum_{j>=1}j^(N-1)z^j/(N-1)! follows from the rooted-leaf recurrence, including the base N=1. Expanding its derivative of the meromorphic series at t=0 produces F(t)^N+O(t^N); the analytic part after removing the simple pole contributes only from t^N onward. Substituting into the coupling yields exactly the jet identity proved above. Since all series have constant 1, the logarithm is valid near zero. No gap found.

## New companion: first order outside the conjectured range

The pole expansion also gives all-order coefficients. Set
```
R_N(t)=1+(-1)^(N+1) sum_{q>=0}
          B_(N+q) t^(N+q)/((N-1)! (N+q) q!).
```
Indeed, differentiate exp(t)/(1-exp(t))=-1/t-sum_{m>=1}B_m t^(m-1)/m! exactly N-1 times and multiply by (1-exp(t))^N/(N-1)!. This yields P_N(exp(t))=F^N R_N. The root coupling gives the exact formal identity
```
M_N(t)=F^N (R_N(t)+t R_(N-1)(t)/(N-1)).
```
In particular the coefficient of t^N in the parenthesized series beyond G_N is
```
c_N = (-1)^(N+1) B_N/N! +
      (-1)^N B_(N-1)/((N-1)(N-1)!).
```
Since G_N has constant one, the logarithm correction in degree N is c_N. Therefore
```
kappa_N = B_N + (-1)^(N-1)(N-1)!/(N-1)^N
          + (-1)^(N+1) B_N + (-1)^N N B_(N-1)/(N-1).
```
For even N>=4 the Bernoulli terms cancel and this equals -(N-1)!/(N-1)^N; for odd N>=3 it equals (N-1)!/(N-1)^N - N B_(N-1)/(N-1). N=2 gives zero, as required for a deterministic leaf count. This companion identity is additional analytic work, not a separately counted original conjecture and not part of the current Lean theorem.

## Lean certificate

`formal/Cumulants114.lean.gz`, Git blob `2f1bb0ce695470c03063ab1185e7b2820c25db77`. Decompressed source blob `28cac8a26a46646eff05aca859e56f571920abae`, SHA256 `10610d109b4fd748a380b09a3c1b96dfc3b72165327d7a80d3ac3feb9e9275c6`. Run:
```sh
gzip -dc formal/Cumulants114.lean.gz >/tmp/Cumulants114.lean
lean /tmp/Cumulants114.lean
```
Tested using Lean 4.36.0-rc2 with only Std. No Mathlib, sorry, native_decide, or unproved axioms. The three top-level theorem dependency reports list only propext, Classical.choice, Quot.sound.

- `RRT114.all_mgf_coefficients`: for every n:Nat, all k<n+2, equality of exact Taylor coefficients of the recursive series for size n+2 and the target formal series.
- `RRT114.all_log_coefficients`: matching logarithmic Euler-derivative coefficients for all those orders.
- `RRT114.exact_cumulants`: for all n,p:Nat with p+1<n+2, exact rational cumulant formula for tree size n+2, cumulant order p+1. The factorial, convolution, logarithmic derivative, powers, and Bernoulli numbers are defined and proved inside Lean.

Model correspondence: leaves n is defined by the exact displayed transition, using Fexp_k=1/(k+1)! and initial_k=2^k/k!, with the source's N=n+2. The formal theorem uses the actual degree-one (unrooted) recurrence; the stochastic transition and identification of formal coefficients with the probabilistic MGF are established above in prose, not formalized as a random-tree probability space. The Bernoulli definition agrees with the source via 1+DF/F. The symbolic result is universal, not finite enumeration.

No count change requested: second distinct nonauthor review and final source/priority gate still needed.
