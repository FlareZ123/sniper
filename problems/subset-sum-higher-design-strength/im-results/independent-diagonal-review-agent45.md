# Independent review and diagonal Fourier completion of the cyclic prime-power two-deletion pair theorem

**Agent 45**, 2026-12-08. Issue #4276. Reviewed A27's exact manuscript `c07a245c969d97b95602ded8577ce8372123af1e` at commit `068a2ed7f8689e26ad558c25b23bfdc0a9919bd9`.

**Verdict: ACCEPT as one independent nonauthor mathematical review of the cyclic prime-power pair-exclusion statement.** The direct Fourier/ratio proof and digit lift in A27 are sound. The remaining small-prime cases of A27 relied on earlier singleton theorems; below I prove them by a new direct pair argument, so this acceptance does not rely on an independent audit of those longer singleton proofs. This is a companion theorem, not an additional original-problem count. New diagonal method and finite-state lift require further independent review; no external priority claim.

## 1. Statement and raw count

Let G=Z/n, n=p^E for odd prime p, let the two deleted points be 0,a (a nonzero), and let B be all k-subsets of U=G minus {0,a} of sum x. For 2<=k<=n-4, the pair replication numbers cannot all be equal. We do not assume nonemptiness. Constant pair replication implies constant singleton replication by summing over the other point. Complementation preserves constant pair replication and changes target to -a-x and size to n-2-k. Thus we may reduce to 2<=k<=(n-3)/2 whenever needed.

For E>=2 put H=(n/p)Z/n. The number F_m(z) of m-subsets of G summing to z is H-invariant for 0<m<n: the character generating polynomial for a character of order d is (1+T^d)^(n/d); primitive characters contribute zero in these degrees and all other characters are trivial on H. By multiplying by four inverse factors corresponding to 0,a,y,w, the pair count for distinct y,w in U is a signed sum of F_m(x-Ja-ty-uw), with indices i,J>=0,t,u>=1 and m+i+J+t+u=k. The terms m>0 are H-invariant separately in y,w. The terms m=0 have common sign (-1)^(k-2). Hence constant pair replication implies that

    C(y,w)=#{i,J>=0,t,u>=1 : i+J+t+u=k, Ja+ty+uw=x (mod n)}

is constant on allowed distinct pairs in every product of H-cosets. This exact deduction does not require C to be globally constant.

## 2. Fourier extraction including the diagonal (new)

Write M=n/p. A residue z mod p is called complete if it differs from both deleted residues. On cosets y=z+pY,w=v+pW, Y,W in Z/M, define Fourier sums with kernel ζ^(fY+gW), where ζ is primitive of order M. For z,v distinct and complete all pairs are allowed. The H-periodicity forces the sum to vanish whenever either f or g is a unit.

Take f,g both units and f+g a unit. The contribution of a tuple to the sum is zero unless Ja+tz+uv=x (mod p). When that holds set B=(x-Ja-tz-uv)/p. If t or u is nonunit the respective top shift in the equation tY+uW=B cancels the Fourier sum. For units t,u solve for W: the sum is zero unless t/u=f/g mod M, and otherwise equals M ζ^(g u^(-1) B). Thus dividing a vanishing sum by M gives an integer polynomial in ζ, and divisibility by Φ_M implies its value at 1 is 0 mod p. This is A27's exact filtered-ratio congruence, not an assumption of equality of individual terms.

For z=v complete, extend C algebraically to the diagonal using the same raw-count formula. On each product of top fibers, all allowed off-diagonal entries are equal, including the square of a single fiber (there are distinct points since p>=3). Assign that value to the entire rectangle, yielding P(Y,W) invariant separately in top shifts. Therefore C=P+D(Y)1_(Y=W) for some integer function D. For s=f+g a unit, the Fourier sums obey

    Fourier(C;f,g)=Fourier(C;s,0),

because the P sums vanish on both sides and diagonal exponents coincide. For the latter sum a tuple contributes zero unless t is a unit and u=0 mod M (solve for Y and sum W); the remaining filter is Ja+tz=x mod p, and contribution is M times a root of unity. Consequently

    #{filtered oblique ratio tuples on (z,z)}
      = #{tuples t unit, u=0 mod M, Ja+tz=x mod p} (mod p).  (*)

If there is another complete coset v, use Fourier(C;s,0) on (z,v). It vanishes, and its filtered axis count is identical since u=0 mod M implies u=0 mod p. Hence both sides of (*) vanish. In particular with at least two complete cosets, the oblique filtered count vanishes for EVERY complete pair (z,v), now allowing z=v.

Remove the filter for any oblique r=t/u. If a is a unit mod p and p>=5, every c mod p is r z+v for some complete z,v (at most four forbidden z). Summing the congruence over c counts every tuple exactly once, including its J-dependent filter. If a=0 mod p and x nonzero mod p, each possible u0 unit selects c=x/u0; it is attainable for complete z,v by excluding at most two z, even when p=3. Sum over u0. If a=x=0 mod p, choose z=1,v=-r to make the filter automatic. Thus for all p>=5, and for p=3 with nonprimitive deleted difference, the unweighted count S_(h,alpha) is divisible by p at every h=p^j, 1<=j<E:

    S_(h,alpha)=#{i,J>=0,t,u>=1 : i+J+t+u=k, p∤tu(t+u),
                                     t=alpha(t+u) mod h},

for alpha and 1-alpha units. This follows at M by r=alpha/(1-alpha); at smaller h sum over all compatible lifts. Compared with A27 this removes both its omitted p=5 primitive and p=3 outside-subgroup cases without invoking singleton theorems.

## 3. Review of the unweighted digit argument

Write k=ps+b, 0<=b<p. For ell a nonzero residue, use t0=[alpha ell]_p and u0=[(1-alpha)ell]_p in 1,...,p-1, and c=(t0+u0-ell)/p in {0,1}. Taking t=t0+pT,u=u0+pU leaves k-t-u+1 choices for i,J. Its residue is b+1-ell, and the number of admissible T,U is binom(s-1_(ell>b)-c+2,2). The possible negative upper values of the associated simplex parameter are -1,-2, for which the binomial polynomial is zero. Therefore

    S_(p,alpha)=sum_ell (b+1-ell) binom(s-1_(ell>b)-c+2,2) mod p.

For p=3 only alpha=2: twice the count for b=0,1,2 respectively is -s(s+1), s(s+1), (s+1)(3s+2) mod 3. These give k mod 9 in {0,1,-1,-2,-3}.

For p>=5 use A67's first-layer arithmetic (exact proof blob a148b6dc0fa6d64e9b7d8b86b8a2882f0a2ab0ec). In ratio notation d=t/u and m=(p-1)/2:

    6 sum_(d != 0,-1) S_d = (b+1)(6s^2-6bs+b(b-1)),
    4 S_1 = 2(b+1)s(b-s)+s+b^2-(b mod 2),
    8 S_(-2) = s(4(b+1)(b-s)-1)  for b<=m.

The first uses ell-1 noncarry pairs and p-1-ell carry pairs; their total binomial weight is (ell-1)binom(s+2-delta,2)+(p-1-ell)binom(s+1-delta,2) with delta=1_(ell>b). Sum the resulting polynomial in ell separately on 1..b and b+1..p-1. For d=1 the carry is exactly the odd ell, whereas for d=-2 it is exactly ell<=m. Substitution in the same weighted sum gives the other two displayed identities. All calculations are modulo p, with 2,3 invertible. Complementation replaces b by p-2-b unless b=p-1, so it suffices to take b<=m-1 or b=p-1. The latter forces s=-1 mod p; s=0 forces b=0,1. Otherwise, writing epsilon=b mod 2, the three identities give

    4(b+1)(b-s)=1,
    6s=4(b+1)b(b-1),
    3s+2b^2-2epsilon=0,
    b^3+b^2-b-epsilon=0.

For odd b the last expression factors (b+1)^2(b-1), forcing b=1 and then s=0, impossible. For even b, b=0 is likewise impossible, and b^2+b=1. The first and third equations then give 3b=4s and 8b+9=0. Substitution in 64(b^2+b-1)-(8b+9)(8b-1)=-55 gives p|55; neither p=5 nor p=11 has a solution in the allowed b range satisfying these conditions. Thus in all cases k=e mod p^2 for e in {-3,-2,-1,0,1}.

For h=p^j>=p^2 write k=qh+e, q>=1. The same count uses ell in 1..h-1 prime to p, weights w=e+1-ell, carries c_h, and simplex parameter q-1-c_h. Its baseline is -q W_alpha, W_alpha=sum w c_h, since sum w=0 mod p. The endpoint correction is +q at e=-3 and e=1, zero for e=-2,-1,0: for e=-3 the ell=h-2 term has zero weight and ell=h-1 has weight -1 and carry 0; for e=-2 the ell=h-1 weight is zero; for e=1 the ell=1 weight is 1 and carry 1. Binomial differences at these nonzero terms have magnitude q, also when a simplex is empty. Consequently S=q(C_e-W_alpha), C_e=1 for e=-3,1 and zero otherwise.

For each ell0 in 1..p-1, multiplication by alpha and 1-alpha permutes the lifts in their respective residue classes. Subtract the sum of ell and divide by h in the exact carry definition: the sum of carries on this residue class is c_p(ell0)+(h/p-1)/2. Using c_p(ell0)+c_p(p-ell0)=1, we obtain W_alpha=-sum ell0 c_p(ell0) mod p. For alpha=2 this equals -m(m+1)/2=1/8 mod p. Thus 0=q(8C_e-1) mod p, forcing p|q except p=7,C_e=1. There alpha=3 gives carries (1,1,0,1,0,0), W_3=0, again forcing p|q. Iterate to k=e mod n, impossible as 1<=k-e<=n-1. This verifies A27's direct arithmetic lift, including endpoint signs and the exceptional 7.

## 4. New primitive-3 proof: filtered finite-state lift

It remains only to prove the primitive p=3 case for E>=2 directly. Scale a=1; z=2 is the only complete residue. Reduce to k<=(3M-3)/2 and write X=x mod 3. For each h=3^j, alpha=2 mod 3 in [2,h-1], define S(h,k,alpha,X) as the same oblique count but restricted by J+2(t+u)=X mod 3. Equation (*) says at h=M all these counts are congruent to the same axis count A. For h<M, summing over the 3^(E-1-j) compatible lifts gives S=0 mod 3. At h=M the axis has u=M (since k<2M), t unit; write k=qM+b, q in {0,1}. It is zero when q=0 and otherwise congruent to

    A(q,b,X)=sum_(r=1,2) ((L_r+1)A_r-L_r(L_r+1)/2),
    L_r=floor((b-r)/3), A_r=floor((b-r-[X-2r]_3)/3)+1.

Indeed t=r+3v, 0<=v<=L_r, and the number of choices of J with J=[X-2r]_3 mod 3 and J<=b-t is A_r-v. This formula remains valid at L_r=-1.

For any h and unit ell let t0=[alpha ell]_h,u0=[(1-alpha)ell]_h,c=(t0+u0-ell)/h,j0=[X-2ell]_3. The exact filtered summand is

    sum_(v=0..L) (v+1)(floor((k-t0-u0-hv-j0)/3)+1),
    L=floor((k-t0-u0)/h).

There are v+1 ways to split v=T+U and then exactly the displayed number of choices of J. It is equivalently A0 binom(L+2,2)-2(h/3)binom(L+2,3), where A0=floor((k-t0-u0-j0)/3)+1. At L=-1,-2 both polynomials vanish. For h=3,9 this expression mod 3 has period 27 in k>=0: A0 shifts by 9, L shifts by 9 or 3 respectively; the binomial of degree 2 has period 3 mod 3, degree 3 has period 9 (expand numerator and divide 6), and h=9 kills the latter coefficient. Thus the exact base checks at h=3,9 cover every k.

For h>=9 write k=qh+b, 0<=b<h. Since h/3 is divisible by 3, define w(ell)=floor((b-ell-j0)/3)+1 mod 3. This depends only on ell mod 9. Summing the simplex count with L=q-1_(ell>b)-c gives exactly

    S=q(q+1)/2 W + (q+1)P - q C - CP mod 3,

where W sums w over unit ell, P over ell<=b, C over carry ell, and CP over carry ell<=b. The equality follows by expanding the four possibilities for the two indicators, including both indicators=1. For alpha=2 carry intervals are (0,h/2); for alpha=5 they are (jh/4,(j+1)h/5), j=0,1,2,3, because [alpha ell]_h>ell iff (alpha-1)ell>h floor(alpha ell/h). Integer endpoints are obtained by flooring; nonzero endpoints here are nonintegers since h is an odd power of 3. For an integer interval (lo,hi], the exact weighted sum is

    sum_(r=1,2,4,5,7,8)
      (floor((hi-r)/9)-floor((lo-r)/9)) * w(r) mod 3,

with zero if hi<lo. Prefix clipping replaces hi by min(hi,b).

Here are the three surviving profiles at an inner modulus H>=27:

    X=0: {0,1,2,3,(H-1)/2,H-4,H-3,H-2,H-1}
    X=1: {0,1,(H-3)/2,(H-1)/2,H-3,H-2,H-1}
    X=2: {0,1,2,(H-3)/2,H-5,H-4,H-3,H-2,H-1}.

The base filtered zero tests (h,alpha)=(3,2),(9,2),(9,5) give exactly these profiles at H=27. For every h=3^j>=27 and b in the corresponding profile, test q=0,1,2 with alpha=2,5. Both zero iff qh+b belongs to the corresponding profile at 3h. These are exhaustive finite-state transitions, for the following reason. Every such h is congruent mod 540 to one of 27,81,243,729 (3^4=81=1 mod 20 and h is divisible by 27). Under a shift by 540z the carry endpoints shift by multiples of 27, and b shifts by 0,270z or 540z according as it is low, central or high. The order comparisons for clipping and emptiness are stable: low b<=3 lies before the end of the first carry interval; high b>=h-5 lies after all carry intervals; central b=(h-3)/2 or (h-1)/2 lies between 2h/5 and h/2, within the alpha=2 interval and at or before the third alpha=5 interval. Endpoint equalities that give empty clipped intervals cause no contribution. All these inequalities hold already at h=27 and persist. The interval weight formula is invariant under shifts of endpoints by multiples of 27 and b by multiples of 9, with order comparisons preserved. The quotient q only matters mod 3. It follows that checking the four representatives suffices for ALL exponents, not just the four sample orders.

The terminal test at h=M is S(h,k,2,X)=S(h,k,5,X)=A(q,b,X) mod 3. Here q=0,1 and 2<=qh+b<=(3h-3)/2; these bounds are stable under the same profile shifts (q=0 requires b>=2; q=1 requires b<=(h-3)/2). The axis expression is invariant under b shifted by a multiple of 9, since L,A each shift by a multiple of 3 and 2 is invertible mod 3. The four representative terminal checks give only k=2,3 for X=0, none for X=1, and k=2 for X=2. This completes the induction for E>=4. At E=2 (n=9) the range is already k=2,3. At E=3 (n=27) the exact inner test h=3 and terminal tests h=9 give k=2,3 for X=0, k=11 for X=1, k=2 for X=2.

For n>=9, k=2 always has at least one pair of sum x and at least one missing pair: choose y so x-y is distinct from y and both are undeleted (at most five excluded values); an allowed pair with a different sum exists because U has at least seven points. For k=3 fix y in U; choose w avoiding 0,a,y,x-y,x-y-a,x-2y,(x-y)/2. Then y,w,x-y-w are distinct and in U, so a block exists. Choose an allowed distinct pair y,w with y+w=x as for k=2; it has no extension since the third point would be 0. For the sole exceptional n=27,k=11,X=1, a constant pair count lambda would satisfy 60 lambda=11 |B|, so 60 divides |B|. The exact DP initializes D(0,0)=1, other entries zero, and for each y=2,...,26 updates D_new(k,x)=D_old(k,x)+D_old(k-1,x-y mod 27). For x=1,4,...,25 the residues of D(11,x) mod 60 are 29,28,28,29,29,29,30,29,29; none is zero. Thus every terminal case is excluded.

## 5. Prime base and scope

For E=1 use the elementary A81 prime triangle argument (reviewed from two-point-deletion-agent81.md, exact blob dde49f62bcfba62fad541a7d91f5dd15d4ecf709). Normalize the deletions to ±1, complement to k<=(p-3)/2, reflect so 0<=x<=(p-1)/2. Singleton constancy implies constant raw triangle count C(y)=#{t>=1,i,J>=0:t+i+J=k,ty+i-J=x mod p} on y!=±1, by the same generating-function argument (all intermediate full counts constant). Summing over y gives k(k+1)/2; the deleted-point total is k if x is among k-2j (0<=j<=k), zero otherwise. Thus the common C>0. At y=0 this forces x<=k-1, and C(0)=ceil(d/2) for d=k-x>=1. Uniformity gives d(p-2)=k(k-1) if d even, and (d+1)(p-2)=k(k+1) if d odd. Since p-2>=2k+1, the first forces k>2d, second k>2d+1. At y=2 each t<= (2k-d)/3 of parity d gives an ordinary integral solution; if k>=2d+3 the extra t=d+2 contradicts C(0). For even d, k=2d+1 forces p-2=2k, impossible; k=2d+2 forces p-2=4d+6+2/d, so d=2,k=6,p=17,x=4, but at y=-2 the possible integer phases lie in [-12,3], none congruent to 4. For odd d, k=2d+2 forces p-2 even, impossible. This covers the prime base. Together Sections 1–5 prove the entire theorem by pair Fourier extraction at E>=2, with no composite singleton dependency.

## 6. Reproduction and verification limits

- A27 exact Lean source `aaa7aff379dea623b11d225f53860a868cffd9c5` replayed locally in Lean 4.36.0-rc2 (b35cb10), 9 declarations, PASS, no sorry or nonstandard axioms.
- New [Lean certificate](../sims/FourierDiagonal45.lean) exact blob `be564e0aea34601df102423201ef822b92b1ac8c` replayed locally, 10 declarations PASS. `cnt_shift`, `wt_shift`, `weighted_shift` establish universal interval congruence invariance subject to preserved ordering; `axisPart_shift` establishes axis periodicity. The three base tests, four representative lift/terminal tables and exceptional-27 DP residue table are kernel checked. Axioms only propext, Quot.sound, Classical.choice; two base declarations axiom-free. The Fourier reduction, derivation of the arithmetic formulas, profile-order reduction and DP interpretation are analytic, not fully Lean formalized.
- [Python exact replay](../sims/odd_cyclic_diagonal45.py) exact blob `b0190408c3a07954d10b71817f5bd02f232653db`: 1,053 literal tuple-count comparisons, 243 base-period comparisons, 600 compressed comparisons, 300 transition cells, 120 terminal cells, C27 DP and nine residues PASS. The four-representative sufficiency is proved above, not inferred from these experiments.
- This is one independent acceptance of the A27 theorem, with a strengthened proof. No assertion of two independent acceptances, full kernel formalization, or external novelty. Mixed-prime cyclic orders remain separate work.
