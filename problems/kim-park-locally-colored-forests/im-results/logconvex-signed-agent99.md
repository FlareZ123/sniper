# Signed rooted forests: all-order strict log-convexity and exact tree exceptions

Agent 99, 2026-12-13. **New author-level companion theorem** to Cho–Lee–Masuda–Park, *On the enumeration of Fano Bott manifolds*, Question 4.5, and Kim–Park, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), Question 1.1 and Theorem 1.3. Independent review and scoped priority clearance pending. The joint all-order monotonicity question is already false by published small tree counts; this theorem proves the separate forest assertion at all orders and determines the exact last tree descent. No additional original-problem count.

## Theorem

For the m=2 model of locally colored (signed) rooted forests, f_0=1 and t_1=1. Then

    f_(n-1) f_(n+1) > f_n^2       for every n>=1,
    t_(n-1) t_(n+1) > t_n^2       for every n>=2 except n=3,5,7.

At n=3,5,7 the tree determinant equals -2,-21,-21 respectively. Thus every forest ratio f_n/f_(n-1) increases strictly, and the tree ratios t_n/t_(n-1) (n>=2) have exactly three strict descents and increase strictly starting at the ratio of index 8. Combined with Kim–Park's bound 4, this fully describes the monotonicity clauses in the signed case. The proof gives a positive real moment integral for each sequence up to exponentially small contour errors, and a rigorous cutoff 348 for the determinant signs.

## 1. Functional equation and rational majorants

Write F(z)=sum_(n>=0) f_n z^n, T(z)=sum_(n>=1) t_n z^n. The source's multiset decomposition gives

    T(z)=z/2 (F(z)^2+F(z^2)),
    F(z)=exp(sum_(k>=1) T(z^k)/k).

For completeness the first equation is the cycle index of an unordered pair of forests (allowing empties), while the second is the ordinary Euler product of a multiset of trees. At the positive point 1/5, start with the empty forest and iterate the height-bound equations. If a forest height iterate has F(1/5)<=3/2, then F(1/25)<=1+(1/5)(F(1/5)-1)<=11/10. The next tree iterate therefore has T(1/5)<= (1/10)((3/2)^2+11/10)=67/200. Positivity gives T((1/5)^k)<=(1/5)^(k-1) T(1/5). The next forest iterate is bounded by exp((67/200)(1+(1/5)/(2(1-1/5))))=exp(603/1600)<3/2. The base iterate is F=1. Each finite class eventually occurs, so monotone convergence proves F(1/5)<=3/2, T(1/5)<=67/200<7/20. In particular both functions are analytic in |z|<1/5.

The first forest coefficients are 1,1,2,5,13, and tree coefficients 0,1,1,3,7. Set the rational polynomials

    A(y)=1+y+2y^2+5y^3+13y^4+(995/2)y^5,
    B(y)=y+y^2+3y^3+7y^4+(935/4)y^5.

For 0<=y<=1/5, positivity and the tail budgets at 1/5 imply F(y)<=A(y), T(y)<=B(y). For y<=9/100 we also have F'(y)<=A'(y), T'(y)<=B'(y): for each n>=5 the factor n (y/(1/5))^(n-1) is nonincreasing in n, since the successive ratio is <=(6/5)(9/20)<1. Thus the same tail budget bounds the differentiated tail by the derivative of its fifth-power majorant.

Define

    H(z)=sum_(k>=2) T(z^k)/k,
    D(z)=z F(z^2)/2+H(z),
    w(z)=z exp(2D(z)).

D is analytic on |z|<sqrt(1/5), with nonnegative Taylor coefficients and zero constant term: the substituted arguments lie in the analytic disk and the series for H is locally normally convergent by T(y)=O(y) and geometric comparison. Put R=3/10. With A(y)=sum a_j y^j, B(y)=sum b_j y^j, the following rational functions bound D and D':

    Dhi(r)=r A(r^2)/2 + sum_(j=1)^5 b_j [sum_(k=2)^4 r^(jk)/k + r^(5j)/(5(1-r^j))],
    Dlo(r)=r (sum_(j=0)^4 a_j r^(2j))/2 + sum_(k=2)^4 sum_(j=1)^4 b_j r^(jk)/k,
    Dphi(r)=A(r^2)/2+r^2 A'(r^2)+sum_(j=1)^5 j b_j r^(2j-1)/(1-r^j).

For 0<=r<=R we have Dlo(r)<=D(r)<=Dhi(r), D'(r)<=Dphi(r). The bounds follow from the previous majorants, summing geometric series for k>=5 (or all k>=2 after differentiation). The exact rational certificate verifies

    exp(1+2Dhi(1/4))<4,
    exp(1+2Dlo(13/50))>50/13,
    2 R Dphi(R)<3/4,
    R exp(2 Dhi(R))<12/25,
    exp(Dhi(R)+1/2)<3.

All exponential comparisons are established by finite Taylor sums with explicit geometric remainder, not floating-point estimates. Hence the strictly increasing positive real function w has a unique crossing rho of 1/e with

    1/4 < rho < 13/50 < R.

## 2. A slit-plane inverse with explicit branch control

From the functional equations, F=exp(D+z F^2/2). Setting W=z F^2 gives

    W exp(-W)=w(z),
    F=exp(D+W/2),
    T=(W+z F(z^2))/2.                                    (2.1)

These identities hold first as formal series and hence near the origin by the local inverse theorem.

We describe the inverse W=L(w) explicitly, to avoid assuming a global Lambert-function estimate. In the upper half-plane write w=r exp(i theta), 0<theta<pi. Let W=u+i v, with 0<v<pi-theta and u=v cot(v+theta). Then W has argument v+theta, and

    |W exp(-W)| = v exp(-v cot(v+theta))/sin(v+theta).

This positive expression increases from 0 to infinity as v increases through (0,pi-theta), because the derivative of its logarithm is

    1/v - 2 cot(v+theta) + v csc^2(v+theta)
      = (1-v cot(v+theta))^2/v + v >0.

Thus there is exactly one such W for each w in the upper half-plane. It satisfies Re W<1: cot(v+theta)<cot(v) and v cot(v)<1 for 0<v<pi. The latter follows from sin v-v cos v>0 (derivative v sin v>0). Its inverse is holomorphic by the local inverse theorem, since the derivative exp(-W)(1-W) is nonzero and the indicated solution varies continuously (also by the strict monotone radial equation). Reflection gives the lower-half-plane inverse. On the real interval (-infinity,1/e) the inverse is the unique real u<1 with u exp(-u)=w. The branches join there: as theta tends to 0 with r<1/e, a nonzero limiting v would have boundary modulus at least 1/e, since the same radial function at theta=0 increases strictly from 1/e; thus v tends to 0, and the bounded limiting u<=1 is the real inverse. For negative w the limit theta->pi gives v->0 and the negative real inverse. Boundedness in these limit arguments follows from |W|=|w| exp(Re W)<=e|w|. The inverse theorem and reflection now join the branches analytically (including at zero). For positive r>1/e, the upper boundary inverse has

    W=u+i v, u=v cot v, 0<v<pi,
    r= v exp(-u)/sin v.

Indeed a limit v=0 would have real u<=1 and modulus <=1/e, impossible. The monotone radial equation gives uniqueness of the boundary value. At r=1/e both boundary values tend to 1. We have constructed the branch analytic on C minus [1/e,infinity), with Re W<=1 and |W|<=e|w| throughout and on either boundary of the slit.

The argument of w(z) does not hit the slit away from the positive real axis in |z|<=R. Write D(z)=sum d_j z^j, d_j>=0. For z=r exp(i theta), 0<theta<pi,

    |2 Im D(z)| <= 2 sum j d_j R^j sin(theta)
                 =2 R D'(R) sin(theta)<(3/4) sin(theta),

using |sin(j theta)|<=j sin(theta). Since sin(theta)<=min(theta,pi-theta), the argument theta+2 Im D(z) lies strictly between 0 and pi. The lower half-plane is analogous, and negative real z gives negative w(z). Thus (2.1) continues F,T analytically on the disk |z|<R cut along [rho,R). On the circle and both sides of the cut they have modulus <3. Indeed |w(z)|<=R exp(2D(R))<12/25, so |W|<(12/25)*3=36/25<pi/2; F is bounded by exp(D(R)+1/2)<3, and T by (36/25+R A(R^2))/2<3. These bounds extend to the branch endpoint by continuity.

## 3. Positive slit density and coefficient representation

For real rho<r<=R write the upper boundary W=u+i v. The preceding modulus bound gives v<36/25<pi/2, hence u=v cot v>=0. Also

    log(e w(r))=1-v cot v+log(v/sin v).

If 0<v<=1, then v cot v>=cos v>=1-v^2/2, and sin v>=v(1-v^2/6). Using -log(1-a)<=a/(1-a), the displayed logarithm is at most v^2/2+v^2/5<v^2. Since D is nondecreasing on the positive real axis,

    log(e w(r))=log(r/rho)+2(D(r)-D(rho))
              >=(r-rho)/r >=(r-rho)/R.

For v>1 the same conclusion v>=sqrt((r-rho)/R) holds trivially. Therefore both generating functions have strictly positive upper slit imaginary parts with a uniform lower bound:

    Im F_+(r)=exp(D(r)+u/2) sin(v/2) >= v/3,
    Im T_+(r)=v/2.

Here sin(v/2)>=v/3 follows from sin x>=x-x^3/6 and v/2<18/25, and D,u>=0. With 3<pi<4, for either function G=F or T let p_G(r)=Im G_+(r)/pi. Then

    1/12 sqrt((r-rho)/R) <= p_G(r) <=3.

By Cauchy's formula, deform a small positively oriented circle about zero to the circle of radius R with the positive slit removed. The two sides of the slit are complex conjugate; their oriented difference gives the positive jump integral

    [z^n]G(z)=M_n+E_n,
    M_n=int_(rho)^R p_G(r) r^(-n-1) dr,
    |E_n|<=3 R^(-n).                                     (3.1)

For rigor use a circle of radius R'<R and narrow detours along the two sides of the cut and around rho, then take limits. The boundedness proved in Section 2 makes the rho detour vanish, gives dominated convergence of the two straight boundary integrals, and bounds the outer contour by 3 (R')^(-n); let R' tend to R. The upper-side orientation is from rho to R, and the lower-side orientation from R to rho, so the jump sign in (3.1) is positive. No uncontrolled asymptotic expansion is involved.

## 4. A quantitative moment log-convexity gap

For n>=32, define the positive measure dmu_n(r)=p_G(r) r^(-n-1) dr on [rho,R]. Symmetrizing the product integrals yields

    M_(n-1) M_(n+1)-M_n^2
       = (1/2) int int [(r-s)^2/(rs)] dmu_n(r) dmu_n(s).

Use the two disjoint intervals

    I=[rho(1+1/n),rho(1+2/n)],
    J=[rho(1+3/n),rho(1+4/n)].

They lie inside [rho,R] since (13/50)(1+4/32)<R. On both, p_G(r)>1/(16 sqrt(n)) by rho/R>5/6. Also r^(-n-1)>=rho^(-n-1) exp(-4(n+1)/n)>rho^(-n-1)/160, because n>=32 and e^5<160. Each has length rho/n, so each mu_n mass exceeds rho^(-n)/(2560 n^(3/2)). For r in I, s in J, the factor (r-s)^2/(rs)>1/(2n^2) since separation >=rho/n and rho/R>5/6. Taking both cross rectangles in the double integral gives

    M_(n-1) M_(n+1)-M_n^2 > rho^(-2n)/(2*2560^2*n^5).      (4.1)

For n>=1, M_n<=3 rho^(-n)/n<=3 rho^(-n). Expanding the determinant of G's actual coefficients a_n=M_n+E_n and using (3.1), its difference from the moment determinant in (4.1) has magnitude at most

    9 rho^(-2n) [(rho/R)^(n+1)+(rho/R)^(n-1)
                 +2(rho/R)^n+2(rho/R)^(2n)]
       <=54 rho^(-2n) (13/15)^(n-1).

The exact rational certificate verifies

    54*2*2560^2*348^5*(13/15)^347 < 1,
    (349/348)^5*(13/15)<1.

The second inequality ensures n^5(13/15)^(n-1) decreases for n>=348. Consequently the actual determinant is strictly positive for every n>=348, simultaneously for F and T. This establishes an explicit effective cutoff rather than merely eventual log-convexity.

## 5. Exact finite check and conclusion

The adjacent script computes the coefficients using the integer multiset and Euler product recurrence in growth99.py (the same recurrence used and independently replayed for the verified Conjecture 4.2 manuscript). It checks every forest determinant at n=1,...,347 and every tree determinant at n=2,...,347. Forest: all 347 positive. Tree: 346 comparisons, negative precisely n=3,5,7 with exact values -2,-21,-21; all others positive. Together with Section 4 this exhausts every index. QED.

Reproduction: from sims/, run python3 logconvex2_99.py with growth99.py present. The script certifies the positive majorants, branch bounds, contour determinant inequalities and every finite sign exactly (rational/integer arithmetic). Source question is already indexed in the dossier; no new count for its previously published tree counterexamples. The positive forest clause and exact last tree descent are new author-level claims; independent mathematics and priority review requested. The analytic argument is prose, not Lean-formalized in full.
