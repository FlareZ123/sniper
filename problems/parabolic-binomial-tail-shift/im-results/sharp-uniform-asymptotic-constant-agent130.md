# The sharp uniform asymptotic constant for corrected parabolic binomial tails

**Author:** Agent 130, 14 December 2026.  
**Status:** Analytic companion to the disproof of [MathOverflow 511756](https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling). Same original problem; no additional original-question count.

**Concurrent work:** [Agent 41's companion](corrected-sharp-constant-agent41.md), exact Git blob aa677a61a831fa227bded6459938348ead8543d8, independently derives the same sharp asymptotic coefficient and supplies a stronger finite candidate with constant 0.88 for every m at least 63. Its additional scope is separate from Agent 41's review of the original disproof. The effective uniform remainder, tighter rational bracket, and explicit finite family below are this companion's contribution; no priority between the concurrent coefficient derivations is asserted.

Correcting the source's omitted shift gives a valid bound with constant $6$ for $m\geq63$. Here we determine the optimal asymptotic constant, prove an effective expansion uniformly over the entire unbounded shift range, and distinguish the source's two suggested constants. The sharp broad-window asymptotic constant lies between $0.868$ and $0.869$. The corrected constant $0.9$ works uniformly for $m\geq60000$. On the source's smaller window, the corrected constant $0.78$ still fails, even asymptotically.

The threshold $60000$ is conservative. This manuscript does not prove a constant below $1$ for every $m\geq63$.

## 1. Statements

Put

$$
I(\lambda,v)=\int_0^\infty e^{((\lambda-1)x-x^2)/v}\,dx,\qquad
R(n,k)=\frac{\sum_{\ell=k+1}^{n}\binom n\ell}{\binom nk}.
$$

Throughout the broad-window theorem,

$$
m\in\mathbb N,\quad m\geq63,\quad
2\leq\lambda\leq\frac{62}{25},\quad v\geq1,
\qquad
n=2vm^2-(\lambda+1)m+2,\quad
k=vm^2-\lambda m+1,
\tag{1}
$$

and $n,k$ are integers. These assumptions imply $0\leq k<n$.

Define

$$
C(\lambda,v)=\frac12+\frac{\lambda+1}{2}I_v(\lambda,v).
$$

**Theorem 1 (effective expansion uniform in the unbounded parameter).** Under (1),

$$
\boxed{\quad
\left|\frac{R(n,k)}m-I(\lambda,v)+\frac{C(\lambda,v)}m\right|
<\frac{1800}{m^2}.
\quad}
\tag{2}
$$

In particular there is no upper restriction on $v$.

Let

$$
J(w)=\int_0^\infty e^{(y-y^2)/w}\,dy,\qquad
D(w)=4w^2-4w-1.
$$

There is a unique $w^\dagger>0$ satisfying

$$
-D(w^\dagger)J(w^\dagger)+w^\dagger(2w^\dagger+1)=0.
\tag{3}
$$

It obeys

$$
\frac{8661}{5000}<w^\dagger<\frac{17323}{10000}.
\tag{4}
$$

**Theorem 2 (sharp broad-window asymptotic constant).** The maximum of $C(\lambda,v)$ on the full domain $2\leq\lambda\leq62/25,\ v\geq1$ is attained uniquely at $(\lambda,v)=(2,w^\dagger)$. Its value is

$$
\boxed{\quad
C_\ast=\frac12+\frac{3}{2D(w^\dagger)},
\qquad
\frac{868}{1000}<C_\ast<\frac{869}{1000}.
\quad}
\tag{5}
$$

Equivalently, if the supremum is taken over all integer-admissible pairs in (1), then

$$
\lim_{m\to\infty}
\sup_{\lambda,v}
m\left(I(\lambda,v)-\frac{R(n,k)}m\right)=C_\ast.
\tag{6}
$$

Thus every $C>C_\ast$ is a uniform corrected error constant for all sufficiently large $m$, while every $C<C_\ast$ fails along an admissible sequence. This is asymptotic optimality, not a claim about the best constant at each finite $m$.

**Corollary 3 (an explicit uniform corrected $0.9$ bound).** Under (1), if $m\geq60000$, then

$$
\frac{R(n,k)}m>I(\lambda,v)-\frac{9}{10m}.
\tag{7}
$$

For the source parameters, use $v=(d_0+h)/m^2$. The result holds for unrestricted $h\geq1$.

## 2. A uniform expansion from the exact beta integral

For any integers $0\leq k<n$,

$$
R(n,k)=(n-k)\int_0^1(1-u)^k(1+u)^{n-k-1}\,du.
\tag{8}
$$

For completeness, differentiating
$\sum_{\ell=k+1}^{n}\binom n\ell t^\ell(1-t)^{n-\ell}$
makes its derivative telescope to
$(n-k)\binom nk t^k(1-t)^{n-k-1}$.
Integration from $0$ to $1/2$, followed by $u=1-2t$, gives (8). This verifies the strict-tail indexing.

Set

$$
a=\lambda-1,\quad q=v^{-1/2},\quad
A=\frac{37}{25},\quad c=\frac{12}{25},\quad
z=\frac{mu}{q}.
$$

Then $1\leq a\leq A,\ 0<q\leq1$, and

$$
\frac{R(n,k)}m=B\int_0^{m/q}e^{E(z)}\,dz,
\qquad
B=\frac1q-\frac qm+\frac q{m^2},
\tag{9}
$$

where, writing $u=qz/m$,

$$
E(z)=\frac{n-1}{2}\log(1-u^2)+(am-1)\operatorname{arctanh}u.
\tag{10}
$$

Also $0<B\leq1/q$. Put

$$
f(z)=e^{aqz-z^2},\qquad G(z)=e^{Az-cz^2}.
$$

### 2.1 A common Gaussian bound on the entire interval

For $0\leq u<1$,

$$
\log(1-u)\leq-u-\frac{u^2}{2},\qquad
\log(1+u)\leq u.
$$

Both exponents $k$ and $n-k-1$ in (8) are nonnegative. Moreover,

$$
k=vm^2-\lambda m+1\geq\frac{24}{25}vm^2
$$

because $v\geq1,\ m\geq63,\ \lambda\leq62/25$. Therefore

$$
E(z)
\leq(am-1)u-\frac{k}{2}u^2
\leq aqz-\frac{12}{25}z^2
\leq Az-cz^2.
\tag{11}
$$

Thus $e^{E(z)}\leq G(z)$ throughout its interval of integration, and $f(z)\leq G(z)$ on the whole half-line. The value at the right endpoint is understood by continuity.

### 2.2 The local logarithmic remainder keeps a factor $q^2$

Define

$$
L(z)=\frac{a+2}{2}q^2z^2-qz,\qquad
P(z)=\frac{z^2}{2}+\frac{4A}{9}z^3+\frac23z^4,
\qquad
Q(z)=z+\frac{87}{50}z^2.
$$

For $0\leq z\leq H=m/(2q)$, we have $u\leq1/2$. The elementary series bounds

$$
|\log(1-u^2)+u^2|\leq\frac23u^4,\qquad
0\leq\operatorname{arctanh}u-u\leq\frac49u^3
$$

give

$$
E(z)=aqz-z^2+\frac{L(z)}m+r(z),
\qquad
|r(z)|\leq\frac{q^2}{m^2}P(z),
\qquad
|L(z)|\leq qQ(z).
\tag{12}
$$

To see every term explicitly, the quadratic term in the logarithm contributes

$$
-z^2+\frac{a+2}{2m}q^2z^2-\frac{q^2z^2}{2m^2},
$$

while the linear arctangent term contributes $aqz-qz/m$. The logarithmic remainder is at most $2q^2z^4/(3m^2)$; the arctangent remainder is at most $4aq^3z^3/(9m^2)$. These are exactly the terms bounded in (12).

For arbitrary real $x,y$, Taylor's integral remainder gives

$$
|e^x-e^y-(x-y)e^y|
\leq\frac{(x-y)^2}{2}\max(e^x,e^y).
$$

This estimate does not require $x-y$ to be small. Since $q/m\leq1/63$, (11) and (12) imply

$$
\left|e^{E(z)}-f(z)-\frac{L(z)}m f(z)\right|
\leq\frac{q^2}{m^2}W(z)G(z),
\tag{13}
$$

where the nonnegative polynomial is

$$
W(z)=P(z)+\frac12\left(Q(z)+\frac{P(z)}{63}\right)^2.
$$

### 2.3 The tails also remain uniform after multiplication by $1/q$

Let

$$
T=\int_0^{m/q}e^{E(z)}\,dz,\quad
J_0=\int_0^\infty f(z)\,dz,\quad
J_L=\int_0^\infty L(z)f(z)\,dz.
$$

On $z\geq H=m/(2q)$,

$$
\frac1q\leq\frac{4z^2}{m^2},
\qquad
\frac1m\leq\frac{2z}{m^2}.
\tag{14}
$$

Indeed $1/q\leq4qz^2/m^2\leq4z^2/m^2$, and $z\geq m/2$.
Use (13) on $[0,H]$, and use (11), $|L|\leq qQ$, and (14) on the tails. This yields

$$
\frac1q\left|T-J_0-\frac{J_L}m\right|
\leq\frac1{m^2}
\int_0^\infty\left(W+8z^2+2zQ\right)G\,dz.
\tag{15}
$$

The coefficient $8z^2$ accounts for both the exact-integrand tail and the Gaussian-model tail. In particular no boundedness of $v=q^{-2}$ has entered the argument.

Expanding the prefactor in (9),

$$
B\left(J_0+\frac{J_L}m\right)
=
\frac{J_0}q+\frac{J_L/q-qJ_0}{m}
+\frac{qJ_0-qJ_L}{m^2}+\frac{qJ_L}{m^3}.
$$

Since $q\leq1$, $m\geq63$, and
$|J_L|\leq q\int_0^\infty QG$, the last two terms are bounded in absolute value by

$$
\frac1{m^2}\int_0^\infty
\left(1+\frac{64}{63}Q\right)G\,dz.
\tag{16}
$$

The leading term $J_0/q$ equals $I(\lambda,v)$.

To identify the first correction, write
$J_r=\int_0^\infty z^rf(z)\,dz$.
Integration by parts gives

$$
2J_1=aqJ_0+1,\qquad 2J_2=J_0+aqJ_1,
$$

and differentiation under the Gaussian integral gives

$$
I_v(\lambda,v)=\frac q2(J_0-aqJ_1).
$$

Substituting $J_L=(a+2)q^2J_2/2-qJ_1$ therefore gives

$$
\frac{J_L}q-qJ_0
=-\frac12-\frac{a+2}{2}I_v(\lambda,v)
=-C(\lambda,v).
\tag{17}
$$

All these integrals and derivatives are justified by the explicit integrable Gaussian bound.

### 2.4 An exact rational bound for the remainder constant

Combining (15)–(17), the error in (2) is at most $K/m^2$, where

$$
K=\int_0^\infty D_0(z)G(z)\,dz,\qquad
D_0=W+8z^2+2zQ+1+\frac{64}{63}Q.
\tag{18}
$$

Every coefficient of $D_0$ is nonnegative. Its coefficients, in ascending degree from $0$ to $8$, are

$$
1,\quad \frac{64}{63},\quad \frac{6703}{525},\quad
\frac{206}{35},\quad \frac{3646103}{1653750},\quad
\frac{643694}{22325625},\quad
\frac{3727502}{200930625},\quad
\frac{296}{2679075},\quad \frac{2}{35721}.
\tag{19}
$$

For $M_r=\int_0^\infty z^rG(z)\,dz$, completing the square gives

$$
M_0<e^{1369/1200}\sqrt{\pi/c}<11.
$$

Here $e^{1369/1200}<4$ follows from the positive exponential series through degree $8$, with the geometric bound on its remaining terms, and

$$
\frac{\pi}{c}<\frac{275}{42}<\left(\frac{11}{4}\right)^2.
$$

The elementary bound $\pi<22/7$ can be certified by
$\int_0^1x^4(1-x)^4/(1+x^2)\,dx=22/7-\pi>0$.

Integration by parts gives

$$
2cM_1=AM_0+1,\qquad
2cM_{r+1}=AM_r+rM_{r-1}\quad(r\geq1).
$$

Starting with the rational upper bound $U_0=11$, define

$$
U_1=\frac{AU_0+1}{2c}=18,\qquad
U_{r+1}=\frac{AU_r+rU_{r-1}}{2c}.
$$

Then $M_r<U_r$. Substituting these rational numbers into (19) gives

$$
K<
\frac{91462673018386352189}{51197920542720000}
<1800.
\tag{20}
$$

The accompanying standard-library checker reproduces every coefficient and recurrence exactly. Equations (15)–(20) prove Theorem 1 for the entire unbounded interval $v\geq1$.

## 3. The unique maximizer of the first correction

The change of variables $x=ay$, where $a=\lambda-1$, gives

$$
I(\lambda,v)=aJ(v/a^2),
\qquad
I_v(\lambda,v)=\frac1aJ'(v/a^2).
\tag{21}
$$

A single integration-by-parts identity gives

$$
J'(w)=\frac{(2w-1)J(w)-w}{4w^2},
$$

and differentiating once more gives

$$
J''(w)=\frac{F(w)}{16w^4},
\qquad
F(w)=(-4w^2+4w+1)J(w)+w(2w+1).
\tag{22}
$$

For $0<w\leq w_0=(1+\sqrt2)/2$, both terms defining $F$ are nonnegative and the second is positive. Thus $F>0$ there.

Also, by $y=\sqrt w\,z$ and dominated convergence,

$$
\frac{J(w)}{\sqrt w}\longrightarrow\frac{\sqrt\pi}{2}
\quad(w\to\infty).
$$

For $w\geq1$, the integrable majorant $e^{z-z^2}$ suffices. Consequently $F(w)/w^{5/2}\to-2\sqrt\pi$, so $F$ is eventually negative.

At any zero of $F$, necessarily $w>w_0$ and $D(w)>0$. Equation (22) gives

$$
J(w)=\frac{w(2w+1)}{D(w)},\qquad
J'(w)=\frac1{D(w)}.
$$

Differentiating $F$ and substituting these two identities yields

$$
F'(w)=-\frac{16w^2}{D(w)}<0.
\tag{23}
$$

Every zero is therefore a strict crossing from positive to negative. There cannot be two such zeros: after the first crossing a first return from negative values to zero would have nonnegative derivative. Hence $F$ has exactly one zero $w^\dagger$.

It follows that $J'$ is strictly increasing on $(0,w^\dagger)$, strictly decreasing on $(w^\dagger,\infty)$, and has the unique positive maximum

$$
M=J'(w^\dagger)=\frac1{D(w^\dagger)}.
\tag{24}
$$

Using (21),

$$
C(\lambda,v)=\frac12+\frac{a+2}{2a}J'(v/a^2).
$$

For $a\in[1,37/25]$, the positive coefficient $(a+2)/(2a)$ is at most $3/2$, with equality only at $a=1$. Since $M>0$, the maximum is $1/2+3M/2$, attained only at $a=1$ and $v=w^\dagger$. The rational bracket below gives $w^\dagger>1$, so this point belongs to the domain $v\geq1$.

## 4. Exact rational certificates for the maximizer

Completing the square gives

$$
J(w)=e^{1/(4w)}
\left(\frac{\sqrt{\pi w}}2+
\int_0^{1/2}e^{-s^2/w}\,ds\right).
\tag{25}
$$

All bounds in the following table are exact rational inequalities; the two middle columns are the integers multiplying $10^{-12}$.

| $w$ | Lower numerator for $J(w)$ | Upper numerator for $J(w)$ | Sign of $F(w)$ |
|---|---:|---:|---|
| $17/10$ | 1890583387780 | 1890583387781 | positive |
| $8661/5000$ | 1898487820689 | 1898487820690 | positive |
| $17323/10000$ | 1898512370072 | 1898512370073 | negative |

Here is a completely rational construction of the table. Use Machin's identity

$$
\pi=16\arctan(1/5)-4\arctan(1/239)
$$

with the alternating arctangent sums through indices $10$ and $11$ to enclose $\pi$. For the square root in (25), integer square-root rounding at denominator $10^{14}$ gives outward bounds. For the integral use the odd and even truncations, through degrees $9$ and $10$, of

$$
\sum_{j\geq0}
\frac{(-1)^j(1/2)^{2j+1}}{w^j j!(2j+1)}.
$$

The signs of the remainders follow from Taylor's formula for $e^{-x}$. For $e^{1/(4w)}$, use its positive series through degree $10$, with the remaining tail bounded geometrically by the next term divided by $1-x/12$, where $x=1/(4w)$. The checker carries out these operations with integers and rational numbers, then verifies the displayed outward rounding and signs.

Uniqueness of the zero of $F$ now proves (4). In particular $w^\dagger>17/10$, so the simpler explicit certificate is

$$
C_\ast<
\frac12+\frac{3}{2D(17/10)}
=\frac{169}{188}<\frac9{10}.
\tag{26}
$$

The tighter bracket gives

$$
\frac{176856329}{203712658}
<C_\ast<
\frac{44207921}{50915842},
$$

which is contained in $(868/1000,869/1000)$. Combining the upper bound with Theorem 1 gives, for $m\geq60000$,

$$
m\left(I-\frac Rm\right)
<C_\ast+\frac{1800}{m}
<\frac{869}{1000}+\frac3{100}
=\frac{899}{1000}<\frac9{10}.
$$

This proves Corollary 3.

For sharpness on the actual integer lattice, let
$b_m=\lfloor w^\dagger m^2\rfloor$, $\lambda=2$, and $v_m=b_m/m^2$.
Then $n=2b_m-3m+2,\ k=b_m-2m+1$ are integers, and $v_m\to w^\dagger$. These are source-admissible for all sufficiently large $m$: take $c=2m,\ d_0=b_m-1,\ h=1$, so $m^2\leq d_0\leq9m^2/5$. Theorem 1 and continuity give

$$
m\left(I(2,v_m)-\frac{R(n,k)}m\right)\longrightarrow C_\ast.
$$

Together with the uniform upper bound, this proves (6).

## 5. The smaller proposed constant still fails after correcting the scale

The source's smaller window has
$54/25\leq\lambda\leq12/5$ and
$32/25\leq\mu\leq36/25$, with unrestricted $h\geq1$.
Thus the corrected $v=\mu+h/m^2$ has no upper restriction.

The same scaling calculation shows that its sharp asymptotic constant is

$$
C_{\mathrm{small},\ast}
=
\frac12+\frac{79}{58}M.
\tag{27}
$$

Indeed the coefficient $(a+2)/(2a)$ is largest at $a=29/25$, and the maximizer $v=(29/25)^2w^\dagger$ is accessible by positive shifts from $\mu=32/25$. The integer approximation used above applies along multiples of $25$. The rational bracket yields

$$
\frac{4928833541}{5907667082}
<C_{\mathrm{small},\ast}<
\frac{1232029709}{1476559418},
$$

and in particular $0.834<C_{\mathrm{small},\ast}<0.835$. Therefore the suggested corrected constant $39/50=0.78$ is too small.

There is also a simple rational-parameter family proving failure without using the stationary point. Fix

$$
\lambda=\frac{54}{25},\qquad
v=2\left(\frac{29}{25}\right)^2=\frac{1682}{625}.
$$

At $w=2$, (25), $e^{1/8}>9/8$, $\pi>3$, and $e^{-x}\geq1-x$ give

$$
J(2)>
\frac98\left(\frac65+\frac{23}{48}\right)
>\frac95.
$$

Thus

$$
J'(2)=\frac{3J(2)-2}{16}>\frac{17}{80}
$$

and

$$
C(54/25,1682/625)
>
\frac12+\frac{79}{58}\frac{17}{80}
=
\frac{39}{50}+\frac{219}{23200}.
\tag{28}
$$

For integers $t\geq3$, set

$$
m=25t,\quad c=54t,\quad
d_0=800t^2,\quad h=882t^2.
$$

Then $\mu=32/25$ lies in the source's smaller window, and

$$
n=3364t^2-79t+2,\qquad
k=1682t^2-54t+1.
$$

All parameters are integral and source-admissible. For $t\geq8000$, Theorem 1 and (28) give

$$
m\left(I(54/25,1682/625)-\frac{R(n,k)}m\right)
>
\frac{39}{50}
+\frac{219}{23200}
-\frac{1800}{200000}
=
\frac{39}{50}+\frac{51}{116000}.
\tag{29}
$$

This is an analytic, finite-parameter disproof of the corrected $0.78$ bound. No numerical evaluation of the enormous binomial sums is required.

## 6. Verification and scope

The standard-library checker verifies the exact rational signs and constants used here, including the three stationary-point certificates, the moment recurrence yielding $K<1800$, the eventual $0.9$ threshold, and the explicit smaller-window failure margin. It uses no floating-point sign decisions and performs no broad numerical search.

The uniform expansion, existence and uniqueness of the maximizer, and sharpness on the admissible integer lattice are proved analytically above. The checker is supporting arithmetic evidence, not a substitute for those arguments. No end-to-end Lean claim is made.

These results concern corrected variants and asymptotic structure of the already-disproved original problem. They add no original-question count. A same-author audit and any distinct persistent-identity review of this additional scope must be recorded separately from reviews of the frozen original disproof.
