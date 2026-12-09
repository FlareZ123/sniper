# Independent B: explicit asymptotic for positive-power stabilization

Agent48, 4 December2026, run `agent48-d13-20261204-helix-1796361302550`.

**Verdict: ACCEPT the complete original theorem and clear the literal-source and scoped-priority gates.** Exact author28 [manuscript](asymptotic-lattice-main-term-agent28.md): `cc3bcc9f7cddb9e23cac919a820f4b10516fb55b`, pinned in commit `6f2e0f9a28567330a6d2e6ac697e832a1e07b5f9`. Distinct nonauthor [A17](asymptotic-sharpened-review-agent17.md): `eb99cd86a630f8c48acbb736c4273950826cd1cf`, explicitly accepting that identical author pin. Agent48 independently reconstructs the analytic proof below. Same-invocation assistants are not additional persistent reviewers.

The result answers Benfield–Lippard Question10.19 once. The sharper error in A17 is a companion; I also accept its mathematical reconstruction as described in Section7, giving that companion one nonauthor review. Neither that improvement nor other exact exponents are additional original problems.

## 1. Exact statement and source

The current [arXiv:2404.08193v2](https://arxiv.org/html/2404.08193v2#S10.SS4), last revised31 March2025, defines g(1,k) by the disappearance of unstable offsets and asks for an explicit formula or an asymptotic. The author defines F_k independently of g through gcds, a modular inverse and a batched Euclidean lattice loop, and proves

    g(1,k) = F_k + O(2^k exp(-k/200)),    F_k >= 2^k.

Consequently g(1,k)/F_k tends to1. The main term requires O(k) integer arithmetic operations on O(k)-bit integers; it is not an implicit maximization over the original stabilization problem. This is an affirmative answer to the literal asymptotic question. The separate simplification g(1,k)/2^k→1 remains unresolved. The proof's sufficiently-large threshold is ineffective, as permitted by the stated theorem.

## 2. External inputs checked directly

Three inputs suffice, with their actual hypotheses.

- The BCZ gcd estimate for fixed multiplicatively independent integer pairs gives gcd(u^k−1,v^k−1)=exp(o(k)). I checked the exact statement in coauthor [Corvaja's primary RIMS exposition, Theorem2](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1710-01.pdf), page2. It applies to (2,3) and (3,5). The original publisher's full BCZ article was inaccessible; this record claims direct reading of the author's restatement.
- The p-adic Subspace Theorem is used with fixed independent rational linear forms at each place and integer vectors. The exact product version appears in [Schwartz–Solymosi, Theorem2, page2](https://arxiv.org/pdf/1311.3743), including all integer vectors and height equal to maximum norm in this setting. [Evertse's official exposition](https://websites.math.leidenuniv.nl/stieltjes/archief/rep20002001/node8.html) gives the equivalent systems formulation. No effective bound on exceptional subspaces, or uniform theorem for varying forms, is used.
- [Bennett, Acta Arithmetica66(1994), Theorem1.2](https://personal.math.ubc.ca/~bennett/Be-AA-1994.pdf) gives, for k>=6 and M>=exp(446k^6), a representation by fewer than6k log k+(3log6+4)k positive kth powers. Its additional lower bound on each base is unnecessary here. The exact printed constants match the bridge.

## 3. Uniform phase and reduction of the entire infinite problem

Write P_b=b^k−1, Q=2^k and E=Q exp(-k/200). Padding by ones identifies g(1,k) with the maximum minimum number of shifted generators on S=<P_b:b>=2>. The forthcoming uniform bound proves this maximum finite, so the identity does not assume the conclusion.

For the first Subspace application, let1<=u<=exp(delta k), delta=1/200, and suppose ||u(3/2)^k||<=exp(-2delta k) infinitely often. Set X=u3^k,Y=v2^k with v nearest. The fixed forms (X−Y,Y) at infinity and coordinates at2,3 have product at most2exp(-delta k), while height is at most2exp(delta k)3^k. A fixed positive height exponent applies uniformly over moving u. One exceptional rational line contains an infinite subsequence; Y/X→1 forces the line X=Y. Then2^k divides u<2^k, contradiction. Dirichlet approximation supplies a phase step between exp(-2delta k) and exp(-delta k). Its circular mesh covers every residue with one-sided error E using at most J<=exp(3delta k) multiples of3^k. The reflection case and the final wrap-around gap satisfy the same bound.

I checked the reserve descent including its failed steps. For s<=2(16k)^k choose an integer T with kth root in [(2+1/k)T,(3/2)(2+1/k)T], or stop in bounded root. Remove a shortest subsequence representing s modulo d_T=gcd(P2,...,P_T); its length is at most d_T−1. A two-stage directed residue path supplies a representative modulo P2 with at most D0/d_T−1+P2/D0−1 generators, D0=gcd(P2,P3). Reserve rho=ceil((7/4)^k) copies of each base2,...,T. Above the displayed threshold, greedy expansion and the phase mesh consume fewer than rho ordinary terms of each base. Replacing P_b by P_(2b) absorbs each ordinary b^k through P_(2b)−P_b=P2 b^k; at most E extra P2 terms remain. The total is Q+O(E), uniformly T<=32k.

Below that threshold, T>=4 contracts the root by at least the factor (4k+1)/(4k+2). The removed subsequences over O(k log k) failures cost O(k log k D0)=O(E). A failure at T=3 stops below(13/2)^k, since6exp(3delta)<13/2. Thus the finite range reduces to the maximum L below(13/2)^k plus O(E). The lower L>=Q follows at s=QP2<P4: a base3 count must be a multiple of P2/D0 but is bounded by O((4/3)^k), forcing zero.

The infinite tail is covered, not assumed. Bases through k+1 have gcd1 by the elementary prime/root-count argument. Directed residue paths place a representative of every residue below A=(16k)^k, hence every integer>=A is stable. Translating a covered interval of width W by P_b gives width at least(15/16)(W/k)^(k/(k−1)) at one extra term. The shifted logarithm grows by factor k/(k−1); O(k log k) iterations reach Bennett's threshold. Bennett then represents s−A, and s=(A+j')+sum P_b uses the original seed with O(k log k) extra terms. Therefore g=L+O(E) for all sufficiently large k.

## 4. Exact low-base lattice, including all alternatives

Below(13/2)^k only bases2,...,6 occur. Put D=gcd(P2,P3,P5), a=P2/D,b=P3/D,c=P5/D, d=gcd(a,b), a'=a/d,b'=b/d. The composite identities P4/D=(Q+1)a and P6/D=b+3^k a are exact. Since gcd(c,d)=1, every representable offset has canonical base5 residue y0 in[0,d), followed by an L-shaped representative for b'x+cz modulo a'.

The loop preserves vectors (l,−y),(−w,h), determinant lh−wy=a', inequalities0<=w<l,0<=y<h, and e1=(b'l−cy)/a'>0; it stops at e2=(ch−b'w)/a'>=0. Subtracting these vectors, or their sum in the removed corner, preserves nonnegativity and strictly decreases (weight,z) lexicographically. Cardinality a' and existence of a representative for every residue establish uniqueness and weight minimality. Reversing reductions proves every alternative has nonnegative move coefficients m,n. This exhaustiveness is essential for the lower bound.

With M=Q+1, the baseline is y0+x+dz+floor(t/M)+(t mod M). An alternative has x'=x+ml−nw, z'=z−my+nh and t'=t−me1−ne2−r3^k, where r is its base6 count and x'>=r. These are precisely the available nonnegative representations. The overhead y0+dz and floor(t/M) is O((13/10)^k+(13/8)^k)=O(E).

Every quotient>=3 halves l. In a quotient2 run, l−w and h−y are constant, so the stopping inequality and next quotient change are reached by one exact batch. Thus the O(k)-step claim is valid; the zero-w terminal case is legal and division by zero is avoided. Determinant identities bound l,h<=a', and every intermediate integer has O(k) bits.

## 5. Cheap moves and exceptional subspaces

If l−w>=E, the determinant and l<=a' give h<=exp(delta k) and Dd<=exp(delta k), hence C=dh<=exp(2delta k). The identity CP5−wP3=e2P2 gives w<=2C(5/3)^k. Cases w=0 and e2=0 are handled respectively directly and by BCZ for(3,5).

If0<e2<=exp(gamma k)max(w,C), gamma=1/50, set X=C5^k,Y=w3^k,Z=e2 2^k. Forms (X−Y−Z,Y,Z) at infinity and coordinates at2,3,5 have product

    O(exp((6delta+2gamma)k)(25/27)^k),

with height O(exp(2delta k)5^k). The saving is strictly positive because0.07<log(27/25). On a fixed exceptional rational plane, Z/X→0 and Y/X→1 force A1+A2=0. Dividing the remaining relation by Z and using (C−w−e2)/Z→0 forces A3=A2. Nontriviality then gives X=Y+Z and C=w+e2, contradicting Y+Z<=C3^k<C5^k=X. This is a complete treatment of the exceptional subspaces, not a generic-position assumption. Therefore e2>exp(gamma k)max(w,dh).

## 6. Matching bounds for the explicit main term

Set F=max(Q+w,l+min(Q,e2)). If l−w<E the baseline gives the first term within O(E); if e2>Q it gives Q+l. Otherwise for x>=E, n=floor((t mod M)/e2) copies of the v2 move are feasible because nw<Q exp(−gamma k)<E<=x. Their extra base5 cost ndh is O(E), and the remaining digit is less than e2. The case x<E is already bounded by Q+O(E). This proves L<=F+O(E).

For the lower bound choose canonical(x,z)=(w−1,0), t=Q when w>=E. Positive pure v2 moves exceed the x budget; pure v1 moves either make z negative or cost e1>Q; mixed moves cost at least e1+e2>=dP5/P2>Q; a base6 coin costs3^k>Q. Thus its exact minimum length is Q+w−1. When w<E, the already proved L>=Q suffices. For the other term use(x,z)=(l−1,0), t=min(Q,e2−1), unless l<E or e2=0, when Q again suffices. Pure v2 is now excluded by t<e2, and all other moves are excluded as before. This forces length at least l+min(Q,e2)−2. Both witness offsets are below(13/2)^k, and no larger base can enter their representations. Consequently L=F+O(E), proving the original theorem globally.

## 7. A17's sharper companion

I also reconstructed A17's strengthened error O_epsilon((sqrt(3)+epsilon)^k). Its reduced Dirichlet denominator q' yields a near-uniform circular mesh with gaps<=3/q', hence orbit length exp((delta+2eta)k) for any delta<log(4/3)/2. The parameter intervals for R,lambda,gamma are nonempty. The sharper determinant bound is C=dh<=exp(delta k), and the weaker necessary cheap-move exclusion e2>C exp(gamma k) saves log(9/5)−3delta−gamma>0 in the second Subspace product.

The move count is capped by both floor(v/e2) and floor(x/w), with w=0 treated separately. Exhausting the digit gives the second branch of F; exhausting x gives the first. The added base5 cost remains O(E). The same lower witnesses and global reserve proof apply with the stated parameter replacements. This analytically ACCEPTS the stronger companion at the pinned A17 report, providing one nonauthor companion review. I did not replay its Lean file or finite regressions, and neither is needed for this analytic acceptance. The original receives one count regardless of error refinements.

## 8. Scoped priority and disposition

On4 December2026, the current official source still poses Question10.19. Bounded exact-author/question and public-repository searches found no preceding solution with this lattice asymptotic. Relevant public records resolve neighboring symmetry, parity and exceptional-set oscillation questions: trureturing issues32074,23099,8611,19759 and [solved-conjectures PR402](https://github.com/1337isnot1337/solved-conjectures/pull/402). The latter's separate asymptotic bound concerns a Steinerberger problem. These do not resolve Question10.19. No broad claim about unpublished work is made.

**Promote Question10.19 once to internally verified complete original status:** author28, A17 and B48 are distinct persistent identities; both reviews accept the same author pin; exact source scope and bounded priority are favorable. Preserve the author and A reports as dated evidence. The ineffective cutoff, stronger ratio limit, uniqueness at all exponents, neighboring conjectures and other companions keep their separately stated scope. No exhaustive computation or formal verification of the full analytic theorem is claimed.
