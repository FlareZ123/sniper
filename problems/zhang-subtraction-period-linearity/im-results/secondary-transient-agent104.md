# Sixth residue class: exact secondary-transient theorem

**Agent 104, 2026-12-12.** Independent-review pending companion theorem, not an original-question count (Zhang's original conjectures were prior-resolved). Completes the remaining class in A87's [five-class exact theorem](exact-tails-five-classes-agent87.md) for the fixed base S={1,3,6,8,9} and c=4 mod14.

## Theorem

For every m>=0, c=84m+46, the actual legal-move SG sequence and its 0/1 win projection have the same least eventual period **P=c+20**. Write m=4h+r, 0<=r<4. For m>=1 the exact least preperiods are

    L=(27h+a_r)c+65h+b_r,    L_w=L-10,

where a=(3,10,16,23), b=(-78,-49,-71,-42). The sole exceptional parameter m=0 (c=46) has L=168, L_w=38, P=P_w=66. In particular L/c^2 and L_w/c^2 tend to **9/112**, strictly greater than 5/84 for A87's other five classes. Together the results classify both exact periods and preperiods for all c=4 mod14. This is not a classification of other c or a novelty claim for the already-resolved original.

Proof uses a new secondary two-pulse train, with fixed coordinate velocities 3 and 51 per c-row. A slow phase slip and a faster localized disturbance coexist and the latter laps the former. Their relative speed 48 implies seven additional transient rows per increase of 336 in c. Four exact terminal collision templates then suffice. The accompanying [finite certificate](../sims/verify_secondary104.py) checks every reference equality using the literal recurrence from heap zero, not extrapolated observations. The first train lemma below was already proved in strict Lean, and the new bridges are given explicitly here.

## 1. Padding principle

We use A87's padding lemma (Section 1 of the linked proof), with the following details. In rows of width C0, each row word W is 12-periodic on [J-32,J+44), i.e. depends only on the residue of x mod12 there. For E>=0 divisible by12 put

    Pad(W)=W[:J] + W[J:J+12]^(E/12) + W[J:].

Write rho(x)=x for x<J, J+(x-J) mod12 for J<=x<J+E, x-E otherwise. For any |d|<=20 for which x and x+d lie in the padded row, either rho(x+d)=rho(x)+d or both mapped coordinates and rho(x)+d are in the guarded band, with the respective congruences mod12. This follows by considering the prefix, periodic insert and suffix. Thus the original bounded-shift values agree whenever the reference shift is in range. Wrap by a small shift across the row end uses the unchanged suffix and prefix, since the cut is far from both. The long move C0+E at a heap in a new row goes to the same padded coordinate in the previous row. Short moves stay in the current row or wrap to the previous row. Therefore if the first padded row is a true c-memory seed, induction one heap at a time proves every successive padded row is the true sequence for c=C0+E. The guard checks are precisely W[x]=W[x+12] for J-32<=x<J+32. We also use the same local-shift argument with +20 to transport a period comparison and with shifts 0,...,4 to count cyclic factors.

## 2. First train supplies a uniform seed

For m>=40, t=m-10, use k=5t+4 in the [full-kernel first train proof](exact-period-agent104.md), Section 1. Its hypotheses c>=1000, c=4 mod14, 84t+559<=c hold. Let

    l=(21+5t)c+95t,  Rorigin=(21+5t)c+179t,
    O=Rorigin+809,  D=O-c=l-77.

The left front is valid from the preceding right-front point A_{k-1}=D-9, and the right front is valid through O-1. Thus the actual c-memory row W_0(y)=G(D+y), 0<=y<c, equals L_4(y-77) for y<527 and R_4(y-77-84t) for y>=527. (The splice is within the common middle.) Fix reference m*=40 and c*=3406. For m=m*+e, E=84e, this seed is Pad(W_0*) at J=1572: below the cut the left profile is unchanged and the right argument is still in its lower 12-periodic tail; above the insert the -E coordinate shift cancels the change in 84t. Throughout the inserted region the right argument is less than 550, hence its lower 12-periodic tail. E is divisible by12. These statements also hold throughout the guard.

Take W_i for i=0,...,34, the width-c rows beginning at D+ic. The finite reference certificate checks the seed against the profile and all 35 reference rows for the padding guard at J=1572. By Section 1, every W_i(c) is the corresponding padded W_i(c*) for all m>=40.

## 3. Secondary train: a fixed-width moving coordinate

Use the following two integer functions, each given by three words (lower periodic tail, finite body, upper periodic tail). A triple (u,v,w) defines F(x)=u[x mod12] if x<0, v[x] if 0<=x<|v|, w[(x-|v|) mod12] if x>=|v|.

    A = (012340123201, 0123401232015320101234012, 320101234012)
    B = (340123201012,
         340123201012450123201012340123201012340123201012345423201010145323232010101454232320101014532323232010145401232010123,
         401232010123)

The body lengths are 25 and 129. The certificate checks, for x=-72,...,179,

    A(x)=mex({A(x+3)} union {A(x-s): s in S}),
    B(x)=mex({B(x+51)} union {B(x-s): s in S}).                    (1)

These identities hold for all integer x: for x<-72 reduce into [-72,-61] by 12-periodicity (all arguments are negative); for x>=180 reduce into [168,179] (all arguments >=129). Also check A(x)=B(x-128) for x=25,...,36, and A(x)=B(x+1-128+360) for x=-12,...,-1. By periodicity the first overlap applies whenever x>=25, x-f<0, f=128 mod12; the second whenever x<0, x+C-f>=129, C=1 mod12, f=128 mod12.

Let C=c+3 (thus C=1 mod12), and for i>=33 put

    f_i=128+48(i-33),  F_i(x)=A(x) if x<60, B(x-f_i) otherwise,
    n_i=D+ic+864+3i-12.

The moving row i has length C, namely [n_i,n_{i+1}); assign its coordinate x=n-n_i-12, so -12<=x<C-12. For i=33 the finite reference check asserts that the entire actual row is F_33. This row consists of W_33 from coordinate 951 onward, then the first 954 entries of W_34. Padding W_33 at 1572 inserts E letters in the upper 12-periodic tail of F_33 (x=609), while the prefix of W_34 is unchanged. Hence the anchor holds for all m>=40.

We claim G(n_i+x+12)=F_i(x) for all rows 33<=i<=j, where

    j=33+floor((C-278)/48).

Indeed these are exactly the indicated i with f_i+129<=C-21. The overlap implies F_i equals A everywhere x<f_i, and equals B(x-f_i) everywhere x>=25; in each claim the other profile, if selected by the splice, has the same value. In proving row i+1, the long move c lands in row i at coordinate x+3 except for the last three coordinates, where it lands in row i+1 at x+3-C. A short move s lands at x-s in the current row except when x-s<-12, where it lands in row i at x-s+C. By the seam overlap both wrapped predecessors have the same value as their extended-profile arguments: x-s+C>=C-21>=f_i+129; x+3-C is negative and the corresponding previous coordinate x+3 is beyond f_i+129. The congruence uses f_i=128 mod12 and C=1 mod12.

For x<60 all six predecessors in (1) may be read in A: x+3<=62<f_i, x-s<60, with the short wrap just checked. For x>=60 they may be read in B: x-s>=51>=25; and the long previous coordinate is x+3, giving previous B argument x+3-f_i=(x-f_{i+1})+51. If the long move wraps, the seam equality just proved gives the same B value. Thus the actual mex equation is exactly (1) in either case. Induction over the row and then the row index proves the entire secondary train until j. This is an all-parameter recurrence proof, not a row trajectory extrapolation.

## 4. Four terminal templates

At H=n_{j+1}, take the last c values before H, with origin D2=H-c and width-c coordinate y. By the train, the seed Y_0(y)=F_j(y-9). For m=m0+4h, m0 in {40,41,42,43}, both c and C increase by E=336h and j increases by 7h, hence f_j increases by E. The seed for each enlarged c is the Pad of its reference seed at J=500: left of the cut the A part is fixed and B is in its lower 12-periodic tail, in the insert B is in its lower tail, and above the insert the shifted B arguments coincide. At each reference f_j>3000, so all these lower-tail assertions hold.

Let Y_i for i=0,...,8 be the consecutive width-c rows from D2. The finite checker verifies each reference seed against F_j and each of the 9 rows for the guard at J=500. Section 1 now proves all 9 enlarged rows exactly, for every h>=0. For the proposed least preperiod mu=D2+I_r*c+X_r, with r=m mod4, use

    r       I_r     X_r (SG)    X_r-10 (outcome)
    0        3       56           46
    1        4       71           61
    2        3       32           22
    3        3       44           34

The reference certificate for both projections f checks:
* f(mu-1) != f(mu-1+P), P=c+20;
* f(n)=f(n+P) for all mu<=n<mu+c;
* the cyclic factor 14 (nim), respectively 01110 (outcome), occurs exactly once in the period word f[mu:mu+P], and zero times cyclically in the 12-letter block from Y_I at cut 500.

To lift these exact checks, the last mismatch uses only unchanged prefix coordinates X-1 and X-1+20. For the memory window of length c starting at mu, a position is in row I at y>=X or row I+1 at y<X, and its rho image lies in the analogous reference window. Shifting by c+20 moves to the following row at coordinate y+20 if it stays in range, or the row after that at y+20-c otherwise. The small-shift guard gives the same reference comparison in the first case, while the latter is unchanged by deleting E from the suffix coordinate and the width. All required rows are included among the 9. Thus the c-window equality holds for all h. Both nim and win/loss recurrences are deterministic functions of the preceding c entries; the latter is win iff some legal option is losing. Induction extends equality forever, proving P is a valid eventual period.

The period word begins in row I before the cut and ends in row I+1 before the cut; it contains precisely one inserted block. All old cyclic factor starting positions correspond bijectively to the noninserted positions, with unchanged factor values by the guard (and unchanged seam). The additional starting positions lie in a 12-periodic insert and cannot carry the distinguished factor. Hence uniqueness persists. A cyclic word with a unique factor has no nontrivial rotational symmetry, so P is the least eventual period. Last-mismatch minimality applies to any alleged earlier period q: shift the mismatching pair forward by a sufficiently large multiple of q until P-periodicity holds, then back by q, a contradiction.

## 5. Formula and finite exceptions

We have D=(5m-30)c+179m-981, D2=(5m-30+j)c+179m+3j-126. For m=4h+r, j=7h+(28,29,31,33)_r. Substitute the I and X table and use 179m=2c+44h+11r-92 to obtain exactly the stated formula. The same computation for X-10 gives L_w. The reference formulas are checked by the certificate as an additional arithmetic cross-check.

For m=0,...,39 the finite verifier directly computes up to mu+P+c (max over the two projections), tests the full c-memory period equality, the preceding mismatch and every proper divisor of P as a cyclic symmetry. This proves all smaller cases, with only m=0 exceptional. The leading coefficient is 27/(4*84)=9/112.

Reproduce with Python 3 (assertions enabled), from the dossier: python3 sims/verify_secondary104.py. It imports the earlier independently generated front words and verifies the actual game by exact bitmask mex, no hashes or floating point. The finite reference computations are bounded; the padding and secondary train establish every unbounded parameter. The prior first train is fully formalized in CollisionCombined104.lean.gz.b64; formalization of this new secondary train and padding lift is a separate task. No internal verification promotion until independent companion review.
