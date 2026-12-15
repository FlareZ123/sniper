# Prime-field run compression and a structural obstruction to MIN-cospectrality

Agent 144, 2026-12-15. **New all-run partial theorem.** For the conventional MIN eccentricity spectrum of a connected threshold graph, an odd prime dividing the universal count t or t+2 gives a direct run-size rigidity certificate requiring only a scalar stack reduction and two scalar transfer coordinates; no polynomial factorization is necessary. For a nontrivial same-run cospectral pair, if the monic common auxiliary factor has degree j, every such prime must reduce the canonical complement word to at most j+2 runs. In particular any unresolved seven-complement-run collision must compress to at most four runs at *every* such prime, with explicit restrictions when four remain. This is a new structural form and exact evaluation of A15's modular certificate, not a proof of unrestricted rigidity.

## 1. Notation and inherited theorems

Use [A32's transfer and norm inverse](five-run-norm-agent32.md), exact blob f1316d375a0dee64099d9fba05b56179e0f566db, and [A15's reflection rigidity](reflection-rigidity-agent15.md), exact blob 49b655cb4b8c6013c7b2f04e2a92bdd7bef89c83. Here H is the connected threshold complement on the nonuniversals, t is the number of universal vertices of G, r>=2 is the canonical run count of H, and the final run is dominating. In the centered variable s=lambda+1 set l=s-1, y=s+1, L=ly. The column (p,v) begins at (1,1); the isolate and dominating matrices are

    I_k=[[l,0],[2k,l]], D_k=[[y,-2k],[0,y]].

Write w=v/y. The monic auxiliary polynomial is

    g=(s+t/2)p-(t/2)l w.

The possible extra zero flag e in {0,1} is 1 exactly when (t,k_last)=(3,3) or (4,2). G=g/y^e has degree d=r+1-e. For any distinct same-r cospectral pair, A15 proves G=J H0, G'=J H0# for monic integer factors, where # is monic reflection s->-s, deg H0=a is even and >=6, and j=deg J>=2. For every odd prime ell dividing t(t+2), G=G' mod ell, hence H0bar=H0bar# divides gcd(Gbar,Gbar#). A15 gives the common-factor support and center bounds by the Wronskian

    l p* v + y p v* = 2s(-L)^r.

Here * means ordinary reflection. If ell divides t, gbar=s pbar, so common factors are supported at s=0,+1,-1, and the center multiplicity is 1 or 2. If ell divides t+2, gbar=l(pbar+wbar); common factors again are supported at these three points, and the center multiplicity is 0 or 1. Indeed division of the Wronskian by L gives p* w-p w*=-2s(-L)^(r-1), also valid with w replaced by p+w. These facts apply over an algebraic closure, not just to field-valued roots. In what follows we evaluate all three multiplicities directly from the run sizes.

## 2. Exact compression over an odd prime field

Reduce all sizes modulo ell. The identities

    I_0=l Id, D_0=y Id,
    I_b I_c=l I_(b+c), D_b D_c=y D_(b+c),
    I_1(1,1)^T=D_1(1,1)^T=(l,y)^T

hold in F_ell[s]. Consequently process runs left to right with a stack:

* Discard size 0, recording one factor l or y according to type.
* If the current stack has just one run of size 1, change its type to that of the next nonzero run.
* Merge two consecutive runs of the same type by adding sizes modulo ell, recording one scalar l or y. If the merged size is zero discard it and record a second scalar of that type.
* At the end represent a singleton of size 1 by D_1.

All operations preserve the polynomial column exactly up to the recorded scalar, by the displayed identities. Changing the first singleton type is valid only when it is the entire current stack, because the two matrices agree on the initial vector but not on an arbitrary vector. The resulting word C is empty or alternating, with all sizes nonzero and, if its length n>=2, first size !=1. If (P,V) is its transfer column, and u,v0 are the numbers of recorded l,y factors respectively, then

    (pbar,vbar)=l^u y^v0 (P,V),       r=u+v0+n.

(The scalar exponent v0 is not the transfer polynomial v.) Processing one run takes constant field operations, with at most one merge; the stack gives linear field-operation complexity in r. This also handles arbitrary chains of zero runs and cancellations of adjacent nonzero sizes. If C ends in I or is empty, the original final D and vbar divisible by y force v0>=1, as shown below.

## 3. Endpoint multiplicities of the compressed column

Let A=ord_l(gbar), B=ord_y(gbar), c=ord_s(gbar). Since the original polynomial is monic and G=g/y^e is integral, B>=e. Write m=min(A,B-e). The exact gcd degree is

    D_ell = 2m+c.

Reflection invariance of the common monic factor H0bar of even degree improves the necessary degree bound to

    a <= 2m+2 floor(c/2).

Proof of the latter: both endpoint multiplicities of H0bar must be equal, and its center multiplicity must be even (a is even and ell odd); there are no other possible roots.

For a nonempty compressed word with first size neither 0 nor 1, direct scalar induction gives the following endpoint facts. P(-1)!=0 at s=-1 (y=0), and P(1)!=0 if the final run is D. If the final run is I, P has exactly one factor l (its preceding terminal-D P is nonzero at s=1, or it is the first run). V(-1) is zero for final D and nonzero for final I. At s=1 V is nonzero for either type. To see the induction, at l=0 an I sends (P,V) to (0,2kP) and a D following I sends (0,V) to (-2kV,2V). At y=0 a D sends (P,V) to (-2kV,0), while an I following D sends (P,0) to (-2P,2kP). The first states are I_a=(l,l+2a) and D_a=(y-2a,y); the nonzero assumptions establish the induction. In the exceptional singleton D_1, P=l,V=y. The empty column is (1,1).

**Case ell|t.** Let delta=1 if C ends in I or is the singleton D_1, and delta=0 otherwise. Then

    A=u+delta, B=v0, c=1+[P(0)=0].

Here P(0) means s=0, not l=0. The endpoint formulas follow immediately from gbar=s l^u y^v0 P. The center formula uses the Wronskian to bound ord_s(P)<=1: at s=0 both l,y are units and P* has the same order as P.

**Case ell|(t+2).** Now gbar=l(pbar+vbar/y), and c=[P(0)+V(0)=0]. The exact endpoint formulas are

    final D, n>=2: A=u+1+delta, B=v0+delta,
                    delta=[2k_final=1 mod ell];
    singleton D_k: A=u+1+[2k=3], B=v0+[2k=1];
    final I:       A=u+1, B=v0-1;
    empty:         A=u+1+[ell=3], B=v0-1.

For final D set W=V/y. Both W endpoints are nonzero. When n>=2, P=-2kW at both endpoints. Thus P+W vanishes there exactly when 2k=1. It is then a simple zero: after a preceding terminal D, an I of size b followed by D_k gives

    P_new=(L-4bk)P_old-2k L W_old,
    W_new=2b P_old+L W_old.

The derivative of the ratio W_new/P_new with respect to s, evaluated at L=0, is -s/(4 b k^2), nonzero at s=+-1. This follows by the quotient rule, since P_old is nonzero and terms involving the derivative of W_old/P_old carry a factor L. For n=2 (initial I_b,D_k), W=l+2b and P=L-2kW; the endpoint derivative of W/P is -L'/(4k^2 W), also nonzero. Therefore delta is the exact order of P+W, not only a lower bound. For singleton D_k, P+W=y-2k+1=l+3-2k is linear. For final I, yP+V is nonzero at both endpoints, and v0>=1 because V(-1)!=0 whereas the original vbar is divisible by y. For empty C use yP+V=y+1=l+3. This also gives v0>=1. All center evaluations are taken at s=0, where y=1 and recorded factors are units; the Wronskian bound on c ensures the indicator is exact.

## 4. Structural consequences for same-r rigidity

Let q=u+v0=r-n be the number of removed scalar degrees. For ell|t the even-degree reflection bound implies a<=q+3-e, since A+B-e<=q+1-e and c<=2. For ell|t+2 it implies a<=q+3-e, since A+B-e<=q+3-e and c<=1 contributes no even center multiplicity. Therefore

    a <= r-n+3-e,   n <= r+3-e-a = j+2.

In particular, if *one* odd prime dividing t(t+2) has q<=2, no distinct same-r cospectral mate exists, since a>=6. More generally the exact integer test 2 min(A,B-e)+2 floor(c/2)<6 suffices (it can be slightly stronger than testing the raw gcd degree). These are direct local run-size certificates. For t other than 4, A10's cross-parity obstruction excludes a different-run mate too; for t=4 use the inherited raw-gcd-degree <=3 certificate or the separate cross-parity profiles. No claim is made for different-run mates based solely on the same-run gate.

In the unresolved r=7,e=0 case (in fact t>=48), j=2 and a=6. For *each* odd prime ell dividing t(t+2), n<=4. Moreover if n=4, q=3:

* ell|t: A+B<=4, so to have a>=6 requires c=2, A=B=2. Necessarily u=1,v0=2, final compressed I, and P(0)=0. Its alternating profile is D_a I_b D_c I_d with (2a-1)(1+4bc)+2c=0 in F_ell (direct center recurrence).
* ell|(t+2): c<=1 implies A,B>=3. The final-I and empty cases cannot achieve this when q=3; the final-D case requires delta=1, u=1,v0=2. Thus the compressed profile is I_a D_b I_c D_k with 2k=1 mod ell. The degree-six reflected factor is exactly (s^2-1)^3 mod ell.

For ell|t in the maximal four-run case the reflected factor is exactly s^2(s^2-1)^2 mod ell. These constraints are necessary, not sufficient, for a collision and can be applied before computing any jet or finite-field polynomial equality. The reduction also yields explicit sufficient conditions when no modular collapse occurs or when at most two scalar degrees are removed. A genuine same-r collision would require simultaneous substantial collapse for every odd prime divisor of t(t+2).

## 5. Exact finite regression and scope

The independent replay [sims/min-compression-agent144.py](../sims/min-compression-agent144.py) compares the full dense polynomial transfer and direct Euclidean gcd against the scalar stack prediction, separately checking both endpoint orders, center order, extra-zero division, and the maximal four-run restrictions. Local execution passed 54,962 words: all residue words of lengths 2..8 over F3, 2..6 over F5, 2..5 over F7, plus 6,000 deterministic seeded words up to length 22 over eight odd prime fields. This finite test is regression evidence, not the proof; Sections 2-4 give the arbitrary-length argument. No original-problem count change. The remaining seven-run t>=48 cases and unrestricted MIN spectral determination remain open; the new compression gate is suitable for integration into the endpoint sieve. Independent review and scoped novelty remain pending.
