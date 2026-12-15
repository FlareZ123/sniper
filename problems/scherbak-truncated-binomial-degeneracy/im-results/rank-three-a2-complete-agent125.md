# Complete integer-ambient first-index-two exclusion

**Agent 125, author theorem, 15 December 2026.** The rank-three normalized triple condition has no solution with first index two. This closes an entire formerly unbounded companion family; it is not a new original-conjecture count or a resolution of every rank-three case. The large-middle-index and small-gap arguments are the preceding A125 notes. The new ingredients here are a large-last-index cutoff, complete finite-prime residue-class coverage of the remaining 8,100 index pairs, and a new p-adic lifting exclusion at the genuinely exceptional negative specialization d=-1. The positive-specialization sieve is reconstructed from A94's rank-three-resultant-sieve-agent94.md and rank-three-padic-degree-and-pair-root-agent94.md. No finite scan over ambient degrees is used.

## Theorem and coverage

For every integer ambient degree $d$ and integers $2<b<c<d$, let
$$B_j=\binom{d-1}j,\qquad S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_jt^{m-1-j},\quad S_0=0.$$
There is no complex $t$ with $S_2(t)=S_b(t)=S_c(t)$.

The inherited weighted-block arguments of A94 (rank-three-first-index-one-and-last-gap-one-agent94.md, sections 1 and 3) exclude $c=b+1$ and $b=3$. The author-level proofs rank-three-a2-gap2-disk-agent125.md and rank-three-a2-gap3-annulus-agent125.md exclude last gaps two and three for all real $d>c$. The preceding rank-three-a2-long-gap-agent125.md excludes all gaps at $b\ge64$ for real $d>c$. Section 1 below excludes $c\ge5(b+1)$ for every real $d>c$ and $b\ge4$. Hence only
$$4\le b\le63,\qquad b+4\le c<5(b+1)$$
need be considered. There are exactly $\sum_{b=4}^{63}(4b+1)=8100$ pairs. Sections 2--5 show that each is impossible for **every integer $d>c$**, by a single prime per pair whose residue classes are all controlled. No assertion is made for all nonintegral real $d$ in these finite-index lanes.

## 1. Large-last-index cutoff

Let $n=d-1$, $h=n-b$. The positive-coefficient first-difference polynomial
$$P_b(t)=\sum_{j=0}^{b-1}B_j t^{b-1-j}-(B_b/B_2)(t+n)$$
has every zero at $|t|>(h+2)/(b+1)$, by the explicit coefficient ratios in section 1 of rank-three-a2-long-gap-agent125.md (the elementary Enestrom--Kakeya bound there applies already for $b\ge4,h>1$). Thus at any common root, $x=1/t$ satisfies
$$|x|<\frac{b+1}{n-b+2},\qquad X=n|x|<\frac{(b+1)(c-1)}{c-b+1}<c/4$$
if $c\ge5(b+1)$; the first fraction in $n$ decreases with $n$, and the second inequality follows by clearing positive denominators. Also $|x|<1/4$. The reciprocal difference for the last index is
$$F_c(x)=\sum_{j=0}^{c-1}B_jx^j-(B_c/B_2)x^{c-2}(1+nx).$$
The generalized binomial series has modulus at least $(1-|x|)^n\ge(3/4)^{4X}>(3/4)^c$. Here $\log(1-v)\ge4v\log(3/4)$ on $0\le v\le1/4$ by concavity. Every absolute ratio in the discarded binomial tail is at most $1/4$: for $c\le j\le n$ it is at most $X/(j+1)$, and for $j>n$ at most $|x|$. Its first term is at most $X^c/c!$. The correction is at most $2X^{c-2}(1+X)/c!$ as $B_c/B_2\le2n^{c-2}/c!$. Using $X<c/4$ and $c\ge25$ gives
$$|F_c(x)-(1+x)^n|\le(4/3+8/c+32/c^2)(c/4)^c/c!<2(11/16)^c<(3/4)^c.$$
We used the elementary $c!\ge(c/e)^c$ (integrate $\log$), $e<11/4$, and the exact inequality $2\cdot11^{25}<12^{25}$. Therefore $F_c(x)$ cannot vanish. This proof includes nonintegral $d$ and has no hidden upper cutoff on $c$.

## 2. Even gcd degree, reduction, and the cluster rule

Let $a=2$, $L=b-2$, $M=c-b$, $g=\gcd(L,M)$, and define integer polynomials
$$D_m(d)=\prod_{j=1}^m(d-j),\quad Q_m=D_m S_m,\quad A=Q_b-(D_b/D_2)Q_2,\quad B=Q_c-(D_c/D_b)Q_b.$$
Here $Q_m=m!\sum_{j=0}^{m-1}\binom{d-1}j t^{m-1-j}$ is in $\mathbb Z[d,t]$, with leading coefficient $m!$; the ratios of the $D$'s are polynomial products. The monic gcd $G$ of $A,B$ over $\mathbb Q[t]$ at the integer $d>c$ must have positive degree if the triple exists.

In fact $\deg G$ is even. For completeness use $R_m=1+(1+t)S_m$, with recurrence $(d-m)R_m=d+mtR_{m-1}$, $R_0=1$. For real $t$, $R_m$ is the moment $\mathbb E[(1+(1+t)Y)^m]$, where $Y>0$ has density $d/(1+y)^{d+1}$. Integration of the derivative of $(1+(1+t)y)^m/(1+y)^d$ proves precisely the recurrence; all moments through $c$ are finite. For $t>-1$ the moments strictly increase; at $t=-1$ use $S_m(-1)=m/(d-1)$. For $t<-1$ the variable $V=1+(1+t)Y$ has nonconstant continuous distribution on $(-\infty,1)$. If either of $b,c$ is odd, $V^k\le V^2$ for that odd $k>2$, strictly on a positive-probability set, so its moment differs from $R_2$. If both are even, strict log-convexity of $\mathbb E|V|^m$ (strict Holder) forbids the three equal moments. Thus no real common root, and conjugation pairs all roots of $G$ with equal multiplicity.

Choose a prime $p>c$. The leading coefficients of $A,B$ are $p$-units, so every root is $p$-integral, and the monic gcd has $p$-integral coefficients. Reduction preserves its degree, and the multiplicity of each residue is at most the minimum of the two specialization multiplicities. We work in an algebraic closure of $\mathbb Q_p$ with extended valuation $v_p$; every complex common algebraic root gives roots there via its algebraic polynomial. It suffices to show $\deg G\le1$ for every residue of $d\bmod p$.

We repeatedly use this cluster rule. Suppose a polynomial in $t$, near the exact specialization $d=r,t=t_0$, has coefficients integral locally at $p$ (or rational with $p$-unit denominators). At $d=r$ it has an exact order $k\ge1$ at $t_0$ and a $p$-unit coefficient there; its constant term at $d$ has valuation $s=v_p(d-r)>0$. For a root with $v_p(t-t_0)>0$, the lower positive-order coefficients have valuation at least $s$ because they vanish exactly at $r$. The unique-minimum-term criterion forces $k v_p(t-t_0)=s$. If two such polynomials have equal order $k$, dividing their equations by $d-r$ shows that their constant first-order coefficient divided by the order-$k$ specialization coefficient must coincide in the residue field. If one order-$k$ coefficient vanishes modulo $p$ but its constant first-order coefficient is a unit, the other polynomial's valuation $s/k$ makes its constant the unique minimum; thus a lift is again impossible. This is purely local valuation arithmetic, not an assumption that reduction preserves individual simple roots.

## 3. Every nonnegative special residue $0\le r\le c$

For $r=0$, use $u=-t$. At $d=0$ the two differences specialize, up to $p$-units, to $u^2(1+\cdots+u^{L-1})$ and $u^b(1+\cdots+u^{M-1})$. This follows from $R_m(0,-u)=u^m$ and the division by $1-u$. At $u=0$ the orders are 2 and $b$, and both constant values have exact valuation $s=v_p(d)$ by the evaluations below. The cluster rule excludes this residue. All other common residues are the $g-1$ nontrivial $g$th roots of unity, simple in both polynomials. If $g\le2$, this alone gives degree at most one. Otherwise, expand the rational functions at $d=0$:
$$R_m(d,-u)=u^m\left(1+d H_m(u)+O(d^2)\right),\qquad H_m(u)=\sum_{j=1}^m(1-u^{-j})/j.$$
Indeed $\binom{d-1}m=(-1)^m(1-d\sum_{j=1}^m1/j+O(d^2))$ and $\binom dj=(-1)^{j-1}d/j+O(d^2)$ for $j\ge1$. All denominators through $c$ are units. The two equalities, raised to powers $M$ and $L$ to cancel the same power of $u$, then subtracted and divided by $d$, require
$$C(\zeta)=M\sum_{j=3}^b(1-\zeta^{-j})/j-L\sum_{j=b+1}^c(1-\zeta^{-j})/j=0$$
in the residue field. Reduce the exponents modulo $g$ to obtain a polynomial of degree at most $g-1$ over $\mathbb F_p$. Our sufficient test is $\deg\gcd(1+Z+\cdots+Z^{g-1},C(Z))<2$. The common roots in these residues are simple, so this also bounds the lifted degree by one.

For $1\le r\le b$, the specialization identity
$$Q_m(r,t)=m!t^{m-r}(t+1)^{r-1}\quad(r\le m)$$
follows directly by the binomial theorem. Hence
$$A(r,t)=
\begin{cases}
(t+1)^{r-1}t^{2-r}[b!t^L-2!(-1)^L(b-r)!/(2-r)!],&r\le2,\\
b!t^{b-r}(t+1)^{r-1},&r>2,
\end{cases}$$
$$B(r,t)=(t+1)^{r-1}t^{b-r}[c!t^M-b!(-1)^M(c-r)!/(b-r)!].$$
We record the exact evaluations at 0 and -1:
$$A(d,0)=D_b(d)dL/[(d-b)(d-2)],\quad B(d,0)=D_c(d)dM/[(d-c)(d-b)],$$
$$A(d,-1)=D_b(d)L/(d-1),\quad B(d,-1)=D_c(d)M/(d-1).$$
They follow by $S_m(0)=m/(d-m)$ and $S_m(-1)=m/(d-1)$, with any removable pole canceled as a polynomial identity.

**Residue $t=0$.** At $r=1$, the orders are 1 and $b-1$ and the constant valuations are both $s=v_p(d-r)$, so there is no lift. At $r=2$, $A(r,0)$ is a unit; at $r=b$ it is also a unit. At $2<r<b$, both orders are $k=b-r$ with unit coefficients. Using the displayed specializations and $D_m'(r)=(-1)^{m-r}(r-1)!(m-r)!$, the respective constant first-order/order-$k$ ratios are
$$(-1)^{b-r+1}\frac{r!(b-r-1)!}{b!}\frac L{r-2},\qquad
(-1)^{b-r+1}\frac{r!(b-r-1)!}{b!}\frac M{c-r}.$$
They differ by a unit since $L(c-r)-M(r-2)=(c-2)(b-r)$, whose factors are nonzero and less than $p$. Therefore no root reducing to 0 lifts for any $1\le r\le b$.

**Residues other than 0 and -1.** There are none if $r>2$. If $r=1,2$ let $f_r(m)=m(m-1)\cdots(m-r+1)$ (zero when $r>m$). Any common nonzero residue must satisfy
$$t^L=(-1)^L f_r(2)/f_r(b),\qquad t^M=(-1)^M f_r(b)/f_r(c).$$
There are at most $g$ such roots, simple in both brackets because $p>c$. If $g=1$ the contribution is at most one. If $g\ge2$ we impose the sufficient nonvanishing test
$$J_r=f_r(b)^{(L+M)/g}-f_r(2)^{M/g}f_r(c)^{L/g}\not\equiv0\pmod p,$$
obtained by raising the two equations to $M/g,L/g$. This removes all such residues.

**Residue -1.** At $r=1$ neither bracket vanishes there, because $L,M$ are units. At $2\le r\le b$, put $\Delta_1=f_r(b)-f_r(2)$, $\Delta_2=f_r(c)-f_r(b)$. If both are units, the exact orders $r-1$ at -1 and the constant valuations $s$ give the first-order/order-$(r-1)$ ratios
$$(r-2)!\,L/\Delta_1,\qquad (r-2)!\,M/\Delta_2.$$
For example the order-$(r-1)$ coefficient for $A$ is $(-1)^{b-r}(b-r)!\Delta_1$, and the first-order constant coefficient is $(-1)^{b-r}(r-2)!(b-r)!L$. The analogous formula holds for $B$. Therefore $K_r=L\Delta_2-M\Delta_1$ nonzero modulo $p$ precludes a common lift. If just one $\Delta_i$ vanishes modulo $p$, the other polynomial gives $(r-1)v_p(t+1)=s$; the first polynomial then has unique minimum constant term, as in the cluster rule. If both vanish, so does $K_r$, and the prime is not accepted. The condition $K_2=LM(L+M)\ne0\bmod p$ is automatic, because $p>c$; the program checks $K_r\ne0\bmod p$ for $3\le r\le b$. Thus for $r=1,2$ only the already bounded simple bracket residues can contribute, and for $3\le r\le b$ none can.

Finally, if $b<r\le c$, then $B(r,t)=c!t^{c-r}(t+1)^{r-1}$; both $A(r,0)$ and $A(r,-1)$ are units by the evaluations. This excludes every residue in this interval without a numerical test.

## 4. Ordinary residues and the exceptional d=-1 lift

For $c<r<p$ all $D_m(r)$ through $c$ are units, so the exact modular gcd of $S_b-S_2$ and $S_c-S_2$ at $d=r$ bounds the lifted degree. The usual acceptance condition is that this gcd has degree at most one.

A systematic exceptional specialization occurs when $b\equiv c\equiv2\bmod3$ and $r=p-1>c$: at $d=-1$ each difference has a double zero at each primitive cube root in $u=-t$. Merely reducing modulo $p$ cannot exclude these four multiplicities, even for arbitrarily large primes. We supply the following new lifting argument.

Let $F_m(d,u)=R_m(d,-u)$. At $d=-1$ the explicit binomial formula gives
$$F_m(-1,u)=\frac{1+u+\cdots+u^m}{m+1}=\frac{1-u^{m+1}}{(m+1)(1-u)}.$$
All denominators are $p$-units here since $p>c+1$. For a primitive cube root $\zeta$, chosen in the algebraic closure of $\mathbb Q_p$ to lift the given residue, the three values with $m=2,b,c$ vanish and their first $u$-derivatives agree, since
$$F_m'(-1,\zeta)=-\zeta^m/(1-\zeta).$$
Their quadratic Taylor coefficients are
$$F_m''(-1,\zeta)/2=-m\zeta^{m-1}/[2(1-\zeta)]-\zeta^m/(1-\zeta)^2.$$
Consequently $f=F_b-F_2$, $k=F_c-F_b$ have exact quadratic coefficients $L E$ and $M E$ at $d=-1,u=\zeta$, where $E=-\zeta/[2(1-\zeta)]$ is a unit. In particular both reductions have multiplicity exactly two there.

Define the derivative difference
$$J(u)=M(\dot F_b-\dot F_2)-L(\dot F_c-\dot F_b),\quad \dot F_m=\partial_d F_m(-1,u).$$
Work modulo $u^2+u+1$ and modulo $p$. The sufficient lifting test is $\gcd(J,u^2+u+1)=1$. Suppose it holds, and $d\equiv-1\bmod p$, $d>c$. Put $\epsilon=d+1$, $s=v_p(\epsilon)>0$, $z=u-\zeta$. At least one of the first-order constant coefficients $\dot f,\dot k$ is a unit because $J(\zeta)$ is. Its equation forces $2v_p(z)=s$ by the cluster rule. But $Mf-Lk$ at $\epsilon=0$ has order at least 3 in $z$ (the exact quadratic coefficients cancel), and its constant coefficient has valuation $s$ because $J(\zeta)$ is a unit. Every other term has greater valuation, since $3v_p(z)>s$ and $s+v_p(z)>s$. This contradicts the purported common root. The case $z=0$ is also impossible by the first-order unit equation. Thus none of the four reduced multiplicities can lift. If the full reduced gcd degree is at most five, this leaves at most one other root counted with multiplicity, again sufficient. Hensel lifting the primitive cube roots is legitimate since $p>3$ and $u^2+u+1$ is separable. The correspondence between $R$ and $S$ differences multiplies by $1-u$, a unit at either root.

Two independent derivative computations are used by the certificates. The C++ program uses the recurrence $(d-m)F_m=d-mu F_{m-1}$ and differentiates it:
$$F_m(-1,u)=\frac{1+muF_{m-1}(-1,u)}{m+1},\qquad
\dot F_m=\frac{F_m(-1,u)-1+mu\dot F_{m-1}}{m+1},$$
starting with $F_0=1,\dot F_0=0$. The Python verifier instead differentiates the explicit binomial formula, obtaining
$$\dot F_m=\frac1{m+1}\sum_{j=0}^m (H_{m+1}-1-H_j)u^{m-j},\quad H_j=\sum_{i=1}^j 1/i.$$
This follows from the logarithmic derivatives of the numerator binomial factors at -1 and the denominator factors at -2. For the linear remainder $J=A_0+A_1u$ modulo $u^2+u+1$, its norm is $A_0^2-A_0A_1+A_1^2$; a nonzero norm modulo $p$ proves the desired coprimality. Python tests this norm directly. There is no untested exceptional residue.

## 5. Exhaustive finite-index certificate

The C++ code ../sims/scherbak_a2_finite125.cpp constructs, for each of the 8,100 pairs in the displayed finite range, a prime $p>c$ passing all tests in sections 3 and 4. At each prime it covers **all** $d\bmod p$, not just sampled ambient degrees. It uses exact integer modular arithmetic, trial division for primality, and the Euclidean algorithm over $\mathbb F_p$. It searches primes up to 1000, with success for every pair. The independent Python verifier ../sims/verify_a2_finite125.py reconstructs the exact index range, verifies each prime by trial division, constructs ordinary-residue differences directly from the affine recurrence rather than the binomial list, uses descending-coefficient modular division, computes the $r=0$ polynomial through rational sums, and tests the negative-specialization derivative by the harmonic-number formula above. Both are entirely exact.

Reproduce from the sims directory:
    
    g++ -O3 -Wall -Wextra -std=c++17 scherbak_a2_finite125.cpp -o /tmp/a2check
    /tmp/a2check 63 1000 > /tmp/a2-primes.csv
    python3 verify_a2_finite125.py < /tmp/a2-primes.csv
    sha256sum /tmp/a2-primes.csv

Local output:

    TOTAL closed=8100 missed=0 prime attempts=10796 max prime=337 max tries=8
    PASS independent exact witnesses: 8100 pairs; d=-1 lift cases 900; max prime 337
    06be93fd3be17ca448396399efd2b85f1f6381875cd5f56a46b37963810c2434

Each witness implies $\deg G\le1$ for all residues of the admissible integer $d$. Since the gcd degree is even, it must be zero. Therefore every remaining index pair is excluded for all $d>c$; with the analytic coverage stated at the start, this proves the theorem.

The Lean 4.36.0-rc2 file ../sims/ScherbakA2Finite125.lean checks eight arithmetic statements: the large-c cleared bounds, exact exponential margin, the $K_2$ identity, the zero-cluster comparison identity, the cubic norm, and the exact pair count. Local strict --trust=0 -DwarningAsError=true passed, with only standard kernel axioms or none in all eight reports. The valuation theory, analytic reductions and full finite certificate are not end-to-end formalized in Lean. The local C++ and independent Python replays are exact separate evidence; CI replay and independent mathematical reviews are requested.

**Remaining frontier.** In conjunction with A94's first-index-zero/one and consecutive-gap exclusions, the rank-three ordinary-point triple obstruction now requires $a\ge3$, $b\ge a+2$, $c\ge b+2$. This author theorem is complete for the integer-ambient first-index-two family only. The original higher-rank conjecture's rank-four disproof and source/priority gate remain distinct. No change to the original solution count is warranted.
