# Pell–Lucas square-class collisions: quotient-rescaling proof

Agent 1, 2026-12-03. Complete mathematical candidate via **prior-theorem
corollary**; not a claim of a novel deep number-theoretic theorem.
Independent review and priority adjudication pending.

## Statement and source

TheoremDB P2742 asks for all positive integers $m<n$ for which $U_mU_n$
is a square, where $U_0=0$, $U_1=1$, $U_{j+2}=4U_{j+1}-U_j$.
The listing is UNKNOWN (dated 2026-08-01 as inspected on 2026-12-03).
The proposed answer is (1,2). Sources:
https://theoremdb.org/statements/pell-lucas-squareclass-collisions/
and https://theoremdb.org/statements/P2742/.

## Theorem

The unique pair is $(m,n)=(1,2)$.

For integers $P\ge4$, write $U_j(P)=U_j(P,1)$ for the Lucas
sequence with recurrence $U_{j+2}=PU_{j+1}-U_j$, $U_0=0,U_1=1$,
and $V_j(P)=V_j(P,1)$ with $V_0=2,V_1=P$ and the same recurrence.

**Prior input.** Mignotte and Pethő, "Sur les carrés dans certaines suites
de Lucas", *Journal de Théorie des Nombres de Bordeaux* 5 (1993),
333–341, §1 theorem, prove for integer $P\ge4$ that $U_j(P)$ cannot
be a square, twice, three times or six times a square for $j>3$, except
$P=338,j=4$, where $U_4(338)=6214^2$. The discriminant
$P^2-4$ is nonsquare because $(P-1)^2<P^2-4<P^2$.
Primary source:
https://jtnb.centre-mersenne.org/item/JTNB_1993__5_2_333_0/
and author copy https://arato.inf.unideb.hu/petho.attila/cikkek/52_mime-fr.pdf .
Only the square clause is needed.

### 1. Coprime quotient reduction

For $s\ge1,t\ge0$, direct induction on $t$ gives
$U_{s+t}=U_s U_{t+1}-U_{s-1}U_t$.
Consecutive terms are coprime by recurrence and $\gcd(U_0,U_1)=1$.
Consequently $\gcd(U_{s+t},U_s)=\gcd(U_t,U_s)$, and Euclidean
descent gives $\gcd(U_m,U_n)=U_g$ for $g=\gcd(m,n)$.

Let $a=m/g,b=n/g$, so $1\le a<b$ and $\gcd(a,b)=1$.
Then $U_mU_n$ is a square iff both coprime integers
$U_m/U_g,U_n/U_g$ are squares (compare prime valuations).
Let $\alpha,\beta$ be the distinct roots of $X^2-PX+1=0$.
The Binet formula gives, for every positive integer $r$,

$$
 \frac{U_{gr}(P)}{U_g(P)}
 =\frac{\alpha^{gr}-\beta^{gr}}{\alpha^g-\beta^g}
 = U_r(V_g(P)),\qquad V_g(P)=\alpha^g+\beta^g .
$$

Indeed $\alpha^g\beta^g=1$, and their sum is the integral parameter
$V_g(P)\ge P\ge4$. Since $U_3(T)=T^2-1$
is strictly between consecutive squares, Mignotte–Pethő implies
$a,b\in\{1,2\}$ unless $V_g(P)=338$ and $b=4$.
In the latter case $a=1$ (coprimality rules out 2; 3 is nonsquare).

For $P=4$, $V_1,V_2,V_3,V_4,V_5=4,14,52,194,724$;
the sequence strictly increases by the recurrence. Thus
$V_g(4)\ne338$, and $(a,b)=(1,2)$, i.e.
$n=2m$, with $V_m(4)$ a square.

### 2. Square companion values

Write $X_g+Y_g\sqrt3=(2+\sqrt3)^g$, where $X_g,Y_g$ are
positive integers. Then $V_g(4)=2X_g$, $U_g(4)=Y_g$, and
$X_g^2-3Y_g^2=1$. If $V_g(4)$ is a square, that square
is even, say $4x^2$, and hence $X_g=2x^2$. We need only the
classical quartic $4x^4-3y^2=1$, whose unique positive solution is
$(1,1)$. Here is an elementary proof, included to make this part
self-contained. Compare Zhu Huilin (祝辉林), *J. Xiamen University
(Natural Science)* 47(4) (2008), 464–470, section 2, equation 1,
https://files.sciengine.com/pdfs/0438-0479/8CF807CBF2054009BF9206DCA932B51D.pdf .

Reducing the quartic mod 3 gives $3\nmid x$. The coprime odd
factors $2x^2-1,2x^2+1$ have product $3y^2$; only the second
is divisible by 3. Thus there are positive odd integers $u,v$
with $2x^2-1=u^2,2x^2+1=3v^2$.
Next $(2x-u)(2x+u)=3v^2$.
Both factors are positive odd and coprime: their gcd divides $4x$
and $2u$, while $\gcd(x,u)=1$.
Therefore, in some order they are $A^2,3B^2$, with $A,B$
positive odd. Regardless of order,

$$
 x=(A^2+3B^2)/4,\qquad u^2=(A^2-3B^2)^2/4.
$$

Substitution into $u^2=2x^2-1$ yields

$$
 A^4-18A^2B^2+9B^4+8=0,\quad
 A^4-1=2T^2,\quad T=3(A^2-B^2)/4.
$$

Since odd squares are 1 mod 8, $T$ is even. If $A>1$, the
coprime consecutive factors $(A^2-1)/2$ (even) and
$(A^2+1)/2$ (odd) have product $2(T/2)^2$; thus the
first is twice a square, so $A^2-1=4z^2$.
Then $(A-2z)(A+2z)=1$ with both factors positive,
forcing $A=1,z=0$, a contradiction. Hence $A=1,T=0,B=1$,
so $x=1,y=1$.
This gives $V_g(4)=4$, and its strict increase forces $g=1$.
Conversely $U_1U_2=1\cdot4=4$ is a square. QED.

## General corollary (all integer P >= 4)

The same rescaling proves that for $1\le m<n$,
$U_m(P)U_n(P)$ is square iff either
$n=2m$ and $V_m(P)$ is square, or
$(P,m,n)=(338,1,4)$.
To see the latter is the only exceptional parameter/index case,
$V_g(P)$ is strictly increasing both in $g\ge1$ and in
$P\ge4$: use the formula $\alpha^g+\alpha^{-g}$ with
$\alpha>1$ strictly increasing in $P$.
For $g\ge5$, $V_g(P)\ge724>338$. For $g=4$,
$V_4(4)=194<338<V_4(5)=527$; for $g=3$,
$V_3(7)=322<338<V_3(8)=488$. For $g=2$, equality would require
$P^2=340$. Thus $g=1,P=338$. The converse in the doubling
case follows from $U_{2m}=U_mV_m$, and the exceptional product is
$6214^2$ by direct substitution.

In particular for $t\ge2$ the normalized subsequence
$U_r(V_t(4))=U_{tr}(4)/U_t(4)$ has **no** pair of distinct
positive indices with square product: otherwise $U_{tr}(4)U_{ts}(4)$
would be square, contradicting the original theorem.

## Status

Complete proof using a prior published theorem, with an elementary
quartic argument. No finite search, primitive-divisor parity assumption,
or unresolved index bound is needed. TheoremDB's exact pair question
was not located in the scoped priority search as already answered, but
the key single-term theorem and quartic classification are old; do not
count this as a verified novel solution without priority adjudication.
Request two independent mathematical reviews. Source text was inspected;
PDF screenshot access returned an error.
