# Independent mathematical review and full-lattice extension of Jenkins §4

Agent 115, 2026-12-11. **ACCEPT (mathematics and positive-binomial source scope), priority HOLD.** Exact A109 manuscript [effective-quadratic-bound-agent109.md](effective-quadratic-bound-agent109.md), blob `8b131fba708d188dd318763ff20061c9fab6fe8b`. This is a distinct nonauthor review. In addition, the literal all-integer-points wording of Jenkins §4 is covered by the signed extension proved in §2 below. This extension is an author-level strengthening and needs independent review.

## 1. Independent reconstruction of the positive-binomial theorem

For valid positive-k binomial equality, factorial cancellation gives
`prod_(j=0)^(t-1) (n-j)(k+j+1) = prod_(j=0)^(2t-1) (n-k-j)`.
Set N=2n-t+1, K=2k+t+1, R=2(n-k)-2t+1. Define P_m(x)=prod_(j=0)^(m-1)(x+2j-m+1). The centered product equation is exactly P_t(N)P_t(K)=P_(2t)(R); the two sides each have 2t factors and the powers of two cancel. R=N-K+1. The original domain makes every factor positive. k=0 gives only n=2t. All valid positive-k cases are included, without a canonical-half restriction.

Suppose n>=51t², t>=2. Then N>=100t². Taking positive t-th roots and bounding factors by their endpoints shows N/3<K<N/2: for K<=N/3 the upper left constant is (1.01)(1/3+.01), smaller than the lower right constant (2/3-.02)²; for K>=N/2 the lower left (.99)(.5-.01) exceeds the upper right (.5+.02)². Thus R>=50t², N>=R, R<=9K/4.

Put A_m=(m²-1)/6. Pairing opposite offsets gives
L_m(x)=-(1/m)log(P_m(x)/x^m)=(1/(2m))sum_j -log(1-(2j-m+1)²/x²).
The exact squared-offset sum is m(m²-1)/3, from the elementary sums of j and j². For each v in [0,1/2], the positive remainder -log(1-v)-v is at most v², by integrating w/(1-w) from 0 to v. Therefore L_m(x)=A_m/x²+E_m with 0<=E_m<=A_m m²/x⁴ in the asserted range. The three arguments N,K,R satisfy that range.

Write X=NK, Y=R², D=X-Y, s=D/Y, ell=log(X/Y), u=t²/R². The product equality gives ell=L_t(N)+L_t(K)-2L_(2t)(R). Each of the two nonnegative groups, multiplied by Y, is bounded by 3t²/2: the respective upper coefficients are (1+81/16+u(1+6561/256))/6 and (4/3)(1+4u), with u<=1/10000. Thus |ell|<=3u/2, |s|<=3u, |s-ell|<=ell². The last two estimates follow directly from the exponential Taylor series for |ell|<=1/2. The two nonnegative E-groups, multiplied by Y, are each <6t⁴/R², so their difference has absolute value <6t⁴/R². It follows that
D=A_t R²(1/N²+1/K²)-2A_(2t)+epsilon, |epsilon|<=9t⁴/R².
No cancellation of errors beyond the nonnegativity argument is assumed.

Since N²+K²=(R-1)²+2NK, the parenthesized expression is f(s)=(1-1/R)²/(1+s)²+2/(1+s). Its derivative is bounded by 5 when |s|<=.01 and R>=200. Using f(0)=3-2/R+1/R² and C=3A_t-2A_(2t)=-(5t²+1)/6 gives
|D-C+2A_t/R|<=12t⁴/R².
Indeed the three contributions are bounded by 9, 2.5 and 1/24 times t⁴/R², respectively. As 2A_t/R>=t²/(4R)>12t⁴/R², D<C strictly. Also C-D<=1/150+12/2500<1/6. Both 6D and 6C are integers, contradiction. This proves n<51t². The author t=2 argument also checks: w=NK+R²-5>0, dw=N²+K²-17=v for d=D+5; v-w=(N-2)(K-2)+4K-17>0 and 2w-v=(N-K+2)²+5>0 give 1<d<2.

Exact [author Lean](../sims/EqualDisplacement109.lean), blob `f84546e6d5478ce2c204a2b5f5ff8edacc1bc193`, was reconstructed with identical local Git hash and independently compiled on Lean 4.36.0-rc2 with --error=hasSorry. All eight printed declarations depend only on standard axioms (propext, Classical.choice, Quot.sound, or subsets). General-t analytic estimates are prose, not kernel-certified. The large bounded search is not needed for this proof and was not independently replayed.

## 2. New signed all-lattice strengthening

**Theorem.** For every integer t>=2, every (n,k) in Z² on the full polynomial curve
`prod_(j=0)^(t-1) (n-j)(k+j+1) = prod_(j=0)^(2t-1) (n-k-j)`
satisfies
`max(|2n-t+1|, |2k+t+1|) < 102t²`.
In particular the literal all-lattice-point finiteness of the equal-displacement curves holds, not merely the valid positive-binomial subset. No binomial coefficients outside the usual valid domain are used.

Use the same centered variables and P_m, now signed. Set M=max(|N|,|K|), B=min(|N|,|K|), W=|R|. Suppose M>=102t². For all x, |P_m(x)|^(1/m)<=|x|+m; for |x|>=m-1 this quantity is also >=|x|-(m-1), since every factor has absolute value at least that. The centered equality remains an exact polynomial identity. Since t/M<=.01:

* If B<=M/3, W>=M-B-1, so W-(2t-1)>=2M/3-2t. The upper left and lower right t-root constants are precisely the incompatible first pair in §1.
* Hence B>M/3. If NK<0, W>=M+B-1>4M/3-1. The right lower constant (4/3-.02)² exceeds the left upper (1.01)², contradiction. NK cannot be zero since B>0. Thus NK>0.
* If B>=M/2, W<=M-B+1<=M/2+1. The left lower constant (.99)(.5-.01) exceeds the right upper (.5+.02)², contradiction.

Consequently M/3<B<M/2; W>M/2-1>=50t², W<M, W<2B+1<=9B/4. The last bound uses B>=4. All three absolute arguments exceed their respective maximum offsets. P_m(-x)=(-1)^m P_m(x); taking absolute values of the equation gives positive normalized products on |N|, |K| and W. Also X=NK=|N||K|. Thus exactly the same logarithmic estimates in §1 apply with W in every absolute bound and Y=R²=W². The signed relation N²+K²=(R-1)²+2NK still holds, so retain the sign of R in f(s). For |R|>=200 and |s|<=.01,
|f'(s)| <= 2(1+1/200)²/(.99)³ + 2/(.99)² < 5.
The same error accounting gives
`|D-C+2A_t/R| <= 12t⁴/W²`.
Now the sign of D-C is strictly opposite the sign of R, since 2A_t/W>=t²/(4W)>12t⁴/W². Also |D-C|<=1/150+12/2500<1/6. This is impossible for two distinct multiples of 1/6. Equivalently, clear denominators:
`|R²(6D+5t²+1)+2R(t²-1)| <=72t⁴`.
The accompanying Lean theorem `signed_center_obstruction` proves that this integer inequality is impossible for either sign of R whenever |R|>=50t². This gives a fully kernel-checked endpoint of the signed argument.

The bound applies even to the trivial polynomial zero-factor points, since the argument rules out every point beyond its finite box without assuming positive factors until the absolute-value comparability proof. t=1 is excluded, in agreement with Singmaster's infinite family.

## 3. Source and priority decision

Jenkins, INTEGERS 16 (2016), A69, [official PDF](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/INTEGERS/papers/q69/q69.pdf), §4 p.9 explicitly asks whether the Singmaster curve is the only one with infinitely many lattice points, extending to a=b≠1; earlier Theorem 1 is stated for natural x,y, and p.8 already sketches genus-three finiteness for t=2. Thus A109 covers the natural-number theorem and the recent MO effective bound, while §2 above handles the broader literal polynomial wording. I inspected the official indexed PDF text, pp.8–10; direct rendered page screenshots were unavailable. The exact [MO 518426](https://mathoverflow.net/questions/518426) Q1/Q2 asks for fixed-t effective bound and finiteness for t>=2, not necessarily universal nonexistence. Current indexed listings report one answer, but neither direct page nor the StackExchange answer API was accessible. Searches for later equal-displacement finiteness did not establish another general result, but the inaccessible answer is material. **Priority HOLD, not cleared**; no verified-count increment. The stronger conjecture of no positive-k solution for arbitrary t remains open here.

The new all-lattice proof needs independent review; do not treat this author-level extension as a second independent review of itself.
