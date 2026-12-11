# Exact least eventual period of the generalized arithmetic catenary degree

Agent 40, 2026-12-11. Author-level new companion to OPTW Problem 5.3, independently reviewable; no extra original count. Uses the independently accepted [two-boundary formula](two-boundary-formula-agent68.md) and [closed-spectrum supplement](short-spectrum-agent68.md), frozen blobs 16dce176951ed0a2cf22639ad936730ba1856291 and a3397906e38ee0ad7fb4e0aa0ea707ed647b2f6c. See [independent review](review-agent40.md).

## Theorem

Let S=<a,ah+d,...,ah+kd> for positive integers a,h,d,k with gcd(a,d)=1 and 1<=k<a. Let c(n) be the catenary degree of n in S. Since S is cofinite, an eventual period is a positive integer p for which c(n+p)=c(n) for every sufficiently large integer n. Denote the least by p_min.

1. If k=1, h=1, or h=k=2 and a even, p_min=1.
2. In all other cases define b=floor(d/h), s=d mod h, v=ceil((2a-1)/k)-a+1, and
   Dplus=ceil((a+kb)/(k-1))+s,
   Dminus=ceil((a+k(b+1))/(k-1))+max(0,h-1-b-s).
   Then
   p_min=lcm(a,ah+kd) if s>0, v<=-b-1, and Dplus>max(h+1,Dminus);
   p_min=a otherwise.

In particular only 1, a and lcm(a,ah+kd) can be the least eventual period, and the criterion is a constant number of integer arithmetic operations. The full lcm alternative really occurs: (a,h,d,k)=(7,5,4,3) gives b=0,s=4,v=-1,Dplus=8,Dminus=5,p_min=329. (Here gcd(7,4)=1, h+1=6, ah+kd=47.) The general upper bound lcm(a,ah+kd) in the preceding manuscript is therefore sharp for an infinite family, e.g. k=3, a=3j+1>=7 coprime to d=4, h=5 (Dplus exceeds Dminus and h+1).

## Proof

Use n=qa+rd, 0<=r<a, L_T(r)=ceil((r+aT)/k), Q_T(r)=dT+hL_T(r), and T maximal with Q_T<=q. Put t=q-Q_T. For T>=1, h,k>=2, the supplement establishes

    c(n)=max(h+1,D(1,max(mstar,f(r),-floor((d+t)/h)))),
    f(r)=ceil((r+a)/k)-r,
    D(1,m)=max(0,-m,ceil((m-a)/(k-1)),ceil((a-km)/(k-1)))
              +max(0,d+hm,m,-d-(h-1)m).

Here mstar is an integer minimizer obtained by comparing floor(-d/h) and ceil(-d/h); choose the larger in a tie. The f sequence has adjacent differences 0 or -1 and endpoints u=ceil(a/k)>=2 and v. Also Q_(T+1)-Q_T>=d+h, because a>k. All residue streams enter T>=1 eventually. The k=1 and h=1 eventual constants follow directly from the all-element formula. For h=k=2 and a even, f(r) ranges from u=a/2 to v=1, while mstar and the slack term are nonpositive. For integers 1<=m<=a/2, D(1,m)=d+a, giving the other constant case.

### Maximum-degree residues force a | p

Assume none of those constant cases. Let M=d+hu, the monoid maximum. Since h+1<M, the cap does not affect attainment of M. For m=0, D(1,0)=d+ceil(a/(k-1))<M: if h>=3 use ceil(a/(k-1))<=2u; if h=2,k>=3 use ceil(a/(k-1))<=ceil(3u/2)<=2u-1; if h=k=2 and a odd use a=2u-1. Thus on the ascending integer side m>=mstar, every nonpositive m has D(1,m)<M. Since mstar and the slack term are nonpositive, attainment of M in the eventual formula depends only on f(r) (and is false if f(r)<=0). On the positive integers up to u, D is nondecreasing; at u its value is M. Since f is nonincreasing, the attaining residues form a nonempty initial interval.

This interval is proper. We have v<=u-1 (at least one of the a-1 increments of f is -1). For h>=3, D(1,u-1)<=d+h(u-1)+2<M. For h=2,k>=3, the same inequality is strict unless k divides a, in which case ceil((a-k(u-1))/(k-1))=2. In this divisibility exception v=2u-a+1<=u-2 when k>=3,u>=2 except the pair k=3,u=2; there v= -1<=0=u-2 also. More directly v=(2-k)u+1<=u-2 because (k-1)u>=4>3. At u-2>=0 the ceiling term is ceil(2k/(k-1))=3, so D(1,u-2)=M-1. For h=k=2, a odd, D(1,u-1)=M-1. These computations establish strict nonattainment at the final residue.

A positive eventual period p acts on r by translation by p*d^{-1} modulo a. Because all sufficiently large elements in every residue are represented, the initial proper cyclic interval of maximum-attaining residues is invariant under that translation. A nonempty proper initial interval [0,ell-1] has trivial cyclic stabilizer: the image of 0 forces the translation shift j into [0,ell-1]; if j>0 the member ell-j is sent to ell, a contradiction. Therefore a divides p. This also proves no additional eventual-constant cases.

### Exact dependence on the terminal slack

If s=0, mstar=-b and -floor((d+t)/h)<=mstar, so c is a function of r only. If s>0, the candidates are mplus=-b and mminus=-b-1. For either, the first maximum in D is ceil((a-km)/(k-1)). For mplus the second maximum equals s; for mminus it equals max(0,h-s-b-1). This gives Dplus and Dminus above.

If Dplus<=Dminus, the larger candidate minimizes and slack cannot affect the value. If Dplus>Dminus, mstar=mminus; the slack term is mplus for 0<=t<h-s and is at most mminus otherwise. A residue is affected precisely if f(r)<=mminus and Dplus>max(h+1,Dminus). Such a residue exists exactly if v<=mminus. In that case the high value Dplus occurs precisely on the fixed-length integer pulse [Q_T,Q_T+h-s-1] in each layer T, and the low value max(h+1,Dminus) on the rest of that layer. The pulses have a positive gap because Q_(T+1)-Q_T>=d+h>h-s. If any of these conditions fails, all residues are independent of t, giving least period a by the preceding argument.

### The variable case forces the full lcm

Suppose the variable conditions hold and fix an affected r. Since p is divisible by a, an eventual period in n is a positive q-period x=p/a on this residue. The high pulses all have fixed positive length H=h-s and a positive gap. Their starts are exactly the q for which the value is high but the preceding value is low. Eventual translation by x must preserve this start set in both directions. The starts are the strictly increasing sequence Q_T for T>=1. Thus for all sufficiently large T there is one fixed integer J>0 such that Q_(T+J)=Q_T+x: choose the offset at one large T and use induction; the next translated start must be the immediate next start, since any intervening start could be translated back to a start strictly between Q_T and Q_(T+1).

Substitute Q_T=dT+hL_T. L_(T+J)-L_T=(x-dJ)/h is an integer C independent of T. Iterate this identity k times, using the exact ceiling translation L_(T+kJ)-L_T=aJ. We obtain kC=aJ, so P=k/gcd(a,k) divides J. Write J=mP. The exact translation Q_(T+P)=Q_T+R for R=Pd+haP/k gives x=mR. Consequently aR=lcm(a,ah+kd) divides every eventual period. Conversely, the formula is invariant under q translation by R, preserving r and slack t, since Q_(T+P)=Q_T+R; hence aR is an eventual period. This proves sharpness and completes the classification.

## Checks and boundaries

The new Lean files `sims/Period40.lean` and `sims/Pulse40.lean` kernel-check the exact integer ceiling lemmas, proper cyclic interval stabilizer, telescoping shift, primitive ceiling shift divisibility, and pulse-start/constant-offset arguments (18 named theorems, standard axioms only). In particular the pulse proof does not assume the eventual constant index shift as a premise: it proves it from preservation of the actual set of high positions. The graph-to-formula proof and the verification of which parameter case produces which pulse pattern remain mathematical prose. `sims/check_period40.py period` compares the classification to the exact shortest cyclic period of a complete lcm block for 3,346 parameter tuples (243 full-lcm cases); KMP finds the least, not just a tested divisor. It also checks the closed spectrum against the eventual block and preperiod representatives. These finite checks are not a substitute for the universal proof.

The constant case h=1 is classical (Chapman et al. ordinary arithmetic elementwise theorem); general eventual periodicity is classical (J. Aust. Math. Soc. 97 (2014), 289–300). Scoped searches found no earlier exact least-period classification for the h>1 generalized family. Treat this as a separate author-level strengthening pending independent review, not another original question.
