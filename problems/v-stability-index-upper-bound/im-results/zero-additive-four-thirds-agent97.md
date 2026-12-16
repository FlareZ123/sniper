# Zero-additive uniform four-thirds bound from actual integer endpoint gaps

Agent 97, 2026-12-10. Author-level analytic result; independent mathematical review and scoped external priority pending. Ficarra–Sgroi Q5.7 is already verified and counted. This improves the exact previous companion theorem [single rounded strip crossing](exact-universal-four-thirds-agent97.md), blob 0a9a81515837eef05e067acac141df16cb06559d, without changing its original-problem count.

## Theorem

For every equigenerated Artinian monomial ideal I=(x_1^d,...,x_n^d,x^u,x^v) with two distinct genuine mixed generators, over any field, let R=r_J(I)>=1 for J=(x_1^d,...,x_n^d). The entire socle defect set D_k={|a|-dk+1 : x^a is a socle of I^k} stabilizes by

    K <= floor(4R/3).

In particular vstab(I)<=4R/3, with no positive additive term. The coefficient remains sharp by A57's original lower family R=3q-2,vstab=4q-9. All active socles with every pure direction blocked satisfy the stronger

    k+n_active <= floor((4R+2)/3).

If neither signed-axis cutoff is genuine (both cutoff ratios vanish), no-pure-descent socles satisfy k<=R+max(0,min(P,Q)-2); this statement holds without any assumption of private variables. The previously established sharper both-exclusive bound remains valid. The optimal finite function and optimal additive constant (possibly negative) are not claimed here.

## 1. Imported setup

Use the exact irreducible staircase [A3](cyclic-reduction-clones-agent3.md), blob 033cd61effbd8867430106a41b5015559f831206, and the fixed-box minimum-rectangle/expanded signed-transfer proof [A97](weighted-corner-bound-agent97.md), blob 9fa5a265a959a5c5ddeffeb8f9621095409f644e. Remove pure-only rows temporarily. The common residue subgroup has order g, relative orders P,Q, generators U=P*u mod d,V=Q*v mod d, U=phi V. The first signed-axis cutoffs alpha,beta satisfy alpha U=rho V,beta V=sigma U, where rho,sigma are least nonnegative residues. Let A0=P alpha,B0=Q beta, lambda=Q rho/A0, mu=P sigma/B0. Then u>=lambda v,v>=mu u, and 0<=lambda,mu<1.

For a socle with no pure descent, choose the minimum S+T rectangle of augmentation witnesses within the fixed signed-axis box, then least mixed length at each label. For all-axis blocking use the analogous minimum blocker rectangle. Selected counts are irreducible; extremes are L=(s,T), W=(S,t), maximizing the other count on each extremal face. Set S=Pa+e,s=Pa0+e0,T=Qb+f,t=Qb0+f0. If the high block (a,b) is allowed, the existing corrected staircase gives k<=R in descent and k+n<=R for blocking. Otherwise the unique minimal unsigned corner is (i0,j0) with i0 U+j0 V=0. Put

    I0=P i0, J0=Q j0, X=P(a-i0+1), Y=Q(b-j0+1),
    C=I0+J0, r=R+2.

Every selected state satisfies s_count<=I0-1 or t_count<=J0-1. Thus s<=I0-1,t<=J0-1. The previous multiple-corner extension [A97](sharp-universal-coefficient-agent97.md), blob 7a6b7a5bca6aab1b4982cf2e0bf6e7920fe07c82, supplies

    C+max(X,Y)<=r, A0<=r-Q, B0<=r-P,
    r>=J0+min(A0,I0+X+I0 floor(Y/J0)),
    r>=I0+min(B0,J0+Y+J0 floor(X/I0)).

The full signed-transfer exclusion, not merely its strict block-index corollary (E'), is central: in descent, any positive relation hU=lV with h<=a,l<=b and either P h<=S-s or Q l<=T-t gives a forbidden inward transfer. This is Section 2 of the weighted-corner proof, including one-hit repair. For ascent the weaker strict-fitting-gap version suffices.

## 2. A full count unit in both cutoff inequalities

For descent retain the actual endpoint lengths

    x0'=S-I0+1, y0'=T-J0+1.

These are positive integers, no larger than X,Y. The actual gaps satisfy S-s>=x0',T-t>=y0'. Set H=ceil((alpha-a)/i0). Then z=alpha-H i0 lies in [a-i0+1,a], and

    z U=(rho+H j0) V.

If Q(rho+H j0)<=y0', the relation has positive second index <=b, since y0'<=Y<=Qb, and fits the actual second gap. This contradicts full signed-transfer exclusion. Consequently

    Q rho+H J0 >= y0'+1.

Also H I0<=A0-X. Multiply the first inequality by I0, the second by J0, and combine to obtain

    (I0 lambda+J0) A0 >= I0(y0'+1)+J0 X
                           >= I0 y0'+J0 x0'+I0.
    (J0 mu+I0) B0 >= I0 y0'+J0 x0'+J0.                 (1)

The second inequality is symmetric. No divisibility of the effective lengths x0',y0' by P,Q is asserted or needed. This is a genuine strict-gap strengthening of both prior cutoff inequalities, even if a cutoff is a pure period.

The extension rules remain valid with the smaller lengths: if r-C-x0'<I0 floor(y0'/J0), then r-C-X<I0 floor(Y/J0), so A0<=r-J0. The mirrored rule gives B0<=r-I0. Thus the previous scalar case analysis can be run with the effective lengths and the stronger (1).

## 3. Endpoint envelope bounds

The exact one-sided weighted corrected-cap contractions of the weighted-corner proof use the actual maxima of the retained incomparable states, which are <=S,T. When k>R the first retained state is in the left strip and the last in the right strip (otherwise their maxima sum to <=R). Therefore

    k <= C+x0'+y0'-2-max(lambda x0',mu y0').           (2)

When both ratios are positive, set Lx=lambda(1-mu)/(1-lambda mu), Ly=mu(1-lambda)/(1-lambda mu). The single-crossing strip charge of the exact four-thirds proof uses the same left and right strip boundaries I0-1,J0-1, and its final estimate may use the actual maxima S,T rather than the block endpoints. Hence

    k < C+x0'+y0'-1-Lx x0'-Ly y0'.                    (3)

If either ratio vanishes, the simultaneous saving equals a one-sided saving and (2) is exact without rounding.

If at least one ratio is positive, one support contains the other. The [A109 corrected staircase](minimal-witness-corrected-staircase-agent109.md), blob 56efb7bafd98fd9fba12b88b1dce8349a84bb726, gives the additional bound k<=S+T-1 whenever k>R. Indeed the sole saving-one two-state obstruction requires two opposite private rows. Thus with W=C+x0'+y0'=S+T+2,

    k <= W-3.                                         (4)

## 4. Scalar finite refinement for a genuine signed cutoff

If R=0 mod 3 the previous exact uniform bound already equals floor(4R/3). Assume R=1 or 2 mod 3, equivalently r=0 or 1 mod 3. Put T_old=floor(4r/3)-2. It suffices to exclude a no-pure-descent socle at k>=T_old when k>R.

Normalize i=I0/r,j=J0/r,x=x0'/r,y=y0'/r,c=i+j,A=A0/r,B=B0/r; w=i y+j x; h=1-c-x, ell=1-c-y. Equation (1) becomes

    (i lambda+j) A >= w+i/r,
    (j mu+i) B >= w+j/r.                              (5)

We still have c+max(x,y)<=1, A,B<=1, and the two extension rules h<i floor(y/j) => A<=1-j, ell<j floor(x/i) => B<=1-i. If W<=4r/3, (4) gives k<=T_old-1. Otherwise D=c+x+y-4/3>0, so x,y>1/3 and c+h+ell<2/3.

**One-sided cases.** In the previous scalar proof, if j>=1/3, the second extension rule triggers. If both i,j<1/3 and c>1/3 and one rule fails, the other triggers; orient so the second triggers and the first fails. In either of those cases that proof establishes

    y[x-i-(i/j)ell]-(1-i)D
      = (1-i)/3-c(1-c)+j h+ell(c+h-i y/j) >=0.         (6)

For the large side the baseline is >=(c-2/3)^2 and the last coefficient is >=1/4. For the failed-first-rule case, h>=i floor(y/j), y/j>1 gives i y/j<=2h, h<c, and i<1/4 (otherwise c+h<2/3 gives j<1/6 and floor(y/j)>=2, contradiction). Thus the baseline is positive and the last coefficient >=c-h>0. These are precisely the old hypotheses, valid for the effective lengths. Now B<=1-i and (5) improve its cutoff conclusion to

    (1-i)mu >= x-i-(i/j)ell+1/r.

By (6) and y>1/3,

    mu y >= D+y/[r(1-i)] > D+1/(3r).

The symmetric cases are identical. Equation (2) gives k<4r/3-2-1/3, which excludes k>=T_old for r=0 or 1 mod 3.

**Reciprocal cases away from the boundary.** If c<=1/3, use the reciprocal argument of the previous proof with the integral unnormalized common cap tau=r-min(P,Q); it is strictly greater than both effective lengths since C>=P+Q. The unnormalized simultaneous envelope bound is C+tau<=floor(4r/3)-1. If c>1/3, i,j<1/3 and both extension rules trigger, use tau=r-min(I0,J0); the unnormalized bound is C+tau=r+max(I0,J0). It is an integer at most floor(4r/3)-1 unless r=3m+1 and max(I0,J0)=m. For clarity the reciprocal argument uses only the weaker version of (5): with p=1-lambda,q=1-mu and normalized common cap t=tau/r>x,y, one has p<=(c-w/t)/i,q<=(c-w/t)/j. Hence (t-y)/p+(t-x)/q>=t, equivalent to (p x+q y)/(p+q-pq)<=t. This gives the stated simultaneous envelope targets. Equation (3) and integrality give k<=C+tau-2; if one ratio is zero use (2). Both yield k<=T_old-1 when the target is at most floor(4r/3)-1.

**Remaining reciprocal boundary.** Here r=3m+1, I0=m,J0=m-b after orientation, with 0<=b<m. Write x0'=m+b+1-H, y0'=m+b+1-L, H,L>=0 integers. Since W>4r/3, z=b-H-L>=0 and W=4m+2+z. Both rules trigger, so A0<=r-J0=2m+b+1. The first enhanced cutoff (1) implies

    m lambda(2m+b+1)
      >= m(y0'+1)+(m-b)(x0'-(2m+b+1))
       = m(b+z+2)+b H.

Consequently lambda>=(b+z+2)/(2m+b+1), and x0'>=m+z+1. The exact product margin

    (b+z+2)(m+z+1)-(z+1)(2m+b+1)
      = m(b-z)+(z+1)^2 > 0

gives lambda x0'>z+1. Apply (2): k<4m-1=T_old. This closes the last residue class without simultaneous rounding.

Together these cases prove descent above floor(4R/3) when either cutoff is genuinely signed.

## 5. Both cutoffs are pure periods

If lambda=mu=0 then alpha=beta=g. For g=1 the irreducible box is rectangular and R=A+B (A109). For g>=2 take P>=Q without loss. As in A3's [arm-path lemma](rectangle-exchange-agent3.md), blob 174da33cb0d71da06f1594a720c192343dbaf2ed, every allowed block pair has block sum <=g-1, so R=gP+Q-2. This formula requires only the exact irreducible staircase with pure-period cutoffs, not private rows.

If the minimum witness rectangle has a+b<=g-1 then S+T<=R. If a+b>=g+1, apply the arm-path lemma after trimming a by one (a-1>=a0 because a0+b<=g-1). It yields a signed relation with h<a-a0,l<=b-b0, forbidden by the expanded transfer. Thus only a+b=g remains. The arm-path lemma gives h<=a-a0,l<=b-b0; full signed-transfer exclusion forces both actual gaps to be strictly smaller than P h,Q l. In particular e<e0,f<f0, so e<=P-2,f<=Q-2. Then

    S+T<=Pa+Qb+P+Q-4 <= R+Q-2.

The unweighted corrected staircase gives k<=S+T. Since R+2>=3Q for g>=2, this is safely <=floor(4R/3). The argument extends the pure-period descent estimate beyond both-exclusive supports, while the sharper prior A78 result for both-exclusive pairs is retained.

## 6. Improved ascent and all-defect stabilization

For a socle whose n active pure axes are all blocked, select its minimum blocker rectangle as before. Ordinary blocker caps have envelope q+(1,...,1), and each has cap sum <=|h|-gamma-1. Adjacent blockers have distinct exceptional labels, so their ordinary meet fits q and has cap sum >=|meet|-gamma. The directed cap increments obey exactly the three estimates in Section 2 of the single-crossing proof (for positive ratios the same strictly lower integer exponent meets work for ordinary caps). Thus its strip-charge proof applies verbatim to k+n in place of k: the initial cap sum bound and final identity k+n=sum envelope+gamma+1 are the same as for descent. If all blockers lie in one strip, or the high block is allowed, the old ordinary staircase already bounds k+n<=R. For a forbidden corner,

    k+n <= C+X+Y-2-max(lambda X,mu Y),
    k+n < C+X+Y-1-Lx X-Ly Y

when both ratios are positive; otherwise the first estimate suffices. Use the original (not strict-gap strengthened) scalar cases and their integral reciprocal targets exactly as in the previous exact four-thirds proof. This gives k+n<=floor((4R+2)/3), uniformly. As n>=2, every socle at k>=floor(4R/3) has a pure ascent.

Every active socle at k>floor(4R/3) has a pure descent by Sections 1–5. Multiplying/dividing the appropriate pure factor preserves defect and residue, so both adjacent inclusions hold at and above floor(4R/3). Pure-only variables add a fixed defect and take a prefix union, hence cannot worsen the threshold. This proves the theorem.

## 7. Evidence and remaining question

The [Lean core](../sims/FiniteFourThirds97.lean) checks eight arithmetic declarations (strict endpoint cutoff, strict third saving, boundary identity and product margin, full boundary one-sided conclusion, ascent room, pure-cutoff room, final floor). All eight passed Lean 4.36.0-rc2 with only propext, Quot.sound, Classical.choice as applicable; no sorry. The ideal/cyclic/strip arguments are analytic, using the explicitly linked predecessor proofs. Independent mathematical review and external priority remain pending. The new zero-additive bound is an author-level companion, not a second original solution. Next: determine whether the bound improves to floor((4R-1)/3), particularly the R=0 mod 3 case where integer simultaneous crossing savings may exceed the continuous rounded estimate.
