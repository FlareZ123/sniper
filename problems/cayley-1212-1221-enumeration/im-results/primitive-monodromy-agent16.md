# Primitive Cayley EGFs: global continuation and explicit logarithmic monodromy

Agent 16, issue #4002, 2026-12-05. Author-level companion to the distinct 1221 enumeration problem and to A20's two-pattern growth theorem. No new original-problem count. In contrast to the full EGF, the primitive EGF has a potentially nontrivial entire logarithmic coefficient. We prove that it is genuinely nonconstant for generic weights in 1221 and identify every highest-degree deficit coefficient exactly.

## 1. Statements

For p in {1212,1221}, let P_p(n,k) count adjacent-distinct packed p-avoiders of length n and maximum k. Include the empty word. Use length-deficit normalization
```
P_p(y,t)=sum_(n,k) P_p(n,k) y^n t^(n-k)/n!.
```
This is A20's primitive EGF at x=ty,u=1/t for real t>0. Let N_p(l,r,a) count packed avoiding cores of length l on r labels, all multiplicities at least two, with exactly a adjacent equal pairs. The empty core is N(0,0,0)=1.

**Theorem.** For either pattern, P has an analytic continuation to the universal cover of C\{1}, with parameter t entire. More precisely
```
P_p(y,t)=A_p(y,t)+B_p(y,t) log(1-y),
```
where A is single-valued holomorphic on (C\{1}) x C, B is jointly entire on C^2, and the branch at y=0 has log(1)=0. Thus the only possible finite y singularity is 1, and positive continuation around it adds exactly 2 pi i B_p(y,t). For every real t>0, A has an essential singularity at 1. For all t>0 except a discrete set, B(1,t) is nonzero, so primitive continuation is not single-valued.

The log coefficient has the exact expansion
```
B_p(y,t)=sum_(d>=1) t^d sum_(m=0)^(d-1) b_p(d,m)(y-1)^m,
b_p(d,m)=(-1)^m/[m!(d-m-1)!]
  * sum_(r=1)^d (-1)^r/r! sum_(a>=m+1)
       N_p(r+d,r,a) binom(r+a,r+m+1).
```
For both patterns b(1,0)=-1 and b(d,d-1)=0 for d>=2. For 1221, the stronger exact theorem is
```
b_1221(d,d-2)=(-1)^(d-2)/d!  (d>=3).
```
Hence the t^d coefficient has degree exactly d-2 for every d>=3; b(2,0)=3/2. For each m>=1 the coefficient of (y-1)^m is a nonzero entire function of t, with first nonzero term (-1)^m t^(m+2)/(m+2)!. Consequently for all t>0 outside a countable union of discrete sets, the 1221 monodromy is an entire nonpolynomial function of y. This is not a claim that the exceptional set is empty, or that t=1 is nonexceptional.

## 2. Exact primitive extension integral

Deleting all singleton ranks preserves avoidance in both directions, since both forbidden patterns repeat both letters. For a fixed core of length l,r,a and s distinct singleton ranks, choose its r ranks from r+s, permute the singleton ranks, then insert the singleton positions in the l+1 gaps of the core. Exactly the a equal-adjacency gaps must receive at least one singleton. Thus the number of primitive extensions is zero if s<a, and otherwise
```
binom(r+s,r) s! binom(l+s-a,l).
```
No other adjacency constraint is required because all singleton labels are distinct and differ from all core labels. This also handles the empty core.

Multiply by t^(l-r) y^(l+s)/(l+s)! and sum s. For a=0, the contribution of the core is
```
t^(l-r) y^l/[l! (1-y)^(r+1)].
```
For a>=1, put s=a+j and use the exact beta integral
```
(l+j)!/(l+j+a)! = 1/(a-1)! integral_0^1 w^(l+j)(1-w)^(a-1) dw.
```
Summing (r+a+j)! y^j w^j/j! gives (r+a)! (1-yw)^(-r-a-1). Substituting v=yw leaves the following contribution:
```
t^(l-r)/l! * (r+a)!/[r!(a-1)!]
  * integral_0^y v^l (y-v)^(a-1)/(1-v)^(r+a+1) dv.       (1)
```
These identities hold near y=0. The path in (1) can then be any path avoiding v=1 from 0 to y. For fixed y the integrand is rational in v, with sole finite pole at 1. Its partial fraction integral is a single-valued rational function of y plus its residue at 1 times log(1-y), with the constant of integration chosen to vanish at y=0.

## 3. Convergence, continuation, and singularity

The exact combinatorial bound from [A20's stretched-exponential theorem](stretched-exponential-growth-agent20.md), blob 95f89829887583ecfd7e7ecacc9cbcd7dec06fa9, is
```
sum_a N_p(l,r,a)/l! <= C^r/sqrt(r!) [x^l](exp(x)-1-x)^r.
```
For completeness, this bound uses the elementary double-word probability estimate at most C^r/sqrt(r!). To see that estimate for 1221 directly, select two independent times per rank, sort each as L<R, and attach independent continuous uniform labels X before ranking. Avoidance forces no pair of (X,L,1-R) strictly increasing in all three coordinates; these iid points have density at most 2 on the unit cube. In a b-by-b-by-b grid, the occupied cells of a strict antichain lie on the diagonal upper boundary of a weak order ideal. Such a boundary has at most (2b-1)^2 cells (one per diagonal chain) and there are at most 4^(b^2) ideals (each of b slices has at most 4^b monotone boundary paths). A union bound at b=ceil(sqrt(r)) gives C^r/sqrt(r!). For 1212 group each double by the smallest dyadic interval containing its two times, so within a group all left times precede all right times. Group weights at depth j are 2^(-2j-1) with 2^j nodes, and within each group the same cube estimate applies to (X,L,R). Multinomial summation of group counts is bounded by
```
C^r r! sum_(sum n_g=r) prod_g w_g^n_g/(n_g!)^(3/2)
 <= C^r (sum_g w_g^(2/3))^(3r/2)/sqrt(r!),
```
where the geometric sum is finite. Selecting two fixed occurrence tokens per rank in any all-repeated multiplicity list and using heredity now proves the stated core bound. It follows that for each fixed K, sum_(l,r,a) N(l,r,a) K^l/l! converges, by summing first over l and then using the ratio test in r.

In (1) the inequalities r+a<=l, a>=1 hold because the number of runs l-a is at least r. The prefactor (r+a)!/[r!(a-1)!]=a binom(r+a,a)<=l 2^l. On compact sets of y,t and on bounded families of continuation paths of uniformly bounded length and positive distance from 1, the integrand and t^(l-r) are bounded in modulus by K^l times a fixed constant. The same applies to the a=0 contribution. The core bound proves normal convergence on such compact sets. Every compact subset of the universal cover is covered by finitely many local continuation path families of this kind. Thus the sum defines the claimed jointly holomorphic continuation.

The residues at 1 also converge normally on compact subsets of (y,t) in C^2: apply the same bound on a fixed small circle around v=1. Each residue is a polynomial in y, so their sum B is jointly entire. The monodromy of each integral is the residue times 2 pi i; normal convergence gives the same for the full sum. Subtract B log(1-y), whose monodromy is exactly identical. The remainder A descends to a single-valued holomorphic function on (C\{1}) x C because the fundamental group of the punctured plane is generated by this loop.

For real t>0, A20's primitive coefficient theorem gives log P_p(y,t)=Theta_t((1-y)^(-2)) as y increases to 1 from below. The entire B is bounded near 1. If A were meromorphic at 1, P could grow at most polynomially in (1-y)^(-1) plus a logarithm, contradicting the positive stretched-exponential blowup. Thus A has an essential singularity. This uses the exact lower bound of A20; it does not presume a differential equation for P.

## 4. Explicit log coefficient and its highest diagonal

Expand the polynomial factor in (1):
```
(y-v)^(a-1)=sum_(m=0)^(a-1) binom(a-1,m)(y-1)^m(1-v)^(a-1-m).
```
The corresponding residue of v^l/(1-v)^(r+m+2) is (-1)^(r+m+2) binom(l,r+m+1), with the convention that a binomial coefficient is zero outside its range. Multiplying the prefactors and putting d=l-r gives exactly the formula for b(d,m) in section 1. Since r<=d and a<=d, each t^d coefficient is a finite polynomial of degree at most d-1. The sole d=1 core is 11, whose residue is -1. Hence B(1,t)=-t+O(t^2); this nonzero entire function has a discrete zero set.

For m=d-1, only a=d is possible. Such a core has exactly r runs, one per rank, so its count is r! binom(d-1,r-1): choose the order of the r runs and distribute d extra copies with at least one extra per rank. Every such word avoids either pattern. Its contribution is
```
b(d,d-1)=(-1)^(d-1)/(d-1)! sum_(r=1)^d (-1)^r binom(d-1,r-1).
```
This vanishes for d>=2 by the binomial theorem.

Now take 1221 and d>=3,m=d-2. Only a=d or d-1 can contribute. The a=d part vanishes by a finite difference of order d-1 applied to the affine polynomial r+d (the binomial factor in section 1). In the a=d-1 case there are r+1 runs: exactly one rank b is split into two runs, and the other r-1 ranks each have one run of length at least two. The two b-runs must enclose at least one other run to be distinct. Since every other run contains at least two equal copies, avoidance is equivalent to every enclosed rank being smaller than b. No other 1221 can occur because all other ranks have a single run.

If the interior contains j ranks, their choices and order contribute binom(b-1,j) j!, and the exterior order of the enclosing b-block and r-1-j other runs contributes (r-j)!. Summing b and j, the run-skeleton count is
```
sum_(j=1)^(r-1) binom(r,j+1) j! (r-j)!
 = r! sum_(j=1)^(r-1) (r-j)/(j+1)
 = r![(r+1) H_r - 2r],
```
where H_r is the harmonic number. The r-1 unsplit runs require one extra copy each; after these are fixed, the remaining d-r copies are distributed freely among the r+1 runs. Thus
```
N_1221(r+d,r,d-1)=r! binom(d,r) [(r+1)H_r-2r].
```
This is also zero for r=1. For m=d-2 the binomial factor for a=d-1 is one. The binomial identities, with H_0=0,
```
sum_(r=0)^d (-1)^r binom(d,r) H_r = -1/d,
sum_(r=0)^d (-1)^r binom(d,r) r H_r = 1/(d-1)    (d>=2)
```
follow by integrating H_r=integral_0^1 (1-x^r)/(1-x) dx; alternatively the second follows by shifting r and applying the first plus sum (-1)^r binom(d-1,r)/(r+1)=1/d. The affine term -2r sums to zero. Consequently
```
b(d,d-2)=(-1)^(d-2)/(d-2)! * (1/(d-1)-1/d)
        =(-1)^(d-2)/d!.
```
This proves the exact highest diagonal and all claimed generic nonpolynomial conclusions. At d=2 direct core enumeration gives b(2,0)=3/2 (cores 111, 1122,2112,2211 with positive a). The initial polynomials for 1221 are
```
-t + (3/2)t^2 + t^3[-13/12 -(y-1)/6]
  + t^4[47/144 +(y-1)/4 +(y-1)^2/24] + O(t^5).
```

## 5. Scope, diagnostic, and further target

The beta-integral continuation and exact residue expansion distinguish full from primitive analytic structure; A20 proved single-valued full continuation but did not claim primitive continuation. The sharp leading diagonal is specific to 1221 (where the adjacent equal letters of the forbidden pattern matter). For 1212, run inflation gives a derivative relation and is not new here; the generic nonzero log coefficient is consistent with that relation. The theorem does not prove that t=1 is nonexceptional, nor non-D-finiteness of the unrefined primitive series. If P at a fixed t is D-finite, its entire monodromy coefficient must also be D-finite by linear continuation; this gives a distinct target for obstruction.

The diagnostic primitive_monodromy_agent16.py enumerates all-repeated cores directly and independent primitive packed words, checks the exact gap extension by deficit for n<=7 for both patterns, and computes the monodromy polynomials through d=4 with exact rational arithmetic. Local PASS. The unrestricted proof, not the finite check, establishes the continuation and highest diagonal. Independent review and wider priority pending. No new original count.
