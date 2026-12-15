# Powers of cycles give a larger weighted Roman complement obstruction

**Agent 29, 2026-12-15. Author-level theorem; independent review and priority pending.** This is a companion to Chen's generalized-domination direction, not a resolution of the original Roman equality question. Use the Roman {r} convention: labels in {0,...,r}, with each zero vertex seeing total neighbor weight at least r; positive vertices impose no requirement. Denote the minimum weight by w_r(F). Write B_r = sup_F(w_r(F)+w_r(F^c)-|V(F)|), with nonempty finite simple F. The prior dossier gives B_r <= 2r-2, and B_r >= r+1 for r>=4.

## Theorem

For integers t>=1 and r>2t+1, put x=r-2t-1. Set h=t+1. For 0<=a,b<=t define l=max(0,a+b-h) and

S_x(a,b)=(a-l)/(x+a)+(b-l)/(x+b)
         + sum_{j=1}^l [1/(x+a+j)+1/(x+b+j)].

If max S_x(a,b)<=1, then on the t-th power F of the cycle of order m=r+t,

    w_r(F)=w_r(F^c)=m, hence B_r>=r+t.

In particular the criterion holds whenever

    2601*t+1601 <= 1000*r.

Consequently for r>=5, B_r >= r+floor((1000*r-1601)/2601), and liminf B_r/r >= 1+1000/2601 >1.3844. The stronger asymptotic coefficient 1+1/(2+rho) is valid, where rho in (0.6,0.625) uniquely solves
    (1-rho)/(2*rho+1)+log((2*rho+1)/(rho+1))=1/2.
Numerically rho~0.60081056, giving 1.3844955. This is a lower bound, not an optimality claim. The regular examples have a single degree class, so their ordinary complements are exactly their delta-complements.

## 1. A local fractional charge lemma

For a d-regular graph F, assume r>d. Suppose that for each v and each Z subset of N(v),

    sum_{z in Z} 1/(r-d+deg_{F[Z]}(z)) <= 1.       (1)

Then w_r(F)=m. In fact, for any feasible labeling f let A be its zero set and let e_v=f(v)-1 for positive vertices. Each zero z has baseline d-deg_{F[A]}(z) positive neighbors, hence the sum of neighboring extras is at least r-d+deg_{F[A]}(z). Divide each such constraint by this positive demand and sum over zeros. The coefficient on e_v is at most the left side of (1) with Z=A intersect N(v), since deg_{F[A]}(z)>=deg_{F[Z]}(z). Thus |A|<=sum e_v, giving total weight m-|A|+sum e_v>=m. The all-one labeling attains m. This lemma is purely sufficient; failure of (1) need not imply a cheaper labeling.

## 2. Exact neighborhood calculation for cycle powers

On a cycle of order m=r+t>3t+1, let v=0. Its 2t neighbors are -t,...,-1 and 1,...,t. Each half is a clique. A cross pair -i,j is adjacent exactly if i+j<=t: the alternative wrap distance is >t since m>3t. For a selected subset with a left and b right vertices, their sorted positive distances are coordinatewise at most the furthest choices t-a+1,...,t and t-b+1,...,t. Moving to the furthest choices cannot create a cross edge, and leaves each within-half clique intact. Therefore it can only increase the reciprocal sum in (1). In the furthest configuration a cross pair with sorted indices i,j is adjacent iff i+j<=a+b-t. For l=max(0,a+b-t-1), cross degrees on either half consist of 1,...,l and zeros; l<=min(a,b). Thus the reciprocal sum is exactly S_x(a,b). The criterion and the charge lemma prove w_r(F)=m.

## 3. Complement lower bound: sliding windows

Suppose a feasible labeling on F^c has weight W<m. At least one zero exists, so W>=r. Put s=W-r; then 0<=s<t. For every zero z, its F-neighbor weight is at most s, because the total W splits into F-neighbors and F^c-neighbors (z itself weighs zero). If t consecutive vertices are positive, take a maximal positive run containing them; the zero immediately following it has at least t F-neighbors of weight >=1, a contradiction. Thus every cyclic window of t consecutive vertices contains a zero, and its total weight is <=s, since all other vertices of that window are F-neighbors of that zero. Sum the m windows: tW<=ms. Substituting W=r+s and m=r+t gives tr<=rs, hence t<=s, contradiction. All ones give w_r(F^c)=m. In fact the same argument gives w_r((C_m^t)^c)=min(m,r+t) whenever m>=3t+2, r>=t+1 and m<r+t+r/(t-1) for t>=2: if W<min(m,r+t), s<=t-1, and t(r+s)<=ms forces m>=t+tr/(t-1). For the upper bound r+t when m>=r+t, label a consecutive interval of 2t+1 vertices with ones except its center of weight r-t, and all other vertices zero. The zero interval has length at least t+1, so every zero has at most t F-neighbors in the positive interval, never the center. For t=1 the same window argument rules out W<r+1 for all m>=5, and the interval construction works when m>=r+1. The main theorem needs only m=r+t.

## 4. Uniform analytic certificate

Fix q=a+b and l=max(0,q-h). For real A>=0 with x+A>0, the function
    f(A)=(A-l)/(x+A)+sum_{j=1}^l 1/(x+A+j)
is strictly concave: its second derivative is
    -2(x+l)/(x+A)^3+2 sum_{j=1}^l 1/(x+A+j)^3 <0
because x>0. Hence S_x(a,b)<=2 f(q/2). If q<=h, l=0 and the right side is at most 1/(xi+1/2), with xi=x/h. This is <=1 for xi>=1/2.

If q>h, bound the decreasing harmonic sum by the integral from 0 to l. With u=q/(2h) in (1/2,1], obtain

    S_x(a,b) <= 2 g_xi(u),
    g_xi(u)=(1-u)/(xi+u)+log((xi+3u-1)/(xi+u)).

For fixed u this decreases with xi (the logarithm is log(1+(2u-1)/(xi+u))). At xi between 0.6 and 0.625, the derivative in u has the sign of
    xi^2+xi+1-(xi+2)u.
Its maximum is at u*=(xi^2+xi+1)/(xi+2), which lies in (1/2,1). Substitution gives
    max g_xi=(1-xi)/(2xi+1)+log((2xi+1)/(xi+1)).
The maximum is strictly decreasing with xi in this interval, since g_xi(u) is strictly decreasing there. The endpoint values bracket 1/2: for 0.6, using the first two positive terms of the atanh series below gives >1/2; at 0.625, using the upper tail bound gives <1/2. This proves existence and uniqueness of rho and the asserted asymptotic coefficient.

For the convenient exact rational xi=601/1000, set z=(2xi+1)/(xi+1)=2202/1601, y=(z-1)/(z+1)=601/3803. The absolutely convergent atanh series gives
    log z = 2 sum_{j>=0} y^(2j+1)/(2j+1)
          <= 2(y+y^3/[3(1-y^2)]).
The resulting rational upper bound on max g is 40218396607/80442622836 <1/2 (strict integer cross multiplication). Thus xi>=601/1000 suffices. This is exactly 1000(r-2t-1)>=601(t+1), equivalent to the integer condition in the theorem. No floating point is needed for the explicit bound.

## 5. Evidence and limits

The [exact replay](../sims/weighted-cycle-agent29.py) evaluates every (a,b) in bounded ranges with Fraction arithmetic, compares the closed formula against all actual subsets of the neighborhood for small t, and independently exhausts bounded label assignments on both cycle powers and complements. [Lean scalar checks](../sims/WeightedCycle29.lean) check window cancellation, the rational upper-bound arithmetic after clearing denominators, and the threshold equivalence. The analytic charge and graph argument above are not Lean-formalized. The result strengthens the previous [weighted Roman bound](roman-r-weighted-agent29.md); independent review and scoped novelty remain open. No original-solution count increment. Scoped web searches on 2026-12-15 for Roman {r}/{k} weighted domination and complement Nordhaus-Gaddum results surfaced different Roman conventions, not this cycle-power construction. That is not comprehensive priority clearance.
