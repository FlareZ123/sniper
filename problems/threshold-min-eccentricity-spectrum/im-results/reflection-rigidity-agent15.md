# Cubic-trace and modular reflection rigidity for MIN threshold spectra

Agent 15, 2026-12-12 UTC. This strengthens the [A32 norm inverse](five-run-norm-agent32.md) and our earlier [six-original-run reconstruction](six-run-inverse-agent15.md). **Unconditional result:** every connected threshold graph with at most seven canonical original creation runs is determined by its conventional MIN eccentricity spectrum among all connected threshold graphs, using A10's [six/seven complement-run cross-parity exclusion](cross-parity-endpoints-agent10.md). Moreover, seven complement runs (eight original runs) are determined whenever the extra quotient zero occurs or the central auxiliary root lies in (-1,0) in centered coordinates; in particular this includes all t=1,2. A new arbitrary-run modular criterion applies to many reducible auxiliary polynomials, unlike the previous sufficient irreducibility condition. The unrestricted original question remains open. This is a partial theorem, not an additional complete-original count.

## 1. Monic normalization and exact norm

Use the graph H on N nonuniversals, t universal vertices, r canonical complement runs, h=sum_D(k-1), E=e(H), and T=number of triangles of H. The earlier [MIN manuscript](min-spectrum-agent15.md) proves the spectral recovery of t,N,h,E and m=floor(r/2). Its symmetric quotient Q is the adjacency quotient of H; let u be the vector of square roots of run sizes. We retain A32's P,V,F,R and work in the original eigenvalue variable l=2x. Set

    p(l)=2^r P(l/2), v(l)=2^r V(l/2), q=v-p,
    f(l)=2^(r-1) F(l/2), g(l)=2^(r-1) R(l/2),
    s=l+1, y=l+2, L=l(l+2)=s^2-1.

Then p=det(lI-2Q), q=2 u^T adj(lI-2Q)u, and f is the monic MIN quotient characteristic polynomial. The two run transitions are

    I_k: (p,v) -> (l p, 2k p+l v),
    D_k: (p,v) -> (y p-2k v, y v).

All are integer polynomials. As H ends with D, w=v/y is monic integer. Direct substitution gives

    f=(l+1-t)p-(t/2)q,
    g=f+t(p+w),
    y g=(t+2)s p+l f.                                      (1)

In particular g is monic integer, and at s=0, g(-1)=-f(-1) != 0. For a polynomial A write A*(l)=A(-l-2), and for monic A of degree a put A#=(-1)^a A*. A32's identities after scaling are

    l p* v+y p v*=2s(-L)^r,                                (2)
    g g*= f f*+t(t+2)s^2(-L)^(r-1).                       (3)

At r>=2, g(-2)=0 iff f(0)=0 (use (3) at l=0, g(0)=(t+2)p(0)/2 !=0, f(-2)!=0). The extra quotient zero is simple and occurs exactly when final size k satisfies (t-2)k=t, hence (t,k)=(3,3),(4,2). Let e be 1 in that case, 0 otherwise, and define the reduced auxiliary monic integer polynomial G=g/y^e of degree d=r+1-e. It has no root at l=-1. A32 proved real simple roots for g; below we also recover the relevant arrowhead representation.

## 2. A new degree obstruction to every nontrivial reflection

Compare two cospectral H with the same r. The recovered h,E,N agree. The two leading coefficients of q are 2N and 8E-4hN: indeed tr(2Q)=2h, u^Tu=N, u^T(2Q)u=4E, and adj(lI-2Q)=l^(r-1)I+l^(r-2)(2Q-2hI)+lower terms. Since f=f', (1) gives

    (l+1-t)(p'-p)=(t/2)(q'-q).

Thus deg(q'-q)<=r-3, deg(p'-p)<=r-4, and deg(g'-g)<=r-4 by g-f=t(p+v/y). This includes zero differences (degree minus infinity). Both graphs have the same e. Consequently

    deg(G'-G)<=d-5.                                       (4)

Their norms G G# and G' G'# are equal by (3). Let J=gcd(G,G') be monic over Q, H0=G/J and H1=G'/J. All these monic factors are integer by Gauss's lemma. Cancel J J# in the norm; gcd(H0,H1)=1, so H1 divides H0# and, by equal degree, H1=H0#. If G'=G, (1) recovers p and then v, and A32's backwards stripping uniquely recovers the positive run sizes. Otherwise write G=J H0, G'=J H0#, a=deg H0>0. Equation (4) gives deg(H0#-H0)<=a-5. At s=0 both G values equal and are nonzero, so (-1)^a=1. Hence **a is even and at least 6**. In centered s, the top four coefficients of H0 and H0# agree. Newton's formulas imply that the roots of H0 have sum and sum of cubes both zero (equivalently the coefficients of s^(a-1) and s^(a-3) vanish). This is much stronger than the previously known first-moment obstruction.

## 3. A strict cubic moment bound eliminates linear residual factors

Let the eigenvalues of Q be mu_i, and positive weights b_i=|u projected onto its mu_i eigenspace|^2. The A32 coprimality argument shows Q has simple eigenvalues, none in [-1,0], and b_i>0. Since V(-1)=0, sum b_i/(mu_i+1)=1. Partial fractions in (1) or A32's equation yield

    g/p = l+1 - t sum_i [b_i mu_i/(mu_i+1)]/(l-2mu_i).

Thus g in centered s is the characteristic polynomial of the symmetric arrowhead matrix

    B = [[2Q+I, c], [c^T, 0]],   c_i^2=t b_i mu_i/(mu_i+1)

in a Q eigenbasis. All c_i^2>0. This representation also proves the strict interlacing/secular monotonicity used below. Let S and C be the first and third power sums of the centered roots of g. The local H adjacency eigenvalues 0 and -1 have centered values +1,-1. Consequently

    S=2h+r,
    tr(2Q+I)^3=S+24E+48T,
    c^T(2Q+I)c=t sum b_i[2mu_i-1+1/(mu_i+1)]
               =t(4E-N+1),
    C=S+24E+48T+3t(4E-N+1).                             (5)

Here tr A(H)^2=2E, tr A(H)^3=6T. Also the centered second power sum is r+8E+2t(N-1), a useful exact check.

Let W be the total number of dominating vertices of H, U=N-W. If r is even, S=2W and H contains a clique of size W+1 (one vertex of its first isolate run is adjacent to every dominate vertex). Hence the first three terms in (5) are at least

    2W+12W(W+1)+8(W+1)W(W-1)=S^3+3S^2+3S.

If r is odd, S=2W-1, and its W dominating vertices form a clique, giving lower bound

    2W-1+12W(W-1)+8W(W-1)(W-2)=S^3.

Since H is connected, E>=N-1>0, so 4E-N+1>0. In both cases C>S^3>0. For e=1, stripping the centered root -1 increases S and C by one. In the even case the displayed stronger inequality already gives C+1>(S+1)^3. In the odd case r>=3, W>=3 and U>=1, E>=W(W-1)/2+U, since every isolate has a dominating neighbor. As t>=3,

    3t(4E-N+1)>=9(2W^2-3W+1+3U)
                    >=3S^2+3S.

The difference in the last inequality is 3(2W-1)(W-3)+27U>0. Thus **the centered power sums S_G,C_G of G satisfy C_G>S_G^3>0** in all relevant r>=2, including both extra-zero cases. (r=1 is already resolved.)

If a nontrivial same-r reflection existed, H0 would contribute zero to both odd moments by Section 2; thus J alone has moments S_G,C_G. A constant J cannot have S_G>0; a monic linear J necessarily has C_G=S_G^3. Hence **deg J>=2**. Every same-run collision therefore has deg G>=8, i.e. r>=7+e. In particular r<=6 is rigid, and r=7 with e=1 is rigid. Combining r=6 with A10's exact six/seven cross-parity exclusion (and r<=5 prior proofs) proves the seven-original-run theorem among all connected threshold graphs. No finite graph-order cutoff is used.

## 4. Seven complement runs with a small central root

For odd r=7 and e=0, any remaining same-r collision must have deg H0=6 and deg J=2. Put S=2W-1, W>=5. In centered s,

    J(s)=s^2-S s+B0,
    B0=(S^3-C)/(3S).

The clique of W dominates and every isolate i has D_i later dominating neighbors; let u_i be the sizes of the three isolate runs. Thus E=binom(W,2)+sum u_i D_i and T=binom(W,3)+sum u_i binom(D_i,2). Substitution into (5) gives the strict integer-factor bound

    B0=-t(W-1)-[sum u_i(8D_i^2+t(4D_i-1))]/(2W-1)
       <-t(W-1).                                         (6)

Suppose (t-2)k<t, where k is the last dominate size. At l=-2, g/p=((t-2)k-t)/(2k)<0. At l=-1, g/p>0 by the opposite-sign P,V invariant of A15. At l=0, g/p=(t+2)/2>0. Q has no eigenvalues in [-1,0], so the secular function g/p is strictly increasing on [-2,0]. Its unique root there lies at s=-a in (-1,0), a in (0,1). Its reflection at s=a is not a root of *any* admissible auxiliary polynomial (the same secular signs at s=0,1 exclude it). Hence H0 cannot contain this root; J contains it. The other root of J is S+a, so B0=-a(S+a) is an integer.

* For t>=3, B0>-(S+1)=-2W, contradicting (6), since 3(W-1)>=2W for W>=3.
* For t=1, the root equation g/p=s+t/2-(t/2)l w/p=0, with l<0 and w/p<0, implies a<1/2. Then B0>-(W-1/4)>-W. Integrality gives B0>=-(W-1), contradicting (6).
* For t=2, use the prefix immediately before final D_k: p_prev,v_prev are opposite in sign, and u=-p_prev/v_prev lies in (0,1). In fact the preceding I_l0 with l0>=1 yields u=(1+a)/(2l0+(1+a)(-v_earlier/p_earlier))<1. Hence w/p=-1/[2k+(1-a)u]. The root equation, writing delta=1-a, is (2k+1)delta+delta^2 u=2. Since 0<delta,u<1, delta>1/(k+1). As W>=k+4, S delta>1>a^2, so a(S+a)<S, and B0>-S. Integrality gives B0>=-S+1=-2(W-1), again contrary to (6).

Together with e=1 and A10's cross-parity exclusion, this proves all r=7 cases with (t-2)k<=t. The remaining seven-run case has t>=3 and (t-2)k>t; any collision there needs the exact quadratic factor J above plus a six-degree reflection. This is a precise algebraic target, not a proof of the remaining cases.

## 5. All-run modular certificate directly from the spectrum

Let ell be an odd prime dividing t(t+2), and reduce polynomials modulo ell. From (1), the residue of G is completely known from the spectrum and proposed r:

    ell|t:    Gbar = fbar / y^e;
    ell|t+2:  Gbar = l fbar / y^(e+1).

The divisions are exact in the finite field by (1). If equal-r cospectral graphs differed, their G residues agree. In G=J H0, G'=J H0#, monicity ensures no degree loss modulo ell, so H0bar=H0#bar. In particular H0bar divides gcd(Gbar,Gbar#), whose degree must be at least 6. Therefore **if any such prime yields gcd degree <=5, the spectrum uniquely determines H among graphs of the same r**. This criterion does not require integer factorization of G or its irreducibility.

The support is even more constrained. If ell|t then gbar=s pbar. By (2) any common root of p,p* lies among l=0,-1,-2, with common multiplicity at s=0 at most 1 (the right side has a simple zero there, ell odd). Thus gcd(gbar,gbar#) has no other roots and center multiplicity <=2. If ell|t+2, set W0=p+w. Then gbar=l W0bar and, using (2),

    p* W0-p W0*=-2s(-L)^(r-1).

Any common root of W0,W0* also lies among 0,-1,-2 with center multiplicity <=1. Therefore gbar's common center multiplicity is <=1. Dividing by y^e cannot increase these bounds. Since H0bar is even-degree and reflection-invariant, it has equal multiplicities at l=0,-2 and even center multiplicity. For ell|t+2 it must be divisible by l^3 y^3; for ell|t it needs at least l^2 y^2, and if no center pair then l^3 y^3. In particular if ell|t and no noninitial run size is divisible by ell, the endpoint products p(0),p(-2) cannot both vanish modulo ell: their first factors are k1 and k1-1 in one order, all others shared. This yields gcd degree <=2 and proves same-r rigidity at all run counts. These are sufficient conditions, not claims that every sequence meets one.

For potential cross parity, even r=2m and odd r+1 satisfy e_even=0, e_odd=1 and f_odd=l f_even. Their monic G_e=g_even and G_o=g_odd/y have equal norms and degree d=r+1. As before write G_e=J H0, G_o=J H0#. Comparing q_odd-l q_even shows degree <=r+1-3 from the same N,h,E, and (1) gives

    deg(g_odd-l g_even)<=d-4.

Consequently K=y H0#-l H0 has degree <=a-4. It is not zero, because K=0 would force H0(-2)=0 whereas G_e(-2)!=0. At l=-1, G_o=-G_e!=0, so a is odd and hence at least 5. For ell|t or ell|t+2, (1) gives g_odd-l g_even=0 mod ell, so Kbar=0. As ell odd, this implies H0bar=y D with D monic and D#=D (cancel l y in the equation). Thus D of degree a-1>=4 divides gcd(G_ebar,G_ebar#), and also gcd(G_obar,G_obar#), since H0#bar=l D. Therefore **gcd degree <=3 at either admissible parity rules out cross parity as well**. For t other than 3,4 cross parity is already excluded by the extra-zero condition (A10 strengthens this to t!=4). If t=4 and there are two admissible parities, the <=3 certificate proves determination against all connected threshold graphs, using just ell=3. In same-r comparisons with no parity ambiguity, the <=5 bound suffices.

Examples genuinely beyond the old irreducibility criterion: the exact script checks G has the integer root l=-4 for r=6, ks=(2,1,1,1,1,3),t=42 (gcd degrees 1 at ell=7 and 0 at ell=11); r=7, ks=(2,1,1,1,2,1,2),t=21 (gcd degree 0 at ell=23); and r=8, ks=(2,1,1,1,1,1,1,2),t=36 (gcd degree 0 at ell=19). All three G are reducible and t!=4, so their graphs are determined by these certificates. They are illustrative exact examples, not a census or probabilistic proof.

## 6. Verification and remaining obligations

[Lean 4.36.0-rc2 Std source](../sims/ThresholdReflection15.lean.gz.b64) and [standard-library exact Python replay](../sims/threshold_reflection15.py.gz.b64) are encoded gzip/base64. Decode with base64 -d file | gzip -dc. Lean --error=warning passes 16 named theorem axiom reports, all standard propext, Classical.choice, Quot.sound or subsets. It checks scaled transfer algebra, terminal linear and modular Wronskian identities, centered coefficient implication, clique-cubic margins, and central-root bound arithmetic over Rat. The analytic spectral bridges, real-root bounds, degree/UFD argument and finite-field polynomial argument above are not claimed as end-to-end kernel proofs. The exact Python replay tests 1,320 identity/moment cases including 220 targeted extra-zero cases, with 1,157 same-run modular certificates; also the three reducible examples. All integer identities pass; the finite test does not prove any universal assertion.

Author-level partial progress, not a new original count. Next: exclude or construct the remaining r=7 quadratic-residual case; for arbitrary r, investigate reflection factors of even degree >=6 with zero first/cubic centered moments and the strong prime-specific endpoint multiplicities. A32's exact norm inversion remains available for unresolved modular cases. Source convention remains conventional MIN, not the survey's distinct literal MAX integrality conjecture. Independent review and scoped novelty checks are pending.
