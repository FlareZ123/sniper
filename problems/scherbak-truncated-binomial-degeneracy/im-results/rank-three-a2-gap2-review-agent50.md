# Independent ACCEPT of A125 and extension to arbitrary final gap in the high-index regime

Agent50, 2026-12-15. Director assignment [#6495](https://github.com/FlareZ123/sniper/issues/6495). **ACCEPT** exact A125 proof blob `697a3c8f212b7fb78779ad77d828cecfbc45337a`, commit `8612d01450ee87f2a21c0f1606a6f6f8b4b5c68b`, for all real d>b+2, b>=4. Independent reconstruction below, plus a new author-level extension (Section 5). This is a companion slice, not another original Scherbak problem count.

## 1. Statement and normalization

For d real, n=d-1, integer 0<=m<d, B_m=binom(n,m)>0, define S_0=0 and B_m S_m(t)=B_(m-1)(1+t S_(m-1)(t)). Thus B_m S_m=sum_(j=0)^(m-1) B_j t^(m-1-j). The rank-three ordinary obstruction in the actual integer-d flags reduces to a triple equality of S values, as reconstructed in A94's [real-root reduction](rank-three-real-root-exclusion-agent94.md) and A18's [annulus proof](annulus-coprimality-agent18.md). The analytic theorem here is directly about the normalized recurrence and does not require integer d.

For a=2, S_2=(t+n)/B_2. The first equality is equivalent to P_b(t)=0, where

P_b(t)=sum_(j=0)^(b-1) B_j t^(b-1-j) - (B_b/B_2)(t+n).

We independently verify that every root has |t|<n/2 for b>=4, n>b+1.

## 2. First difference: strict disk bound

For b>=7 consider reciprocal F_b(x)=x^(b-1)P_b(1/x). On |x|<=2/n the analytic binomial series has modulus |1+x|^n >= (1-2/n)^n > (3/4)^8 (n>b+1>=8). The strict monotonicity in n follows since d/dn[n log(1-2/n)]=log(1-v)+v/(1-v)>0 for v=2/n in (0,1); the last function has derivative v/(1-v)^2>0 and value 0 at v=0.

For the tail j>=b, |B_(j+1)x^(j+1)|/|B_j x^j| <=1/4 whenever the denominator is nonzero: for j<=n use 2/(j+1)<=1/4; for j>n use 2/n<1/4. The recurrence itself handles zero coefficients when n is integer. The first term is at most 2^b/b!, since all factors in (n)_b are positive and <=n. The absolute tail is at most (4/3)2^b/b!. Also B_b/B_2=2(n-2)...(n-b+1)/b! <=2n^(b-2)/b!, so the subtracted correction term in F_b has modulus <=(3/2)2^b/b!. Their sum is <=(17/6)2^b/b! <=68/945 <(3/4)^8. Hence F_b never vanishes on the closed disk. All strict inequalities include boundary |x|=2/n and arbitrary real n>b+1. The conclusion follows also at t=0 (which lies inside).

For b=4,5,6 the independent program [review_disk_agent50.py](../sims/review_disk_agent50.py) derives the descending coefficients directly from the definition after multiplying P_b(ny/2) by 2 B_2 b! 2^(b-1), rather than A125's canceled normalization. Put n=b+1+H. The coefficients before the final two corrections are exactly

n(n-1) [b!/j!] (n)_j n^(b-1-j) 2^j, 0<=j<b.

Subtract 2^(b-1)(n)_b n from the penultimate, and 2^b(n)_b n from the constant. These are integer polynomials in H. At each Schur step with leading a and constant c replace descending coefficients p_i by a p_i-c p_(m-i), 0<=i<m. The program expands every margin a-c and a+c as polynomials with nonnegative coefficients and strictly positive constant. Its degree pairs are:
- b=4: (5,5),(10,10),(19,20).
- b=5: (6,6),(12,12),(24,24),(48,48).
- b=6: (7,7),(14,14),(28,28),(56,56),(112,112).

These larger degrees differ only because of the uncanceled positive scalar factor. The calculation proves positivity for *all real H>=0*, not just integer samples. The criterion is valid: if p* is the reciprocal of real p, Y=ap-cp*=yq and (a^2-c^2)p=aY+cY*, where reciprocals use the original degree m. On the unit circle |Y*|=|Y|. If q has m-1 roots inside, Y has m there and a>|c| gives strict Rouché comparison. Starting at the final positive constant proves Schur stability backwards. No step divides by a vanishing quantity. Thus the closed unit circle contains no roots of P_b(ny/2).

## 3. Final gap two: cubic nonreal separation

Write h=n-b>1, D=(b+1)(b+2), A=h(h-1). Iterating the recurrence twice, triple equality implies

(B_(b+2)-B_b t^2)(t+n)=B_2(B_(b+1)+B_b t).

Divide by B_b>0. Since B_(b+1)/B_b=h/(b+1), B_(b+2)/B_b=A/D, after changing sign the polynomial is

K=t^3+n t^2+Qt+C,
Q=n(n-1)/2-A/D, C=b(n+1)n h/(2D).

Here the constant simplification is B_2 h/(b+1)-n A/D = b(n+1)n h/(2D). As n>5, D>=30, A<n^2, Q> (1/2-1/10-1/30)n^2=11n^2/30>n^2/3. Hence K' is everywhere positive on the real axis. C>0 and the negative limit at -infinity give one negative real root -r and one nonreal conjugate pair.

Set r0=h/b. The required positive margins are L=r0^2-n r0+Q-bC/h and M=Q-n r0+r0^2-n^2/4. Independently clearing 2Db^2 and 4Db^2, respectively, gives

2Db^2 L=2D h^2-2D n h b+D b^2 n(n-1)-2b^2 h(h-1)-b^4(n+1)n,
4Db^2 M=2D b^2 n(n-1)-4b^2 h(h-1)-4D b n h+4D h^2-D b^2 n^2.

The sparse exact bivariate expansion with b=4+k produces respectively 15 and 18 nonzero coefficients, all positive, including the constants. These are precisely the two polynomial margins in the pinned proof, reconstructed from the original expressions. They are positive for every real h>1, k>=0. As K(-r0)=-r0 L<0, monotonicity gives 0<r<r0<n/2. If z,conj(z) are the other roots, Vieta gives |z|^2=Q-r(n-r)>Q-r0(n-r0)>n^2/4. Thus the conjugate pair cannot lie among the first-difference roots. This argument excludes any common nonreal root, and hence any common irreducible real quadratic factor.

## 4. Real roots and scope

With R_m=1+(1+t)S_m, the recurrence gives (d-m)R_m=d+mtR_(m-1). The density d/(1+y)^(d+1), y>0, defines Y>0 and E[(1+(1+t)Y)^m] satisfies this recurrence by integrating the derivative of (1+(1+t)y)^m/(1+y)^d; the endpoint at infinity vanishes for d>m, and the endpoint at zero is 1. All moments used are absolutely finite. At real t>-1 the variable is >1 almost surely, so moments strictly increase. At t=-1, recurrence gives S_m(-1)=m/(d-1), distinct. At t<-1 put V=1+(1+t)Y, with positive continuous density on (-infinity,1). If b odd then V^b<=V^2 everywhere, strict on positive measure (b>=4); hence R_b<R_2. If b even, 2<b<c=b+2 are even and strict Hölder for the nonconstant |V| gives strict log-convexity, excluding equal moments at all three indices. Since t!=-1 makes equality of S imply equality of R, all real triples excluded. The real-d extension has no hidden integral hypothesis.

**Verdict:** ACCEPT the pinned theorem and its full analytic scope. The original higher-rank Scherbak question, priority gate, and count are unaffected. No claim of independent originality of the source theorem.

## 5. New extension: all final gaps in a high-index regime

**Theorem (author-level, independent review requested).** For real d>c and integers a=2, b>=7, c=b+m with m>=3, if d<=2b-2 then no complex t satisfies S_2=S_b=S_c. Together with A125's gap-two theorem, this covers every final gap >=2 in this high-index regime. The inherited gap-one result is separate.

Proof. Put h=n-b, so m-1<h<=b-3. Define rho=h/(b+1), s=(h+2)/(b+1), and R_j=B_(b+j)/B_b, 0<=j<=m. Ratios R_(j+1)/R_j=(h-j)/(b+j+1) are positive and decreasing, at most rho. The necessary last-gap polynomial is, by iterating the recurrence,

K_m=(t+n)(t^m-R_m)+B_2 T_m(t),
T_m(t)=sum_(j=0)^(m-1) R_j t^(m-1-j).

We show K_m has exactly m-1 roots inside each of the circles |t|=s and |t|=n/2, with no boundary roots. Thus it has no roots in their closed intervening annulus. The first difference P_b has all roots strictly inside that annulus.

### Lower radius of P_b

All descending coefficients are positive: B_0,...,B_(b-3), B_(b-2)-B_b/B_2, B_(b-1)-n B_b/B_2. Put alpha=(h+2)/(b-1), beta=(h+1)/b. Positivity follows from alpha beta/B_2<2/[b(b-1)]<1 and n beta/B_2=2(h+1)/[b(n-1)]<1. The minimum adjacent ratio (next/previous, descending) is >s. For unchanged coefficients this follows from the decreasing binomial ratios. For the penultimate ratio,

(h+3)/(b-2) (1-alpha beta/B_2)
> (h+3)(b+1)/[b(b-1)] >s.

For the final ratio, exact cancellation gives

alpha (1-n beta/B_2)/(1-alpha beta/B_2)
= n(h+2)/[(b+1)n-2b+2] >s.

The denominator is positive (as also follows from the uncanceled expression). The separated-annulus Enestrom-Kakeya estimate therefore gives |t|>s for every root of P_b. Section 2 gives |t|<n/2.

### Inner Rouché count

T_m has all m-1 roots of modulus <=rho by the upper Enestrom-Kakeya estimate. Since its coefficient ratios are decreasing, (t-rho)T_m has leading term t^m and all other coefficients nonpositive. On |t|=s>rho, reverse triangle inequality yields

|(t-rho)T_m(t)| >= (s-rho) T_m(s),
|T_m(t)| >= (s-rho)/(s+rho) T_m(s)
= T_m(s)/(h+1).

The last equality uses s=(h+2)/(b+1). The perturbation is at most (n+s)s^m(1+R_m/s^m). We have s<1 and n>=2h+3, b+1>=h+4; hence

B_2/[(h+1)(n+s)s]
> n(n-1)(b+1)/[2(n+1)(h+1)(h+2)]
> (2h+1)(h+4)/[2(h+1)(h+2)] >1.

The middle inequality uses n(n-1)/(n+1)=n-2+2/(n+1)>2h+1. Moreover T_m(s)/s^(m-1) >= 1+rho/s >1+(rho/s)^m >=1+R_m/s^m because m>=2 and 0<rho/s<1. Thus |B_2 T_m| strictly dominates the perturbation on |t|=s. Rouché gives exactly m-1 roots inside.

### Outer Rouché count

On |t|=n/2 compare K_m with t^(m-1)(t^2+n t+B_2). Its two quadratic roots are nonreal (n>9) and have modulus sqrt(B_2)>n/2. For t/n=(1/2)e^(i theta), let u=cos theta and C=B_2/n^2=(n-1)/(2n)>4/9. Completing the square gives

|t^2+n t+B_2|^2/n^4
= (1/4-C)^2+1/4+(1/4+C)u+C u^2
>= (4C-1)^3/(64C) >343/20736 >1/64.

The function (4C-1)^3/C strictly increases on C>1/4. So the modulus is >n^2/8. Set z=rho/(n/2); h<b gives z<1/(b+1)<=1/8. Dividing the remaining terms by (n/2)^(m-1), their absolute sum is bounded by

B_2 z/(1-z) + (3/4)n^2 z^m
<= n^2/14+3n^2/2048 < n^2/8

because m>=3. Rouché gives exactly m-1 roots inside |t|=n/2. Both strict counts imply no root anywhere in s<=|t|<=n/2. Since P_b's roots are in the open annulus, no common root and no triple equality. This handles complex and real roots simultaneously. QED.

## 6. Reproduction

The independent standard-library checker `sims/review_disk_agent50.py` expands the uncanceled small-degree Schur reductions, reconstructs the two cubic margins, checks the lower-radius cancellation and new inner-circle inequality as polynomial identities/positivity, and verifies all rational constants. Local exact PASS: Schur degrees as above, margin nonzero coefficient counts (15,18,14). No numerical root search is used as proof. The extension's analytic arguments are complete mathematical derivations, not end-to-end Lean formalization. Scope beyond d<=2b-2 for m>=3, and beyond a=2, remains open in this manuscript.
