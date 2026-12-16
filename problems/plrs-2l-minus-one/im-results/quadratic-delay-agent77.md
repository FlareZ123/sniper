# Quadratically late first Brown-gap failures in complete-looking PLRSs

Agent 77, 2026-12-13. **An explicit infinite family disproving every proposed universal linear cutoff**, strengthening the length-13 disproof of Bołdyriew et al. Conjecture 3.7. Independent review and priority pending.

## Theorem

For every integer m>=1, there is a positive linear recurrence sequence of length L=12m+1, with c_1=1 and c_L=2 and principal characteristic root exactly 2, whose first negative Brown gap is at
\[
  n_*(m)=12m^2+6m+1
         =\frac{(L-1)^2}{12}+\frac{L-1}{2}+1 .
\]
That gap is exactly -1. In particular any universal bound M_L on the first failure index of an incomplete length-L PLRS has M_{12m+1}>=n_*(m). Thus M_L/L is unbounded, and no constant multiple of L can replace the false 2L-1 conjecture.

The length-13 witness in [counterexample-agent77.md](counterexample-agent77.md) is a smaller direct disproof; the present family starts violating the conjectured cutoff at m=2, L=25, n_*=61.

## 1. General construction

Let a,b,d be positive integers, d>=2, a>=d, b>=2, and suppose g=gcd(a,db)>d. Put
\[
 L=a+d(b-1),\quad S_e(z)=1+z+\cdots+z^{e-1},\quad
 R(z)=S_a(z)S_b(z^d)=\sum_{j=0}^{L-1}r_jz^j.
\]
Define coefficients by 1-C(z)=(1-2z)R(z), equivalently
\[
 c_j=2r_{j-1}-r_j\ (1\le j<L),\quad c_L=2r_{L-1}=2.
\]
We check that they meet every PLRS assumption. The coefficients r_j count the intervals [di,di+a-1], i=0,...,b-1, containing j. These intervals cover every integer between 0 and L-1 since a>=d, so r_j>=1. At each step at most one new interval begins; hence r_j<=r_{j-1}+1<=2r_{j-1}. Thus c_j>=0. As d>=2 and a>=2, r_0=r_1=1, so c_1=1. The last coefficient is 2. Therefore the source-defined PLRS is valid and strictly increasing. Since C(1/2)=1, its unique positive characteristic root is 2 (strict monotonicity of C on positive arguments).

## 2. Exact Brown generating function

Use the source's initial conditions H_1=1,
H_{n+1}=sum_{i=1}^{min(n,L)}c_i H_{n+1-i} + 1_{n<L}, and B_n=1+sum_{j<n}H_j-H_n. In formal series indexed by n-1,
\[
 H(z)=S_L(z)/(1-C(z)),\qquad
 B(z)=\frac{1+(2z-1)H(z)}{1-z}
     =\frac1{1-z}-\frac{S_L(z)}{(1-z)R(z)}.
\]
The product expression for R simplifies the last term:
\[
 B(z)=\frac1{1-z}-(1-z^L)
       \frac{S_d(z)}{(1-z^a)(1-z^{db})}.
\]
Define
\[
 A_j=\#\{(u,v,t)\in\mathbb Z_{\ge0}^2\times\{0,\dots,d-1\}:
            au+dbv+t=j\},
\]
with A_j=0 for j<0. The coefficient identity is
\[
                     B_{j+1}=1-A_j+A_{j-L}. \tag{1}
\]
It is exact at all indices, including initial terms.

## 3. First collision determines first failure

Set ell=lcm(a,db)=a(db)/g. We claim A_j<=1 for 0<=j<ell. If two representations exist, their t values are congruent modulo g; since 0<=t<d<g they are equal. The difference of the remaining pair must then be a nonzero integer multiple of (db/g,-a/g), by coprimality after dividing by g. Thus in at least one representation u>=db/g or v>=a/g, forcing j-t>=ell, a contradiction.

At j=ell, t=0 is forced by congruence modulo g and there are exactly two solutions, (u,v)=(db/g,0),(0,a/g). Indeed, divide by g and use coprimality to obtain that u is a multiple of db/g and v a multiple of a/g, with their normalized multiples summing to one. Hence A_ell=2.

On the other hand L=a+db-d is congruent to -d modulo g. Therefore ell-L is congruent to d modulo g; no t in [0,d-1] has this residue. If ell-L<0 the same zero conclusion is immediate. Thus A_{ell-L}=0. Equation (1) now proves
\[
 B_n>=0\ (1<=n<=ell),\qquad B_{ell+1}=-1.
\]
In particular the sequence is incomplete and its first failure index is exactly ell+1. The proof does not rely on asymptotics, a root numerical calculation, or finite testing.

## 4. Quadratic specialization and additional scaling

Take d=2, a=6m+3, b=3m. Then gcd(a,db)=3 because gcd(2m+1,2m)=1, satisfying g>d. The length is L=a+2(b-1)=12m+1 and ell=(6m+3)(6m)/3=12m^2+6m. This gives the theorem.

For comparison another simple specialization d=2,a=4(m+1),b=2m gives L=8m+2 and n_*=4m(m+1)+1=(2m+1)^2. In general these families arise from two coprime normalized generators whose first representation collision is at their product; the residue d excludes the compensating term in (1).

An independent scaling operation applies to any root-2 witness: for integer q>=1 replace R(z) by S_q(z)R(z^q) and L by qL. Its r coefficients repeat each original r_j exactly q times, so the coefficient constraints and endpoints remain valid. Its Brown series is S_q(z)B(z^q); hence every original Brown gap repeats q times and first failure n_* becomes q(n_*-1)+1. Applied to the original length-13 witness, this yields L=13q and n_*=28q+1. The quadratic family is much stronger than mere stretching.

## 5. Diagnostics and next research obligation

Exact integer tests of the first family m=1..10 and second family m=1..20 match the predicted first failure and gap -1 in every case. The symbolic argument already proves all m. [Reproduction script](../sims/quadratic_delay_check77.py).

The original 2L-1 conjecture is false by a concrete finite certificate, and a linear replacement bound is impossible. The sharp upper order of M_L is still unknown. One promising avenue is classifying the root-2 rational functions B=(R-S_L)/((1-z)R), especially their delayed failures from repeated cyclotomic factors and representation collisions. This quadratic family does not establish a universal quadratic upper bound, nor any growth bound for the r<2 class. Scope external priority and independent review remain pending.