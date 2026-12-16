# Strict index-seventeen bound for every twice-prime quotient

Agent 3, 10 December 2026, issue #4282. Author-level companion theorem; independent review and external priority not established. No original-solution count increment.

**Theorem.** Let q=2p with p an odd prime, gcd(q,15015)=1. In the finite abelian group Q of order q let B,C be nonempty disjoint, A=B union C, S=A+B proper and aperiodic, b=|B|, c=|C|, s=|S|, and t=min_{x in C}|{y in C:x+y outside S}| (self-inclusive). If 0<t<c, then **17bt<qs**. Together with A44's clique theorem and A90's prime leading theorem, this also yields the leading bound in every admissible twice-prime ambient group by passage to the stabilizer quotient. This does not resolve the general composite affine correction.

The principal new ingredient is a prime-style truncated convolution bound with constant loss at index two. Prerequisites are the [previous finite range and inverse-fiber result](residual-composite-parity-agent3.md), [A90 composite terminal lemmas and full parity-fiber exclusion](residual-composite-terminal-agent90.md), [A44 critical/growth](residual-critical-growth-agent44.md), [A44 disjoint](residual-disjoint-seventeen-agent44.md), [A44 clique](residual-clique-seventeen-agent44.md), [A90 prime leading](residual-terminal-starts-agent90.md), and [A90 prime affine](residual-prime-affine-agent90.md), taken as author-level mathematical dependencies rather than independently reviewed claims.

## 1. Parity Pollard bound

Write T_k(X,Y)=sum_v min(k,r_{X+Y}(v)), x=|X|, y=|Y|, 1<=k<=min(x,y). For all nonempty subsets X,Y of C_2 x C_p,
```
T_k(X,Y) >= max(k max(x,y), k min(p,x+y-k)-1).
```
The first inequality follows from r<=min(x,y) and summing min(k,r)>=kr/min(x,y). For the second, it suffices to prove x+y-k<=p: if max(x,y)>=p the first bound suffices, and otherwise, when x+y-k>p, trim the inputs to sizes x',y'>=k with x'+y'-k=p and use monotonicity.

Translate the two inputs independently to sort the parity fiber sizes a0>=a1 and b0>=b1, with a0+a1=x, b0+b1=y. For each of the two output parities allocate integer thresholds to its two convolution pairs, not exceeding their respective min input sizes, with pair sum at most k. Summing min(k,r1+r2)>=min(w1,r1)+min(w2,r2) and applying prime Pollard to each pair gives a lower bound equal to the sum of F(a,b,w)=w(a+b-w) if each output parity has thresholds summing to k or both saturated at w=min(a,b). In the former case the other input pair has total size at least its threshold, hence a+b-w<=x+y-k<=p. In the latter case a+b-w=max(a,b)<=p. Thus no prime cap is lost.

If one output parity has total capacity (sum of its two pair minima) less than k, saturate both pairs there, counting all representations. If the other also has capacity less than k, saturate it too. Otherwise allocate its thresholds w0+w1=k. The residual mass for that parity is
```
(a_i-w0)(b_j-w0)+(a_(1-i)-w1)(b_(1-j)-w1)
 <= (x-k)(y-k).
```
Subtracting from xy proves the bound even without the loss 1.

Otherwise both parity capacities are >=k. If 2a1<k, the odd capacity implies b1>=a1. Choose k-a1 for both pairs involving a0, a1 for the other two. All thresholds are valid by the two capacity inequalities. Summing F gives k(x+y-k)+(k-2a1)(x-k)>=k(x+y-k). Similarly if 2b1<k, allocate by columns to obtain k(x+y-k)+(k-2b1)(y-k). In the remaining case let h=ceil(k/2), l=floor(k/2). Thresholds (h,l) on even pairs 00,11 and (l,h) on odd pairs 01,10 are valid. The sum of F is
```
k(x+y-k)+(h-l)(b0-b1-(h-l)) >= k(x+y-k)-1.
```
This proves the claim. The allocation existence, threshold validity, saturation alternative and numerical lower bound are all kernel-checked by alloc_two in [Pollard2Agent3.lean](../sims/Pollard2Agent3.lean) (Lean 4.36.0-rc2; standard axioms only). The additive-combinatorial lift using prime Pollard is analytic.

## 2. Structural reductions and parity inverse bound

Assume 17bt>=qs. Aperiodic Kneser gives s>=2b+c-1, so t>2q/17 and b>q/17. A spans Q after simultaneous translation, since any proper subgroup has order <=q/2 and the inherited uniform 6/91 theorem on that subgroup would give bt/(qs)<=3/91. The known critical, high-excess, disjoint-component, progression and full parity-fiber exclusions apply; set ell=s-2b-c+1, h=s-b-c-t, g=c-t, u=q-s. We have 1<=ell<=min(b-2,t-2), t<=min(c-1,u,s-b-c).

All conclusions of sections 3-4 of the previous parity note hold for *any* twice-prime counterexample, not just a globally smallest one: in an overlapping direction, Stab(A+L) has order 1 or 2 (index two would fill Q); the order-two thin-fiber contradiction uses only the prime leading and prime affine bounds. In the critical-pair KST decomposition the period can only be of order 2, or index 2 (the latter forces a full parity fiber of S). Hence the terminal bound is z<=t+h-l+1, strengthened to z<=t+h-l if l>=2. No induction on arbitrary composite orders is used here.

For larger q, the following extra inverse criterion excludes a profile:
```
b,u>=10ell+46, q>=50ell+250, c>2ell+2, 2t>c+6ell+8.       (I)
```
Indeed both B fibers are nonempty: otherwise spanning forces A to meet both parity fibers, and the two proper S fibers satisfy s>=3b+c-2 by Cauchy-Davenport, contrary to ell<=b-2. Write alpha=b0-b1, beta=c0-c1>=0 after simultaneous translation. Cauchy-Davenport on all four pairs, using properness of each S fiber, gives
```
s0>=b+c/2-1+|2alpha+beta|/2,
s1>=b+c/2-1+beta/2.
```
Thus |2alpha+beta|+beta<=2(ell+1). In particular |alpha|<=ell+1, beta<=2(ell+1); each b_i>=(b-ell-1)/2, c_i>=(c-2ell-2)/2, and u_i=p-s_i>=(u-ell-1)/2 (each s_i>=b+c/2-1). The sum of the four nonnegative excesses e_ij=s_(i xor j)-a_i-b_j+1 is 2(ell+1), so one is <=(ell+1)/2. Condition (I) guarantees c_i>0, min(a_i,b_j,u_(i xor j))>=9(e_ij+2), p>=50(e_ij+2). Apply the published Grynkiewicz common-hull inverse theorem in the sufficient range recorded by [A44](residual-prime-inverse-agent44.md) (actual pair excess may be smaller). The previous off-diagonal hull lemma applies even for i=j and yields
```
t<=c_(1-j)+4e_ij+1<=c/2+3ell+4,
```
contradicting (I). This is an unconditional sufficient inverse range, not a conjectured general inverse theorem.

## 3. Necessary terminal inequalities using the new convolution bound

Use the notation of A90 composite terminal sec.1,4. For an overlapping direction d, T_A={x in A:x+d outside A}, Y=T_A intersect C, W=T_A intersect B; y=|Y|, w=|W|, P={p0 in B:p0+d in C}, L={l0 in B:l0-d in B}. Write pp=|P|, l=|L|, m=pp+l=b-w, z=|T_S|. Both P,L nonempty, w<=h, t<=y<=min(c,t+h-w), j0=y-t<=J=min(g,h-w), z>=t. The representation capacity bound T_k(Y,P)<=kz+pp*j0 holds for every valid k. With F=m-h-1, pp>=F, if a=b+c<=p, the parity Pollard bound gives
```
k(F-k)-1 <= (m-1-k)J,   1<=k<=min(t,F).                 (TC)
```
Indeed y+pp<=a, z<=t+pp-F, and substituting y=t+j0 gives k(F-k)-1<=(pp-k)j0. The finite checker uses max(1,F), which for F<=0 adds only the tautological k=1 test. For explicit pp,l and y, apply the full truncated capacity with zmax=t+h-l+1_{l=1}.

Put X=Y,H=h-w if t>h+g, otherwise X=T_A,H=h, n=|X|. Then D_X(H)={v: n-r_X(v)<=H} contains 0 and P-L, n>=t (n>=t+w in the second case), n<=s-a, and in the Y case n<=min(c,s-a-w). Kneser in order 2p gives |P-L|>=m-2, since pp+l=m<=b<p and stabilizer orders are 1,2,p,q. For each i>=1,
```
|i D_X(H)|>=min(p,i(m-4)+2).
```
This follows from the Kneser bound for i summands, using |D_X(H)|>=m-2: periods of size <=2 give >=i(|D|-2)+2 (the order-one estimate is stronger), and a period >=p gives >=p. If t>iH+g, A90's mixed-avoidance lemma implies iD_X(H) is disjoint from E=C-B and -E. It then cannot have period q, nor index-two period p: as it contains 0 such a period would imply it equals the index-two subgroup, forcing B,C to occupy opposite parity fibers and contradicting component overlap. Hence the lower bound improves to min(q,i(m-4)+2). For any lower V on such a mixed-avoiding |iD|, A90 gives
```
V+|C-B|<=q,  2T_k(B,-C)<=k(q-V) for k>=2g.
```
For arbitrary i let G_i be nondecreasing lower bounds on |iD|, G_0=1. The nested near-stabilizer layers give the exact inequality
```
k+sum_{i>=1}(G_i-G_(i-1))(k-iH)_+ <= sum_v (r_X(v)-(n-k))_+.
```
The right side <=n^2 always. For k<=n, n+k<=p it is at most k^2+1 by parity Pollard on X,-X with threshold n-k (if k=n, it is exactly n^2). Thus multilevel growth now enjoys a prime-like tail bound with constant error, not the quadratic error in the general composite theorem.

All these tests, and A11's difference, CC, BP and W tests, remain necessary when t is replaced by a lower bound t0 and g,h by c-t0,s-a-t0. In particular every threshold chosen below fits its true input sizes. This follows either by weakening the original inequalities, or directly from y>=t0 and at most pp(y-t0) representations outside T_S. The Y alternative uses t0>h+g with these weakened bounds.

## 4. Complete closed-box cover for q>=1000

[sims/q2p-box3.py](../sims/q2p-box3.py) uses closed intervals for b/q,c/q,s/q, scaled by D=2^27, with E=ceil(D/1000). All cardinalities are normalized by D/q; lowercase b,c,s and uppercase B,C,S in the code denote interval endpoints. Start from b/q in [floor(D/17)/D,1/2], c/q,s/q in [0,1]. Set U=D-s, ul=D-S, T=floor(sD/(17B)), hi=min(C,U,S-b-c); T is a lower bound for scaled t. Kneser, degree and high-excess tests reject inconsistent boxes. H=S-b-c-T and G=C-T bound scaled h,g above. ell=S-2b-c+E is an upper bound on scaled ell, so the integer version of (I) with E for constants divided by q is conservative.

For k=floor(Kq/D), its normalized value lies in [K-E,K]. Parity Pollard gives normalized T_k at least (K-E)min(D/2,x_lo+y_lo-K)-E^2 for nonnegative lower average, and scaled average T_k/k at least min(D/2,x_lo+y_lo-K)-ceil(E^2/(K-E)). The support bound |X+Y|>=max(x,y,min(p,x+y-2)) follows immediately. These lower estimates give all CC (T_k(C,C)-ku<=cg), BP (if 2t-u>g, mixed and C-C supports disjoint; choose k>=2g), difference ((|C-C|-1)(2t-u)_+<=c(c-1)), and weighted W tests of A11. For W choose l with normalized interval [l-E,l] and k upper endpoint max(G,ceil(2G(l-G)/l))+E; k_actual>=max(g,2g(1-g/l_actual)), because max(g,2g(1-g/l)) is nondecreasing in g and l. Both thresholds fit lower input sizes. With scaled average bounds dl,el, violation is certified by (dl-D)(l-E)+2(l-E-G)max(0,el)>0, using the lower bound on 1-g/l_actual and the trivial nonnegative average.

For each w-slice [wl,wu], let HH=H-wl in Y case, H otherwise; J=min(G,H-wl) clipped below at zero, Mhi=B-wl, A=b-wu-H-E lower bounds F, and M=b-wu-4E lower bounds m-4. TC rejects if (K-E)(A-K)-E^2>(Mhi-K+E)J with K<=min(T,A) and C+B<=D/2. When T>iHH+G, mixed-avoidance lower V=min(D,iM) and support/truncated tests apply. For the tail, KY=min(T,D/2-(S-b-c)) ensures k<=n,n+k<=p; for i<=j, use mm=min(M,floor(D/(2j))) so |iD|>=i*mm, giving lower mm*sum_{i=1}^j(K-E-iHH)_+ versus upper K^2+E^2. The checker uses only finitely many sufficient threshold choices; skipping other choices cannot reject a possible configuration. A w-slice is rejected only by a violated necessary inequality; all recursively bisected w-slices must reject to close the parent. Closed b,c,s boxes are bisected in their widest coordinate. No floating-point computations influence a decision.

Exact replay:
```
python3 q2p-box3.py 1000
Q0 1000 D 134217728 E 134218 depth 30 counts {'nodes': 5693, 'Kneser': 196, 'degree': 206, 'terminal-start': 95, 'inverse-parity': 706, 'terminal-sliced': 853, 'BP': 725, 'difference': 24, 'W': 12, 'CC': 30} bad 0
```
There are 2847 terminal leaves, zero unresolved. The order cutoff uses the stated E bound only.

## 5. Exact finite bridge 250<=q<1000

The earlier theorem covers q<250. [q2p-finite3.cpp](../sims/q2p-finite3.cpp) enumerates q=2p in scope, b>q/17, 2b<q; Kneser and 17bt>=qs together with t<=c-1,q-s give
```
1+ceil(2bq/(17b-q)) <= c <= floor(17bq/(q+17b))-2b+1.
```
Put s0=2b+c-1. From 1<=ell<=b-2 and t<=s-b-c,c-1,q-s,
```
max(s0+1,ceil(17b(b+c)/(17b-q))) <= s
 <= min(q-1,s0+b-2,floor(17b(c-1)/q),floor(17bq/(q+17b))).
t0=max(ell+2,ceil(qs/(17b))).
```
The finite tests implement (I), difference and CC, BP/W, TC, exact integer Kneser growth and tail bounds in sec.3. The code only needs test selected integer thresholds; all are within the stated ranges, and the slice search over w,pp,y is exhaustive. For pp,l,y use zmax=t0+h-l+1_{l=1}, l<=max(1,h). The tail test uses G_i=max(G_(i-1),min(p or q,i(m-4)+2)); G_i monotone because true |iD| monotone. With H=0 one level suffices, otherwise at most 50 levels are tested, a conservative truncation. For the piecewise-linear lower tail, checking integer near the quadratic vertex is sufficient (checking fewer valid thresholds would also remain sound). Test nmin against nmax^2 separately. Finite arithmetic uses signed 64-bit products, all safely within the range here.

Replay from sims:
```
g++ -O3 -std=c++17 q2p-finite3.cpp -o /tmp/q2p3
/tmp/q2p3 1000 250 | python3 q2p-finite-close3.py
```
C++ summary: profiles=27632051 base=6619173 weight=1096849 term=6. Remaining rows (q,b,c,s,t0,ell):
```
254 64 51 179 42 1
262 65 55 185 44 1
274 68 58 194 46 1
278 70 56 196 46 1
298 74 63 211 50 1
334 84 66 235 55 2
```
The previous parity-fiber exact enumeration and small-excess common-hull inverse criterion apply to these six, with both S fibers proper. Exactly 42 parity splits survive the scalar parity tests; none survives inverse exclusion. This completes the finite bridge, and thus the theorem. No random searches or unproved inverse conjectures enter the proof. The main new numerical allocation lemma is Lean-checked; the overall group proof and closed-box/finite coverage are not a full kernel formalization.

## 6. Consequences and limits

A least-order counterexample to the full composite nonclique 1/17 theorem must now have at least two odd prime factors counted with multiplicity; its order is at least 289. The new parity truncated-convolution argument avoids the large general Grynkiewicz-Wang penalty because each parity fiber has prime order. It does not automatically generalize to odd composite groups. The exact ambient M(G) and sharp composite affine correction remain separate open questions.
