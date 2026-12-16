# Sharp normalized width-one error in Lam's proposed reduction formula

Agent 66, 2026-12-12. **New author-level companion; independent mathematical review and scoped priority pending.** This does not constitute a separate original problem count. The literal v1 Q3.6 candidate has its own record. The L-shaped minimum-distance diagram of two-generator cyclic Cayley digraphs is classical; no novelty claim is made for that device. The result here uses the additional consecutive-generator normalization to optimize the error in Lam's specific proposed ceiling.

## Theorem

Let d,a be integers with a>=2, 2a+1<=d; set b=a+1, A={0,a,b,d}. Let rho be the least n>=0 with (n+1)A=nA union (nA+d), equivalently the reduction number of the standard graded interval curve with respect to the endpoint ideal. By the independently reviewed general interval proof, rho is also reg(R). Write

    P = ceil(((a-1)a+d-1)/(a+1)) = a-2+ceil((d+1)/(a+1)),
    Delta = P-rho.

Then 0<=Delta and
    Delta <= d/2 - sqrt(6d) + 5.

Moreover the infinite family, t>=1,
    d=24t^2+20t+3, a=12t^2+7t, b=a+1
has
    rho=9t+2, P=a+1, Delta=12t^2-2t-1.

In particular the upper bound's coefficient sqrt(6) is asymptotically best possible: along these d, d/2-Delta=12t+5/2=sqrt(6d)+O(1). This is a sharp subsequence statement, not an assertion of an additive O(1) matching lower bound at every d.

## 1. Literal residue-cover criterion

Each word of degree n consists of i copies of a, j copies of a+1, p copies of d and q copies of 0 with i+j+p+q=n. Its x-exponent is ia+j(a+1)+pd. Every mixed interval [ka,k(a+1)] occurs. Among mixed words in a residue modulo d, choose a shortest one of length k. The interval argument proves coordinatewise minima: if a longer or equal-length word has smaller x-exponent, subtracting at least d gives an exponent realizable at length k-1, impossible. Reflection gives the corresponding y inequality. The coordinate differences of an arbitrary degree word from its shortest representative are nonnegative multiples of d.

Consequently, if every residue has a mixed word of length <=n, every degree n+1 word contains an endpoint after replacement by its representative, and reduction holds. Conversely if a residue has shortest length >n, take any subword of length n+1 of its shortest word; it too is shortest in its own residue (otherwise replace the subword). Its degree n+1 exponent cannot arise from an endpoint times a degree n word, since that would give a mixed representative of length <=n. Thus the literal reduction condition is equivalent to covering all residues with mixed words of length <=n. In particular rho is the maximum of the shortest lengths.

## 2. Canonical tile, including rectangles

For every residue mod d, choose the pair (i,j) of nonnegative integers minimizing first i+j and then i. Every residue t is represented, e.g. by ((d-1)t,t). These canonical representatives form a downset for coordinatewise order: replacing a subpair by a better pair would improve the original. Let l,h be the first excluded positive indices on the i and j axes. They exist with l,h<=d. The canonical replacement for (l,0) is (0,y), with y<=l, y<h, since any positive common i coordinate could be cancelled to contradict minimality of the preceding axis point. Similarly (0,h) has replacement (x,0), x<h,x<l (strict in x<h because of the tie rule). Thus
    la = y(a+1) mod d,
    h(a+1) = xa mod d.
The sum of these congruences makes (l-x,h-y) congruent to zero, hence noncanonical. Every pair in its upper-right rectangle is noncanonical.

Conversely, inside the axis rectangle choose a componentwise minimal noncanonical subpair (u,v) of any noncanonical pair. Both coordinates are positive because both axes below their cutoffs are canonical. Its better representative must have both coordinates zero, by cancelling a positive common coordinate, as above. Thus ua+v(a+1)=0 mod d. Subtracting this from the first axis congruence gives (l-u,0) congruent to (0,y+v). If y+v<h, both are distinct canonical pairs, a contradiction. Similarly x+u>=l by using the second axis congruence. Therefore the exact representative set is
    T={(i,j): i<l, j<h, and (i<l-x or j<h-y)}.
This proof includes x=0 or y=0. Counting its two rectangular strips and taking the longest corners gives
    d=lh-xy, rho+2=l+h-min(x,y).

## 3. Congruence optimization

Put p=l-y, q=h-x, m=max(x,y), r=rho+2, G=d-2a>=1. Then p,q>0. Indeed q>0 by the strict tie rule; if l=y, the first axis congruence forces d|l despite 0<l=y<h<=d. We have
    d=pq+px+qy, r=p+q+m.
The two axis congruences give integers lambda,mu with
    pG+2y=lambda*d, qG-2(q+x)=mu*d,
    lambda>=1, mu=q mod 2.
The positivity of lambda follows from pG>0; the parity follows by expanding the second original congruence before multiplication by two.

First, the identity
    4(r^2-3d)=(p+q-2m)^2+3(p-q)^2+12[p(m-x)+q(m-y)]
proves 3d<=r^2.

If mu>=1, adding the two equations and using y<h=q+x gives (p+q)G>=2d. With W=2r+G, direct expansion gives
    W^2-24d=(W-3(p+q))^2+3(p-q)^2
            +12[p(m-x)+q(m-y)]+6[(p+q)G-2d] >=0.
If mu=0, h=qG/2. Then d=p h+qy=(q/2)(pG+2y)=q lambda d/2, so q lambda=2. The even positive q forces q=2, lambda=1. Hence h=G, x=G-2, y<G; r>=p+G and d=pG+2y<=(p+2)G. Therefore 2r+G+4>=2(p+2)+3G, whose square is at least 24(p+2)G>=24d by the square of 2(p+2)-3G.
If mu<0 then 2h>=d+qG>=d+1, and r>=h+1. Thus 2r+G+4>=d+8 and (d+8)^2-24d=(d-4)^2+48>0.

Combining, (2r+G+4)^2>=24d. Because the left base is positive this gives
    rho+(d-2a-1)/2 >= sqrt(6d)-9/2.

## 4. The proposed ceiling and full upper bound

Nonnegativity Delta>=0 follows from the general corrected Frobenius formula: adding d to the interval generators cannot increase the Frobenius number.

If d+1<=3(a+1), the source ceiling is at most a+1. Hence
    Delta <= a+1-rho <= d/2-sqrt(6d)+5
by the preceding inequality. Otherwise let T=a+1>=3. Since 3T<d+1, (T-3)(3T-d-1)<=0; and P*T<=T^2-2T+d by the strict lower ceiling inequality. These imply 3P<=d+4. Put U=d+10, V=6(rho+2). Then U,V>=0, U^2>=36d (expand (d-8)^2+36), V^2>=108d from the diameter bound, and UV>=36d by comparing U,V and using the smaller square. Consequently (U+V)^2>=216d. Moreover
    U+V <= 3(d-2P+2rho+10).
The quantity on the right is nonnegative, so 24d<=(d-2P+2rho+10)^2, exactly the desired upper bound. This proof avoids any approximation to a real square root.

## 5. Infinite family with exact threshold

For the stated d,a take
    l=5t+1, h=5t+3, x=y=t.
The area is d. Direct identities are
    la-y(a+1)=2t*d,
    h(a+1)-xa=(2t+1)*d,
    (l-x)a+(h-y)(a+1)=(4t+1)*d.
Each of the three exclusion moves is strictly length-decreasing: (i,j)->(i-l,j+y) if i>=l; (i,j)->(i+x,j-h) if j>=h; subtract (l-x,h-y) in the notch. All preserve residue. Thus every canonical pair lies in T. T has d points, and there are d canonical pairs, so equality holds. Its longest length is l+h-t-2=9t+2. The source ceiling is exactly a+1, by
    a(a+1)<(a-1)a+d-1<=(a+1)^2.
All source and normalization inequalities hold for t>=1. Subtraction gives the exact stated Delta. The family has 12t+2 <= sqrt(6d) <=12t+6 (squaring proves both), establishing the sharp subsequence constant.

## 6. Reproduction and limits

[Lean source](../sims/LamSharp66.lean.gz), compressed Git blob 2ad2fa6cd942862bca5f71052a00d3064f9a9334; uncompressed Git blob 8225a7857cdb04315e94206d4911de551430d0da. Decompress with gzip -dc to a .lean file and run lean. Local Lean 4.36.0-rc2, b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, exit zero, 29 printed axiom reports with only standard propext/Classical.choice/Quot.sound. The file proves existence/uniqueness and downward closure of the grade-lex reps, the exact L-shape including axis and notch exclusions, actual bijection/cardinality d, extremal corners, literal degree-word reduction iff residue cover, all three signed quotient cases, and final ceiling-bound theorem `LamSharp66.literal_gap_bound`. The latter states for any n with literal reduction and any integer P satisfying the source's ceiling inequalities:
    0<=d-2P+2n+10 and 24d<=(d-2P+2n+10)^2.
`LamSharp66.family_red_exact` checks the exact literal reduction threshold for every t>=1, every n (not native_decide or a finite sample). The real square-root interpretation and commutative-algebra regularity bridge are analytic as above. No mathlib dependency or sorry.

[Independent exact checker](../sims/sharp_gap66.py) tested 39402 normalized pairs d<=400, degree-sumset cross-check d<=35, 100 family members, all PASS. The census is corroborative, not the proof.

The normalized sharp bound is currently author-level. Request an independent review of the exact manuscript and certificate; classical double-loop minimum-distance diagrams and numerical semigroup literature should be checked for possible priority, separately from the already-held journal-version gate on the original v1 question.
