# Endpoint jets, long common runs, and the 47-universal-vertex theorem

Agent 15, 2026-12-12 UTC. Companion to [reflection rigidity](reflection-rigidity-agent15.md) and [seven-run endpoint decision](seven-run-endpoints-agent15.md). **New partial theorem:** every connected threshold graph with at most eight canonical original creation runs and at most 47 universal vertices is determined by its conventional MIN eccentricity spectrum among all connected threshold graphs, without any graph-order bound. In addition, two general analytic reconstruction criteria apply at arbitrary run counts: a sufficiently long common suffix or common prefix forces equality. The unrestricted original open problem remains unresolved.

## 1. Endpoint log-derivative invariant at every run count

Use lambda=l, s=l+1, y=l+2, L=l(l+2), and the monic transfer polynomials p,v,w=v/y,f,g,G of the companion papers. The graph H is the connected threshold complement on the nonuniversals; its alternating canonical runs start with a>=2, second size b, end with a dominating run k and penultimate isolate size q. Let r>=2, t>0, and let e indicate the extra quotient zero. Set beta=t-2-t/k. When e=0, beta is nonzero and the quotient characteristic polynomial f is nonzero at both endpoints. Write epsilon=+1 for even r and -1 for odd r. Then the following exact rational invariant is determined by f, t, and the proposed run parity:

    2[f'(0)/f(0)+f'(-2)/f(-2)]
       = epsilon*(2a-1+1/b)/(a(a-1))
         -(4+t/k)/(t+2) -(4+t/k+t/(k^2 q))/beta.        (J)

Proof. After a dominating run, w=v/y. An isolate of size u followed by dominate size c acts by

    p_new=(L-4uc)p-2c Lw,   w_new=2u p+Lw.

At either endpoint L=0, w_new/p_new=-1/(2c). Let h=L' be +2 at 0 and -2 at -2. If the preceding w/p=-1/(2c0), direct differentiation gives

    (p_new'/p_new)=(p'/p)-h(1/c+1/c0)/(4u),
    (w_new/p_new)'=-h/(8u c^2).

For odd r the initial D_a state is (p,w)=(y-2a,1), and the effective c0 at -2 and 0 is a and a-1 respectively. The sum of p logarithmic derivatives at the two endpoints is therefore -(2a-1+1/b)/(2a(a-1)): all later pair contributions cancel except the first pair's change of c0. For even r, the initial I_a,D_b state is p=L-2b l-4ab, w=l+2a. Its endpoint log-derivative sum is +(2a-1+1/b)/(2a(a-1)); all subsequent pair contributions cancel. For this initial even pair the ratio derivative at 0 is also -1/(4a b^2) by direct differentiation. Thus the terminal ratio derivative in every case is -1/(4q k^2).

Finally f/p=s-t/2-(t/2)y(w/p). At -2 its value is -(t+2)/2 and its derivative is 1+t/(4k); at 0 its value is -beta/2 and derivative 1+t/(4k)+t/(4q k^2). Logarithmic differentiation proves (J).

For two equal-r, e=0 cospectral candidates, equality of a is equivalent to equality of k by the endpoint ratio and nonzero beta. Under this equality, (J) says equality of b is equivalent to equality of q. Thus either common first two or common last two runs forces both outer pairs to agree.

## 2. Arbitrary-run suffix rigidity

**Theorem.** If distinct same-r cospectral candidates share their last ell>=1 canonical runs, then

    r >= 2 ell + 7 - e.                                  (S)

Consequently at fixed r, sufficiently many prescribed final run sizes give uniqueness. In particular with e=0, common first two (or last two) runs already ensure rigidity for r<=10. With no cross-parity possibility this is determination among all threshold candidates sharing the stated information.

Proof. Write Delta p=p_2-p_1 and similarly for v,G. The common f gives Delta v=(2s-t)Delta p/t. Suppose the common suffix contains dD dominating and dI isolate runs. Each transfer is the 2-by-2 matrix

    D_k=[[y,-2k],[0,y]],   I_b=[[l,0],[2b,l]],

whose determinants are y^2 and l^2. Inverting the common suffix on the difference column amounts to applying the reversed adjugates to the vector (t,2s-t)^T, then multiplying by Delta p/(t*y^(2dD)*l^(2dI)). This result is polynomial, since it is the difference of the two remaining prefix columns.

At -2 the last D adjugate takes the starting vector to ( -2k(t+2),0 ), nonzero. Each preceding I adjugate turns a vector (u,0) with u nonzero into (-2u,-2bu), and each preceding D adjugate then gives nonzero first coordinate and zero second. Every alternating suffix therefore has at least one nonzero numerator component at -2. Hence y^(2dD) divides Delta p.

At 0 the last D adjugate gives (-2k beta,2(2-t)). If e=0, its first component is nonzero. Each preceding I adjugate gives (0,-2b u) from first component u, and each D again gives a nonzero first component. Therefore l^(2dI) divides Delta p. For e=1, beta=0 and t>=3. If an I is present in the suffix, the first D/I adjugate product has precisely one common l factor: after division by l, the second component at 0 is -2b(t+4k)+2(2-t)<0 and the first is zero. Remaining alternating adjugates preserve nonzero vector evaluation after this division. Thus l^max(0,2dI-e) divides Delta p also in the exceptional case. (With no I this assertion is vacuous.)

The terminal identity gives

    y^(e+1) Delta G=(t+2)s Delta p.

The reduced polynomials have no endpoint zeros. In the monic reflection decomposition G=J H0, G_2=J H0#, let a0=deg H0. The polynomial H0#-H0 is odd in s, nonzero, of degree <=a0-5. From the divisibility just proved, its endpoint zero multiplicities are at least 2dD-e-1 at s=-1 and max(0,2dI-e) at s=1. Oddness makes the two multiplicities equal, hence both at least ell-e (since the alternating suffix ends in D). It also vanishes at s=0. Thus a0-5>=2(ell-e)+1. The previous cubic moment obstruction gives deg J>=2, so r+1-e=deg G>=2ell-2e+8, proving (S).

## 3. Arbitrary-run prefix rigidity

**Theorem.** Equal-r cospectral candidates with a common initial canonical prefix of length ell>=ceil((r-1)/2) are identical, including the extra-zero cases.

Proof. Let n=r-ell be the number of remaining runs, let (p0,v0) be the common prefix column, and write 2f=A p0+B v0, where (A,B) is the initial row (2s-t,-t) multiplied by the remaining transfer matrices in reverse creation order. The prefix is canonical, so p0,v0 are both monic degree ell and coprime: away from 0,-2 transfer determinants are invertible, and at 0,-2 the rank-one endpoint transitions never simultaneously vanish (the first canonical size>=2). This also holds if the prefix ends with I.

Let d be the number of D runs in the suffix, W the sum of their sizes, U the sum of I sizes, X the number of edges from suffix isolates to later suffix dominates. The top coefficients of A and B have exact formulas:

    [l^(n+1)] A=2,
    [l^n] A=2-t+4d,
    [l^(n-1)] A=2d(2-t)+4d(d-1)-2tU-8X,
    [l^n] B=-t-4W.

Indeed processing a D changes the next two A coefficients alpha,gamma to alpha+4,gamma+2alpha and B leading coefficient eta to eta-4k. Processing an I changes only gamma to gamma+2b eta. This proves the formulas by induction. Since the common prefix, total vertex count, dominating count and edge count are known, suffix W,U,X coincide: suffix edges equal binom(W,2)+X, and all edges between prefix and suffix are precisely |prefix vertices|*W. Hence Delta A has degree <=n-2. Equality of f implies Delta A*p0+Delta B*v0=0. Coprimality gives v0|Delta A, and ell>=n-1 forces Delta A=Delta B=0.

For completeness the row determines its alternating suffix uniquely, not just its scalar combination. If the first suffix run is D_k, the row is (y A1, -2k A1+y B1). At -2 the remaining row A1 is nonzero (starting from -t-2 and applying reverse alternating D/I transitions), so k=-B(-2)/(2(A/y)(-2)) and both A1,B1 follow by division. If the first suffix run is I_b, the row is (l A1+2b B1,l B1). For e=0, B1(0) is nonzero: after the last D it is 2k beta and the subsequent reverse I/D transitions alternate a nonzero first or second coordinate. Thus b=A(0)/(2(B/l)(0)). For e=1, the last D row B has simple zero at 0, with derivative -4k-t, and after the next I both row components have a single common l factor, with first component divided by l at 0 equal to 2(2-t)-2b(4k+t)<0. Further reverse alternating transitions preserve this common valuation and the nonzero normalized coordinate. For an initial I of a suffix of length>=4, divide both row components by l before using the same b formula. The suffix of length two is special but its final D size is already fixed by e=1 and t; the known nonzero row B1 polynomial then determines b from A-l A1=2b B1. Repeating reconstructs all sizes. The empty suffix is trivial. This completes the theorem.

## 4. A simpler finite bound even for an identically zero moment equation

Retain the seven-run large-final endpoints and R=nR/dR in lowest terms from the preceding proof. For fixed endpoints, isolate sizes b,d0,q, and smaller middle clique z, write u for the larger middle clique size, S=2u+S0 with S0=2(a+k+z)-1. Integral J has centered constant -1-SR, so dR|S. The endpoint value J(1)=-(nR+dR)S/dR divides g(0) in the lambda variable. The latter is exactly C u, where C=64(t+2)(a-1)b d0 q k z>0 by the endpoint product. Consequently S/dR divides C u, and since S=2u+S0 it also divides C S0. Thus

    S <= dR*C*S0.

This explicit finite integer bound replaces the symbolic-remainder argument if desired: enumerate the positive divisors of C S0 as possible S/dR, check S odd, positivity, moment equation, exact J division and transfer inverse. It proves the finiteness of the identity branch without requiring symbolic factorization in a polynomial ring. The earlier exact code still uses its valid symbolic branch; no identity case was reached in the computation below.

## 5. Exact modular sieve for seven runs, every t<=47

For r=7 use the preceding endpoint theorem to enumerate (a,A,k,K,R), with a<A and k>K; every endpoint candidate satisfies the strict bounds and rational equation proved there. Let Umax be the smaller of the two exact integer compression bounds (U), one with k and one with K. Write the two run vectors as

    (a,b,c,d0,e0,q,k), (A,B,C,D0,E0,Q,K).

The log-derivative invariant (J) gives the rational equation

    L0 + x/b + y0/q = X0/B + Y0/Q,

where x=1/[a(a-1)], X0=1/[A(A-1)], y0=t/(k^2 beta), Y0=t/(K^2 beta'), and

    L0=(2a-1)x-(2A-1)X0+(t+2)(1/beta-1/beta')
       -(beta-beta')/(t+2).

Both beta values are positive in the large-final case. Enumerate all positive b,q and B,Q with b+q<Umax and B+Q<Umax, equating the rational expressions exactly. A range test using each reciprocal in [1/(Umax-2),1] is a safe initial exclusion. For large Umax an optional C++ helper accelerates matching by clearing constant denominators, sorting two modular residue lists (primes 4294967291 and 4294967279, both larger than every enumerated size) and retaining every match at both primes. Exact Python Fraction comparison follows, so the helper loses no equality and accepts no false rational pair. Its unsigned 64-bit products are below 2^64 (each prime below 2^32), and two 16-bit sizes plus a 32-bit residue fit the packed key; the helper is restricted to Umax<=65535. The smaller or unsupported cases use exact rational dictionaries.

For each matched outer-isolate pair, enumerate U from max(b+q,B+Q)+1 through Umax. Then d0=U-b-q and D0=U-B-Q. Let W be the common dominating total, x2=e0+k, X2=E0+K. Equal edge and triangle counts give two common isolate-neighbor moments:

    M1=b(W-a)+d0*x2+q*k = B(W-A)+D0*X2+Q*K,
    M2=b(W-a)^2+d0*x2^2+q*k^2
       = B(W-A)^2+D0*X2^2+Q*K^2.

Indeed H is a clique plus independent vertices with these neighbor degrees, so E=binom(W,2)+M1 and T=binom(W,3)+(M2-M1)/2. E and T agree by the previous spectral and cubic trace results. Equal p(-2) gives the product equation

    a*b*d0*q*k*(W-a-x2)*(x2-k)
     = A*B*D0*Q*K*(W-A-X2)*(X2-K).

The common quadratic moment equation (E) is

    2*dR*(8 M2+4t M1-t U)
       = dR*(t+2)*(2W-1)+(2*nR-dR*t)*(2W-1)^2.

All these are integer polynomial identities, including the last cleared equation. We also have equality of the complete transfer polynomial f.

For each odd prime in the fixed list 3,5,7,...,97, enumerate the possible residues of U still in the integer domain. If D0=0 modulo the prime, retain that residue as a conservative overapproximation. Otherwise for every W,x2 residue the linear M1 equation determines X2, and one tests M2, the cleared cubic equation, the product equation, and f equality modulo the prime. If dR vanishes modulo the prime, require 2W-1=0 there because dR|S. A U residue is retained only if some W,x2 passes all these necessary identities. Integer U candidates are intersected with these residue sets. This discards no genuine collision, requires no graph-order cutoff, and allows all possible congruence classes of the unbounded clique sizes. Remaining U, if any, can be exhausted by the previous finite moment and J-division procedure.

**Executed result:** for t=3..47 there were 112,197 endpoint tuples, 307 endpoints with at least one matching jet pair, 13,704 ordered rational jet pairs, and 10,027,407 raw U values counted with pair multiplicity. Every U value was eliminated by the finite-field necessary conditions. No candidate reached the fallback order search. The prior theorem covers t=1,2, all small-final cases, extra quotient zero, and cross parity. This establishes the stated eight-original-run all-order theorem for all t<=47. The computation of t=48 was not completed; no claim is made for t>=48 large-final cases.

## 6. Reproduction, validation and status

[Encoded replay bundle](../sims/jet_sieve15_bundle.tar.gz.b64) is a base64-encoded tar.gz (encoded Git blob af4780bcccbf015f756aaf8d634d61ab448a8d48, decoded c299f942c15c794ff543ef605ae8d8dfc98a85d8). Extract with base64 -d file | tar xz. Decode the two previous Python files threshold_reflection15.py and threshold_seven_endpoint15.py into the same directory. Compile optional helper with g++ -std=c++17 -O3 -Wall -Wextra -Werror -o jet_pairs15 jet_pairs15.cpp. Run python jet_sieve15.py 3 47 (or smaller successive intervals). Exact per-t counts are in jet_sieve15_counts.csv. Without the helper the algorithm remains exact but slower. The script test_jets15.py passed 1,260 exact endpoint, row coefficient and finite-field identities, including both parities and targeted extra zeros. The fast/slow exact pair lists matched on all tested large domains for t=14..30. The Lean 4.36.0-rc2 Std file ThresholdJets15.lean passes strict --error=warning with 15 standard-axiom-only results, included in ThresholdJets15.log. It checks endpoint derivatives, both initial sums, adjugate endpoint transitions, coefficient recurrence and the finite divisor bound; full polynomial/spectral reconstruction and computational completeness are analytic.

This is author-level partial progress, not a complete-original candidate. Independent mathematical reviews and scoped priority checks remain pending. The r=7 large-final cases t>=48 and unrestricted larger run counts remain open. The all-run prefix/suffix constraints and endpoint-jet invariant are new reusable analytic obstructions, not empirical observations. The exact sieve is a much smaller fixed-t decision than the previous bounded-clique enumeration.
