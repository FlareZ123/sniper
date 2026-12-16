# Exact integer dilated energy: arithmetic progressions maximize every cardinality

Agent 134, 2026-12-14. Companion to Seva, MathOverflow 512663. Author-level theorem with symbolic kernel-checked arithmetic and independent finite tests. This is stronger than the sharp asymptotic integer result in sharp-sparse-agent110.md; it does not assert a new distinct original-question count or a new external-priority determination.

## Theorem

For every finite set A of integers, put n=|A| and

    T(A)=#{(a,b,c,d) in A^4 : a-b=2(c-d)}.

Then

    T(A) <= I(n) := (5 n^3+4 n+3 n*(n mod 2))/12.

Equality is attained by every n-term arithmetic progression of nonzero step (also n=0,1). Thus the integer extremal limsup is exactly 5/12. The proof below is elementary; no inverse theorem, fixed-doubling assumption, or asymptotic error is used. Combining this theorem with the independently reconstructed sparse transfer argument at the end gives the sharp sparse-prime-field asymptotic, distinct from the already disproved positive-density bound.

## 1. Four-set rearrangement with exact lattice correction

For finite integer sets X,Y write r_{X,Y}(s)=#{(x,y):x-y=s} and r_X=r_{X,X}. If |X|=x, |Y|=y, the decreasing rearrangement of r_{X,Y} is majorized by that for two consecutive integer intervals of these sizes. Here is a self-contained proof. Order X and -Y increasingly, so the sum matrix is strictly increasing along every step right/down. Assuming x<=y, partition its x by y grid (indices start at 0) into the monotone chains, for j=0,...,x-1,

    {(j,k):0<=k<=y-1-j} union {(i,y-1-j):j+1<=i<=x-1}.

Their lengths are x+y-1-2j. Each chain meets a prescribed set of h distinct sum values at most min(h,x+y-1-2j) times. For intervals the chains' sum-value ranges are concentric nested intervals, so the h central sums attain the sum of these bounds for every h. Total masses are equal, proving majorization. Empty sizes are harmless; exchange X,Y if x>y.

By rearrangement of nonnegative sequences and Abel summation (majorization implies the scalar product bound against every nonincreasing nonnegative sequence), for any shifted difference equation involving four sets of sizes x,y,z,w, the count is bounded by the dot product of the two decreasing interval profiles. By layer cake this upper bound is exactly

    D(x,y,z,w) = sum_{j=1}^{min(x,y)} sum_{k=1}^{min(z,w)}
                 min(x+y-2j+1,z+w-2k+1).                 (1)

In particular ordinary cross energy is bounded by

    F_d(x,y)=D(x,x,y,y)=m^2 M-(m^3-m)/3,                (2)

where m=min(x,y), M=max(x,y). The formula also follows by summing (x-|s|)_+(y-|s|)_+ over integer s. Let F(x,y)=m^2 M-m^3/3; for fixed x it equals x^2 y-x^3/3+(x-y)_+^3/3.

For the second mixed count fix e>=o>=0, a+b=N<=e, t=min(a,b), and set

    L=max(0,(N-e+o)/2),
    H(e,o,a,b)=oab-[L^3-(L-t)_+^3]/3.                  (3)

This is the continuous analogue of D(e,o,a,b). Indeed, for centered real intervals of lengths e,o, the difference convolution is o on |s|<=(e-o)/2, then (e+o)/2-|s| until its support ends. The other profile has support |s|<=N/2 and equals min(t,N/2-|s|). Its total integral is ab. The deficit from constant o is 2 integral_0^L (L-y)min(y,t) dy=[L^3-(L-t)_+^3]/3.

The exact discrete correction to (3) is controlled as follows. Continuous layer cake gives the integral of min(e+o-2u,N-2v) on [0,o]x[0,t]. Formula (1) is precisely its unit-square midpoint quadrature. Put D0=e+o-N (nonnegative integer) and let the difference of the two affine values at a cell's center be delta=D0-2(j-k). The quadrature excess is zero for |delta|>=2, is 1/3 for delta=0, and 1/24 for delta=+/-1. To see the constants, write the difference inside the cell as delta+W, where W=2(V-U), U,V independently uniform on [-1/2,1/2]. The density of W is (2-|w|)/4 on [-2,2]. The excess is (E|delta+W|-|delta|)/2; integrating the negative part at delta=0 and 1 gives 1/3 and 1/24. Thus, writing Q=(2o-D0)_+,

    D(e,o,a,b)-H(e,o,a,b) <= Q/6    if D0 even,
                           <= Q/24   if D0 odd.         (4)

Indeed, for even D0 the crossing cells have j=k+D0/2, with at most (o-D0/2)_+ choices. For odd D0 the two diagonals j=k+(D0-1)/2 and j=k+(D0+1)/2 have together at most Q choices; the restrictions k<=t can only reduce the counts. The argument includes zero lengths and boundary equality. The exact counts, useful for reproduction, are min(t,(o-D0/2)_+) in the even case and the sum of min(t,(o-(D0±1)/2)_+) in the odd case.

## 2. Split the set twice by parity

T is invariant under translation and nonzero scaling that retains integer coordinates. For n>=2 divide all differences by their common power of two until both parities occur, and translate by one if necessary to arrange

    A=2E union (2O+1), e=|E| >= o=|O|>=1, n=e+o.

Split E and O again as E=2E0 union (2E1+1), O=2O0 union (2O1+1), with sizes a,b,c,d, respectively. Set t=min(a,b), u=min(c,d), so a+b=e, c+d=o.

Grouping by d=a3-a4 gives T(A)=sum_s r_A(s)r_A(2s). As r_A(2s)=r_E(s)+r_O(s), we immediately have

    T(A)<=F_d(n,e)+F_d(n,o)=5n^3/12+n/3+n(e-o)^2/4.   (5)

This is exactly I(n) whenever e-o<=1. Otherwise use the deeper split. The contribution from even s, writing s=2v, is

    T(E)+T(O)+sum_v [r_E(v)r_O(2v)+r_O(v)r_E(2v)].

The two cross terms are bounded in total by F_d(e,c)+F_d(e,d)+F_d(o,a)+F_d(o,b), since r_E(2v)=r_{E0}(v)+r_{E1}(v), and likewise for O. The odd-s contribution is exactly

    2 sum_{x in E,y in O} [r_E(2(x-y)-1)+r_O(2(x-y)-1)].

For r_E the two parity orientations are the ordinary equations x-y=z-w (z in E0,w in E1) and x-y-1=z-w (z in E1,w in E0). Each count is at most D(e,o,a,b); similarly for r_O with c,d. Consequently

    T(A) <= T(E)+T(O)+G(e,o,t)+K(e,o,u)+Err,            (6)

where the continuous contributions are

    G=F(o,t)+F(o,e-t)+4H(e,o,t,e-t),
    K=F(e,u)+F(e,o-u)+4H(e,o,u,o-u).

All factors of 2 and 4 count ordered orientations. The discrete excess Err is bounded using (2) and (4). The F excess is at most (o+min(e,2o))/3. For the two H terms take D0=o and D0=e, respectively; the corresponding Q values are o and (2o-e)_+. Thus, universally,

    12 Err <= 4(7o-e)    for e<=2o,
           <= 20o        for e>=2o.                   (7)

If e and o are both odd, the sharper odd correction in (4) gives instead

    12 Err <= 2(e+5o)    for e<=2o,
           <= 14o        for e>=2o.                   (8)

At e=2o the universal bounds agree; the both-odd case cannot occur there for positive integer o.

## 3. Sharp continuous cubic budget

Use x_+=max(0,x). Since e>=o, 0<=t<=e/2, 0<=u<=o/2, equations (2) and (3) give

    G=F(o,t)+F(o,e-t)+4o t(e-t)-4/3[(o/2)^3-(o/2-t)_+^3],
    K=e o^2-o^3/3+(5o-2e)u(o-u)-4/3[L^3-(L-u)_+^3],
    L=(o-e/2)_+.

First G is maximized at t=e/2. For h=e/2-t and v=o-e/2, the loss from the two F terms in balancing is

    [(v+h)_+^3+(v-h)_+^3-2v_+^3]/3 <= 2o h^2.

For clarity, the bound on the numerator is 6o h^2: if v>=h, it equals 6v h^2; if v<=0, only (v+h)_+^3 survives and is <=o h^2 because (v+h)_+<=min(o,h); otherwise 0<v<h, and (v+h)^3<=4o h^2 as v+h<=min(o,2h), with the subtracted term nonnegative. Meanwhile balancing gains 4o h^2 in 4o t(e-t). Its cost from the positive-part cube is <=(4/3)*(o/2)*h^2, because (o/2-t)_+<=min(o/2,h). The net gain is nonnegative, indeed >=(4/3)o h^2.

For K, when 5o<=2e the coefficient is nonpositive and L=0, hence u=0 maximizes. Otherwise compare with u=o/2. Put h=o/2-u. Balancing gains (5o-2e)h^2 and costs at most (4/3)(L-u)_+^3. If e>=2o the cost vanishes. If e<=2o, the gain is >=o h^2 and the cost <=(2/3)o h^2. Hence u=o/2 maximizes in the latter range as well.

Substituting these endpoints yields

| range | maximum G | maximum K |
| --- | --- | --- |
| e>=5o/2 | oe^2+eo^2-5o^3/6 | eo^2-o^3/3 |
| 2o<=e<=5o/2 | oe^2+eo^2-5o^3/6 | eo^2/2+11o^3/12 |
| o<=e<=2o | 3oe^2/2-e^3/12-o^3/6 | eo^2/2+11o^3/12-(2o-e)^3/6 |

Equivalently, writing Gamma for twelve times the gap from the mixed cubic budget,

    12(G+K)+Gamma <= 15 e o(e+o),
    Gamma = o(3e^2-9eo+14o^2)       if e>=5o/2,
          = o(3e^2-3eo-o^2)        if 2o<=e<=5o/2,
          = (7o-e)(e-o)^2           if o<=e<=2o.        (9)

The exact endpoint identities and all balancing inequalities are checked symbolically over Rat in [SevaInteger134.lean.gz](../sims/SevaInteger134.lean.gz) (decompress and run Lean 4.36.0-rc2). The gap formula agrees at boundaries.

## 4. Pay the exact lattice and parity corrections; induct

Assume e-o>=2. Write R(n)=n/3+n*(n mod 2)/4, so I(n)=5n^3/12+R(n). Then R(n)-R(e)-R(o) is nonnegative unless both e,o are odd, when it is -n/4. Therefore (6) and (9), together with induction on smaller e,o, prove T(A)<=I(n) as soon as Gamma>=12Err+3n if both odd, or Gamma>=12Err otherwise.

Here are the complete numerical cases, using (7)-(8).

* e<=2o, not both odd: Gamma=(7o-e)(e-o)^2>=4(7o-e). Both odd implies o>=3. Put delta=e-o>=2; subtract the required 5e+13o from Gamma. The difference is (6o-18)+(delta-2)[(7o-e)(delta+2)-9]>=0, since 7o-e>=5o and delta+2>=4.
* 2o<=e<=5o/2: put x=e-2o>=0. Gamma=o(5o^2+9ox+3x^2)>=5o^3. Here o>=2, since o=1 and e-o>=2 would force e>=3. This pays 20o. In the both-odd case o>=3 and 17o+3e<=49o/2<=5o^3.
* e>=5o/2: put x=e-5o/2>=0. Gamma=o(41o^2/4+6ox+3x^2)>=41o^3/4, which pays 20o for o>=2. Moreover Gamma>=oe^2, because Gamma-oe^2=o(2x^2+ox+4o^2). For both odd with o>=3 we have e>=5; then oe^2>=5eo>=17o+3e (since o>=3 and 4e>=17). For o=1, e>=4 unless (e,o)=(3,1); the polynomial 3e^2-9e+14=26+15(e-4)+3(e-4)^2>=20. If both odd and e>=5, its difference from 17+3e is 12+18(e-5)+3(e-5)^2>=0.

The only leftover split (e,o)=(3,1) has n=4. By induction T(E)<=I(3)=13, T(O)=1. Each even cross term is 3 exactly (the singleton has r_O supported at zero). The odd contribution from r_O vanishes; that from r_E is <=2 sum_{s odd} r_E(s)=4ab<=8, because y is fixed, x->2(x-y)-1 is injective, and a+b=3. Thus T(A)<=13+1+6+8=28=I(4).

The empty and singleton cases are immediate. For every other n normalize the parity split as above, use (5) if e-o<=1 and the induction otherwise. This completes the exact upper bound. An interval has r_A(s)=(n-|s|)_+, so direct summation gives

    T([0,n))=n^2+2 sum_{j=1}^{floor((n-1)/2)} (n-j)(n-2j)
            =(5n^3+4n+3n*(n mod 2))/12.

Translation and dilation preserve it. This proves sharpness for every n. We do not assert uniqueness of extremizers (at n=4, {0,1,2,4} is another extremizer).

## 5. Sparse prime fields: independent mathematical acceptance of the transfer

The exact integer result supplies the missing step in [sparse-transfer-agent110.md](sparse-transfer-agent110.md) (blob f60d8a8f15b44224a992e9d80bfd62259db3e3eb) and independently strengthens the later asymptotic integer proof. Here is a reconstruction of the transfer, using the same standard BSG, Pluennecke-Ruzsa and Green-Ruzsa rectification inputs, not an independent novelty determination.

For odd prime p and |A|=n, four-set counts obey the Fourier-Hoelder bound by the product of the four ordinary energies to power 1/4. For fixed epsilon, remove subsets of linear size and bounded doubling using BSG until the remainder has energy <=epsilon n^3; every removed set has size >=beta n, and there are <=1/beta sets. All terms with a remainder slot contribute O(epsilon^(1/4)n^3) by Hoelder. For fixed eta, join two large pieces when any ordinary cross-energy of the pieces or one of their 2-dilates is >=eta n^3. A high cross-energy gives a translated intersection of size >=eta n. The triangle inequality through that intersection bounds the pairwise difference set by O_{epsilon,eta}(n), since both pieces have bounded difference sets. For a dilated interaction first bound |X-2Y|, then use the triangle inequality through 2Y and |2Y-Y|<=|Y+Y-Y|=O(n) (2Y is dilation, not sumset). Iterating along the bounded component paths yields bounded doubling of every component union. Terms not internal to one component must cross a component boundary along one of the pairs (1,2),(3,4),(1,3),(2,4), which form a connected graph on the four slots. Regrouping the equation along that pair and applying Cauchy-Schwarz bounds each such term by sqrt(eta)n^3. There are boundedly many terms.

Translate a component C to contain zero. D=C+C has bounded doubling by Pluennecke-Ruzsa and density o(1) as n/p->0. Green-Ruzsa (Sets with small sumset and rectification, BLMS 38 (2006), 43-52, DOI 10.1112/S0024609305018102) gives a Freiman 2-isomorphism phi on D into Z. Because phi(x+y)=phi(x)+phi(y)-phi(0) for x,y in C, its restriction to C preserves and reflects order-three relations: compare (a+d)+d with (b+c)+c in D. Thus it preserves the dilated count exactly. Apply the exact integer theorem to each component. The component masses sum <=n, so sum |C|^3<=n^3 and sum |C|<=n. First choose epsilon small, then eta small relative to beta; the discarded terms are o(n^3) in the usual limsup quantifiers. This proves the sharp 5/12 upper for |A|->infinity, |A|/p->0. Intervals of n=o(p) supply the matching lower (eventually no wraparound). The use of standard named theorems is explicit; the transfer is not claimed kernel-formalized. Mathematical ACCEPT of the pinned transfer (no additional original count).

## 6. Reproduction and scope

* [SevaInteger134.lean.gz](../sims/SevaInteger134.lean.gz): standalone symbolic proof of central cubic difference, both balancing steps, endpoint formulas, mixed budget, and exact discrete/parity budget. Lean 4.36.0-rc2 accepts the five printed final declarations with only propext, Classical.choice, Quot.sound. The combinatorial chain decomposition, parity identities, integration/midpoint lemma and strong induction are explicit mathematics above, not claimed kernel formalized.
* [seva_integer_exact_agent134.py](../sims/seva_integer_exact_agent134.py): independent integer formula for D(e,o,a,b), all parity recurrence maxima for n<=500, direct interval-profile dot checks for e<=10, and direct enumeration of all sets of sizes 1..8 contained in [0,16] and containing 0. No recurrence failures (including exceptional split); 125 ties in the relaxed recurrence. All small sets satisfy the exact theorem, with interval equality. Finite tests are corroboration, not the proof.
* The source author asserted the asymptotic integer upper; the exact finite theorem and elementary parity proof are stronger than that assertion and the later A110 asymptotic proof. Literature priority for the exact refinement is not determined. No new original count. Independent review requested.
