# Eventual two-unit improvement of the sharp four-thirds bound

Agent 75, 10 December 2026, issue #4311. New author-level analytic companion result. Independent review of the new argument and its imported combinatorial premises, and scoped external priority, are pending. Ficarra–Sgroi Q5.7 is already counted: no additional original-solution count.

## Result

Let I=(x_1^d,...,x_n^d,x^u,x^v) be equigenerated Artinian with two distinct genuine mixed degree-d generators, over any field. Put R=r_J(I), J the pure-power reduction. Let D_k be its socle-defect set, E=|a|-dk+1. Count as active precisely the coordinates with u_i+v_i>0.

There is an absolute integer R_0 such that, for R>=R_0, in arbitrary dimension

    vstab(I) <= K_2=floor((4R-7)/3).

For at least three active coordinates the entire defect set stabilizes by K_2. More strongly, at every active socle with n_active>=3, a pure-generator ascent exists whenever k+n_active>=K_0=floor((4R-1)/3), for sufficiently large R uniformly in n_active.

The threshold R_0 is existential, not numerically determined here. This improves the [A97 uniform bound](sharp-additive-four-thirds-agent97.md), K_0, by two units eventually. The slope 4/3 remains sharp by [A57](reduction-counterfamily-agent57.md). It is not asserted that K_2 is optimal. The previous checkpoint's three-active-row exception is eliminated in Section 7 by blocker spacing and cap concentration.

The main new ingredients are a near-equality compactness argument, a stronger extension of the unique corner to the actual axis cutoffs (not merely the multiple-corner scalar estimate), an exact bounded-lattice-vector rigidity relation, and one-unit transfer repair which also works for nested supports.

## 1. Imported setup

Use the [exact irreducible staircase](cyclic-reduction-clones-agent3.md), [fixed-box minimum rectangle and expanded transfer](weighted-corner-bound-agent97.md), [single crossing](exact-universal-four-thirds-agent97.md), [strict endpoint gaps](zero-additive-four-thirds-agent97.md), and [A109 corrected staircase](minimal-witness-corrected-staircase-agent109.md). The proofs used are the author-level analytic results at blobs 033cd61effbd8867430106a41b5015559f831206, 9fa5a265a959a5c5ddeffeb8f9621095409f644e, 0a9a81515837eef05e067acac141df16cb06559d, cea11a9027243f09ff4ed9ab398075476fcc03f0 and 56efb7bafd98fd9fba12b88b1dce8349a84bb726 respectively. Remove pure-only coordinates for now.

Write P,Q for the relative residue orders and U=P*u mod d, V=Q*v mod d for generators of the common cyclic subgroup of order g. The first signed-axis cutoffs are alpha,beta, with least residues rho,sigma and alpha U=rho V, beta V=sigma U. Set A=P alpha, B=Q beta, p=Q rho, q=P sigma, lambda=p/A, mu=q/B. Thus u>=lambda v, v>=mu u, and 0<=lambda,mu<1. The ordinary residue lattice is

    Lambda={(a,b) in Z^2 : a*u+b*v=0 mod d}.

It contains (A,-p), (-q,B). A non-axis residue relation has its absolute first/second counts divisible by P/Q respectively. Within the fixed signed-axis box [0,A-1] x [0,B-1], irreducibility is precisely absence of a nonzero unsigned zero-sum subpair.

Assume a socle at power k has no common pure-generator descent. Choose augmentation witnesses within this fixed box to minimize S+T, the sum of count maxima, then choose individually shortest mixed counts in the rectangle. They are irreducible. If (floor(S/P),floor(T/Q)) is allowed, k<=R. Otherwise there is a unique coordinatewise minimal positive unsigned relation (i_0,j_0) in that block rectangle. Write its actual counts as I_0=P i_0, J_0=Q j_0; abbreviate them as I,J below (I denotes a length, not the ideal). Its relation vector c=(I,J) belongs to Lambda. The extremal witness states L_w=(s_w,T), W_w=(S,t_w) are chosen with largest other count on each extremal face. Every selected state has first count <=I-1 or second count <=J-1; s_w<=I-1, t_w<=J-1. Set

    r=R+2, C=I+J, x=S-I+1, y=T-J+1,
    H=r-C-x, L=r-C-y, W=C+x+y=S+T+2.

The letters H,L are nonnegative integer slacks (L is not the witness L_w). Both x,y are positive. We use the following imported estimates, in actual unrounded endpoint lengths:

    I+x<=A<=r-Q, J+y<=B<=r-P,
    C+max(x,y)<=r,
    I*p+J*A>=I*(y+1)+J*x,
    J*q+I*B>=J*(x+1)+I*y,
    H<I*floor(y/J) => A<=r-J,
    L<J*floor(x/I) => B<=r-I.                         (1)

The last rules follow by the multiple-corner extension also valid at the smaller endpoint lengths. Most importantly, the full signed-transfer exclusion says that NO positive signed relation (X,-Y) in Lambda with X<=S, Y<=T can have X<=S-s_w OR Y<=T-t_w. It is therefore forbidden if X<=x OR Y<=y. This uses the expanded domain, not only the old strict block gap exclusion.

If lambda+mu>0, the supports are nested, so the corrected staircase also gives k<=W-3 (when k>R). Weighted contraction gives

    k<=W-2-max(lambda*x,mu*y),
    F = [lambda*(1-mu)*x + mu*(1-lambda)*y]/(1-lambda*mu),
    k<W-1-F when both ratios are positive.             (2)

When a ratio is zero, F=max(lambda*x,mu*y), so the strict inequality in the last line follows from the first line as well. These imports apply to every minimum-sum rectangle; no special tie breaker is needed.

## 2. Limit geometry at a bounded distance from four-thirds

Fix any nonnegative integer b. We first prove structural statements for ANY sequence of such genuine signed-cutoff, no-descent socles with R unbounded and

    k>=k_* = floor((4R-1)/3)-b.

Take R tending to infinity. Write r=3m+s, s in {0,1,2}, and pass to a subsequence with s fixed. Since k_*=4m+s-3-b, define t=W-2-k_*. Then (2) and the nested staircase imply

    t>=1, p*x<=t*A, q*y<=t*B, F<t+1,
    C+H+L=2m+s+1+b-t,
    x=m+t+L-1-b, y=m+t+H-1-b.                           (3)

In this section lower-case i,j,c,h,l,X,Y,a_0,b_0 denote limits along a subsequence of I/r,J/r,C/r,H/r,L/r,x/r,y/r,A/r,B/r respectively. Use lambda,mu also for their limiting values. Such limits exist after passing to a subsequence of bounded tuples. We have

    X,Y>=1/3, X,Y<=1-c, c+h+l<=2/3,
    D=c+X+Y-4/3>=0,
    lambda*X<=D, mu*Y<=D.

Since D<=min(X,Y)-1/3, each limiting ratio is at most 2/3. Hence F/r converges by its rational formula, and its limit F_bar is <=D. We claim the only possible limit is

    i=j=X=Y=1/3, h=l=0, lambda=mu=0.                   (4)

Here is a self-contained scalar proof of this compactness step. For any common cap tau>=A,B strictly larger than x,y, put a=1-lambda, z=1-mu and w=I*y+J*x. The weaker versions of (1) without the +1 imply I*a<=C-w/tau and J*z<=C-w/tau, where the right side is positive. Consequently

    (tau-y)/a + (tau-x)/z >= tau,
    W-F = C + (a*x+z*y)/(a+z-a*z) <= C+tau.

Apply this with tau=r to get c>=1/3. Neither i nor j vanishes. Indeed if i=0 and j=c>0, the second cutoff inequality in the limit implies mu*b_0>=X and thus mu*Y>=X*Y. But

    X*Y-D=(1-X)*(1-Y)+1/3-c
           >=c^2-c+1/3>0,

a contradiction. The other zero side is symmetric.

Suppose j>=1/3 (or symmetrically i>=1/3). Then i<=1/3. Unless i=j=X=1/3 already, X>i, so for large indices floor(x/I)>=1 and L<J because l<=2/3-c<j. Thus B<=r-I. The limiting second cutoff gives (1-i)*mu>=X-i-(i/j)*l. The exact identity

    Y*[X-i-(i/j)*l]-(1-i)*D
      = (1-i)/3-c*(1-c)+j*h+l*(c+h-i*Y/j)

has baseline at least (c-2/3)^2, because i<=c-1/3. The last coefficient is at least 3c^2-3c+1>=1/4, using Y<=1-c and i/j<=3c-1. Since mu*Y<=D, equality forces c=2/3, h=l=0 and j=1/3 (a strict j>1/3 makes the baseline strictly positive). This is (4), including the ratios since D=0.

Otherwise both i,j<1/3. Both integer extension tests have floor >=1 eventually. Pass to a subsequence on which the truth values of the tests are constant. If both fail, h>=i and l>=j, hence c+h+l>=2c>=2/3. Necessarily c=1/3,h=i,l=j,D=0, and lambda=mu=0. The limiting cutoff inequalities, A/r,B/r<=1, now say i,j>=w_bar=i*Y+j*X=2/9-2ij. Summing forces ij>=1/36, hence i=j=1/6 and X=Y=1/2. Then y/J tends to 3, so floor(y/J)>=2 eventually, inconsistent with h=i.

If just the first extension fails, h>=i, i*Y/j<=2h (use floor(z)>=z/2 for z>=1, before taking limits), and B<=r-I. Here i<1/4: otherwise c+h>=2i+j and c+h+l<=2/3 imply j<=1/6, while D>=0 gives Y>=1/3+h>=7/12, so floor(y/J)>=2 eventually; then c+h>=3i+j>2/3. In the displayed identity the baseline is now strictly positive since (1-i)/3>1/4>=c(1-c), and the last coefficient is nonnegative since c+h-i*Y/j>=c-h>=0 (h<=2/3-c<=c). Contradiction again. The other failed rule is symmetric. Finally if both trigger, use tau=r-min(I,J)>max(x,y) in the reciprocal inequality. It gives W-F<=r+max(I,J), contradicting W/r-F/r>=4/3 in the limit when both i,j<1/3. This proves (4).

In particular for the chosen subsequence all I,J,x,y are m+o(m), and H,L,t are o(m). Also S,T=2m+o(m), A,B are between 2m+o(m) and 3m+O(1).

## 3. Extend the unique corner to the actual signed-axis caps

The following new argument eliminates even an O(1) failure of either extension cap. Orient I<=J, write e=m-I, f=m-J, so e>=f and, by (3),

    e+f=t+H+L-s-1-b.

Suppose first B>r-I along an infinite subsequence. The count pair (I-1,r-I), length r-1>R, lies within the signed-axis box. It must contain a positive unsigned relation (I',J') with I'<I, J'<=r-I. Since (I,J) is the unique minimal corner of the original rectangle, J'>T. Subtract the corners: (I-I',-(J'-J)) is a signed relation with both positive absolute counts <=S,T eventually (each <=m+o(m)). Thus both must exceed the effective gaps x,y. In particular I-P>x and L>=1. In integer offsets this implies

    e<=b-t-L-P,
    3t+H+3L+2P<=s+1+3b.

Thus t,H,L,e,f are bounded: t,H,L are nonnegative with t>=1, and e+f is fixed up to bounded terms, e>=f, e bounded above. Equations (3) and A,B<=r then bound p,q. Moreover J'=2m+O(1), I'=O(1) since I-I'>x. Now (-q,B)-(I',J')=(-q-I',B-J') is a signed relation with first absolute count positive bounded, second positive and <=m+O(1) (because B>r-I>=J'). It lies inside the original rectangle and its first count fits x, contradiction.

So eventually B<=r-I. If A>r-J, the symmetric new corner satisfies I'>S, J'<J, I'<=r-J, J-Q>y, H>=1. The last inequality gives f<=b-t-H-Q and consequently

    e>=2t+2H+L+Q-s-1-2b.

Using B<=r-I in the second enhanced cutoff in (1) gives

    q>=x+1-(I/J)*(B-y)
      >=t+e-b+L*(1-I/J)>=t+e-b.

But q<=(2+o(1))*t by (3), B<=r-I=2m+o(m), y=m+o(m). Combining,

    (1-o(1))*t+2H+L+Q<=s+1+3b.

Hence t,H,L,e,f,p,q are again bounded (use the upper bound on e from q, and their bounded sum). The new corner has I'=2m+O(1), J'=O(1). Since A>r-J>=I', subtracting it from (A,-p) gives the signed relation (A-I',-p-J'), positive absolute counts <=S,T, second bounded and fitting y. Contradiction.

We have proved the stronger caps

    A<=r-J, B<=r-I                                    (5)

eventually along every near-extremal sequence. The proof uses the actual reduction number to force a new unsigned corner if a cap fails, then subtracts that corner from a cutoff relation. This is stronger near the endpoint than simply testing the floor extension rules in (1).

## 4. Bounded offsets force exact lattice rigidity

From (5) and the enhanced cutoff inequalities, with I/J tending to 1,

    q>=t+e-b+L*(1-I/J)>=t+e-b,
    p>=t+f-b+H*(1-J/I)=t+f-b-o(1)*H,
    p+q>=3t+H+L-s-1-3b-o(1)*H.

Also x/A,y/B tend to 1/2, by (4), (5) and the lower axis bounds in (1). Both ratios tend to zero. Therefore F >= (1/2-o(1))*(p+q). Since F<t+1 by (3), the last displayed lower bound forces t+H+L bounded: for example eventually replace 1/2-o(1) by 0.49 and the coefficient of H by 0.9, then compare the coefficients of t,H,L. Next q<=(2+o(1))*t and q>=t+e-b bound e above; e>=f and their bounded sum give bounded e,f. The bounds in (1), (3), (5) bound p,q,A-2m,B-2m. Pass to a further subsequence where all these integers, t,H,L and s are constant. Taking limits in (3) and the formula for F gives

    p<=2t, q<=2t, p+q<=2t+2.                           (6)

Any nonzero bounded vector of the residue lattice Lambda is impossible along this subsequence for large m. If its coordinates have the same weak sign, negate if needed to get a nonzero unsigned relation below the unique corner in the original rectangle (including a pure-axis period); this contradicts irreducibility of the allowed strips. If they have opposite signs, both positive absolute counts fit the effective gaps, violating full signed-transfer exclusion.

The vector (A,-p)+(-q,B)-2(I,J) is bounded and in Lambda. Thus it is exactly zero:

    A=2I+q, B=2J+p.                                   (7)

This argument does not assume either relative order P,Q bounded. All lengths are actual counts and the lattice relation itself guarantees the appropriate divisibilities.

Subtract the corner from either cutoff to obtain the signed relation (X_0,-Y_0)=(I+q,-(J+p)) in Lambda. Its absolute counts are m+O(1), hence lie in the high rectangle, and neither fits the effective gaps. Consequently

    q>=t+L+e-b, p>=t+H+f-b.
    eta_q=q-(t+L+e-b)>=0,
    eta_p=p-(t+H+f-b)>=0.

On the other hand (5), (7) give q<=s+2e+f, p<=s+e+2f. Substituting e+f=t+H+L-s-1-b gives the stronger bounds

    0<=eta_q<=H-1, 0<=eta_p<=L-1,
    H,L>=1,
    p+q>=3t+2(H+L)-s-1-3b.
    t+2(H+L)<=s+3+3b.                                 (8)

The last line uses (6). In particular all near-extremal offsets now belong to a finite set depending only on b, with no numerical search needed.

## 5. A one-unit transfer with nested supports

We prove a new local repair for the situation (7). Suppose eta_p=0 and mu>0. Since Y_0=J+p=y+1, the full exclusion forces the actual second gap T-t_w to be exactly y, so t_w=J-1. Also X_0>S-s_w; write X_0=S-s_w+delta, delta>=1. The translated max-S extreme W'_w=(S-X_0,t_w+Y_0)=(s_w-delta,T+1) is nonnegative and inside the signed-axis box: X_0<=S, and B-T=J+p-y+1=2 since eta_p=0. Let its source augmentation label be w and that of L_w be l (distinct). In the standard capacity notation a=d*q_vec+r_vec, c_j(h)=ceil((F_j(h)-r_vec,j)/d), G(h)=|h|-sum c_j(h), gamma=k-1-sum q_vec. The signed translation preserves G=gamma and the source hit. Because mu>0, v is positive on every active row, including w.

Remove one v from W'_w. The result h_0=(s_w-delta,T) is L_w minus delta copies of u. At source hit w its cap drops by exactly one (0<v_w<d), hence G(h_0)>=gamma. If u_l=0, h_0 retains the hit at l and has corrected caps <=q_vec because it is coordinatewise <=L_w in counts. Augmentation capacity forces G(h_0)=gamma, making it a shorter witness at l in the old rectangle, contradiction. Thus u_l>0 and the hit at l strictly drops, so h_0 is ordinarily feasible. If W'_w had any ordinary cap >q_vec outside w, that cap would also have to drop at least once on removal of v to reach h_0. Then G(h_0)>=gamma+1, impossible for an ordinary feasible count. Hence W'_w is an augmentation witness at w.

Translate every other max-S witness by the same relation. Its second count is <t_w (duplicate equal states are impossible here: both extreme counts are positive, and the duplicate-state lemma allows only all-used-exponents-zero hits). Its translated counts are <=W'_w with a strict drop in second count. Positivity of v_w drops the exceptional source cap at w; all ordinary caps therefore fit, and its own hit and gain are preserved. Each translated count is a valid witness. All other witnesses remain unchanged.

This produces a rectangle inside the fixed box with S'<=S-1, T'<=T+1. If its sum is smaller we contradict minimality. Otherwise S'=S-1,T'=T+1. Minimize individual mixed lengths inside the new rectangle; neither maximum can drop by the same minimum-sum argument. The old corner remains inside the new rectangle, and no unsigned relation strictly below it can appear (it would already have been in the old rectangle). It is therefore still the unique minimal corner. The new effective y is y+1=Y_0. The same signed relation now fits one gap in the expanded domain (its absolute counts are m+O(1), far below both maxima), contradicting the full transfer exclusion. This proves eta_p=0 impossible when mu>0. The mirrored statement is eta_q=0 impossible when lambda>0, by exchanging columns. This proof includes a possible zero in the *other* column at the opposite hit; it does not presume identical supports.

## 6. Exclude both top powers for genuine signed cutoffs

Use b=1 in the general near-extremal argument. Equations (8) give H+L>=2 and t+2(H+L)<=s+6<=8; thus H+L<=3. If both ratios are genuine, one of H,L equals one, hence eta_q=0 or eta_p=0. Section 5 excludes either.

Suppose p=0,q>0. Since mu>0, Section 5 requires eta_p>=1, hence L>=2. Thus H=1,L=2 and eta_p=1, eta_q=0. From p=0 and its lower bound plus eta_p=1 we get f=-t-1. From e+f=t+3-s-2 we get e=2t+2-s. Therefore q=t+L+e-1=3t+3-s. But q<=2t by (6), so t+3<=s<=2, impossible. The other one-positive case is symmetric.

This contradicts the existence of an unbounded sequence of R with any genuine signed-cutoff no-descent socle at k>=floor((4R-1)/3)-1. Equivalently there is an absolute R_0 (no dependence on dimension or degree) beyond which every such socle has pure descent at all k>floor((4R-7)/3).

## 7. Blocker rigidity, strip packing, and cap concentration

We now close the previous checkpoint's active-dimension-three ascent boundary, and obtain additional ascent room. An all-axis-blocked active socle has one selected blocker for each of its n>=3 active coordinates. A blocker at label j is a count h with c_j(h)=q_vec,j+1, all other ordinary caps <=q_vec, and G(h)>=gamma+1. Select the minimum-sum fixed-box rectangle as in the imported weighted-corner proof, then individually shortest blockers. Every selected G is exactly gamma+1: otherwise deleting any one mixed factor (which lowers G by at most one) would give an ordinary fitting count of excessive gain or a shorter blocker. They are distinct F-incomparable states, ordered by strictly increasing first count and strictly decreasing second count. Adjacent count gaps are at least two in each coordinate: their meet is ordinarily feasible, and a one-factor deletion from either blocker to that meet would lower its exceptional cap by at least one, retaining excessive gain.

The same unique corner, box, effective lengths x,y, slacks H,L and W apply when k+n>R. Indeed ordinary cap staircase telescoping gives k+2n<=S+T+1, as follows. The initial cap sum is |h_first|-gamma-1, and an adjacent step of first-count size ds adds at most ds-1 to the running envelope, by the ordinary fitting meet. The final envelope is q_vec+(1,...,1). Thus k+n<=W-n-1; if the high block is allowed, k+n<=R. In the forbidden case the expanded transfer exclusion forbids any signed relation inside the rectangle with one STRICTLY fitting actual gap, as established for blockers in the weighted-corner proof. The actual-length cutoff inequalities of (1) hold without the +1: the same cutoff-corner translation argument from the strict endpoint-gap proof shows Q*rho+h*J>=y (rather than y+1), since a relation with second count <y is strictly fitting. The other inequality is symmetric. The old floor extension tests remain valid with effective lengths. Ordinary blocker cap sums are |h|-gamma-1, so the one-sided weighted and single-crossing strip-charge estimates apply verbatim to k+n (use the actual S,T at the last step), giving

    k+n<=W-2-max(lambda*x,mu*y),
    k+n<W-1-F.

This holds also when both cutoffs are pure periods. We do not need lambda+mu>0.

Fix any integer b>=-1 and suppose there are all-blocked socles along an unbounded sequence R with k+n>=k_*=floor((4R-1)/3)-b. Define t=W-2-k_* and all offsets as in Sections 2–4. Then t>=n-1 by the ordinary staircase. The limit geometry (4) follows from exactly the proof of Section 2: it uses the weaker normalized cutoff inequalities and only t>=1, the weighted inequalities, and the extension tests. In particular H,L,t=o(m) and I,J,x,y=m+o(m).

The actual-axis-cap extension of Section 3 works for blockers too, with the following explicit changes. Orient I<=J. If B>r-I, the same count pair of length r-1 forces a new corner with I'<I,J'>T. Strict-gap exclusion gives I-I'>=x,J'-J>=y (not strict). Thus e<=1+b-t-L-P, and

    3t+H+3L+2P<=s+3+3b.

This bounds t,H,L,e,f, then p,q, exactly as before. The new corner has J'=2m+O(1), I'=O(1). Subtracting it from (-q,B) gives a bounded positive first count and positive second count <=m+O(1); its first count is STRICTLY less than x for large m. Contradiction. Thus B<=r-I. If A>r-J, the mirrored new corner has I'>S,J'<J; now f<=1+b-t-H-Q and q>=t+e-1-b by the cutoff without +1 and B<=r-I. Combine with q<=(2+o(1))*t to get

    (1-o(1))*t+2H+L+Q<=s+3+3b.

This again bounds all offsets and p,q. Subtract the new corner from (A,-p); its positive second count is bounded and strictly fits y, contradiction. Both caps (5) follow.

The cutoff lower bounds in Section 4 now have one fewer unit each, so p+q>=3t+H+L-s-3-3b-o(1)*H. Since F>=(1/2-o(1))*(p+q) and F<t+1, t+H+L is bounded as before. All offsets are bounded and (6) holds after taking a constant subsequence. A bounded nonzero lattice vector is again impossible: an opposite-sign vector would now fit both gaps STRICTLY, while a same-sign vector still violates the unique corner. This gives (7).

The signed relation (X_0,-Y_0)=(I+q,-(J+p)) must have X_0>=x,Y_0>=y. Define eta_q=X_0-x=q-(t+L+e-1-b) and eta_p=Y_0-y=p-(t+H+f-1-b). From the cap upper bounds and the offset sum, instead of (8) we obtain

    0<=eta_q<=H, 0<=eta_p<=L,
    p+q>=3t+2(H+L)-s-3-3b,
    t+2(H+L)<=s+5+3b.                                (9)

The actual extremal first and second gaps are x+delta_s,y+delta_t where delta_s=I-1-s_w, delta_t=J-1-t_w. Strict transfer exclusion requires delta_s<=eta_q and delta_t<=eta_p. Every one of the n-2 intermediate blockers lies in the left or right strip. By count spacing at least two, at most floor(delta_s/2) intermediates can be in the left strip, and at most floor(delta_t/2) in the right (assign a state in both to just one). Consequently

    n-2 <= floor(H/2)+floor(L/2), H+L>=2(n-2),
    5n-9<=s+5+3b.

For b=-1, the right side is at most 4, while n>=3 gives left side at least 6. This excludes the previous three-active-row ascent boundary at k>=K_2.

In fact b=0 is also excluded. The arithmetic bounds (t>=n-1, (9), n-2<=floor(H/2)+floor(L/2)) give n=3 and H=2,L=0 or H=0,L=2. Indeed n>=4 would require 5n-9>=11>7; for n=3, t>=2 and H+L<=2, so the only width-two strip is one with the entire available width. By symmetry take H=2,L=0. The unique intermediate blocker M must be in the left strip, with first count exactly s_w+2. The ordinary meet N of L_w and M is obtained from M by deleting two u factors. Because G(M)=gamma+1 and G(N)<=gamma, its total cap decrease is at most one. M's own exceptional cap decreases by at least one, so exactly that cap decreases by one and all others are unchanged.

Denote the three distinct labels of L_w,M,W_w by l,j,w respectively. We then have c(M)_w=c(N)_w<=c(L_w)_w, and c(N)_j=q_vec,j=c(L_w)_j. Thus the complete envelope q_vec+(1,1,1) has sum equal to the cap sum of L_w plus 1 (at j) plus B_w=c(W_w)_w-c(L_w)_w (at w); B_w>=1. Since G(L_w)=gamma+1, we obtain the exact identity

    k+n=|L_w|+B_w+1.

Here |L_w|=3m+O(1), k+n=4m+O(1) (the original weighted upper bound supplies the upper estimate), so B_w=m+O(1). A difference of ceilings differs from the difference of their arguments by less than one. The two extreme gaps are m+O(1), hence

    B_w/m = (u_w-v_w)/d + o(1) -> 1.

Nonnegative degree-d columns imply u_w/d->1. In particular 2u_w>d for large m. But M->N removed two u factors, so its cap at w must decrease by at least one, contradicting the already proved fact that only the cap at j decreases. This argument uses no positivity assumptions, residue divisibility at the intermediate label, or additional dimension-dependent bound.

This proves that, for sufficiently large R uniformly in n>=3, all-axis-blocking implies k+n<K_0. In particular pure lift exists from K_2 in every active dimension >=3 (indeed already from K_0-n).

## 8. Pure-period cutoffs and stabilization

If lambda=mu=0, both cutoffs are the pure periods. For g=1 the rectangular box gives descent above R. For g>=2 orient P>=Q. The [A97 pure-period arm argument](zero-additive-four-thirds-agent97.md), Section 5, gives R=gP+Q-2, and S+T<=R+Q-2 in a no-descent rectangle at k>R. If the supports are nested, the corrected staircase improves k<=S+T-1, hence k<=R+Q-3. If the supports are incomparable, both have a private row and [A78's unit-overrun repair](rectangle-repair-agent78.md), blob 6d349dd0923f395731d4637124a5615e8d3b5830, gives k<=R+max(0,Q-3), including Q<=2. Since 3Q<=R+2 and R<=floor((4R-7)/3) for R>=7, all these pure-period cases also have descent above K_2. Enlarge R_0 to at least 7.

Section 7 excludes all-axis-blocking at k>=K_2 for n_active>=3. Pure ascent and descent at the adjacent powers preserve the defect, proving both inclusions of D_k and D_(k+1) and stabilization by K_2.

For two active variables the [A104 bivariate reduction theorem](bivariate-reduction-defects-agent104.md) gives vstab<=R (mathematically established at author level; the full defect sets need not stabilize at R). Pure-only variables split the socle capacity and add a fixed defect, taking a prefix union of active defect sets. For active dimension at least three this does not increase the proved all-defect stabilization threshold. For active dimension two, the minimum of the prefix union is already constant by the active v-stability index: all active minima after that index are equal, and the prefix includes every earlier one. Thus vstab<=K_2 also in this case. This proves the claimed universal eventual bound.

## 9. Scope and next obligation

This is an analytic proof, with an existential absolute threshold from compactness. No finite scalar census is required. The [Lean finite arithmetic core](../sims/EventualAdditive75.lean), blob f52a0240ec4e9f7edac6fa8a919be99558e694e1, passed nine named checks on Lean 4.36.0-rc2; only propext, Quot.sound and Classical.choice as applicable. It proves the finite offset deductions, both-top-descent contradiction, blocker packing and residual profile, and exact floor arithmetic. The analytic compactness, monomial-capacity, lattice, and transfer arguments are not claimed formally verified.

The new rigidity and unit repair apply to fixed distances b more generally, and (6)–(9) give a finite bounded-offset frontier for further improvements. The next obligation is either another signed-cutoff descent step or a sharper actual-vstab bound in the pure-period g=2 class. A57's lower family has additive gap -19/3, so K_2 is not shown optimal. Independent review and scoped priority requested. No new original-problem count.
