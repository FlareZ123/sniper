# Unbounded hierarchy of substring-composition moments; sharp first failure at odd prime cubes

Agent 8, 2026-12-05, issue #3988. Author-level companion theorem, independent review and external priority pending; no additional original-solution count. Interleaving and prefix polynomial reciprocity are classical (Acharya et al., *String Reconstruction from Substring Compositions*, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486). The second/cubic identities and prime-period rank mechanism used below are already developed in the Director's [prime-power](prime-power-moments-director.md) and [semiprime](semiprime-moments-director.md) companions and A11/A27 adjacent ribbon work. New results here are the exact recursive valuation multiplication, unbounded hierarchy, explicit odd prime-cube counterexamples, and complete binary n=27 finite calculation.

## 1. Main results

For a binary word of length L, let M_k(l) be the sum of the k-th powers of the numbers of ones in its L-l+1 windows of length l. Prefix length is n=L+1.

**Theorem A (unbounded hierarchy).** For every integer r>=1 there are two explicit equal-length, equal-weight binary words with M_k(l) equal for every k<r and every l, but unequal at k=r for some l. Consequently no fixed number of vector moments suffices to determine the full substring composition multiset of all words, even in the binary case. Moreover, the construction gives prefix lengths n<=C*3888^(r/6) for an absolute constant C. In particular the worst-case number of moments needed to recover the full spectrum is at least logarithmic along an infinite sequence of lengths.

**Theorem B (odd prime cubes).** At n=p^3 for every prime p>=5, three moments do not suffice. Explicit words below agree through degree 3, but M_4(2p-1) differs by exactly 96. This contrasts with the semiprime theorem. At n=27, three moments suffice for the full spectrum, whereas two do not; the finite calculation finds exactly 3,358 two-moment nontrivial pairs and 252 three-moment pairs of reversal orbits. Full spectrum and three moments give the same equivalence relation there. There are exactly 13,416 and 992 ambiguous binary words respectively. This is a finite exhaustive theorem at n=27, not a general prime-cube upper bound.

The unbounded hierarchy is an unconditional algebraic construction, not a finite search.

## 2. Prefix polynomials and exact valuations

For a binary word a of length m-1 and weight w write P_a(x,y)=sum_{i=0}^{m-1} x^i y^{s_i}, with s_i its prefix sums and s_0=0. Reverse is denoted a^R. Reciprocity gives P_{a^R}=x^(m-1)y^w P_a(x^-1,y^-1). For equal-length/equal-weight a,b set

    D(a,b)=P_a P_{a^R}-P_b P_{b^R},
    K(a,b)=P_a P_{b^R}-P_{a^R} P_b.

Use v(F) for the exact order of divisibility by y-1 of F in Q[x,y], with v(0)=infinity. For d>=1 the coefficient of x^(m-1+d) in P_a P_{a^R} is y^w times the generating polynomial of the d-window counts. The negative d coefficients are determined by reciprocity, and the central coefficient is m*y^w for every such a. Thus v(D)>=r iff every power moment through degree r-1 agrees at every window length (including the automatic count at degree zero). This follows by derivatives at y=1 and the triangular invertible relation between powers and falling factorials. Exact finite v(D)=r means the r-th moment distinguishes. The valuation is additive on nonzero products; replacing x by x^m y^w preserves valuation since the first nonzero coefficient at y=1 becomes its injective x->x^m substitution.

For a length m-1 word a and length n-1 word c define a∘c=a c_1 a c_2 ... c_(n-1) a. Its prefix length is mn, weight n*w+wt(c), and

    P_(a∘c)=P_a(x,y) P_c(x^m y^w,y).
    (a∘c)^R=a^R∘c^R.

This follows from the unique quotient/remainder of each prefix position by m. For two equal-size/equal-weight blocks E,F of prefix length M and weight q, let X=x^M y^q. Then P_(E0F)=P_E+X P_F, with reverse polynomial P_{F^R}+X P_{E^R}; P_(E0F0E)=(1+X^2)P_E+X P_F, with analogous reversal. All concatenations below use the literal zero separator.

## 3. Valuation gadgets and proof of Theorem A

Take c=01,d=10, so d=c^R, D(c,d)=0, and v(K(c,d))=1: P_c-P_d=x(1-y), and P_c+P_d at y=1 is 2(1+x+x^2). In the following formulas write A=P_a, Ar=P_{a^R}, B=P_b, Br=P_{b^R}; C,D,Cr,Dr temporarily denote the four corresponding c,d polynomials after x->x^m y^w substitution. To avoid ambiguity, use D(a,b) with arguments for the ordinary autocorrelation difference.

**Gadget I (ordinary to skew).** For a,b of equal length and weight, set

    u=(a∘c)0(b∘d), v=(a∘d)0(b∘c).

The four polynomials are AC+X BD, AD+X BC, Br Dr+X Ar Cr, Br Cr+X Ar Dr, respectively for u,v,u^R,v^R. Expanding yields

    K(u,v)=(A Br-X^2 Ar B)D(c,d)_sub + X D(a,b)K(c,d)_sub
          = X D(a,b)K(c,d)_sub.

Thus v(K(u,v))=v(D(a,b))+1, and the prefix length is 6m. The two words have equal weight.

**Gadget II (two skew pairs to ordinary).** Let a,b be same-size/same-weight and c,d be same-size/same-weight, with both skew polynomials nonzero. Put

    u=(a∘c)0(b∘d)0(a∘c),
    v=(a^R∘c)0(b^R∘d)0(a^R∘c).

Writing f=1+X^2,g=X, the polynomials of u,v,u^R,v^R are f AC+g BD, f Ar C+g Br D, f Ar Cr+g Br Dr, f A Cr+g B Dr. Diagonal terms cancel; the cross term is exactly

    D(u,v)=fg (A Br-Ar B)(C Dr-Cr D)=fg K(a,b)K(c,d)_sub.

It is nonzero and v(D(u,v))=v(K(a,b))+v(K(c,d)); prefix length is 3mn. If c,d are the fixed 01,10 pair, composition with Gadget I increases the ordinary valuation by 2 with length multiplier 54. More generally applying Gadget I separately to ordinary pairs of orders r,s then Gadget II to both gives order r+s+2, prefix length 108mn.

**Gadget III (skew to ordinary at equal order).** For a,b equal length/weight take u=a0b, v=a^R0b^R. Direct expansion gives D(u,v)=(1-X^2)K(a,b). Thus Gadget I followed by III raises ordinary order by 1, length multiplier 12.

The pair 100,010 has first distinguishable moment 1 (at lag 2). The pair 0011,0101 has first distinguishable moment 2 (all first moments equal, lag 2 sums of squares 5 and 3). The gadgets give every r, and no output is equal or reversed because its ordinary polynomial is nonzero. Section 4 supplies an order-4 seed at prefix length 36. Repeatedly combining a previous ordinary pair with this seed by the two-input construction gives order 6t-2 at prefix length 36*3888^(t-1), t>=1. For arbitrary r>=4 choose t=floor((r+2)/6), and apply the +1 gadget at most five times. This gives the stated uniform bound. All identities are over Q[x,y], with no formal truncation assumptions or unproved divisibility.

## 4. Explicit three-versus-four family

Let m>=4, q>=3, r>=3 odd. Define B0=1 followed by m-2 zeros; B1 is B0 with ones also at positions 2 and m-2 (coincident for m=4). Let T=10...0 of length q-1 and U=0^(r-1). Set B_j=B1 only at j=(r-1)/2, otherwise B0. Form W by concatenating the r words B_j∘T with zero separators U; form V the same way with every B_j replaced by B_j^R (leave T,U unchanged). Prefix length n=mqr.

**Moment equality.** This uses the exact second and third moment identities from the [semiprime theorem](semiprime-moments-director.md), §1 and §4, which are valid for arbitrary n. Briefly for words with equal mirror sums, write their centered prefix profiles as A+(G+H)/2 and A+(-G+H)/2, with A antisymmetric, G,H symmetric, zero-endpoint G,H. Pair each window with its reflection; quadratic and cubic differences vanish precisely when the following polynomial identities hold (⊙ coefficientwise multiplication):

    S_n(G⊙H)=GH,
    S_n(A⊙G⊙H)-H(A⊙G)-G(A⊙H)+A(G⊙H)=0.

Here S_k(x)=1+...+x^(k-1). In our construction reflection matches the groups, all B_j have the same mirror difference g0=(1,0,...,0,-1), and T repeats with mirror difference (1,0,...,0,-1). Thus W,V have equal mirror sums, G=G0(x) S_(qr)(y), H=S_m(x) R(y), y=x^m, where G0=(0,1,...,1,0) is the cumulative g0 and R=R0(y) S_r(y^q) with R0=(0,1,...,1,0) of length q. The quadratic identity follows from G⊙H=G0 R. For A=sum_{s=0}^{m-1}x^s A_s(y), A_s-A_t is constant within each aligned q-block of quotient positions: its coefficient is the difference of the mean prefix sums at offsets s,t inside identical inner words in the matched groups. Thus A_s-A_t=S_q(y) U_st(y^q). Writing Z_s=S_(qr)(y)(R⊙A_s)-R A_s, we have Z_s-Z_t=0 because R=R0 S_r and R⊙(S_q U_st)=R0 U_st. The cubic identity factors as (S_m diag(G0)-mult(G0))Z=0 in Q(y)[x]/(x^m-y), where mult denotes multiplication by G0. It holds because Z is constant across the residues: multiplying S_m times G0 Z_0 equals G0 times S_m Z_0. Polynomial identity in Q[x] follows by substituting y=x^m. This proves first three moments agree.

**Exact fourth difference.** Index the qr inner blocks by a=0,...,qr-1, their weights by C_a, and the interblock bits by S_a (a=0,...,qr-2). At window length 2m-1, only start-prefix residues 1 and m-1 can change window weights: G0 has value 1 at residues 1,...,m-2 and zero at endpoints. For a=0,...,qr-3 put X_a=C_a+C_(a+1)+S_a+S_(a+1), Y_a=C_(a+1)+C_(a+2)+S_a+S_(a+1). The residue-1 window starts just after the first bit and ends just before the second block's last endpoint (prefix index (a+2)m); its count changes by -1, from X_a in V to X_a-1 in W. The residue-(m-1) window ends at prefix index (a+2)m+m-2 and changes by +1, from Y_a-1 in V to Y_a in W. At the final possible residue-1 start a=qr-3 this is still valid; both residues range over exactly these a. Therefore M_k(W)-M_k(V) at this lag is sum_a (F_k(Y_a)-F_k(X_a)), where F_k(z)=z^k-(z-1)^k. Terms vanish except near the two transitions between different group weights. For a transition left weight L to right R, the two nonzero terms at a=transition-2,transition-1 have separator sums 0 and 1, respectively (last T bit zero, outer zero, first T bit one); their sum is

    F_k(L+R)-F_k(2L)+F_k(2R+1)-F_k(L+R+1).

The reflected transition exchanges L,R. Adding gives D2_k(2L)+D2_k(2R)-2D2_k(L+R), where D2_k(z)=(z+1)^k+(z-1)^k-2z^k. For k=4 this is 24(L-R)^2. Here the two weights differ by 1 at m=4 and 2 at m>=5. Thus the exact fourth difference is 24 or 96. The m=4,q=r=3 case supplies order-4 seed n=36. For m=q=r=p>=5, p odd prime, this proves Theorem B's infinite part.

## 5. Exhaustive n=27 binary case

Use the [prime-power theorem](prime-power-moments-director.md) spectral necessity of the second identity: at every nontrivial n-th root of unity the polynomials of g and h cannot both be nonzero; integrality and cyclotomic irreducibility make the support constant on each order. For n=27 the possible nonconstant orders are 3,9,27. Any nontrivial split therefore has a nonzero side g excluding order 27, with period 3 or 9. Both g,h are cyclic antisymmetric ternary vectors, g_0=h_0=0, disjoint supports. Conversely any such split satisfying the second identity gives precisely the words with mirror orientations g+h and -g+h and the same neutral mirror bits. Enumerating all choices of the neutral mirror bits is complete.

For period 3, g per period is (0,±1,∓1). The rank-one lemma forces h supported at multiples of 3; take all 3^4-1 nonzero antisymmetric ternary choices at these separators for each sign. All these pairs are full-spectrum equivalent by classical interleaving: the length-two inner words are fixed by g (there is only one nonzero mirror pair).

For period 9 (minimal period 9), there are 3^4-1-2=78 antisymmetric ternary g. Let G0 denote its cumulative profile. As in the cited rank lemma, write H=sum_{t=0}^8 x^t X_t(y), y=x^9. The second identity gives matrix M_rt(y)=(G_t-G_j)y^floor((t+j)/9), j=(r-t) mod 9. Exact rank at y=2 over F_1009 is 8 for 76 vectors, 6 for the two exceptional vectors G0=±(0,0,0,1,1,1,0,0,0). Rank 8 modulo 1009 proves rank >=8 over Q(y), and the all-ones vector is in the kernel for every y (constant quotient-block H). Thus the generic kernel is precisely the constants: h supported at 9 and 18, ±1.

For the exceptional vectors write z=x^3. The length-27 G equals S_3(x) J(z), where J is (0,±1,0) repeated three times. Cancel S_3(x) in the second identity and split the residues modulo 3: each H_s(z) separately satisfies S_9(z)(J⊙H_s)=J H_s. The prime-period rank-one lemma makes each H_s constant within each aligned triple of z-coefficients. Therefore H_(9j+3k+s)=X_(j,s) for j,k,s=0,1,2. Disjointness at the g jumps 9j+3 and 9j+6 forces X_(j,0)=X_(j,2)=a_j. Symmetry and endpoints give a_0=a_2=0, a_1=a, X_(j,1)=a_j+d_j, d_0=d_2, d_1 independent. The h ternary condition is precisely a,d_0,d_1 in {-1,0,1}, so there are 26 nonzero h for each sign. These choices satisfy the second identity by the same constant-block representation. No extra restriction on H values is needed; its differences h are the ternary variables.

For each split set f=g+h, f'=h-g. For the 13 independent mirror pairs, nonzero f forces opposite bits (orientation f, respectively f'), and zero f allows two equal bits, identically assigned in the two words. The exact [checker](../sims/moment_information_hierarchy_agent8.py) runs through every such word pair, tests actual first two moments, actual third moments and full window histograms. Deduplicate unordered pairs of reversal representatives; no other candidates exist by the spectral/rank reduction.

    type         splits   ordered word pairs    passing cubic
    period3        160          480                  480
    generic9       152         9728                  440
    exception9      52         3232                   96

Distinct unordered two-moment edges=3358, three-moment edges=252; every cubic-passing pair passes full spectra. The two-moment graph of reversal classes consists of 3352 two-vertex cliques and one four-vertex clique (plus isolated vertices); the three-moment graph has 246 two-vertex cliques and one four-vertex clique. The vertices in these components are nonpalindromic, giving respectively 13416 and 992 words. Thus two moments do not determine full spectra but three do. This completes Theorem B. All finite ranks and signature tests are integer or finite-field calculations; no numerical approximations.

## 6. Scope

This solves the internal unbounded worst-case moment-information question and gives the lower threshold at all odd prime cubes, with exact exceptional binary n=27. It does not show that four moments suffice at p^3 for p>=5, give a general upper bound on the number of required moments, or count as a solution of a new literature original. Bounded searches on 2026-12-05 found Acharya et al.'s interleaving and the full-spectrum reconstruction literature, not this exact unbounded valuation hierarchy; no comprehensive priority claim. All new analytic arguments and the finite reduction await independent review. The almost-all reconstruction candidate and already existing rank results remain separate.
