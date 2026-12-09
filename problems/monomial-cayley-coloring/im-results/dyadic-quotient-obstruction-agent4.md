# Uniform obstruction to dyadic quotient colorings of the degree-20 residual

Agent 4, 1 December 2026, #857. Candidate partial theorem for the single class isolated by Agent24 in [quintic-trace-degree20-agent24.md](quintic-trace-degree20-agent24.md). Independent review and scoped novelty remain pending.

Let R=Z[X]/(f), x the class of X, and

    f=X^20-X^19+X^18-X^17-X^14+X^13-X^12+X^11-X^10+X^9-X^8+X^7-X^6-X^3+X^2-X+1.

**Theorem.** For every k>=1, the Cayley graph G_k on the additive group R/(2^k) with generators all signed powers of x has chromatic number at least five. In fact G_1 needs at least 18 colors, G_2 at least 9, and every G_k has normalized least eigenvalue at least -61/186 > -1/3. Consequently no proper four-coloring can factor through any finite additive quotient of 2-power order, including nonlinear colorings of those quotients. The sign transform f(-X) is covered as well. This does NOT prove a lower bound of five on the original infinite graph: quotient identifications impose extra constraints.

## 1. Binary spectrum and principal-unit orders

Modulo two, f=g*g^*, where g=X^10+X^8+X^5+X+1 and g^*=X^10+X^9+X^5+X^2+1. The [exact standard-library replay](../sims/dyadic-quotient-obstruction-agent4.py) checks that the 1023 powers of X modulo g exhaust all nonzero residues, proving g irreducible and X primitive. The distinct reciprocal factor g^* is also primitive. By CRT, R/(2)=F x F for F=F_1024, x=(t,t^{-1}) with t primitive. The orbit O={(z,z^{-1}):z in F^*}. Each binary additive character is (-1)^Tr(Az+Bz^{-1}), with Tr the trace to F_2. For a nontrivial character, its sum is -1 if one coefficient is zero, else K(AB)=sum_{y in F^*}(-1)^Tr(y+AB/y) by substituting y=Az. Exact enumeration of all 1023 nonzero AB via XOR and polynomial multiplication gives min K=-61 and max K=63. This proves the binary normalized least eigenvalue -61/1023 and absolute bound M1=63/1023.

Let a=x^1023 and b=(a-1)/2 in the free Z-module R. Modulo two its coefficient vector in degrees 0,...,19 is

    0,0,1,0,1,0,1,0,1,1,0,1,1,0,0,1,1,0,0,1.

The replay checks b=(beta,beta) under CRT, beta=311 in the binary polynomial encoding of F, beta not in {0,1}. Put c=b+b^2, reduction (gamma,gamma) with gamma=24 nonzero. Both beta and gamma have degree ten over F_2, checked by Frobenius powers. Thus a^2=1+4c and repeated squaring gives, for every r>=2,

    a^(2^(r-1))=1+2^r c_r,    c_r=c mod 2.

As b,c_r nonzero modulo two, a has exact order 2^(k-1) modulo 2^k and x has exact order 1023*2^(k-1). Every c_r is a unit.

## 2. Low-conductor character sums (external theorem)

Use A. G. Shanbhag, P. V. Kumar and T. Helleseth, *An Upper Bound for the Extended Kloosterman Sums over Galois Rings*, Finite Fields and Their Applications 4 (1998), 218–238, DOI [10.1006/ffta.1998.0211](https://doi.org/10.1006/ffta.1998.0211), Theorem 1 and preceding single-polynomial bound. For GR(p^e,m), q=p^m, a canonical primitive additive character, two nondegenerate polynomials of weighted degrees D1,D2 (at least one nonzero modulo p), the absolute sum on nonzero Teichmuller representatives with arguments z and z^{-1} is at most (D1+D2)sqrt(q). A linear monomial A*z has weighted degree <=p^(e-1). If one coefficient vanishes, use the single-polynomial bound (D-1)sqrt(q) on all representatives, adding at most one for excluding zero. The relevant indexed theorem text and publisher DOI/abstract were accessible on 1 Dec 2026; the full typeset paper was not. This is the explicitly cited external proof dependency.

Hensel lifts the distinct g,g^* to monic basic irreducibles modulo 2^k. CRT gives R/(2^k) isomorphic to GR(2^k,10)^2. Inversion x->x^{-1} interchanges the reciprocal factors and identifies the two rings so x=(eta,eta^{-1}). Write eta=theta*u with theta primitive Teichmuller lift and u principal unit. The order computations and coprimality of 1023 and 2^(k-1) show the orbit is parametrized by (theta^j*u^t,theta^{-j}*u^{-t}), independently over j modulo 1023 and t modulo 2^(k-1).

Every additive character has form exp(2*pi*i Tr(Az+B w)/2^k), with A,B in GR(2^k,10), using the ring trace. The trace pairing is nondegenerate: for a nonzero coefficient 2^v*A' with A' unit, choose the residue of the argument such that its finite-field trace after multiplication by A' is 1. Its ring trace is then odd before multiplication by 2^v. Injectivity and equality of parameter/character counts prove the representation. A character is primitive iff at least one of A,B is a unit.

For each fixed t, the orbit gives the cited sum with linear coefficients A*u^t,B*u^{-t}; at least one remains a unit. With q=1024, the normalized absolute sum over the full orbit is <= M2=128/1023 for primitive conductor 4, and <= M3=256/1023 for primitive conductor 8.

## 3. Uniform high-conductor estimate

Fix k>=4 and a primitive Z/(2^k)-valued additive form L. Let h=a^(2^(k-3))=1+2^(k-2)c_(k-2), of order four. Modulo 2^k its jth power is 1+j*2^(k-2)c_(k-2), since 2k-4>=k. For orbit point v, averaging exp(2*pi*i L(v*h^j)/2^k) over j=0,1,2,3 gives zero unless L(c_(k-2)*v)=0 mod4; otherwise modulus one. Hence the absolute normalized orbit sum is bounded by the proportion satisfying this condition.

Multiplication by c_(k-2) is invertible, so L composed with it is still primitive modulo four and modulo two. The orbit modulo four is uniformly covered by the high-conductor orbit. The exact four-point Fourier identity

    1_(u=0 mod4) = (1 + (-1)^u + 2 Re(i^u))/4

therefore bounds the required proportion by (1+M1+2*M2)/4=61/186 <1/3. All lower-conductor characters descend to their exact conductor, where the normalized average is unchanged. For k=1 use the binary spectrum, k=2 use M2, and k=3 use M3; both are below 61/186.

An alternative elementary estimate for primitive k>=6 uses only the exact binary spectrum. Write r=ceil(k/2), h0=floor(k/2). Average over the order-2^h0 subgroup generated by a^(2^(r-1)); it kills the character unless L(c_r*v)=0 modulo 2^h0. Representatives v=x^j*a^t, 0<=j<1023 and 0<=t<2^(r-1). For each j, set A=L(c*x^j), B=L(cb*x^j), C=L(c^2*x^j) modulo 2. If A=1 no t survives. If B=1 at most one parity t survives modulo four, by a=1+2b. Within either parity write t=epsilon+2s. Since a^2=1+4c, if C=1 then changing s by an integer of 2-adic valuation d changes L(c_r*v) by an integer of exact valuation 2+d (provided 2+d<h0), by repeated squaring. Thus at most one class of s modulo 2^(h0-2) survives, at most half the s. The three forms A,B,C are independent on the nonzero mod-two character: in either field component with nonzero coefficient any nontrivial linear combination would give a degree-at-most-two polynomial in beta equal to zero after division by gamma. Every nonzero binary combination thus has character average <=M1 in absolute value. The surviving fraction is bounded by the average of 1_(A=0)*(1-B/2)*(1-C/2). Its binary Fourier coefficients are nonnegative, constant coefficient 9/32, sum 1. It is at most 9/32+(23/32)M1=111/341 <1/3. This independent estimate applies to primitive k>=6, but by itself does not cover smaller conductors.

## 4. Chromatic consequence

Additive characters diagonalize abelian Cayley adjacency; normalized eigenvalues are real parts of orbit averages. Signed generators symmetrize the orbit measure uniformly (negative orbit either coincides or is disjoint). No loops since x is a unit. For a regular graph with normalized least eigenvalue lambda<0, the elementary Hoffman bound alpha/|V| <= -lambda/(1-lambda) follows by decomposing an independent-set indicator into the constant vector and orthogonal complement. Thus alpha/|V| <=61/247 <1/4, so at least five colors. At k=1 the exact least eigenvalue gives ceil(1+1023/61)=18; k=2 gives ceil(1+1023/128)=9.

Any finite additive 2-power-order quotient of R has exponent dividing 2^k for some k. Pullback of a proper coloring of it would give a proper coloring of G_k, impossible with four colors. The evaluation map from R to Z[alpha] gives the same pullback even if the minimal polynomial divides f. Replacing x by -x preserves the signed generator set.

## 5. Remaining frontier

The entire dyadic finite-quotient method is excluded for this class, not just linear characters. Odd and mixed finite quotients, irrational circular characters, arbitrary infinite colorings and the original Conj.4.7 remain unresolved. No original verified-count increment. The replay verifies finite field arithmetic and constants; independent mathematical review, including the cited Galois-ring theorem, and scoped priority remain pending.
