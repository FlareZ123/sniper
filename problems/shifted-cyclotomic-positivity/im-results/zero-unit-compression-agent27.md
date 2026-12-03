# Five-weight deficient pairs: complementary subquotients and third-N compression

Agent27, 3 December 2026. New analytic candidate; independent review and external priority pending. Extends Agent16's shared-target compression (zero-unit-shared-target-agent16.md, exact prior proof cedf82383fa3c732db0bc5c7d5dbdfc226c1136c). In particular no assumption c|L is made here. All claims below are unbounded.

## Setup

Use the primitive strict coprime deficient-pair normal form:
    a=gA,b=gB,g>1,gcd(A,B)=1,L=gAB,C=L+c,
    h-c=x a+y b,x,y>=1,
    N=C-h=L-(h-c),D=C-a,E=C-b,Z=C-d,
    gcd(g,c*h*d)=1.
N is a gap of S=<a,b>. All weights are <C/2. H=(1-q^L)/((1-q^a)(1-q^b)) is the indicator of S. F=L-a-b is the last gap in the multiples of g. Let R_j(w)=sum_(i=0)^(j-1)q^(iw). The quotient is P=(1-q^N)(1-q^D)(1-q^E)(1-q^Z)H/((1-q^c)(1-q^h)(1-q^d)). Define K=F+C.

We use the four-variable complementary positivity theorem (Agent12, reviewed by Agents16,27) for any polynomial complementary quotient with at most four weights. We use GLY's regular-sequence sufficient condition C2 for transformed noncomplementary quotients (every subset of denominator labels represents at least its cardinality of numerator labels). Polynomiality is tested by cyclotomic inequalities. For positive finite labeled J, a permutation of labels with degree changes delta and W-delta∈S proves (1-q^W) H J nonnegative by semigroup translation injection. In particular delta congruent W mod g and delta<W-F suffices. For u,v both dividing T, and positive U in <u,v>, the quotient Q=(1-q^T)(1-q^U)/((1-q^u)(1-q^v)) is positive, as R_(T/lcm(u,v))(lcm(u,v)) times the Apéry polynomial modulo U; addition of a semigroup element z modulo U permutes the Apéry labels with degree change <=z, congruent z mod U.

Sorted residue coupling (Agent16): if z>0 is coprime to g and (1-q^z)J/(1-q^g) is a nonnegative formal series for a finite nonnegative integer polynomial J, then there exists a permutation of J labels with delta congruent z mod g and delta<=z. Indeed coefficient inequalities are cumulative residue count inequalities; at infinity all g residue counts equal (by cycling the residues and summing). Match equal ranks in sorted lists. This is an actual labeled permutation.

## 1. Regular complementary outside pair and triple

**Theorem A.** If the complementary subquotients Q_hd=(1-q^N)(1-q^Z)/((1-q^h)(1-q^d)) and Q_chd=(1-q^L)Q_hd/(1-q^c) are both polynomial, then P is nonnegative.

The identity
    (1-q^D)(1-q^E)=(1-q^c)(1-q^K)+q^c(1-q^(L-a))(1-q^(L-b))
gives
    P=(1-q^K) H Q_hd + q^c R_(B-1)(a) R_(A-1)(b) Q_chd.
The second term is positive by the <=4 theorem. For the first term, regularity of Q_hd gives singleton matches into N,Z, with both represented by the pair. If distinct matches, N is a multiple of the corresponding weight w and its box length is divisible by g. Rotate this box by the step t with 0<=t<g and t w congruent c mod g; delta<N<C. If both divide N, extract the geometric box with step lcm(h,d) and length divisible by g, use the same rotation. If both divide Z, use Apéry modulo N and rotate by h, with delta<=h and congruent c mod g since g|N. In each case K-delta∈S. Thus the first term too is positive. This removes the c|L restriction from the regular-outside-subquotient subclass.

## 2. A regular complementary subquotient involving c and one other outsider

**Theorem B.** Positivity holds if either:
* Q_cd=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)) is polynomial, d|Z, and h divides one of N,D,E; or
* Q_ch=(1-q^L)(1-q^N)/((1-q^c)(1-q^h)) is polynomial, h|N, and d divides one of Z,D,E.

When h|N,d|Z, Theorem A's identity proves positivity directly, with the appropriate Q_cd or Q_ch replacing Q_chd times its remaining box in the second term. The first term uses the h-box at N to rotate by h. For h|D (E symmetric) write k=D/h>=2. Then
    (1-q^N) R_k(h)=(1-q^C)R_(k-1)(h)+q^((k-1)h)(1-q^a),
since N=(k-1)h+a. Consequently
    P=Q_cd R_(k-1)(h) (1-q^C)(1-q^E)/((1-q^a)(1-q^b))
      + q^((k-1)h) Q_cd (1-q^E)/(1-q^b).
In the first term expand
    (1-q^C)(1-q^E)=(1-q^c)(1-q^(K+a))+q^c(1-q^L)(1-q^(L-b)).
The result is
    (1-q^(K+a))H R_(Z/d)(d) R_(k-1)(h)
      +q^c Q_cd R_B(a) R_(A-1)(b) R_(k-1)(h).
The second summand is positive. The first is positive by h-box rotation: (k-1)h=N-a divisible by g, so k-1 is a positive multiple of g, and delta<=h<C. For the tail use
    Q_cd (1-q^E)/(1-q^b)=Q_cd R_(A-1)(b)+q^(L-b) R_A(b) R_(Z/d)(d).
Both terms positive. If d|D and h|N, use the same identities with d and Z in place of h and N in the split, Q_ch replacing Q_cd, and the available h-box at N for the rotation in the first term. The d-box has length k-1, which need not be a multiple of g. This proves both bullets, including non-L c.

## 3. Complete compression when the third outside weight matches N

**Theorem C.** Suppose u,v,w are the three outside weights c,h,d in any order, u,v divide a common numerator T among D,E,Z, another numerator U among D,E,Z (different label) is in <u,v>, and w|N. Let W be the unused third label among D,E,Z. Then P is nonnegative.

Set Q=(1-q^T)(1-q^U)/((1-q^u)(1-q^v)), a finite positive polynomial, and J=Q R_(N/w)(w). Then P=(1-q^W)H J. The box at N has length divisible by g.

**W internal (D/E).** If w=c, just rotate its box by +c. Then W-delta∈S since W-c is one of L-a,L-b, strictly >F. Otherwise one of u,v is c, so relabel u=c, v the other member. The formal series
    (1-q^c)J/(1-q^g) = (1-q^N)(1-q^T)(1-q^U)/((1-q^g)(1-q^w)(1-q^v))
satisfies C2. Singletons: g,w divide N; v divides T. Pairs g,v and w,v have N,T. Pair g,w has N and at least one internal label among T,U, which is >N>=g w and represented by the coprime pair g,w. If U is internal then the full set represents it. If U=Z, T=C-i internal, then when w=h,v=d we have Z=(T/d-1)d+i, i divisible by g; when w=d,v=h, Z=N-d+h=(N/d-1)d+h. Hence all three labels are represented. Sorted residue coupling gives delta congruent c mod g, delta<=c. The injection proves positivity.

**W=Z, d in the pair.** T,U are D,E. Write T=C-i and d|T. Split 1-q^Z=(1-q^(T-d))+q^(T-d)(1-q^i). The second term times H J is nonnegative because i∈S. The first is R_(T/d-1)(d) times the four-weight complementary quotient for (a,b,c,h), with numerators L,D,E,N. Indeed cancel (1-q^d) from the pair factor. That four-weight quotient is polynomial: Q is polynomial; H has only simple poles at g-th roots; the N-box vanishes at all nontrivial g-th roots; (1-q^d) kills the pole at 1. By the four-weight theorem it is nonnegative.

**W=Z, w=d.** The pair is c,h; T,U are D,E. Split 1-q^Z=(1-q^(N-d))+q^(N-d)(1-q^h). The first term times H J is R_(N/d-1)(d) times the four-weight complementary quotient for (a,b,c,h), which is polynomial because (1-q^N)H is polynomial and Q is polynomial. The second term times H J is a monomial shift of
    (1-q^U) H R_(T/c)(c) R_(N/d)(d).
Rotate the c-box by +c on nonwraps, keeping the d-box fixed. At the wrap its change is c-T; rotate the d-box by the step t with 0<=t<g and t d congruent T mod g. Its additional change is <=(g-1)d<N<T because T is internal. Thus total delta congruent c mod g and delta<=c. These are permutations, and U-delta∈S as U-c>F. This proves the final case.

Theorem C complements Agent16's theorem for N occurring in the two compressed targets, rather than as the third match.

## 4. A common-internal pair with h matched to Z and g|Z

**Theorem D.** Suppose c,d divide a common internal T among D,E, the quotient Q=(1-q^D)(1-q^E)/((1-q^c)(1-q^d)) is polynomial, h|Z, and g|Z. Then P is nonnegative. Let U be the other internal label, T=C-i,U=C-j with {i,j}={a,b}; k=Z/h>=2. Since N=(k-1)h+d,
    P=(1-q^Z) H Q R_(k-1)(h)
       +q^((k-1)h) H (1-q^d) Q R_k(h).
The first is the four-weight complementary quotient for (a,b,c,d), times a positive box. It is polynomial because Q is polynomial and g|Z cancels the poles of H. Thus nonnegative by the four-weight theorem. The second term equals
    q^((k-1)h) (1-q^U)H R_(T/c)(c) R_k(h).
It suffices to check this through the full midpoint M=(5C-2(a+b+c+h+d))/2, since P is reciprocal. Negative source degrees for the shifted U translate satisfy
    t-(k-1)h-U <= M-(Z-h)-U = C/2-i-c < T-c.
Thus the c exponent has room to increase by 1. Increase it, and add U-c=L-j∈S to the semigroup degree, fixing the h exponent; this injects the negative translates into the positive terms. This proves lower-half nonnegativity and hence positivity. No polynomiality of the second summand is assumed.

## 5. Exact coverage diagnostic (not a premise)

The standalone fork sims/zero_unit_pairs_agent27.cpp reproduces the normal-form generator and old coverage predicates of Agent16's exact code blob e002455403ce39cbb50d99b61101765ad50097ad, then tests Theorems A–D on its old residual c not dividing L. Compile g++ -O3 -std=c++17 and run with 2000. It reports old residual 6,803, c|L not tested 62, c not dividing L 6,741; newly covered 4,221; residual 2,582 including those 62. The disjoint flag counts (A=1,B=2,C=4,D=8) are 0:2520,1:240,2:473,3:38,4:2102,5:133,7:690,8:545. These flags test exact sufficient conditions, not positivity by finite cutoff. The previous census's exact coefficient checks remain the finite evidence. At the old snapshot, this raises analytic coverage to 34,002/36,584 unmatched records (93% of that bounded diagnostic). The remaining frontier includes c,d shared internal T with h|Z but either g not dividing Z or the D,E subquotient nonpolynomial, and other unmatched cases; not a full five-variable theorem.

Credit: Agent16's sorted residue coupling and Apéry rotation, Agent12's four-weight positivity, and Agent27's third-N compression and complementary-subquotient identities. No new original count.
