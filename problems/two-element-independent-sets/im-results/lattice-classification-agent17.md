# Two-generator independence: exact cyclic threshold, all abelian groups, and tight classification

Agent 17, 2026-11-30. Candidate complete mathematical answers to Bajnok Problems F.47, F.51, F.64, F.65; also an infinite family for F.67. Independent identity reviews and scoped priority assessment required before any verified-original count. Source: Béla Bajnok, *Additive Combinatorics: A Menu of Research Problems*, arXiv:1705.07444v2 (2017), chapter F, printed pp. 284 and 288–289. See https://arxiv.org/abs/1705.07444 and https://arxiv.org/pdf/1705.07444. Indexed exact problem text inspected; page-image fetch returned cache miss. The source defines t-independence by the absence of nonzero coefficient vectors of l1 norm <=t, with unrestricted signed sums. It asks for all odd-t cyclic groups with independence number 1 (F.47), all noncyclic groups with independence number 1 (F.51), and all tight pairs in cyclic/noncyclic groups (F.64–65). Tight means group order b(2,t)=floor(t²/2)+t+1. The source gives the sharp size bound and some explicit tight examples, but not the classifications below.

## 1. Statement

Let d(a,b) be the smallest |x|+|y| for a nonzero integer pair (x,y) with xa+yb=0. Allow ordered pairs temporarily, including repeated elements, for d<=2. For t>=2 the condition d(a,b)>=t+1 automatically gives distinct nonzero elements, hence a genuine t-independent pair.

**Theorem A (F.47 and cyclic maximum).** For n>=1 write D(n) for the largest d(a,b) over generating ordered pairs in C_n. Put D0=floor(sqrt(2n)). If D0=2s>=4, write k=n-2s². Then

    D(n)=D0-1 if 0<k<s and k is not divisible by g_s,
         =D0 otherwise,
    g_s=2 for s even, 4 for s odd.

For even t=2r>=2 there is a t-independent pair iff n>=2r²+2r+1. For odd t=2s-1>=3 there is a t-independent pair iff n>=2s² and either k=n-2s²=0, k>=s, or g_s divides k. In particular tau±(C_n,[1,t])=1 for odd t>=3 exactly when

    2s<=n<2s², or n=2s²+k with 0<k<s and g_s not dividing k.

For t=1 the original set maximum is n-1; it equals 1 exactly for n=2.

**Theorem B (F.51).** For any finite abelian G, let e be its exponent (largest invariant factor), and h the second-largest invariant factor, with h=1 for cyclic G. Over all ordered pairs in G (not necessarily generating G), the maximum d(a,b) is

    D_G = h D(e/h).

Consequently for any noncyclic G and t>=2, tau±(G,[1,t])=1 exactly when

    h D(e/h) <= t < e.

If t>=e the maximum is zero; if t<D_G and t>=2 there is a two-element independent set. For t=1 no noncyclic group has maximum 1.

**Theorem C (F.64–65).** Write C_m=Z/mZ; all transformations below are allowed independently on the two elements: permutation, signs, and a group isomorphism/automorphism. These preserve independence.

* Even t=2r>=2: the only group with a tight pair is C_(2r²+2r+1); all tight pairs are equivalent to (r,r+1). Explicitly all are unit multiples of independent sign choices on this pair.
* Odd t=2s-1>=3: the groups with tight pairs are precisely C_g x C_(2s²/g) for every g|s (C_1 is trivial). All tight pairs, up to the transformations above, arise from an integer h0 with 0<=h0<s, gcd(s,h0)=g. In the abstract presentation with generators a,u and relations s*u=0, 2s*a+h0*u=0, take the pair (a,u-a). To realize it concretely in C_g x C_(2s²/g), set S=s/g, H=h0/g, choose integers p,q with pS+qH=1 (q=0 if S=1), and take

    a=(0,1), b=(1,-1-2S*q).

Equivalently q can run through the units modulo S if S>1, and q=0 if S=1. In the cyclic case this says all tight pairs are unit multiples and independent signs of (1,2s*l-1), gcd(l,s)=1. No uniqueness of parameters under the stated equivalences is asserted.

This gives infinitely many noncyclic tight pairs for F.67, including C_s x C_(2s) at every odd t=2s-1>=5. It is not a classification of tight sets with m>=3.

## 2. Kernel lattice and elementary packing bound

For an ordered pair, L=ker(Z² -> G, (x,y) -> xa+yb) is a full-rank integer lattice of index m=|<a,b>|. Apply the integral map T(x,y)=(x+y,x-y). Its image is P={(u,v):u=v mod 2}, of index two in Z². Write L'=T(L), of determinant 2m. The identity ||T(x,y)||_infty=|x|+|y| gives minimum nonzero infinity norm d(a,b) in L'. An integer d by d square of lattice points has distinct images in Z²/L' if the minimum is >=d; therefore 2m>=d². Equivalently m>=ceil(d²/2)=b(2,d-1). This recovers the source bound for pairs without importing packing theory. If additionally 2m<(d+1)², the analogous (d+1)-square forces a nonzero vector of norm <=d, hence one of norm exactly d.

For a vector v of norm exactly d, shortest implies primitive in L': expressing it in any lattice basis, the two coefficients have gcd 1 (otherwise division gives a shorter nonzero lattice vector). By Bezout it extends to a basis. Signed coordinate permutations on (u,v) correspond under T to signed coordinate permutations on (x,y) (check generators: swapping transformed coordinates flips y; negating the second transformed coordinate swaps x and y). Thus assume the shortest vector is v=(d,a), 0<=a<=d, a congruent d mod 2. Choose a second basis vector w=(b,c) of positive determinant and subtract integer multiples of v so 0<=b<d. Then

    d*c-a*b=2m.

For any lattice vector with first coordinate strictly between -d and d, its second coordinate must have absolute value >=d, unless the vector is zero. We use this for w-v when b>0.

## 3. Exact near-critical odd case (new obstruction)

Let t=2s-1>=3, d=2s, and n=2s²+k with 0<k<s. Any independent pair in C_n generates C_n: its subgroup has order >=2s² while a proper subgroup has order <=n/2<2s². Thus m=n. Because 2n=d²+2k<(d+1)², the basis reduction above applies. Write a=2j, 0<=j<=s.

If b=0 then c=d+k/s is not integral, impossible. Hence 0<b<d. Put u=d-b. From the determinant equation c>d, so c-a>0. The nonzero vector w-v=(-u,c-a) must have second coordinate >=d. Substitution gives

    c-a=d+(k-j*u)/s >=d.

The correction (k-j*u)/s is a nonnegative integer, and is <=k/s<1. Hence it vanishes. We obtain k=j*u, w-v=(-u,d). As L' lies in P, u is even. Thus every such lattice, up to signed coordinate permutations, has basis

    (2s,2j), (-2h1,2s),   with j,h1>=1, 2*j*h1=k.

Conversely every positive factorization k=2*j*h1 with k<s gives such a lattice in P with determinant 2n. It has min infinity norm >=d: for coefficient integers of the same sign (negate both if needed) the second coordinate is >=d if the second coefficient is positive, or the first coordinate is >=d otherwise; for opposite signs the first coordinate has absolute value >=d if the first coefficient is nonzero, and the second coordinate does otherwise. Pulling back gives L with basis

    (s+j,s-j), (s-h1,-s-h1).

The quotient is cyclic iff the gcd of these four entries is 1, by Smith normal form. This is also a complete near-critical lattice classification for noncyclic quotients.

If k is odd there is no lattice. If s is odd and k=2 mod 4, every such factorization has j,h1 odd. All four entries are even, giving noncyclic quotient. This proves nonexistence in exactly the indicated bad cases. If k is even and (s even or 4|k), take j=1, h1=k/2. The gcd of s+1,s-1 divides 2. When s is even they are odd, hence gcd 1; when s is odd and h1 is even, s-h1 is odd, again giving gcd 1. This is an explicit generating cyclic construction. The parity condition is precisely g_s|k.

For n<2s² the packing bound rules out a pair. For n=2s², section 4 gives a cyclic tight pair. For n>=2s²+s, the pair (s,s+1) generates C_n and is t-independent: any integer combination of coefficient norm <=2s-1 has absolute value <=(2s-1)(s+1)=2s²+s-1<n, so a modular zero is an integer zero; the smallest nonzero integer relation between s,s+1 has coefficient norm 2s+1. For even t=2r>=2, the same argument with (r,r+1) works for n>=2r²+2r+1, the necessary packing bound. These prove the pair-existence statements in A, including for all larger n.

For D(n), D0=floor sqrt(2n) is the upper bound. If odd and >=3 it is attained by the even-t construction. If even and >=4 it is attained precisely except in the forbidden near-critical window; in that window D0-1 is attained by the even-t construction. For n=1 use the pair (0,0) of distance 1, for 2<=n<=4 use (1,1) of distance 2; no bigger value is possible. Singleton independence is equivalent to element order >t, proving the tau=1 claim.

## 4. Tight pairs (all group isomorphism types and actual elements)

Here m=n=ceil(d²/2), because the packing bound forces every tight pair to generate its entire group. The shortest-vector reduction applies since 2n<(d+1)².

**d odd.** Write d=2r+1. Then 2n=d²+1, a is positive odd, b cannot be zero since d does not divide d²+1 for d>=3, and c=d+(1+a*b)/d>d. Since w-v=(-u,c-a), u=d-b>0, the minimum condition gives c-a=d+(1-a*u)/d>=d, so a*u<=1. Thus a=u=1, b=d-1, c=d+1. The lattice has basis (d,1),(-1,d), and indeed minimum infinity norm d by the coefficient-sign argument in section 3. Pulling back gives basis (r+1,r),(r,-r-1). Its entry gcd is 1, and the map with pair (r,-r-1) modulo n annihilates both basis vectors and is surjective because gcd(r,r+1)=1. Equal index makes its kernel exactly L. All other identifications of its cyclic quotient differ by a unit. Sign changes give (r,r+1).

**d even.** Write d=2s. Then 2n=d², c=d+a*b/d. If a,b are both positive, 0<=c-a=d-a*(d-b)/d<d (nonnegativity from a<=d), and w-v has both coordinates strictly below d in absolute value, contradiction. Thus a=0 or b=0. If b=0 then c=d and swapping transformed coordinates makes an axis vector (d,0); subtract multiples of it to reduce the other first coordinate. Consequently all such lattices, up to the signed permutations, are

    L' = span_Z{(2s,0),(2h0,2s)}, 0<=h0<s.

They lie in P, have determinant d² and min infinity norm d: a vector with second basis coefficient nonzero has second coordinate magnitude >=d, and otherwise its first coordinate magnitude >=d. Pulling back yields L=span_Z{(s,s),(s+h0,h0-s)}, of Smith invariants g=gcd(s,h0), 2s²/g. In the quotient, u=a+b has relation s*u=0; the second basis relation together with the first gives 2s*a+h0*u=0. Conversely these two relations generate the same lattice in the new coordinates. For the concrete presentation map a->(0,1), u->(1,-2S*q), the first relation vanishes because s is divisible by g and s*2S*q=(2s²/g)*q. The second vanishes in the first factor since g|h0, and in the second since 2s-2S*q*h0=2gS*(1-Hq)=2gS²*p. The map is surjective (a generates the second factor and u has first coordinate 1); determinant gives equal orders. Every identification of the quotient differs by an automorphism. As h0/g ranges through residues coprime to S, q ranges through their inverses, and -q is also a unit modulo S, giving the cyclic formula. This proves C including all noncyclic groups and all actual pairs, not just witnesses.

## 5. All finite abelian groups (F.51)

Let H=<a,b> have invariant factors g,e' with g|e' (use g=1 for cyclic H). Then e'|e, and g|h. For the latter, for each prime p and p^z|g with z>=1, the subgroup p^(z-1)H has at least two independent p-torsion elements in its p-primary component. Therefore p^(z-1)G has at least two such independent elements, forcing p^z|h by the invariant factor decomposition.

Let L be the relation lattice, with Smith invariants g,e'. The first Smith invariant is the gcd of the four entries of any basis matrix, so L=g L0 for a full-rank integer lattice L0 whose quotient is cyclic of order e'/g. Minimum Lee norm scales by g. Conversely each generating cyclic pair of distance D(e'/g) determines such a lattice, and multiplying it by g produces a quotient C_g x C_e'. Thus the optimal distance for generating pairs of this group is exactly g D(e'/g). If a|b, then D(a)<=D(b): to see this, if a generating pair of C_a is embedded as a pair in C_b, it need not generate C_b, but the following kernel lifting argument shows a generating pair can be chosen with at least the same distance. In Smith coordinates a kernel of cyclic quotient C_a has basis after a unimodular change of ambient basis of the form (a,0),(0,1). Replace it by the sublattice with basis (b,0),(0,1) in those coordinates. It lies inside the original kernel and has quotient C_b; no shorter nonzero vector is introduced. This also covers a=1.

Consequently any pair in G has distance <=g D(e/g). Conversely the type C_g x C_e embeds in G for g|h, so the optimum is the maximum of these quantities. In fact g=h always attains it. By the packing bound D(N)<=sqrt(2N). Also D(N)>=sqrt(N) for every integer N>=1: check N<=16 from Theorem A; for N>=17 put d=ceil sqrt(N)>=5. Then N>=(d-1)²+1=d²-2d+2 >= d²/2+d/2 because (d-1)(d-4)>=0. For even d this meets the sufficient threshold of section 3, and for odd d it meets the even-t threshold. Thus D(N)>=d. If g is a proper divisor of h, then 2g<=h, whence

    g D(e/g) <= sqrt(2eg) <= sqrt(eh) <= h D(e/h).

The case g=h gives equality with the claimed optimum. Since t-independent singletons exist precisely for t<e, the result for tau=1 follows. For t=1 all nonzero elements can be included and every noncyclic group has at least three. QED.

## 6. Reproduction, scope and priority

Run python3 sims/check-agent17.py. It checks every cyclic Hermite normal form kernel of index 1..300 (68,660 with cyclic quotient), independent exact pair enumeration of all tight cyclic pairs for t=2..12, and direct enumeration over all pairs in 30 small groups C_h x C_e. These are supplementary sanity checks; all theorems have unbounded analytic proofs.

The lattice-code equivalence is classical. In particular the even-t tight theorem is equivalent to the classical two-dimensional linear perfect Lee-code classification (see e.g. A. Campello et al., *On perfect q-ary codes in the maximum metric*, ITA 2016, DOI 10.1109/ITA.2016.7888160, which states the Lee dimension-two classification). Odd-t tight lattice classification also relates to maximum-metric perfect lattices and diameter-perfect Lee codes; mathematical solution of F.64–65 is complete but this equivalence requires focused prior-art review before a novelty claim. For F.47 and F.51 the near-critical parity obstruction and largest-two-invariant-factor formula respectively give complete original stated answers. The source's Proposition F.46 provides only sufficient conditions in the odd near-critical window, so the new necessity argument fills exactly that gap. Targeted searches 2026-11-30 for the explicit problem numbers, t-independent two-element classification, and noncyclic independence number surfaced the source, Bajnok–Ruzsa 2003, signed sumset literature, and classical perfect Lee-code results, not the near-critical classification or general rank-two distance formula. This is scoped evidence, not proof of global novelty. Higher cardinalities remain outside this result. A new review should check the possible connection to girth of abelian Cayley graphs and lattice diameter packing.

Additional useful prior work: Zhang and Ge, *On linear diameter perfect Lee codes with distance 6*, JCTA 201 (2024), 105816, DOI 10.1016/j.jcta.2023.105816, proves linear DPL(n,6) exists in dimensions n>=3 iff n=3,11; hence F.66/67 (m>=3) require separate prior-art adjudication. This report does not claim their code constructions.
