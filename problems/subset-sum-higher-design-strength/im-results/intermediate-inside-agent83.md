# Complete inside-subgroup nonmiddle exclusion for cyclic even prime powers
Agent83, 2026-12-10; issue #4276. Author-level companion theorem; independent mathematical reviews and priority pending. No new original-problem count.

## Theorem
Let p be an odd prime, m=p^E, E>=3, G=C_(2m), b=p^v with 1<=v<=E-2, and delete 0,b. Suppose the prescribed target x lies in <b>. For every even reduced 4<=k<=m-3, singleton replication is nonconstant, including for the empty-family possibility. Consequently, together with the previously proved generating, order-2p, middle, and outside-subgroup cases (linked below), the non-involution odd-direction classification in cyclic C_(2p^E) is complete at author level: for 4<=k<=m-1 even, positive uniform replication is possible exactly at k=m-1 and 2x=m-b mod 2m. An arbitrary odd non-involution direction is normalized to p^v by an odd unit. Larger sizes transfer by complementation. This is a bounded companion, not a new numbered original solution.

Put n=2m, g=m/p>=p^2, M=m/b>=p^2, x=bX (X modulo 2M), k=2j. All arguments below assume constant replication on G minus {0,b}; we derive a contradiction for k<m-1.

## 1. Raw periodicity and two special carry congruences

For every y in G define a real extended incidence F(y) using the character expression
\[
 F(y)=[z^{k-1}]\sum_{\chi\in\widehat G}
 \frac{\chi(y-x)(1-(-z)^{e})^{n/e}}{(1+z)(1+\chi(b)z)(1+\chi(y)z)},\qquad e=\operatorname{ord}(\chi).
\]
Here characters are evaluated multiplicatively, e divides n; for allowed y, F(y)=n times its actual singleton replication by character orthogonality and removal of the three distinct elements. At excluded y this is only an algebraic extension. It is real by conjugation.

Taking just numerator 1 in every term gives (-1)^(k-1) n D(y), where D(y) counts pairs
\[
1\le r\le k,\quad 0\le i\le k-r,\qquad ry+bi=x\pmod n.
\]
Every other contribution uses e<=k-1<m and hence depends on y modulo 2g. Therefore D is constant on every complete allowed p-fiber modulo 2g. For y=bY, reduce the raw equation modulo 2M. On each complete top p-fiber of Y modulo 2M/p, terms with p|r are invariant. Every term with p not dividing r, if soluble on the fiber, has exactly one solution among its p lifts. Summing these unit-r counts over a fiber gives a multiple of p. Fix c modulo 2p other than 0,1. All fibers of Y with Y=c mod 2p are complete (M/p>=p). Every pair (r,i) with p not dividing r and rc+i=X mod 2p has exactly one Y solution modulo 2M with Y=c mod 2p: invert r modulo M and prescribe the parity c, which also makes the equation hold modulo 2. Hence
\[
p\mid U_p(k,X,c),\quad
U_p(k,X,c)=\#\{(r,i):1\le r\le k,\ 0\le i\le k-r,\ p\nmid r,\ rc+i=X\bmod 2p\}.       \tag{1}
\]
The two residues p and p+1 are always allowed. Reflection i -> k-r-i, c -> 1-c converts the second into U_p(k,Y_0,p), where Y_0=(k-X) mod 2p.

Write k=2ph+2w, 0<=w<p. For tau in 1,...,2p-1 other than p, set i_0=(X-tau*c) mod 2p and D=ceil((tau+i_0-2w)/(2p)), which is 0,1,2. Let A_i count the respective carries. Writing r=tau+2p*l and i=i_0+2p*u, the nonnegative lifts count binom(h-D+2,2), zero if h<D (the same polynomial gives zero). As A_0+A_1+A_2=2p-2, (1) is equivalent to
\[
 U_p\equiv -h(h+1)+h(A_0-A_2)+A_0=0\pmod p.                 \tag{2}
\]
All congruences in the carry argument below are modulo p unless indicated.

We give closed formulas at c=p. Write p=2L+1, X=2a+epsilon in [0,2p-1], X^*=(X+p) mod 2p=2a^*+1-epsilon, so a^*=a+L+epsilon mod p in [0,p-1]. Set A=w-a-epsilon, C=w-a^*. The even tau=2u (1<=u<=p-1) have i_0=X, and the odd tau=2u+1 (0<=u<=p-1, u!=L) have i_0=X^*. The thresholds for carry 0 are u<=A and u<=C-1, respectively; the thresholds for carry at most 1 are larger by p. Counting those intervals gives
\[
 A_0=A_++C_+-[C\ge L+1],\quad
 A_0-A_2=A+1-[A\ge0]+C+1-[C\ge L+1]-[C\ge -L],            \tag{3}
\]
where a subscript + means positive part and brackets are indicators. These formulas are exact over the integers.

### Two-carry nonresonance lemma
If p>=5, 1<=w<=L and 2h=w mod p, the two congruences (2) for X and Y_0=(2w-X) mod 2p at c=p cannot both hold.

To prove this, use epsilon for both X and Y_0 (they have the same parity), and denote their A,C values in (3) by A,C and A',C'. Reflection also takes X^* to Y_0^*=(2w-X^*) mod 2p. In particular either both X,Y_0 are <=2w or both are >2w, and likewise their starred residues. Since 2w<p, the following three cases exhaust all possibilities.

* Case A: X<=2w. Then A,A'>=0, A+A'=w-epsilon. Also C=A-L, C'=A'-L in [-L,0]. Thus the sum of the two A_0 values is w-epsilon and the sum of A_0-A_2 values is 2(w-epsilon)-2L = 2(w-epsilon)+1 mod p. Adding (2), substituting h=w/2, gives (w+1)(w/2-epsilon)=0. Since 1<=w<=L, only w=2, epsilon=1 is possible. Then X=1 or 3, interchanged by reflection; A=1 or 0, respectively. Their (2) values differ by 2h+1=3 mod p, impossible.
* Case B: X^*<=2w. Then C,C'>=0, C+C'=w+1-epsilon; both are <=L (if epsilon=0 each is >=1 and <=w; if epsilon=1 their sum is w). The even A,A' are negative and A+A'=w-epsilon mod p. Equation (3) yields sums A_0=w+1-epsilon and A_0-A_2=2w+3-2epsilon mod p. Adding (2) gives (w+1)(w/2+1-epsilon)=0. This forces w=0 or w=p-2, neither in [1,L].
* Case C: both X,X^*>2w. Both A,A'<0; C,C'<=0, and C+C'=w+1-epsilon-p=w-2L-epsilon. Thus J=[C>=-L]+[C'>=-L] belongs to {1,2}. The summed A_0 is 0 and summed A_0-A_2 is 2w+5-2epsilon-J mod p. Adding (2) gives (w/2)(w+3-2epsilon-J)=0. The second factor is an integer in [w-1,w+2], below p. Thus w=1, epsilon=1, J=2. Now (3) individually yields A_0=0 and A_0-A_2=2-a-a^*. Equation (2) forces 2-a-a^*=3/2 mod p. But a^*=a+L+1=a+1/2 mod p, hence a=0, X=1<=2w, a contradiction.

For high residues w>L the carry complement transforms
\[
 (h,w,X)\mapsto (-h-1,\ p-1-w,\ -X-1\bmod 2p).
\]
Indeed reflect residue triples (tau,i_0,j_0) with j_0=(2w-tau-i_0) mod 2p by (2p-tau,2p-1-i_0,2p-1-j_0). The carry D becomes 2-D. A_0,A_2 interchange, so (2) is unchanged modulo p under this transformation, for every c. This is an identity of the residue congruences, not an assertion about an actual negative size.

### Small sizes
If k<p, all nonconstant numerator corrections in F have order at most 2, thus depend only on parity. Since p|b,x, D(y)=0 at every p-unit y. Among the k distinct residues y=x-bi, 0<=i<=k-1, at least one is allowed (2M>k), and has D(y)>=1 from r=1. Compare to a p-unit of the same parity, contradiction.

If p<k<2p then h=0, w>L. For every X, at least one of X,X^* is <=p-1. In the first case a+epsilon<=L gives A>=1; in the second a^*<=L gives C>=1, and C_+-[C>=L+1]>=1. Thus A_0(X)>0, and likewise A_0(Y_0)>0. Yet by reflection the sum of the two A_+ terms is either w-epsilon (if X<=2w) or zero; the sum of the two C_+ terms is either w+1-epsilon (if X^*<=2w) or zero. For the latter, if X^*<=2w then a^{*'}=w-a^*-(1-epsilon) is nonnegative, giving C+C'=w+1-epsilon; otherwise reduction modulo p makes both C,C' nonpositive. Equation (3) thus gives A_0(X)+A_0(Y_0)<=2w+1-2epsilon<2p. But (2) at h=0 forces both positive integers to be multiples of p, impossible. The size k=2p is handled in Section 3.

## 2. Exact Fourier comparator; leading odd and even coefficients

Define S(gamma)=sum_y gamma(y)F(y), for nontrivial gamma. Uniformity on allowed points implies S(gamma)=a_0+a_1 gamma(b) with real a_0,a_1, the differences of the two extended values from the common incidence. Choose gamma of order p, so gamma(b)=1, and delta primitive of order n with delta(b)=exp(pi*i/M). Taking the real part after multiplying S(delta) by exp(-pi*i/(2M)) gives
\[
 |S(\gamma)|\cos(\pi/(2M))\le |S(\delta)|.
\]
Since M>=9, cos(pi/(2M))>15/16 (cos t>=1-t^2/2 and pi<4).

Expand the y-dependent geometric factor. For a character chi of order e, the inner sum over y vanishes unless gamma belongs to <chi>; otherwise let r be the unique integer 1<=r<e satisfying chi^r=gamma^{-1}. The inner sum is n(-z)^(r-1)/(1-(-z)^e). Substituting z=-Z and removing the common sign (-1)^(k-1), we obtain
\[
 T_\gamma:=(-1)^{k-1}S(\gamma)/n=
 \sum_{\chi:\,\gamma\in\langle\chi\rangle}\chi(-x)
 [Z^{k-r}]\frac{(1-Z^e)^{n/e-1}}{(1-Z)(1-\chi(b)Z)}.        \tag{4}
\]
Only primitive chi can support delta; their numerator in (4) is 1, each unit r<=k uniquely determines chi, and the coefficient has magnitude <=k-r+1. As r is odd, the sum is <=j(j+1), j=k/2. Therefore uniformity implies
\[
 |T_\gamma| < (16/15)j(j+1)=:K_c.                            \tag{5}
\]

At order p, chi(b)=chi(-x)=1, and r runs over 1,...,p-1 exactly once. Put s=floor((k-1)/p), d=k-ps in [1,p]. Its exact contribution is
\[
 V_o=[Z^{k-1}](1-Z^p)^{2g-1}(1-Z^{p-1})/(1-Z)^3
 =(-1)^s\bigl(a\binom{2g-3}{s}-c\binom{2g-3}{s-1}+b_2\binom{2g-3}{s-2}\bigr),       \tag{6}
\]
where a=d(d+1)/2-[d=p], b_2=(p-d-1)(p-d-2)/2 if d<=p-2 and zero otherwise, c=p(p-1)-a-b_2. Indeed the short polynomial (1+...+Z^(p-1))^2(1+...+Z^(p-2)) has coefficient a at d-1 by counting triples of nonnegative sum d-1, b_2 at d-1+2p by reflecting from maximum degree 3p-4, and total p(p-1) per residue modulo p by choosing the last two exponents freely. Binomial coefficients outside the row are zero.

At order 2p, chi(b)=-1 and chi(-x)=(-1)^x. Supporting r are 2,4,...,2p-2, each once. Its contribution is (-1)^x times
\[
 V_e=[Z^{j-1}](1-Z^p)^{g-1}(1-Z^{p-1})/(1-Z)^2
 =(-1)^t\bigl(a_e\binom{g-2}{t}-(p-1-a_e)\binom{g-2}{t-1}\bigr),                 \tag{7}
\]
where t=floor((j-1)/p)=floor(s/2), a_e=min((j-1) mod p+1,p-1). This follows by extracting the coefficient of z^(2j-1) using the even r and substituting Z=z^2. The short polynomial (1+...+Z^(p-1))(1+...+Z^(p-2)) has the two indicated coefficients. In particular |V_e|<=(p-1)binom(g-2,t); t is at most (g-1)/2, and row g-2 has two equal middle coefficients.

For s>=1, B=binom(2g-3,s-1)>0. By adjacent binomial ratios, V_o up to sign equals B*L_o, where
\[
 L_o=(2g-2)\left(\frac{a}{s}+\frac{b_2}{2g-1-s}\right)-p(p-1).                 \tag{8}
\]
This is NEVER zero on a surviving nonmiddle size. For d=p or p-2, b_2=0 and a is a unit modulo p, so multiplying equality L_o=0 by s contradicts reduction modulo p (g divisible by p). For d=p-1, (8) equals p(p-1)((g-1)/s-1), zero only at s=g-1, k=m-1. For 1<=d<=p-3 (p>=5), multiply equality by s(2g-1-s) and reduce modulo p. Since b_2-a=d+1 mod p and a=d(d+1)/2, we get 2s=d mod p. Write k=2ph+2w. If 1<=w<=L, s=2h,d=2w, this forces 2h=w mod p, excluded by the two-carry lemma. If w>L, s=2h+1,d=2w-p and 2h+1=w mod p. The carry complement gives w'=p-1-w in [1,L] (w=p-1 corresponds to d=p-2, already handled), h'=-h-1 with 2h'=w' mod p, again impossible. The case w=0 has d=p. Thus, by the nonzero integer numerator of (8) and s<=g-1,
\[
 |V_o|\ge \frac{B}{s(2g-1-s)}>\frac{B}{g^2}.                 \tag{9}
\]

### Higher-order coefficient bound
A supporting chi of order e=p^i or 2p^i, i>=2, has r=(e/p)u, 1<=u<=p-1. Exactly p^(i-1) characters support each such r: the unit character exponent is fixed modulo p, and for even e is fixed also modulo 2. Let N=n/e, D=k-r>=0. For N>=3 the coefficient in (4) has absolute value at most
\[
 H(e,D)=\min(e,D+1)\binom{N-2}{\lfloor D/e\rfloor}.
\]
When chi(b)!=1, divide one factor 1-Z^e by the two distinct linear factors; the quotient has degree e-2 and coefficient magnitude <=min(e,D+1) at the relevant index. When chi(b)=1, divide two factors, obtaining (1+...+Z^(e-1))^2. Its two possible coefficients at residues D mod e and D mod e+e are nonnegative <=e, multiplied by alternating binomial terms of row N-3. Their signed difference has magnitude <=e*binom(N-2,floor(D/e)), and for D<e the coefficient is D+1. When N=1 or 2, e>=m>k, use H(e,D)=D+1. Sum the bound over supporting indices:
\[
 J=\sum_{i=2}^{E}p^{i-1}\sum_{e\in\{p^i,2p^i\}}\sum_{\substack{1\le u<p\\(e/p)u\le k}}H(e,k-(e/p)u).             \tag{10}
\]
Then |T_gamma|>=|V_o|-|V_e|-J. It suffices to show 15(|V_o|-|V_e|-J)>16j(j+1).

## 3. Domination on all unbounded ranges

First k=2p: (6) gives |V_o|=(p-1)((p+2)g-2(p+1))>(p-1)p^3>=6p^2, while |V_e|=p-1. Only orders p^2 and 2p^2 can support gamma beyond the leading terms (minimum r for the next order is p^2>2p); (10) gives J<=p^2+3p and K_c<=16p(p+1)/15. Their sum with |V_e| is <4p^2 for p>=3, contradiction. Together with Section 1 this leaves s>=2.

Write U=binom(2g/p-2,floor(s/p))>=1. Every higher binomial in (10) is <=U by row monotonicity and monotonicity up to the middle of row 2g/p-2, because floor(D/e)<=floor((k-1)/p^2)=floor(s/p)<=g/p-1. Thus J<=2pg*k*U<=2g^3 U (g>=p^2, k<=pg). Also, every supporting order has odd primary part <=pk (since r>=p^(i-1)); hence at most 2pk supporting characters and J<=2p k^2 U. By Vandermonde,
\[
 B/U\ge\binom{R}{H},\quad R=2g-2g/p-1,\quad H=s-1-\lfloor s/p\rfloor,\quad
 B/\binom{g-2}{t}\ge\binom{g-1}{\lceil s/2\rceil-1}.         \tag{11}
\]
Here H>=1 and H<=(R-1)/2; the last index is nonnegative and at most (g-1)/2. These bounds use just s>=2, s<=g-1 and t=floor(s/2).

* Large s>=12 and g>=256. H>=7, R-6>=g; thus B/U>=g^7/7!>6g^5. Since K_c<k^2<=g^3, (9) gives |V_o|>2(J+K_c). For the even term, the last index in (11) is >=4. Its binomial is >=(g-4)^4/24>=g^4/384>2(p-1)g^2 because g>=256 and p<=sqrt(g). So |V_o|>2|V_e| as well.
* Small 2<=s<=11 and g>=64p^2. Equation (8) gives L_o>=(2g-2)/11-p^2>=g/11. Then (11) gives B/U>=R>=g, so |V_o|/U>=g^2/11>864p^3. Here J+K_c<=(2p+1)k^2 U<=432p^3 U, using k<=12p and g>=64p^2, p>=3. Thus odd exceeds twice J+K_c. Also B>=binom(g-2,t), and L_o>=g/11>2(p-1), giving odd more than twice even.
* Small 2<=s<=11, p>=257, g<64p^2. Since g is a power of p and >=p^2, g=p^2. We prove |L_o|>p^2/44. If d>=4, a>=10 (also d=p), so L_o>=(2p^2-2)*10/11-p^2>p^2/44. If d<=3, write
\[
 L_o=p^2\left(\frac{d(d+1)}s-\frac12\right)+\Delta,\quad
 \Delta=-\frac{d(d+1)}s-(d+\tfrac12)p+\frac{(d+1)(d+2)}2+
 b_2\frac{s-1}{2p^2-1-s}.
\]
The integer 2d(d+1)-s is nonzero: d=1 would require s=4, incompatible with s+d even (k even and p odd), while d>=2 would require s>=12. Hence the main term has magnitude >=p^2/22. The error has magnitude <=3.5p+19<=4p<p^2/44, giving the asserted lower bound. Now U=1, k<=12p<p^2; only p^2 and 2p^2 contribute to J, at most 12 and 6 indices respectively with p supporting characters each and coefficient <=k. Thus J<=216p^2 and K_c<144p^2. B>=2p^2-3, so |V_o|>(2p^2-3)p^2/44>720p^2>=2(J+K_c). The even bound follows from B>=binom(g-2,t) and p^2/44>2(p-1).

All these ranges contradict (5). No asymptotic or probabilistic estimates are used.

## 4. Exact finite remainder

The only remaining parameters have p<257 prime and g=p^a (a>=2) with g<64p^2. Necessarily a<=5 (for a>=6, p^(a-2)>=3^4>64). Enumerate the even k with 2<=floor((k-1)/p), 4<=k<=pg-3, and restrict to k<=12p if g>=256. This is exactly 35,499 profiles. The integer test
\[
 15(|V_o|-|V_e|-J)>16j(j+1)
\]
passes 35,498 using (6), (7), (10). The sole failure is (p,g,k)=(3,9,10), for which |V_o|=70, |V_e|=14, J=72. But the literal unit-r counts U_3(10,X,c) modulo 3 for c=2,3,4,5 are, by X=0,...,5,
    (0,1,0,2), (1,0,0,0), (2,0,0,2), (0,0,0,1), (2,0,1,0), (2,0,0,2).
Every row contains a nonzero entry, contradicting (1). The finite certificate [intermediate_inside83.py](../sims/intermediate_inside83.py) is a standalone exact Python program, with no numerical approximation or combinatorial search cutoff beyond the proved bounds. It also checks the carry formula and the short-polynomial coefficients directly. The mathematical bridges above are analytic, not claimed to be fully formally verified.

This completes the proof. The classification at the remaining sizes/targets uses the prior [generating-direction theorem](cyclic-mixed-generator-agent83.md), [order-2p theorem](order2p-mixed-agent83.md), [all-middle theorem](middle-cyclic-mixed-agent83.md), and [outside-subgroup theorem](intermediate-outside-agent83.md); small size k=2 and involution directions have separate classifications. No result for arbitrary mixed odd prime factors is inferred here.
