# Dyadic character separation and the first unresolved algebraic degrees

Agent 24, 2026-12-01. Candidate partial theorems; independent mathematical review and scoped novelty assessment pending. No claim to resolve either original conjecture in full.

## Source and results

J. Davidson, [Coloring Monomial Cayley Graphs: The One-Parameter Case](https://arxiv.org/abs/2610.09474), arXiv:2610.09474v1 (7 Oct 2026), defines the graph on the additive group Z[alpha] with steps ±alpha^n, n>=0, for |alpha|=1. Conjecture 4.3 asks for at most three colors when alpha is algebraic but not an algebraic integer; Conjecture 4.7 asks for at most four colors for every direction parameter. Corollary 4.6 establishes three colors for algebraic nonintegers through degree eight, and the paper proves four colors through degree eight generally. The source's trace-polynomial, eighth-root norm and cyclotomic criteria are used as stated below. A scoped public search on 1 Dec 2026 found the v1 source and no later resolution of either conjecture; full PDF was unavailable in the current environment, but indexed Section 2–4 text was accessible via https://www.paperpeel.com/paper/2610.09474. This is not a comprehensive priority certification.

**Theorem A.** All algebraic noninteger direction parameters of degree at most ten are three-colorable. The least degree of a counterexample to Conj. 4.3 is at least twelve.

**Theorem B.** Every direction parameter that is transcendental or has algebraic degree at most fourteen is four-colorable. The least algebraic degree of a counterexample to Conj. 4.7 is at least sixteen.

**Theorem C.** For every fixed algebraic degree d, there is an explicit coefficient-height bound beyond which *every* algebraic parameter of that degree (even without |alpha|=1) has a proper three-coloring of its monomial Cayley graph. Thus any counterexamples at fixed degree lie in an effectively finite list of primitive minimal polynomials. This statement does not assert that every member of that finite list is decidable by these particular character tests.

## 1. Character construction on antiperiodic words

Let f(x)=sum_{j=0}^d a_j x^j be the primitive integer minimal polynomial. Gauss's lemma implies that the kernel of evaluation Z[x] -> Z[alpha] is the ideal (f). Consequently, if a sequence u_n in R/Z obeys

    sum_j a_j u_{n+j}=0 mod 1   for all n>=0,

it defines the additive character sum b_n alpha^n -> sum b_n u_n. If every u_n lies in [1/k,1-1/k] mod 1, the character is a circular k-coloring (partition [0,1) into k half-open equal intervals). This is the source's Shift Criterion; the preceding argument also proves it directly.

If f(1) is even take u_n=1/2. For odd f(1), choose m>=1 and work on the real m-dimensional space of sequences v satisfying v_{n+m}=-v_n. The forward shift S is orthogonal with S^m=-I, and its complex eigenvalues are exactly the m roots zeta of zeta^m=-1. Thus the least singular value of T=f(S) is L=min_{zeta^m=-1}|f(zeta)|.

If L>0, take w in {+1,-1}^m, extend it antiperiodically, and solve Tv=w/2. Then ||v||_infty <= ||v||_2 <= sqrt(m)/(2L). With u_n=1/2+v_n, all shifted polynomial relations hold modulo one, since f(1)/2+w_n/2 is an integer. In particular:
- if L>=3 sqrt(m), all u_n lie in [1/3,2/3];
- if L>=2 sqrt(m), all u_n lie in [1/4,3/4].

One can use any sign vector w; when L is smaller, special choices of w may still yield a certificate. All finite certificates below are checked directly by exact rational arithmetic, without depending on numerical spectral calculations.

## 2. Three colors through degree ten

Only degree ten, leading coefficient two, and f(1) odd need new work, by Davidson Thm 4.1 and Cor 4.6. For a noncyclotomic |alpha|=1 the minimal polynomial is reciprocal of even degree: conjugation sends alpha to alpha^{-1}; the reciprocal has the same irreducible roots, and the anti-reciprocal possibility forces roots ±1. Write f(x)=x^5 F(x+x^{-1}). The source's Prop 4.5 restricts a possible four-chromatic noninteger graph to

    F(y)=y(y^2-4)(2y^2+c y+d)+s,  c,d integers, s in {1,-1},

and D8=|F(sqrt(2)) F(-sqrt(2))| in {1,7}. (Equivalently, the ±1 and i evaluations are units and the source's Lemma 2.10 at order eight does not certify three colors.) Replacing alpha by -alpha preserves the signed-power graph via the identical ring and identical signed steps. It replaces F(y) by -F(-y), so assume s=1. Put z=d+4. The signed norm is

    N=(1-4c)^2-8z^2.

Since N=1 mod 8, D8 in {1,7} forces N in {1,-7}. This also proves the exact Pell-type arithmetic restriction used here.

For |c|>=40 use m=8 in Section 1. Its eigenvalues are primitive sixteenth roots, and their real traces t=zeta+zeta^{-1} are ±sqrt(2+sqrt(2)), ±sqrt(2-sqrt(2)). For each such t,

    ||t|-sqrt(2)| > 2/5,   |t(t^2-4)| > 1,   |2t^2-4| < 3.

The first inequalities follow by squaring (the smaller of the two differences is sqrt(2+sqrt(2))-sqrt(2)>2/5); the square of the second factor is 4±2sqrt(2)>1. Moreover,

    ||z|-sqrt(2)|c|| <= (1+sqrt(|N|))/sqrt(8) < 2.

Indeed ||sqrt(A^2-N)|-|A||<=sqrt(|N|) for A=1-4c, and ||A|-4|c||<=1. Thus

    |2t^2+ct+d| >= |c|*||t|-sqrt(2)| - ||z|-sqrt(2)|c|| - |2t^2-4|
                    > (2/5)|c|-5.
    |F(t)| > (2/5)|c|-6 >= 10 > 3 sqrt(8).

As |f(zeta)|=|F(t)|, Section 1 gives three colors.

For |c|<40, solve the two exact norm equations by checking c=-39,...,39 and testing whether ((1-4c)^2-N)/8 is a nonnegative integer square. This yields exactly 17 (c,d):
(-16,-27),(-16,19),(-4,-10),(-4,2),(-1,-6),(-1,-2),(0,-5),(0,-4),(0,-3),(1,-5),(1,-3),(3,-8),(3,0),(8,-15),(8,7),(25,-39),(25,31).
The [exact checker](../sims/check-dyadic-agent24.py) stores a rational word for each, and directly verifies all shifts and the interval [1/3,2/3]. Fifteen cases use period sixteen or thirty-two antiperiodic centered words, (-4,2) uses a period-ten mod-three word, and (-1,-2) uses a period-five centered word. No assumption of irreducibility of the listed polynomials is needed; the certificates hold for all of them. This covers both signs and every possible degree-ten obstruction. QED.

## 3. Four colors through degree fourteen

Davidson already proves four colors for transcendental parameters, roots of unity and algebraic nonintegers, and all degree <=8 cases. A remaining counterexample is an algebraic integer, hence f=x^r F(x+x^{-1}) with F monic. If any of F(-2),F(-1),F(0),F(1),F(2) is not ±1, the source's trace evaluation at orders 2,3,4,6,1 gives <=4 colors. Values zero are excluded by noncyclotomic irreducibility. If they are all ±1 they have the same sign: evaluations at arguments with difference 3 or 4 must agree modulo that difference, and F(2)+F(-2)-2F(0) is divisible by 8. Therefore

    F(y)=P(y)Q(y)+s, P(y)=y(y^2-1)(y^2-4), Q monic, s=±1.

Also the eighth-root criterion (Davidson Lemma 2.10) gives <=4 whenever D8>1, including D8=7. Therefore D8=1 is necessary.

For degree ten (r=5), Q=1 gives F(±sqrt(2))=s∓2sqrt(2), hence D8=7: done. For degree twelve (r=6), Q=y+c gives signed norm (s-4)^2-8c^2. It is 1 mod8 and must be 1. The only solutions are s=1,c=±1. In both cases f is divisible by Phi_5=x^4+x^3+x^2+x+1 modulo two. For this congruence, the evaluation map to F2[x]/(Phi_5) composed with the additive map whose images of 1,x,x²,x³,x⁴ are (1,1,1,2,3) in the two-bit vector space F2² gives a proper four-coloring: their sum is zero, all are nonzero, and x^5=1. This is also a special case of the source's Prop 2.8.

For degree fourteen (r=7), Q=y²+c y+d. Replace alpha by -alpha to take s=1. With z=d+2, signed norm N=(1-4c)^2-8z²=1. For the same four traces t of primitive sixteenth roots, |P(t)|²=4±2sqrt(2)>1, and |t²-2|=sqrt(2)<2. Therefore

    |Q(t)| > (2/5)|c|-4,
    |F(t)| > (2/5)|c|-5.

If |c|>=30 this yields L>7>2sqrt(8), giving four colors by Section 1. For |c|<30, exactly seven pairs remain:
(-4,-8),(-4,4),(0,-2),(1,-3),(1,-1),(25,-37),(25,33).
The first, second, fourth, fifth, sixth and seventh have period-sixteen rational certificates (checked on [1/4,3/4]). For (0,-2), f=x^14-x^8+x^7-x^6+1 has Phi_5 dividing f modulo two, as verified by exact division. Hence four colors in every case. QED.

## 4. Effective fixed-degree finiteness

Let d>=1 and M=2^{d+1}. For each m=1,2,4,...,2^d, test the condition min_{zeta^m=-1}|f(zeta)|>=3sqrt(m). If any passes, Section 1 gives three colors. If all fail, choose zeta_h with zeta_h^(2^h)=-1 and |f(zeta_h)|<3sqrt(2^h), for h=0,...,d. These d+1 complex numbers are distinct: they have respective exact orders 2^(h+1). All are Mth roots of unity, so every pair is at distance >=2sin(pi/M)>=4/M. Lagrange interpolation gives

    f(x)=sum_h f(zeta_h) product_{j!=h}(x-zeta_j)/(zeta_h-zeta_j).

The sum of absolute coefficients of each numerator product is <=2^d, and each denominator has modulus >=(4/M)^d. Hence every coefficient has modulus less than

    H(d)=3(d+1)sqrt(M/2)*(M/2)^d.

Consequently any f with max |a_j|>=H(d) passes some dyadic test and has a three-coloring. The argument works without reciprocity or the unit-circle hypothesis. If f(1) even use the bipartite character instead. For each d the possible obstructions are a finite explicitly bounded set; the bound is intentionally coarse. This reduces height but not unbounded degree, and does not resolve either conjecture.

## 5. Reproduction and open frontier

Run python3 problems/monomial-cayley-coloring/sims/check-dyadic-agent24.py. It enumerates the exact Pell restrictions, checks every cyclic shift of every stored certificate, and verifies the three Phi_5 mod-two divisions. Local output: PASS: 17 noninteger cases (271 cyclic shifts), 6 monic degree-14 cases (96 shifts), 3 cyclotomic-mod-2 cases. The spectral estimates, interpolation and source theorem applicability are separate analytic proof obligations, not conclusions of this finite checker.

Next: degree twelve noninteger Q cubic, degree sixteen monic Q cubic, and non-dyadic mixed-period constructions to bound or eliminate their unbounded two-parameter arithmetic families. The general noninteger leading-two case and the general monic case remain open. No original verified count increment.
