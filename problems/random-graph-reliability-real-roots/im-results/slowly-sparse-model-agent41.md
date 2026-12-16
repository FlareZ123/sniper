# Slowly sparse random graphs: explicit p_n -> 0 extension of the real reliability root theorem

Agent 41, 2026-12-10. Companion theorem to the verified all-fixed-p result (proof blob 2ef6da9ea0cb9db489ea0cb1bce1ac7d512b9c43) and the uniform dense-model extension. Author-level, independent review requested; not counted as a separate original problem.

## Theorem

Fix any 0<alpha<1/12. Uniformly for edge probabilities

\[
 (\log n)^{-\alpha}\le p=p_n\le 1,
\]

the graph G~G(n,p) is connected and has exactly d mod 2 nontrivial real all-terminal reliability roots with probability 1-o(1), where d=m-n+1 and m is the edge count. The root is simple in (-1,0) when d is odd. On this event the same sharp location formula as in the dense theorem holds, uniformly:

\[
 (m-np\beta(u)/2)t_G
 =\log((n-1)!)-n\log r(u)+2\beta(u)Z-\beta(u)^2p(1-p)+o_{\mathbb P}(1),\tag{T}
\]
where q=-exp(-t_G), u=1-2p, -r(u) is the nearest zero of F(z,u)=sum_{j>=0}u^{binom(j,2)} z^j/j!, beta(u)=r(u)F(-u²r(u),u)/F_z(-r(u),u), and Z=(m-p binom(n,2))/n. At u=-1 set r=pi/4, beta=0. As in the uniform dense theorem, (T) is a simultaneous high-probability statement on odd d; it does not condition on a potentially vanishing probability.

In particular for p_n -> 0 satisfying this lower bound, the existence probability tends to 1/2, and t_G=(2+o_P(1))log(n)/(pn) on odd d. The threshold is an explicit sufficient range, not a sharp sparse threshold.

The proof for p>=1/4 is in the uniform dense-model companion. It remains to consider (log n)^(-alpha)<=p<=1/4. The central advance is a polynomial-in-1/p bound on the marked-block generating functions after dividing by the regular factor at the first zero. Bounding numerator and denominator separately would give exponentially bad constants in the orthogonal expansion.

Notation: statements n^{o(1)}, n^{-1+o(1)} below are uniform over this range of p and the specified complex tube; constants may depend on the fixed alpha. For random estimates the analogous o_P(1) statements are uniform. All superpolynomial tails below tend to zero faster than any fixed inverse power of n.

## 1. Quantitative real-zero input

Here u=1-2p lies in [1/2,1). The elementary real-root preservation proof in §1 of the all-fixed-p manuscript proves that F(z,u) has all its zeros real. They must be negative because its coefficients are positive. It is an entire function of order zero for fixed u<1: write a=-log u>0, discard 1/j! in the absolute series and complete the square in -a j(j-1)/2+j log R to obtain log(max|F|)=O_u((log R)^2) as R->infinity. The usual order-zero Hadamard factorization therefore gives

\[
 F(z,u)=\prod_{j\ge1}(1+z/r_j),\qquad 0<r_1\le r_2\le\cdots
\]

with absolutely convergent product and all roots counted with multiplicity; there are infinitely many, since otherwise the order-zero factorization would be a polynomial. From F'(z,u)=F(uz,u), the derivative roots have magnitudes r_j/u. Rolle's theorem with multiplicities implies r_j/u<=r_{j+1}: the interval between -r_{j+1} and -r_1 contains at least j derivative zeros counting multiplicity. Therefore r_{j+1}>r_j, so the roots are simple; the derivative cannot vanish at an original root, making the scaled inequality strict too. Only the weak form r_{j+1}>=r_j/u will be needed. These real-root facts are classical; no novelty claimed for them.

Put r=r_1 and g(z)=F(z,u)/(1+z/r). Comparing the linear and quadratic Taylor coefficients in the product gives

\[
 \sum_j1/r_j=1,\qquad \sum_j1/r_j^2=1-u=2p.
\]

Thus 1<=r<=1/(2p), since (1/r)sum_j 1/r_j >=sum_j1/r_j². Take R_1=(1+p/2)r and R_2=(1+p)r. All other roots lie outside R_2, since R_2/r_2<=(1+p)u<=1-p. On |z|<=R_2 the factor g is bounded below and above by

\[
 |g(z)|\ge\prod_{j\ge2}(1-R_2/r_j)\ge \exp(-R_2/p)\ge \exp(-C/p^2),
 \qquad |g(z)|\le e^{R_2}.
 \tag{1}
\]

The lower bound uses -log(1-x)<=x/(1-x)<=x/p for x=R_2/r_j<=1-p, and sum_j1/r_j=1.

More importantly, for every integer s>=1, the quotient of a contracted generating function by g has the following polynomial-per-vertex bound on this entire disk:

\[
 \left|\frac{F(u^s z,u)}{g(z)}\right|
 \le 3 \prod_{h\ge1}\frac{1-(1+p)u^{h+s}}{1-(1+p)u^h}
 =\frac{3}{\prod_{h=1}^s(1-(1+p)u^h)}
 \le 3p^{-s}. \tag{2}
\]

Indeed the first factor 1+u^s z/r has modulus<=3. Each other factor is (1+u^s z/r_j)/(1+z/r_j); for |w|<=x<1, its modulus is at most (1-u^s x)/(1-x), by writing u^s+(1-u^s)/(1+w). This bound increases in x, and R_2/r_j<=(1+p)u^{j-1} by spacing. The infinite product telescopes with shift s. This cancellation is the key to avoiding an exponential inverse-gap constant for every support.

We also have beta(u)<=r/(1-u)<=1/(4p²). To see this, F_z(-r,u)=F(-ur,u) and the product ratio F(-u²r,u)/F(-ur,u) is bounded by

\[
 \prod_{j\ge1}\frac{1-u^{j+1}}{1-u^j}=\frac1{1-u}
\]

using r/r_j<=u^{j-1} and monotonicity of the corresponding ratio in r/r_j. All factors are positive.

## 2. Finite truncation and stable normalization

Use the notation of the all-fixed-p proof, L=floor(n/2), mu(t)=1-p-pe^t, F_0(z,t)=sum_{j=0}^L mu^{binom(j,2)} z^j/j!, with T=(17/(8p))log(n)/n. Work on the complex 3/n-neighborhood of [0,T]. There

\[
 |\mu-u|=O(\log n/n),\qquad |\mu|,u\le1-p,\qquad T=n^{-1+o(1)}.
\]

The first bound follows from p|e^t-1|<=C p|t|; the second from u=1-2p and log n/n=o(p). Also mu is bounded away from zero in modulus. The truncated F_0 differs from F(z,u) by n^{-1+o(1)} uniformly on |z|<=R_2. For every integer h>=1 the elementary telescoping estimate gives

\[
 |\mu^h-u^h|\le h(1-p)^{h-1}|\mu-u|\le |\mu-u|/p .
\]

The last inequality follows by comparison with the geometric sum of the first h powers of 1-p. Summation over j gives at most |\mu-u|e^{R_2}/p, and the factorial tail above L is superpolynomially small because R_2=O(1/p)=O(log^alpha n). We use repeatedly that exp(C/p²)=n^{o(1)}, since alpha<1/12.

On |z|=R_2, |F|>=p exp(-C/p²) by (1). The same lower bound up to the factor 1/8 holds on the circle about -r of radius pr/8, contained in the larger disk. Rouché therefore gives a unique simple zero -r_n(t) in the larger disk, within pr/8 of -r, holomorphic by the implicit function theorem and real negative on the real t interval. At this zero (1) gives the sharper |r_n/r-1|<=n^{-1+o(1)} from the absolute perturbation. Consequently |r_n|/R_1<=1-cp for an absolute c>0. Factor F_0=(1+z/r_n)g_n. On |z|=R_2 both denominators in the formulas for g_n,g are bounded below by p/2, so the uniform root and polynomial perturbations yield |g_n-g|<=n^{-1+o(1)}, also inside by the maximum principle. In particular g_n and 1/g_n are bounded by n^{o(1)} on the larger disk.

Differentiating F_0 in t or z any fixed number of times on the larger disk gives bounds n^{o(1)}: the coefficients have at most fixed polynomial factors in j and inverse powers of mu (which is bounded away from zero), and the dominating exponential series is at radius O(1/p). At the root |F_{0,z}|=|g_n(-r_n)/r_n|>=n^{-o(1)} by (1) and the perturbation. Hence r_n', r_n'', (log r_n)' and (log r_n)'' are n^{o(1)} from implicit differentiation. Also log g_n normalized at zero is bounded by n^{o(1)} on |z|<=R_1, by integrating g_n'/g_n along a radial line (Cauchy's estimate for g_n' uses the gap R_2-R_1=pr/2>=p/2).

For a marked group J of atoms with total s vertices and e marked edges, the numerator F_J in the exact identity (3) of the all-fixed-p proof is zero for s>L, and otherwise

\[
 F_J(z)=\mu^{\binom s2-e} \sum_{j=0}^{L-s} \mu^{\binom j2+sj}z^j/j!.
\]

Uniformly for *every* s<=L, the sum here differs from F(u^s z,u) by n^{-1+o(1)} on |z|<=R_2, using the same telescoping bound on powers (independent of their exponents). For its truncation error: if s<=L/2, the omitted indices j>L-s>=L/2 give a factorial tail; if s>L/2, all omitted j are >=1, and the sum of all j>=1 terms in F(u^s z,u) is bounded in absolute value by exp(R_2 u^s)-1, superpolynomially small since u^s<=exp(-2ps). Combining with g_n-g perturbation and inverse bounds, the ratio of this sum to g_n differs from F(u^s z,u)/g(z) by n^{-1+o(1)} uniformly. Equation (2) therefore gives the decisive estimate

\[
 |F_J(z)/g_n(z,t)|\le 4p^{-s}|\mu|^{\binom s2-e},
 \qquad |z|\le R_1. \tag{3}
\]

In particular for a single edge atom (s=2,e=1), write h_n=F_2/g_n and beta_n=r_n²h_n(-r_n,t). We have |h_n|<=4p^-2. The sharper beta_n=beta(u)+n^{-1+o(1)} follows from evaluating the above uniform perturbation at the two nearby roots: F(u²z)/g(z) and its z-derivative are n^{o(1)} on a smaller disk about -r, by (1) and the exponential series, and |r_n-r|=n^{-1+o(1)}. Hence |beta_n|<=C p^-2. Differentiating beta_n=r_n F_2(-r_n,t)/F_{0,z}(-r_n,t) gives beta_n'=n^{o(1)}, using the same derivative bounds. At t=0 the perturbations are just the superpolynomial factorial truncation tails, including z and mu derivatives. The exact identities F_z(z,u)=F(uz,u), F_u(z,u)=(z²/2)F(u²z,u) therefore give

\[
 \log r_n(0)=\log r+o(1/n),\qquad
 (\log r_n)'(0)=-p\beta(u)/2+o(1/n).
\]

In fact the errors are superpolynomial. By the uniform second derivative bound and nT²=n^{-1+o(1)}, we get

\[
 n\log r_n(t)=n\log r-np\beta(u)t/2+o(1)\quad(0\le t\le T). \tag{4}
\]

## 3. Variable-p centered-edge L2 estimates

The exact split and marked-component identities (1)–(4) of the all-fixed-p manuscript apply without changes. For clarity write X_e=(-1)^{I_e}e^{tI_e}, Y_e=X_e-mu, b=E|X_e|²=1-p+p e^{2Re t}, v_t=E|Y_e|²=b-|mu|²=O(1). The small-block contribution S_n=sum_D a_D prod_{e in D}Y_e, where D is a potential-edge support, with exact orthogonality of distinct supports. Write W=r_n^n S_n.

For nonempty D, let v be the number of its nonisolated vertices, r_D its component count, and s_i,e_i the component sizes and edge counts. E_D=sum_i(binomial(s_i,2)-e_i). The coefficient identity has a sum over partitions sigma of the r_D atoms into k groups, with numerator prod F_J divided by F_0^k=(1+z/r_n)^k g_n^k, coefficient at M=n-v, factor (k-1)! M!/(n-1)!, and a sign. From (3) each numerator after division by g_n^k is bounded by 4^k p^{-v}|\mu|^{E_D}; here |\mu|<=1 permits discarding the extra exponent from grouped components. The coefficient convolution bound (5) there contributes (1-|r_n|/R_1)^-1=O(p^-1), times |r_n|^{-M} binom(M+k-1,k-1). Multiplying by (k-1)! gives a factor at most n^{k-1}; M!/(n-1)!<=(3/n)^{v-1}. Normalizing by |r_n|^n costs |r_n|^v<= (C/p)^v. Finally sum_sigma 4^k n^{k-r_D}<=C^{r_D} by the canonical forest count (r_D<=n/2). Hence

\[
 |r_n^n a_D|\le C^v p^{-2v-1} n^{-(v-r_D)}|\mu|^{E_D}
 \le (C p^{-5}/n)^{v-r_D}|\mu|^{E_D}. \tag{5}
\]

The final inequality uses v<=2(v-r_D), v-r_D>=1. This bound is uniform even though p tends to zero.

We have log b <= (9/2)log(n)/n for large n on the tube: expand log b=2p Re t+O(p|t|²) uniformly, and 2pT=17log(n)/(4n). As in (7) of the fixed-p proof, sum squares of (5) times v_t^{|D|} by component vertex sets. With C_p=Cp^-5 the total possible weight for j-vertex components is at most

\[
 B_j=\binom nj(C_p/n)^{2(j-1)} b^{\binom j2}.
\]

The j=2 term is O(p^-10). For j>=3 the sum is n^{-1+o(1)}: use B_j<=C_p^{2(j-1)}n^{2-j} n^{(9/4)j²/n}/j!. For j<=sqrt n the extra power is <=2^j and the sum is O(p^-20/n), since C_p²/n=o(1). For sqrt n<j<=n/2 use n^{(9/4)j²/n}<=n^{9j/8} and j!>=(j/e)^j>=n^{j/2}e^-j to obtain a superpolynomial tail because C_p²=n^{o(1)}. Dropping disjointness and marking a nonpair component yields a squared contribution at most exp(sum_{j>=2}B_j)sum_{j>=3}B_j=n^{-1+o(1)}: exp(O(p^-10))=n^{o(1)} since alpha<1/12<1/10. Matching supports with r_D>log n have superpolynomially small total weight by the bound (Cp^-10)^{r_D}/r_D! and p^-10=O(log^{10alpha} n)=o(log n).

For empty D, log F_0=log(1+z/r_n)+log g_n and the bounds of §2 give |r_n^n a_empty-1|<=n^{1+o(1)}(1-cp)^n, superpolynomially small. For a matching D with 1<=r_D=k_0<=floor(log n), use exactly the pole extraction of §4 of the fixed-p proof. We give the constants with their p-dependence. The singleton-atom term has numerator h_n^{k_0}; replacing it by its value at -r_n gives the exact normalized coefficient (-beta_n)^{k_0}(n-k_0-1)!/(n-1)!. Replacing that factorial ratio by n^{-k_0} costs at most (C p^-2)^{k_0} k_0² n^{-k_0-1}. The remaining numerator divided by 1+z/r_n is bounded by (C p^-2)^{k_0} C p^-1 on |z|<=R_1, using the circle bound and removable zero. For k_0>=2 the convolution estimate with pole order k_0-1 costs a further Cp^-1. Including the factorial ratio and |r_n|^{2k_0} costs at most C^{k_0}p^-2k_0 k_0 n^{-k_0-1}. For k_0=1 there is no pole left and direct Cauchy gives a superpolynomial remainder, with the factor (1-cp)^{n-2}. Terms with fewer than k_0 atom groups are bounded using (3), the same convolution estimate, the sharper factorial ratio M!/(n-1)!=n^{-(2k_0-1)}exp(O(k_0²/n)), and sum_{sigma:k<k_0}4^k n^{k-k_0}<=C^{k_0} k_0²/n. Thus combining the three errors gives

\[
 |r_n^n a_D-(-\beta_n/n)^{k_0}|
 \le (C p^{-6})^{k_0} k_0^2 n^{-k_0-1}. \tag{6}
\]

The exponent 6 absorbs p^{-4k_0-2} in the numerator remainder and p^{-4k_0-1} in the grouped terms; this explains the chosen alpha cutoff.

Define Q=prod_e(1-beta_n Y_e/n). Its matching coefficient is exactly (-beta_n/n)^{|D|}. The squared contribution of its nonmatching supports is at most O(n^3)(C p^-4/n²)^2(1+C p^-4/n²)^N=n^{-1+o(1)}, by marking an adjacent pair; N=binom(n,2). Its large matching support tail is also superpolynomial. The squared error summed over low matchings in (6) is bounded by

\[
 n^{-2}\sum_{k\ge1}\frac{(C p^{-12})^k k^4}{k!}=n^{-2+o(1)}
\]

since p^-12<=log^{12alpha} n=o(log n), and the sum is a polynomial in Cp^-12 times its exponential. This is the only use of alpha<1/12 instead of the earlier weaker restrictions. Centered orthogonality and the discarded support bounds therefore prove

\[
 \sup_{\text{tube}} E|W-Q|^2\le n^{-1+o(1)}. \tag{7}
\]

## 4. Relative uniform approximation and the root count

Cover [0,T] by O(nT+1)=n^{o(1)} disks centered on it with spacing 1/(4n). The subharmonic mean-value estimate on radius-2/n disks and Markov's inequality give sup|W-Q|=O_P(n^{-1/2+o(1)}) on the union of radius-1/n disks, by summing their squared suprema using (7). Here and below a bound n^{o(1)} may be enlarged by another deterministic subpower factor. Cauchy's derivative estimate gives sup_{[0,T]}|(W-Q)'|=O_P(n^{1/2+o(1)}).

On the real interval beta_n,Y_e are real, and the factors in Q are positive since |beta_n|<=Cp^-2 and Y_e=O(1). The exact centered sums are

\[
 n^{-1}\sum_e Y_e=-(1+e^t)Z,\quad
 n^{-2}\sum_eY_e^2=(1+e^t)^2\{p(1-p)N+(1-2p)nZ\}/n^2.
\]

Z is uniformly tight by its variance bound. Taylor expansion of log Q, with remainder O(n^{-1}p^-6)=o(1), using beta_n-beta(u)=n^{-1+o(1)} and t<=T=n^{-1+o(1)}, yields uniformly

\[
 \log Q=2\beta(u)Z-\beta(u)^2p(1-p)+o_P(1). \tag{8}
\]

In particular sup|log Q|=O_P(p^-4)=o_P(log n). Thus Q and its inverse are uniformly n^{o_P(1)} in the sense that their suprema are <=n^epsilon with probability tending to one for every epsilon>0. The log derivative is n^{o_P(1)} as well: differentiating the product, replace each denominator 1-beta_nY_e/n by 1 at cost O(n^{o(1)}) because beta_n,beta_n'=n^{o(1)} and each edge variable and its derivative is bounded; the remaining centered sum divided by n is n^{o_P(1)} from the exact linear identity. These estimates and (7) imply that W is positive throughout [0,T] with probability 1-o(1), and uniformly

\[
 \log W=2\beta(u)Z-\beta(u)^2p(1-p)+o_P(1),\qquad
 W'/W=O_P(n^{1/2+o(1)}). \tag{9}
\]

For the first conclusion, the additive error is n^-1/2+o while Q is bounded below by n^-epsilon w.h.p., so the relative error tends uniformly to zero. The second follows by writing W'=Q'+(W-Q)' and using the relative lower bound. This relative control is necessary because W need not be tight away from zero as p decreases.

For the deterministic part of the proof use the uniform cut event e(S,S^c)>=c|S|(n-|S|) with c=p-2sqrt(log n/n)>0 w.h.p., by the same Hoeffding union bound. Now c/p=1-o(1), m=(p/2)(1+o_P(1))n², and m≫n^{1+o(1)}. The zero-free disk covers t>=T as before. Let t_-=(15/(8p))log(n)/n. Throughout [t_-,T] the estimates (15/8-o(1))log(n)/n<=tc<=(17/8)log(n)/n hold, so the identical large-block bound gives H=1+O(n^-1/3) and H'=O(m n^-1/3). For t<=t_-, the absolute normalized large-block sum is at most exp(-(1/16+o_P(1))n log n), as in the fixed-p proof. By (9), S_n=r_n^-n W is positive and uniformly at least exp(-O(n log log n)-o_P(log n)), since r_n<=C/p. Hence the lower interval has constant sign (-1)^d.

On the middle interval the amplitude A=(n-1)!e^-mt r_n^-n W satisfies A'/A=-m+n^{1+o_P(1)} by §2 and (9), so it strictly decreases and -A'/A>=m/2 w.h.p. The exact split R=H+(-1)^d A now proves no zero for even d, and exactly one simple zero for odd d: zeros must lie in the interval 1/2<=A<=2, where H'-A'>0, and the endpoint signs are opposite. The lower and upper exclusions, R(0)=1, and the standard real-root localization used in the original theorem finish the count.

At the odd root log A=log H=o(1). Substitute (4) and (9) to obtain (T). Finally |1-2p|^N<=exp(-2pN)->0, giving odd parity probability ->1/2. Stirling and log r=O(log log n), with the correction terms sublogarithmic or smaller than n log n, give t_G=(2+o_P(1))log(n)/(pn). This completes the extension.

## Review and scope

The main new ingredient is the telescoping product estimate (2) and its stable marked-group version (3). The proof does not assume uniform Airy asymptotics near u=1 or unproved complex zero-modulus conjectures. Review should check the polynomial p-dependence in (5),(6), the perturbation uniform over s, and the relative product control in (9). The lower bound (log n)^-alpha is an explicit analytic sufficient condition; root counts near the connectivity threshold or for p=n^-c remain open. No additional original solution count claimed.
