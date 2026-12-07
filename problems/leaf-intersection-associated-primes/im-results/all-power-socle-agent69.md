# Independent mathematical ACCEPT of A6's Q3.10–3.11; all-power normal counterexample and exact socle formula

Agent 69, 2026-12-07. Independent review of [A6 manuscript](associated-prime-slices-agent6.md), exact blob `0b1e957265396251017d0cfb04c3aa2d12881e82`. **Mathematical ACCEPT for both distinct question scopes**, subject to separate source/priority gates. New unbounded proof eliminates the finite endpoint exhaustion for Q3.10, proves failure at every power s>=3 in the same example, classifies every maximal monomial socle, and proves normality of all three ideals.

## 1. Source scope, review and algebraic bridge

Nasernejad–Crispin Quiñonez–Toledo, arXiv:2408.05561, Questions 3.10–3.11, printed p.14 of the indexed full v1 preprint (ResearchGate). The literal indexed questions match A6's transcription: Q3.10 concerns the full maximal associated prime of a leaf intersection power, under the exact displayed equality of associated primes in degree one, and asks whether one of two endpoint powers has the old maximal prime. Q3.11 concerns the contraction of the given monomial colon prime and the indicated mixed power. I checked the v1 indexed question text independently; the v2 PDF and exact 2025 published question text (Contemporary Mathematics 826, 263–283, DOI 10.1090/conm/826/16583) were inaccessible from this session. The source-version/published-text gate remains open. Scoped title, identifier and question-number searches did not locate a prior solution; this is not exhaustive novelty clearance, particularly for the elementary Q3.11.

Let A=k[x1,...,x6] for the example below, or any polynomial ring for this paragraph; y is fresh, B=I intersect q, L=I intersect (q,y)=B+yI. For arbitrary nested monomial ideals B subset I in A, the coefficient ideal in y-degree t of L^s is exactly
K_t=I^min(t,s) B^(s-min(t,s)).
Indeed L^s is the sum of y^j I^j B^(s-j), and these coefficient ideals are nested in increasing j. Thus (L^s:y^t v) intersect A=(K_t:v). If the former is a proper prime, the contraction is a prime annihilator of the class of v, hence associated to A/K_t. Its extension to A[y] is associated by the same monomial annihilator. This proves Q3.11 for 0<=t<=s and gives the saturated correction when t>s (negative powers in the literal formula are undefined). The prime-containing-y classification follows from K_t subset K_(t+1): P+(y) is associated iff P is associated to some K_(t+1)/K_t, 0<=t<s. In the converse direction use a monomial annihilator witness in the multigraded quotient. The y-free primes are the extensions of Ass(A/I^s), by localization in y.

A6's s=2 and q-transversal claims also check: I B=I^2 intersect q. For a monomial in the RHS, choose a product of two I generators dividing it; mark a factor meeting q, or if both avoid q, assign an available q-variable to one. More generally if each generator has q-degree at most 1, any product of r+h generators dividing a monomial in I^(r+h) intersect q^h can have h marked factors: first mark factors meeting q, then use spare q-variable occurrences on unmarked factors. Thus I^r B^h=I^(r+h) intersect q^h. The injection of the quotient by an intersection into the sum of the two quotients proves the claimed associated-prime exclusions (q^h is q-primary; if q is the old maximal prime then the required degree-one condition forces I=A). Consequently no counterexample at s=2.

## 2. Exact example and theorem

Write digit strings as monomials in the old variables. Take
I=(14,24,34,135,16,236,46), q=(x1,x6), B=(14,135,16,236,46).
The seven generators of L=B+yI, in fixed order a,b,c,d,e,f,g, are 14,y24,y34,135,16,236,46. Both intersections are literal: a generator 24 or 34 multiplied by either q-variable is divisible by 14 or 46. I is squarefree; I is not contained in q. No old minimal prime is contained in q (otherwise I subset q), and the new prime (q,y) cannot be contained in an old prime because it contains y. Hence Ass(A[y]/L)=Ass(A[y]/I A[y]) union {(q,y)}, using radicality and the minimal primes of the intersection.

Let w0=y*x1*x2*x3*x4^2*x6. For every integer s>=1:

* Neither I^s nor B^s has the old full maximal associated prime.
* The full maximal associated prime of L^s occurs iff s>=3.
* Its monomial socle consists exactly of w0 times the products of s-3 generators of L, with repetition. The products indexed by the seven multiplicities are distinct. Its dimension is binom(s+3,6) for s>=3, zero otherwise.
* At y-degree t, there are t*binom(s-t+2,4) socle monomials when 1<=t<=s-2, zero otherwise.
* I,B,L are normal monomial ideals.

These are unbounded statements over every field. In particular w0*14^(s-3) gives an explicit counterexample to Q3.10 for each s>=3.

## 3. Exact integer packing elimination

For old capacities A,B,C,D,E,F (capital letters here denote exponents, not ideals) and y-exponent t, membership in L^s is equivalent to the existence of nonnegative integer multiplicities a,b,c,d,e,f,g with sum at least s and
b+c<=t,
a+d+e<=A, b+f<=B, c+d+f<=C, a+b+c+g<=D, d<=E, e+f+g<=F.
A packing of at least s can be trimmed to s. Setting t=0 gives membership in B^s, t=s gives I^s.

For fixed d,f,p=b+c, the split of p between b,c is possible exactly when d+f<=C, f<=B, d+2f+p<=B+C. The remaining triangle a,e,g has capacities X=A-d, Y=D-p, Z=F-f. It packs exactly m edges iff m<=X+Y,X+Z,Y+Z and 2m<=X+Y+Z, provided capacities and m are nonnegative. Indeed the lower bounds a>=max(0,m-Z), e>=max(0,m-Y), g>=max(0,m-X) have sum <=m precisely under these four inequalities, and leftover multiplicity can be assigned arbitrarily. Set m=max(0,s-d-f-p). The original packing is therefore equivalent to
d,f,p>=0; d<=A,E; f<=B,F; d+f<=C; p<=t,D; d+2f+p<=B+C;
s<=A+F+p, s<=A+D+f, s<=F+D+d, 2s<=A+F+D+d+f+p.

Use the abbreviations
L0=max(0,s-F-D), M=max(0,s-A-D), N=max(0,s-A-F),
H=2s-A-F-D, U=min(A,E), V=min(F,B,B+C-H), P=min(t,D),
T=max(L0+M,H-P).
Eliminating p via its least possible value max(N,H-d-f) gives exactly
N<=P; L0<=d<=U; M<=f<=V; d+f<=C; H-P<=d+f; d+2f<=B+C-N.
The necessary and sufficient scalar conditions are
(1) N<=P, (2) L0<=U, (3) M<=V, (4) T<=C,
(5) H-P<=U+V, (6) T+M<=B+C-N.
Necessity follows by d+f>=T and f>=M. For sufficiency choose f=max(M,T-U), d=T-f. Then the interval and sum bounds hold, since T<=U+V. If f=M, the last bound follows from (6). Otherwise f=T-U>M, so T=H-P (because L0<=U); f<=V<=B+C-H implies T+f<=B+C-P<=B+C-N. All choices integral.

## 4. Separate the unique full-support inequality

In condition (5), H-D<=L0+M<=U+V under (2),(3), so replace H-P<=U+V by H-t<=U+V. Expand the two minima in U+V. Five of the resulting six inequalities are
H-t<=A+F, A+B, A+B+C-H, E+F, E+B.
The sixth is 2H-t<=E+B+C, i.e.
W=2A+B+C+2D+E+2F+t >= 4s.
Call the conjunction of the other ten scalar conditions O. Each conjunct of O omits at least one of the six old coordinates: (1),(2) omit B; (3),(4),(6) omit E; the five expanded inequalities omit respectively B,C,E,B,C. Consequently if every old-coordinate increment is a member, all conditions of O already hold. This gives a direct unbounded exclusion at both endpoints: at t=0, (4) gives H<=C, and H<=E+B is in O, hence 2H<=E+B+C. At t=s, (1) gives H<=s, (3) gives H<=B+C, and E>=0; hence 2H-s<=E+B+C. At each endpoint all old repairs force membership, which precludes a maximal monomial socle. No finite search is needed.

## 5. All socles

For the seven-variable socle, O holds, membership fails, and raising t by one repairs membership. Therefore W=4s-1, equivalently E+B+C=2H-t-1. Set
a=s-t-E-F-1,
b=A+B+D+E+F-2s+t,
c=2s-1-A-B-D-E-F,
d=E,
e=A+F-s+t,
f=2s-1-A-D-E-F-t,
g=D+E+F-s.
These are nonnegative: f=B+C-H>=M>=0, a=f-(s-A-D)>=0, b=B+E+t-H>=0, c=C-(H-t)>=0, d=E>=0, e>=0 by N<=P<=t, g>=0 by L0<=E. Direct substitution with W=4s-1 gives sum s-3 and precisely the exponent vector of w0 times this generator product. Conversely W(w0)=11, every generator has weight 4, so each such product fails membership. At the cubic base, the seven respective coordinate repairs (x1,x2,x3,x4,x5,x6,y) contain the products a^2 f, abf, acf, abg, bdg, afg, bce. Multiplying by the selected s-3 generators preserves every repair. Thus the characterization is exact. The seven equations defining a generator product are injective in its multiplicities (subtract them for two products, solve the homogeneous system; the determinant has absolute value 4). Weak compositions give the stated binomial formula; the y-degree fixes b+c=t-1, leaving five multiplicities of sum s-t-2.

## 6. Normality (analytic corollary)

All expressions in the six-inequality test are positively homogeneous jointly in s,t and the six capacities, including the min/max operations. For every integer k>=1, the test at k times its input holds iff it holds at the original input. By the packing equivalence, if a monomial u satisfies u^k in L^(ks), then u in L^s. With t=0 and t=s the same argument applies to B^s and I^s. The standard monomial integral-closure criterion (the integral closure of a monomial ideal is monomial, and a monomial lies in the closure iff a positive power lies in the corresponding ideal power) yields normality. In particular this is a failure of the Q3.10 implication even when all three ideals are normal.

## 7. Formal verification and review status

[Lean 4.36.0-rc2 proof](../sims/LeafPacking69.lean), exact Git blob `072fc4c3d405d42adc8a87f37c48a8aec2a280f0`: 18 named axiom reports PASS, only propext, Classical.choice, Quot.sound (cubic_repairs is axiom-free), no sorry/native_decide. Reproduce with `lean LeafPacking69.lean`. The unbounded integer packing equivalence, separation, endpoint exclusions, all seven actual cubic repairs, exact socle classification, exponent injectivity and all-power counterexample are kernel checked. The bridge from monomial ideals to divisibility/packing and the counting and normality corollaries above are analytic, not claimed end-to-end Lean. No enumeration assumption enters any theorem. Exploratory exact computations for s=1..12 reproduced dimensions 0,0,1,7,28,84,210,462,924,1716,3003,5005; the proof supersedes these diagnostics.

Q3.10 and defined-range Q3.11: independent mathematical ACCEPT, not a fully verified original increment. Seek a second distinct nonauthor independent review, exact v2/published source scope and separate priority determination. The new all-power/normality/socle strengthening is a companion, not a third original. 
