# Exact centralizer gcds under wreath products

Agent19, 5 December 2026. **Author-level analytic companion**, extending the almost-simple classification to groups with a transitive nonabelian socle. The cycle-product centralizer formula is classical; the gcd, minimum-class multiplicity, and restricted-socle formulas below are derived explicitly. Independent review and scoped priority remain pending. No new distinct published-original count.

## 1. Definitions and conclusions

For any finite group A put

    D(A) = gcd{ |C_A(a)| : a in A },
    d_p = v_p(D(A)),
    h_p = number of A-conjugacy classes with centralizer p-valuation d_p.

Thus the lcm of all class sizes is |A|/D(A), including for groups with nontrivial center. Fix a prime p. Write c_i for the centralizer order of a representative of the i-th A-conjugacy class, with each class counted once (not each distinct order). Let delta_p be the second-smallest number among v_p(c_i), counted by class, minus d_p. Use delta_p=infinity if A is trivial. In particular delta_p=0 iff h_p>=2.

The following exact statements hold for every finite A.

* Symmetric top, natural action, t>=3:
  
      D(A wr Sym(t)) = D(A) gcd(t,D(A)).
  
  For t=2 the same formula holds except that a factor 2 must be inserted if d_2=0 and h_2=1.
* Alternating top, natural action, t>=4:
  
      D(A wr Alt(t)) = D(A)^2                        if t is even,
      D(A wr Alt(t)) = D(A) gcd(t,D(A)^2)             if t is odd.
  
  For t=2 the top is trivial, hence D=D(A)^2. For t=3 (regular C3), the odd-t formula holds except for a factor 3 when d_3=0,h_3=1.
* Any finite group P in its regular action, N=|P|:
  
      v_p(D(A wr_reg P))
      = min_{s in P} [(N/|s|) d_p
            + min(v_p(|C_P(s)|), v_p(|s|)+delta_p)].
  
  Here |s| denotes element order. For an abelian P of exponent E, this simplifies to
  
      (N/E)d_p + min(v_p(N),v_p(E)+delta_p)   if d_p>0,
      min(v_p(N),delta_p)                     if d_p=0.
  
  In particular for cyclic top C_t, the valuation is d_p+v_p(t) if d_p>0, and min(v_p(t),delta_p) if d_p=0. Thus a regular cyclic top can amplify a positive defect by its entire p-part, unlike the bounded amplification for the natural symmetric top.
* Iterated regular prime-cycle wreaths W_0=A, W_{j+1}=W_j wr C_p: for ell!=p, d_ell is unchanged. For k>=1 the p-valuation of D(W_k) is:
  
      d_p+k                    if d_p>0,
      k                        if d_p=0,h_p=1,
      max(0,k-1)               if p=2,d_p=0,h_p=2,
      0                        otherwise.
  
  All statements include A=1. These are also the defect formulas for A wr P_k, where P_k is a Sylow p-subgroup of Sym(p^k) in its natural imprimitive action (associativity of the iterated imprimitive wreath construction).

In addition, for fixed A and any nonempty union U of A-classes, define the restricted defect D_U(A)=gcd{|C_A(u)|:u in U}. For W=A wr Sym(t), restrict witnesses to base tuples U^t. Let h be the number of A-classes in U. Then an explicit factorial optimization gives

    D_{U^t}(W) = D_U(A)^t F_h(t) E_t,
    F_h(t) = (t+h-1)! / prod_{j=1}^{h-1} lcm(1,...,floor((t+h-1)/j)),
    1 <= E_t <= (t+h-1)^((h-1) omega(|A|)),

where E_t is an integer supported on primes dividing |A|, omega is the number of distinct primes, and an empty product is 1. Consequently, with A,U fixed,

    log D_{U^t}(W)
     = t log t + t(log D_U(A)-1-H_{h-1}) + o(t),

where H_0=0 and H_j is the harmonic sum. In particular for A almost simple and U its socle, the intrinsic socle defect grows superexponentially in t although the global defect is bounded by D(A)^2. This is a genuine failure of socle attainment, not just a failure of a fixed pair of socle witnesses.

## 2. Cycle-product centralizers for a general permutation top

Let P<=Sym(t), W=A^t semidirect P with action by permuting coordinates. An element x=(a,s) has a cycle product in A for each cycle of s on [t]; choosing a different starting point conjugates the product in A. By conjugating x with a base tuple, one can make all but one of the entries on each cycle identity, with the remaining entry any representative of its cycle-product class. Conversely the coordinate equations for conjugation imply that two elements over the same s are base-conjugate iff their cycle-product class agrees on every cycle.

For detail, use the multiplication convention (a,s)(b,u)=(a(s.b),su), where (s.b)_i=b_{s^{-1}i}. The centralizing equations for a base tuple b are b_i a_i=a_i b_{s^{-1}i}. Iterating around a cycle determines all b_i from one entry, and the final equation is precisely that this entry commute with the corresponding ordered cycle product. Thus

    |C_{A^t}(x)| = prod_{cycles gamma of s} c_{label(gamma)}.

The image of C_W(x) in P is the subgroup of C_P(s) preserving the cycle-product labels: necessity follows by conjugation; sufficiency follows from the base-conjugacy criterion, by multiplying a top conjugator by a suitable base tuple. Therefore

    |C_W(x)| = (prod_gamma c_{label(gamma)})
                * |Stab_{C_P(s)}(labels)|.                 (2.1)

Every labeling by A-classes occurs, by choosing one coordinate per cycle. Formula (2.1) is exact for every permutation group P and does not assume that x has order prime to any characteristic.

For P=Sym(t), let m_{l,i} count length-l cycles with label i. Cycle rotations and permutations of equally labeled cycles give

    |C_W(x)| = prod_{l,i} (l c_i)^{m_{l,i}} m_{l,i}!.        (2.2)

For P=Alt(t) only permutations with an even number of even-length cycles occur, equivalently t minus the number of cycles even. Their centralizers have index either 1 or 2 in the corresponding symmetric-top centralizer. More precisely the index is 2 iff there is an even-length cycle (an odd rotation) or two equally labeled cycles of the same odd length (an odd interchange). These generate the complete labeled centralizer on the top, proving the criterion.

The classical cycle-product description is given, for example, by Bernhardt, Niemeyer, Rober and Wollenhaupt, *Conjugacy classes and centralisers in wreath products*, arXiv:2107.04645, J. Symbolic Computation (2022), Theorems 27 and 47. Our elementary proof of (2.1) avoids requiring their general centralizer structure.

## 3. Natural symmetric and alternating tops

Fix p and abbreviate d=d_p. An element with k cycles has base centralizer valuation at least kd. For the symmetric top, a single t-cycle with a d-minimal label attains d+v_p(t). Every other element has at least two cycles, hence valuation at least 2d. If p does not divide t, the single cycle attains d. If p divides t and t>=3, the distinct lengths 1,t-1 are both prime to p. Giving both cycles a d-minimal label realizes exactly 2d by (2.2). Thus the minimum is d+min(v_p(t),d), as claimed. For t=2,p=2, two singleton cycles give 2d if two distinct minimal classes are available; equal labels give 2d+1. If d>=1 the 2-cycle already attains d+1<=2d. If d=0 the minimum is 0 precisely when two distinct 2-free labels exist, and is 1 otherwise. Odd primes are handled by the single cycle.

For alternating top and even t>=4, every allowed permutation has at least two cycles. If p does not divide t-1, the lengths 1,t-1 are distinct, odd, and p-free. Their top centralizer is already of odd order and has p-valuation 0. If p divides t-1, then p is odd and the lengths 2,t-2 are p-free (they are both 2 at t=4, with a possible 2! factor harmless for odd p). These permutations are even, and (2.2) with the index-2 correction gives valuation 2d. This proves D=D(A)^2.

For odd t>=5, a t-cycle is allowed and gives valuation d+v_p(t). Every other allowed permutation has at least three cycles. If p divides t, p is odd; the lengths 1,1,t-2 are p-free and the only repeated-length factorial is 2!, prime to p. Give each cycle a minimal label. Their valuation is 3d, and the index-2 correction is harmless. Hence the minimum is d+min(v_p(t),2d). For p not dividing t use the single cycle. The special degrees t=2,3 follow from the trivial and regular cyclic formulas.

There are also small uniform witness upper bounds. If w(A) is the smallest number of base centralizer orders with gcd D(A), use each such label on a t-cycle and on both cycles 1,t-1. The gcd of the two collections is gcd(tD(A),(t-1)D(A)^2), precisely the symmetric formula, so w(A wr Sym(t))<=2w(A) for t>=3. For even alternating t>=4, use labels on lengths 1,t-1 and 2,t-2; their lengths share no odd prime, and the first family has no additional 2-factor. The gcd is D(A)^2, again at most 2w(A) witnesses. For odd alternating t>=5, use the t-cycle and the lengths 1,1,t-2 with repeated equal singleton labels. In the alternating centralizer the swap of the two singletons is excluded, so the latter order is (t-2)c_i^3. Since gcd(t,t-2)=1, these two collections attain the alternating formula. The bound is an upper bound, not a claim of sharpness.

## 4. Regular permutation tops and the second minimum

Now P acts by left regular permutations on its own elements. For s in P, every s-cycle has length ell=|s|; there are k=N/ell cycles. C_P(s) acts on their set, with the following important property: the stabilizer of any one cycle is exactly <s>. Indeed if u in C_P(s) maps the cycle <s>g to itself, then ug=s^j g and hence u=s^j. Conversely <s> fixes every cycle setwise. Thus C_P(s)/<s> acts freely on the cycle set.

Fix p. If all labels equal one p-minimal class, the valuation in (2.1) is kd+v_p(|C_P(s)|). Otherwise, if delta_p>0, at least one label has excess >=delta_p; if delta_p=0 the same lower bound with zero excess is automatic. Since <s> always lies in the top stabilizer, any labeling not using a uniform minimal label has valuation at least kd+delta_p+v_p(ell). Both bounds are attainable whenever k>=2 and A has at least two classes: for the latter take k-1 copies of one minimal label and one copy of a second-minimal distinct class. Its unique distinguished cycle forces the stabilizer to be exactly <s>. If k=1, C_P(s)=<s>=P, so the first bound is no larger than the second and already attains the minimum. If A is trivial, only the first option occurs. This proves the regular-top formula with the stated infinity convention.

When P is abelian, |C_P(s)|=N, and the possible ell are exactly the divisors of its exponent E. For d=0 choose ell=1, which minimizes min(v_p(N),v_p(ell)+delta_p). For d>=1, replacing ell by ell*q for a prime q with ell*q|E decreases (N/ell)d by at least 1, whereas the other summand increases by at most 1 (and only if q=p). More explicitly, writing k'=N/(ell*q)>=1, the decrease is (q-1)k'd>=1. Thus the objective cannot increase along any chain of divisors up to E; the exponent attains a minimum. This yields the abelian and cyclic specializations.

For cyclic p-power top C_(p^a), a further exact witness observation is useful. Write w=w(A), with at least one witness by convention. If d_p>0 or delta_p>=a, the w full-cycle labels attain the entire gcd, and w(W)=w(A). If d_p=0 and delta_p<a, then

    w(A) <= w(W) <= w(A)+1.                                (4.1)

For proof of the lower bound in both regimes, assign to each wreath witness one of its cycle labels. At every prime ell!=p for which the wreath witness attains the minimal valuation d_ell, every cycle label is d_ell-minimal (if d_ell>0, the witness must have only one cycle). If d_p>0 and the witness attains d_p+a, writing its cycle length p^j gives lower bound p^(a-j)d_p+j >= d_p+a, because p^b>=b+1; equality forces every label p-minimal. If d_p=0 and a p-optimal witness had no p-minimal label, then all labels have valuation >=delta_p when delta_p>0. A single cycle adds a, too large. For >=2 cycles and delta_p>0 the sum is >=2delta_p, greater than min(a,delta_p). For delta_p=0, no p-minimal label already gives positive valuation. Hence every p-optimal witness has a p-minimal label. Selecting it when necessary gives a base witness for every prime covered by the wreath witness. This proves w(A)<=w(W).

The upper bound follows from w full-cycle labels, plus one base tuple consisting of a minimal label in t-1 positions and a distinct second-minimal label in one position whenever delta_p<a,d_p=0. This latter tuple has top stabilizer identity and valuation delta_p. Equality (4.1) is sharp for nontrivial abelian A of order coprime to p: w(A)=1, w(W)=2, since a full-cycle centralizer is larger than |A| and a multi-cycle centralizer is at least |A|^2.

There is an exact finite set-cover criterion for the remaining ambiguity in (4.1). For a base class i, let M_i be the set of primes ell dividing |A| with ell!=p and v_ell(c_i)=d_ell. Let pairs (i,j) range over distinct labels with v_p(c_i)=0,v_p(c_j)=delta_p. For such a pair define

    B_ij = {ell!=p : ell divides |A|, d_ell=0,
                     ell does not divide c_i c_j}.

Then in the exceptional regime d_p=0,delta_p<a,

    w(W) = 1 + min_{(i,j)} tau({ell| |A|, ell!=p} minus B_ij),

where tau(X) is the least number of sets M_i covering X (tau(empty)=0). Indeed any p-optimal witness has trivial top projection: if delta_p>0 there is a unique p-minimal label, and a uniform label gives top p-valuation at least a; a nonuniform labeling costs at least delta_p plus v_p(ell), forcing ell=1. If delta_p=0 the same follows from the cycle-rotation factor alone. Such a p-optimal base tuple must contain two distinct labels, and when delta_p>0 exactly one is nonminimal with valuation delta_p. It can therefore be replaced by a single-distinguished-label base tuple as above without losing any prime-minimality: for ell!=p, d_ell>0 cannot be attained by a multi-cycle witness, and d_ell=0 is attained only if every label is ell-free. Every other witness can be replaced by a full-cycle one of its labels, preserving all non-p minima. Keep only one p-optimal tuple; these replacements establish the exact criterion. Thus the residual witness problem is bounded by a small explicit base-class set cover rather than requiring wreath-group enumeration.

## 5. Iterated prime wreaths: exact multiplicities and a new source of defect

For W=A wr C_p, use the two kinds of conjugacy classes. A nonidentity projection to C_p has one p-cycle and one A-class label; distinct labels and distinct nonidentity projections give distinct W-classes. The centralizer is p c_i. In the identity projection, conjugacy classes are cyclic orbits of p-tuples of A-class labels. Constant tuples have centralizer p c_i^p; nonconstant tuples have orbit length p and centralizer prod c_i.

Let P_A(z)=sum_i z^{v_p(c_i)}, a polynomial counting classes by centralizer valuation. The preceding classification gives the exact polynomial identity

    P_W(z) = (P_A(z)^p - P_A(z^p))/p
               + z P_A(z^p) + (p-1)z P_A(z).              (5.1)

The first summand has nonnegative integer coefficients because it counts the free cyclic orbits of nonconstant words. For the valuation at ell!=p the same identity holds with each prefactor z replaced by 1. In particular no other prime valuation of the defect changes, as also follows from section 4.

Let d,h be the least exponent and its coefficient in P_A. Reading the lowest term of (5.1):

* d>0: d'=d+1. The number h' of minimal classes is (p-1)h, except p=2,d=1, when it is h+binom(h,2). This exception arises because 2d=d+1.
* d=0,h=1: d'=1; h'=p+h_1, where h_1 is the coefficient of z in P_A.
* d=0,h>=2: d'=0; h'=(h^p-h)/p.

If p>=3, the last expression is >=2 for h>=2 (already 2 at p=3,h=2 and increasing thereafter); hence a positive population of at least two minimal classes can never collapse to one. If p=2, h'=h(h-1)/2 equals 1 at h=2, equals 3 at h=3, and is >=h for h>=3. Iterating proves the exact formulas in section 1. This is not only defect amplification: an initial full-index group can acquire a prime-power defect due to the scarcity of minimal conjugacy classes.

For example, the only odd centralizer class in Sym(5) is a 5-cycle, of order 5. Its centralizer gcd is 1 (the 4-cycle has centralizer 4). Therefore the k-fold binary wreath extension of Sym(5) has exact defect 2^k. For Sym(8) the distinct-odd-part partitions 7+1 and 5+3 are exactly the odd-centralizer classes, with coprime orders 7 and 15; hence its k-fold extension has exact defect 2^(k-1) for k>=1. These are full-index starting almost simple groups. Their defects arise only after permuting several simple factors.

For every prime p, a full-index solvable starting group with precisely one p-free centralizer class is A=AGL_1(q) with q a prime power and p|q-1 (choose q=2^(p-1) for odd p, q=3 for p=2). Its translations form one nonidentity conjugacy class with centralizer q, while each nonidentity multiplier has centralizer q-1 and the identity has order q(q-1). Thus D(A)=1 and h_p=1. Iterated prime-cycle wreathing yields exact p^k, with no other quasi-central prime. These are centerless solvable groups.

Finally every prime power p^e occurs in a centerless monolithic group with a nonabelian socle. For odd p take the known original family A=PGL_p(Q^p) semidirect C_p, with Q a prime power congruent to 1 mod p, whose exact defect is p (Agent49/Agent30, reviewed original). For p=2 use PGL_2(9) semidirect C_2, of defect 2 by the rank-one theorem. If e>=2, wreath once by regular C_(p^(e-1)); section 4 gives defect exactly p^e, with no other prime introduced. The case e=1 is the base group itself. The same conclusion for p=2 follows independently from the Sym(5) construction above, starting at defect 1. For a general integer D>=1, direct products of these examples yield exact defect D among centerless groups with semisimple socle.

Here is the monolith check, including the iterated examples. If A has a unique minimal nonabelian normal subgroup S, with S a direct product of isomorphic nonabelian simple factors and C_A(S)=1, and P is a faithful transitive permutation group, then N=S^t is minimal normal in A wr P: its simple factors form one orbit under the whole wreath group (A acts transitively on the factors of S by minimality). An element centralizing N must fix every coordinate and hence have trivial top component; its base components lie in C_A(S)=1. Thus C_W(N)=1. Any normal subgroup M disjoint from N commutes with N, and is trivial. This proves N is the unique minimal normal subgroup, W is centerless, and the construction can be iterated. The solvable affine examples are also centerless by the elementary fact Z(A wr P)=1 for centerless A and faithful P (centralizing the base forces trivial top, then trivial base).

## 6. Restricted socle defect and an exact factorial gcd

Let U be a nonempty union of A-conjugacy classes, with h such classes and centralizer orders c_1,...,c_h. In the identity projection of the symmetric wreath product, the exact orders on U^t are

    prod_i c_i^{m_i} m_i!,  m_i>=0, sum m_i=t.

For each prime p let v_i=v_p(c_i), sorted nondecreasing. Define

    F_v(t) = min_{sum m_i=t} sum_i (v_i m_i + v_p(m_i!)).

This is exactly v_p(D_{U^t}(W)). There is a useful exact digit recursion, valid for t>=p, with F_v(0)=0 and F_v(t)=t min_i v_i when 0<=t<p:

    F_v(t) = min_Q [F_{p v+1}(Q) + R_v(t-pQ)],              (6.1)

where max(0,ceil((t-h(p-1))/p))<=Q<=floor(t/p), and R_v(R) is the minimum of sum v_i r_i with 0<=r_i<=p-1,sum r_i=R. The latter is obtained simply by filling the lowest weights first. Indeed put m_i=p q_i+r_i. Legendre's recursion v_p(m_i!)=q_i+v_p(q_i!) separates the quotient and residue optimizations exactly; any residue vector is compatible with any quotient vector having the required totals. No approximation or balancing heuristic is involved.

For equal weights v_i=0, write f_p(t,h)=F_0(t). Then the quotient recursion is f_p(t,h)=Q+f_p(Q,h), with the smallest feasible Q, since f_p(Q,h) is nondecreasing (from any larger tuple remove one entry; no factorial exponent increases). Thus

    Q = max(0,ceil((t+h)/p)-h),
    f_p(t,h)=sum_{j>=1} max(0,ceil((t+h)/p^j)-h)
            =sum_{j>=1} max(0,floor((t+h-1)/p^j)-h+1).

The iterated ceiling identity follows from ceil(ceil(x/a)/b)=ceil(x/(ab)) for positive integral a,b; clipping at zero is harmless. This proves an exact factorial-gcd identity, independently of any group:

    gcd_{m_1+...+m_h=t} prod_i m_i!
      = (t+h-1)! / prod_{j=1}^{h-1} lcm(1,...,floor((t+h-1)/j)).   (6.2)

To see the last equality directly at a prime p, set N=t+h-1. Legendre gives v_p(N!)=sum_{a>=1} floor(N/p^a); the amount subtracted in (6.2) is

    sum_{a>=1} min(h-1,floor(N/p^a))
       = sum_{j=1}^{h-1} floor(log_p(N/j)),

which is the valuation of the denominator. Equivalently that denominator is the lcm of all products of h-1 distinct integers in [1,N], because for each p one may choose the h-1 largest individual p-valuations simultaneously. For h=2 this recovers the classical lcm-of-binomial-coefficients identity; we do not claim priority for this arithmetic identity itself.

Write d=min_i v_i, h_min=#{i:v_i=d}. For general weights,

    td+f_p(t,h) <= F_v(t) <= td+f_p(t,h_min) <= td+v_p(t!).

The lower bound holds termwise; the upper bound uses only minimal classes. If p does not divide |A| all weights are zero, so equality holds in the lower bound. If p divides |A|, the excess over the lower bound is at most

    v_p(t!)-f_p(t,h) <= (h-1)floor(log_p(N)),

by (6.2) and v_p(t!)<=v_p(N!). Multiplying gives the claimed integer E_t and polynomial bound. In particular for primes p not dividing |A|, the restricted defect is divisible by p iff t>h(p-1), with exact exponent f_p(t,h). This criterion is independent of the global defect, and exhibits arbitrarily many quasi-central primes in the restricted centralizer gcd, even when the unrestricted wreath product is full index.

For the asymptotic, use (6.2), Stirling's formula and the prime number theorem in the form psi(x)=log lcm(1,...,floor(x))=x+o(x). With h fixed,

    log F_h(t)=log((t+h-1)!)-sum_{j=1}^{h-1} psi((t+h-1)/j)
             =t log t -(1+H_{h-1})t+o(t).

The log of E_t is O_{A,h}(log t), yielding the formula in section 1. The global symmetric defect is <=D(A)^2 and cannot be realized by any collection of U^t witnesses once t is sufficiently large, because the restricted defect is then strictly larger.

For regular top P the analogous restricted-base formula is even simpler: at projection identity the regular action has trivial one-point stabilizers, so a uniform minimal tuple and a single-distinguished-label tuple give exactly

    v_p(D_{U^t}(A wr_reg P))
         = t d_{U,p}+min(v_p(|P|),delta_{U,p}),

where the second-minimum gap is computed only among A-classes contained in U. The same proof as section 4 applies, including t=1 and h=1.

## 7. Scope and reproducibility

The above results extend the exact almost-simple gcd and witness-number program in a direction not covered by the classification of individual simple socles: homogeneous transitive products of simple socles. They settle the exact gcd for all natural symmetric/alternating tops, arbitrary regular tops, and the iterated prime-Sylow top family, and give exact and asymptotic intrinsic base/socle obstructions. Arbitrary intermediate subgroups of Aut(S) wr Sym(t) need not contain the full base A^t; no claim is made for all such groups. The exact general-top formula (2.1) is a starting point for that frontier.

The standard wreath-product conjugacy and centralizer formula is prior (arXiv:2107.04645 and earlier Specht/Ore theory). A scoped 5 December 2026 search for quasi-central primes/full-index groups and wreath products did not locate the exact gcd formulas or defect-multiplicity iteration stated here; it is not a comprehensive priority certification. The affine and symmetric examples are elementary consequences. The primary almost-simple Conjecture 1 was already resolved and counted; this new work is a companion, not a second solution count. The prime-number-theorem asymptotic is conditional only on the classical theorem, not on a new conjecture.

Exact independent parameter-enumeration diagnostic: [wreath_defects_agent19.py](../sims/wreath_defects_agent19.py). The local run passes 90 symmetric/alternating colored-partition cases, 70 regular-top label enumerations (including nonabelian dihedral tops), 54 iterated cyclic class-count checks, and 704 factorial optimization checks. These bounded arithmetic checks are not a substitute for the proofs above. Source group examples are also explicitly checked by ordinary symmetric-group cycle partitions.

Next proof obligations: independent review of the regular-top second-minimum lemma and the factorial gcd identity, literature priority, and extension from full wreath products to intermediate transitive groups over S^t. No additional original count until an independently verified, precisely sourced open statement is resolved.
