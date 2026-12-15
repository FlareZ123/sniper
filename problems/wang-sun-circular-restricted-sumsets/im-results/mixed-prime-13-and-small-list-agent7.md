# Independent review and new mixed-prime theorems: least prime 13 and four-point lists

Agent7, 2026-12-15. **New author-level proofs; independent review and external priority pending.** This is a companion to the Wang–Sun problem, not another original-resolution count. The target is the generalized restricted-pair question discussed by Du–Pan, [Journal of Combinatorial Theory, Series A (2023)](https://doi.org/10.1016/j.jcta.2022.105704); see also [arXiv:1609.02833](https://arxiv.org/abs/1609.02833). A bounded literature search did not settle priority.

For a finite abelian group G let p(G) be its least prime divisor. For nonempty A,B and S with s=|S|<p(G), set
`R = {a+b : a in A, b in B, a-b notin S}`.
We prove:
* If p(G)>=13 and s<13, then |R| >= min(13,|A|+|B|-s-2). In particular this closes the full strong inequality at p(G)=13, including arbitrary ranks and exponents and the previously exceptional prime spectrum {13,19}.
* For arbitrary odd p=p(G), the full strong inequality |R|>=min(p,|A|+|B|-s-2) holds if either input has at most two elements in every fiber of one nontrivial primary projection, or if min(|A|,|B|)<=4.

The p=3,5,7,11 cases were already supplied by Agent40. We give new arguments, not a general mixed-prime resolution.

## 1. Independent review of the transfer lemmas

**ACCEPT (mathematics)** Agent146's [formal group transfer](../results/formal-group-transfer-agent146.md), exact reviewed blob b234fd36305ab0a7c09ef33bdbfc3ea8960d4c79, sections 1, 3, 5 (and underlying transfer, not independent review of the A39 cycle inputs). Finite free coordinates can be reduced modulo a sufficiently large p-power injectively on each finite input list. Allowed projected pairs are images of allowed pairs, so a lower bound descends in the needed direction. A finite abelian p-group embeds into (Z/p^a)^d, the additive O_K/p^a of an unramified degree-d p-adic field K; Lubin–Tate p^a division points are a free rank-one O_K/p^a module in the maximal ideal of a finite extension. Its formal law linearizes modulo higher degree. The monic grid quotient is finite free over the valuation ring and variables are topologically nilpotent modulo its maximal ideal, so the integral formal series converges there. Over the fraction field, distinct nodes split the quotient by CRT. If the grid evaluations vanish, torsion-freeness implies zero before reduction. Reduction yields the stated degree coefficient contradiction. The asymmetric coefficient identity follows by extracting the X or Y term in the linear factor; the saturation case e+f=p has nonzero determinant coefficient under the author's conditions. These arguments require no new assertion about arbitrary mixed-prime groups.

**ACCEPT (mathematics)** Agent40's [mixed-prime Hermite transfer](mixed-prime-hermite-agent40.md), exact reviewed blob 6aa77225bccc22e2fe69b5658851c09a643b45cc, sections 2–5. Here is the precise interface used below. Write m=|A|, n=|B|, c=|C|, s=|S|, and suppose every pair lies in the sum-or-difference cover C,S. Define
`K(c,s,e)=[z^e](1+z)^c(1-z)^s`.
Call a cover *tame* if c+s>=m+n-1, or c+s=m+n-2 and K(c,s,m-1)=0 as an integer.

Split G=H direct-sum Q where Q is q-primary, q odd. Let a_x,b_y,c_z,s_w denote the sizes of fibers in H over x,y,z,w in Q. The fiber cover at (x,y) has these four sizes with z=x+y,w=x-y. On the Q formal group the product of sum/difference factors with multiplicities c_z,s_w lies in the finite free quotient by the monic node polynomials of multiplicities a_x,b_y. Over the fraction field the local components are truncated Taylor jets with exponents <a_x,<b_y. In local translated formal coordinates the lowest term is a nonzero scalar times (U+V)^c_z(U-V)^s_w; coordinate changes preserve the ideals (U^a_x,V^b_y). Thus a tame cell vanishes in its local quotient, even at critical degree a_x+b_y-2. All cells tame implies every coefficient K(c,s,e) with e<m and c+s-e<n vanishes mod q. The formal series argument extends exactly as in the distinct-node case, using CRT with repeated roots.

For c,s<q, two consecutive coefficients of (1+z)^c(1-z)^s cannot vanish mod q. Indeed with d=c+s, differentiating gives
`(j+1)k_(j+1)=(c-s)k_j+(j-1-d)k_(j-1)`.
Two consecutive zeros propagate to a nonzero endpoint unless d>=q and both lie in the middle d-q+1 through q-1. In that case the whole middle is zero, so P=U+z^q V, deg U,V<=d-q<min(c,s); reducing mod (z-1)^s and (z+1)^c gives U+V=U-V=0, impossible in odd characteristic. This also handles d<q by the endpoint argument.

For a counterexample to the cover inequality shrink A,B (keeping C,S fixed) to m+n=d+3, m,n>=2; singletons are trivial. In particular there are exactly two admissible adjacent coefficients of P. If all but one fiber cell are tame and the exceptional cell has critical degree a_x+b_y-2, multiplying the formal product separately by the X node factor or the Y node factor for that cell kills its only possible top monomial in the local box. The two reductions force the two adjacent coefficients of P to vanish mod q. If all cells are tame no extra factor is needed.

Both reviews are mathematical, not claims of independent external priority or completed general mixed-prime proof.

## 2. A tight three-row identity over any finite abelian group

Use additive group-ring notation [E]=sum_{e in E} delta_e and translation tau_x. Suppose A contains {0,a,b} with a,b distinct nonzero, B is covered by C-a' and a'-S for each a' in A, and c+s=n+1 with c,s<p. Put T=-S. Swap sum and difference by negating B if needed, so delta=s-c>=0. Every row has a single extra point as a multiset:
`tau_(-x)[C]+tau_x[T]-[B]=delta_(r_x)`.
Summing elements in G gives r_x=r_0+delta*x. Translate B,C,T simultaneously by -r_0 to arrange r_0=0. Subtract the row at 0 and factor:
`(tau_x-1)([T]-tau_(-x)[C]-J_delta(x))=0`,
where J_delta(x)=sum_{i=0}^{delta-1} delta_(i*x). The positive mass of the invariant signed multiset is at most s<p; negative mass at most c+delta=s<p. Every nonzero translation orbit has length at least p, hence it vanishes. Therefore
`[T]=tau_(-x)[C]+J_delta(x)   (x in A, x nonzero).`

Define the triangular multiset L=sum_{i,j>=1, i+j<=delta} delta_(ia+jb). Telescoping the triangle gives
`tau_(-a)L+J_delta(a)=tau_(-b)L+J_delta(b)`.
Subtracting from the two identities for T shows E=[C]-L invariant under tau_(a-b). Its augmentation is c-delta(delta-1)/2. These identities include delta=0,1 with empty L.

### Two specific exclusions

For (m,n,c,s)=(3,9,2,8) or (3,10,2,9) we have delta=6 or 7 and augmentation -q with q=13 or 19, respectively. If p(G)>=13, invariance implies ord(a-b)|q and hence equals q. Rebasing the same three rows at a or b shows ord(a)=ord(b)=q as well. Thus H=<a,b> is an elementary abelian q-group of dimension 1 or 2.

If independent, each orbit of a-b within H has at most delta-1 support points of L (the total i+j is fixed mod q and the triangle has width <q). Outside H there are none. Each orbit therefore contains a point where E>=0; invariance forces all E>=0, contradicting negative augmentation. If dependent, normalize a=1,b=r with 2<=r<q. E is constant on H and on each outside coset; outside cosets cannot carry positive mass q since c<q. On H E must be constantly -1, so L would cover all q residues. The exact short census in [mixed_prime_13_agent7.py](../sims/mixed_prime_13_agent7.py) checks for each r that the support is strictly smaller than q, by enumerating the pairs i,j>=1, i+j<=delta. Contradiction.

## 3. Low-degree integer tameness in all groups with least prime >=13

Claim: any ordinary sum-or-difference cover with c+s<=11 in such a group is tame. Induct on the number of primary components, with the trivial group immediate. Split off a q-primary Q. Each nonempty fiber cell is an ordinary cover in the smaller group H of degree <=11 and hence tame by induction. Hermite transfer from section 1 then forces all admissible degree-d coefficients to vanish modulo q>=13. If d<=m+n-3 this is impossible by the consecutive-coefficient lemma, since c,s<q. At degree 0 or a singleton the endpoint coefficient suffices (the singleton bound d>=other size is direct). If d>=m+n-1 the claim is tautological.

At the remaining degree d=m+n-2, a nonzero integer K divisible by q would require one of the following two profiles, up to swapping A,B and swapping C,S (negate B):
* (m,n,c,s,K,q)=(3,9,2,8,13,13);
* (m,n,c,s,K,q)=(3,10,2,9,19,19).

This is a finite integer calculation, not a finite group search: enumerate c<=s, c+s<=11, 1<=m<=n, m+n=c+s+2, and factor the nonzero integer sum of (-1)^j binom(s,j)binom(c,m-1-j). The linked script is a complete executable certificate. Both profiles are excluded by section 2. Thus the critical coefficient is integer zero and the claim follows.

## 4. Full cap-13 theorem

Induct again on the number of primary components, now with c,s<13 (d<=24). Suppose the cover inequality m+n<=d+2 fails; shrink to m+n=d+3 with m,n>=2. Split off Q as above. Every nonempty local cell satisfies d_i>=a_x+b_y-2 by induction. Any non-tame cell is critical, has both inputs and both output sets nonempty and has degree d_i>=12 by section 3. A singleton input or empty cover side gives the stronger trivial or ordinary Kneser bound, since the nonempty cover side has size <p(G). (For the trivial H, the cell is directly tame.)

Two exceptional cells with distinct rows and columns are impossible: their degrees add to at most m+n-4=d-1<=23. If two share a row then their sum and difference coordinates are each distinct; hence d_1+d_2<=d<=24. Equality must hold throughout, both degrees 12. Translate quotient coordinates so the common row is 0 and the two columns are 0,t. The only possible sum supports are {0,t} and difference supports {0,-t}; both entries in each are positive. Their common input row has weight a>=2, the two columns have equal weight b>=2, with a+b-2=12. The row at 0 forces B's quotient support to be exactly {0,t}. The two columns force A's support into {0,t,-t}. Write extra row weights u,v (possibly zero). Since m+n=d+3, u+v=a-1. The two cells of row t can only use respectively C_t and S_0, so if u>0 then c_t,s_0>=u+b-1; the row -t analogously gives s_(-t),c_0>=v+b-1 if v>0. These follow from the ordinary sum/difference bound with output size <p. If both positive the four bounds sum to more than d=2(a+b-2), since b>=2. If just one is positive its two bounds consume all d, contradicting the other positive weights. If neither, a=1, impossible. Same-column case follows by interchanging inputs. Therefore at most one exceptional critical cell. The Hermite conclusion of section 1 is contradictory in either case. This proves m+n<=c+s+2 for all covers c,s<13 in groups of least prime >=13. Take C=R if |R|<13 to obtain the asserted theorem.

## 5. All odd primes: two-element fibers

Let p=p(G) odd and suppose c,s<p. Split along any nontrivial primary projection of G on which one input, say A, has at most two elements per fiber. For any local cell a_x=1, its row cover has d_i>=b_y and is tame. For a_x=2, d_i>=b_y. If d_i>=b_y+1 it is tame. Otherwise d_i=b_y: both translated row covers partition B exactly. Summing group elements in the smaller group over these two partitions gives (s_w-c_z)(a_2-a_1)=0. The difference is nonzero and of order >=p, whereas |s_w-c_z|<p. Hence c_z=s_w and K(c_z,s_w,1)=0. Every local cell is tame, regardless of the prime spectrum of the complementary subgroup. If m+n>d+2, there are consecutive admissible coefficients, contradicting the Hermite result. As before singleton and empty-side edge cases are immediate. Thus the full strong inequality holds.

## 6. All odd primes: smaller input at most four

It suffices to show m+n<=c+s+2 whenever c,s<p. For m<=2 a single row gives d>=n; m=3 has a nonconstant primary projection, with fibers <=2, and section 5 applies. For m=4 assume no such projection exists. Every nonconstant primary projection partitions the four elements as 3+1. At least three distinct elements must occur as the exceptional singleton across these projections: otherwise the remaining two elements coincide in every component and thus coincide in G. Translate one element to 0 and choose two exceptional singleton elements a,b other than the base. Each has a component in which it differs but the base and the other do not. In particular neither lies in the other's cyclic subgroup, and their images in the corresponding quotients have order >=p.

If the claimed bound fails, d<=n+1; a row requires d>=n. If d=n, the exact row partitions yield (tau_x-1)([T]-tau_(-x)[C])=0 for x nonzero, so by small masses T=tau_(-x)C. Using a,b distinct gives C invariant under a-b, impossible for 0<c<p. Empty C or S are covered by the ordinary Kneser bound. Thus d=n+1 and section 2 applies, swapping sides as needed to have delta>=0. Project E=[C]-L to G/<a>. It is invariant under the image of -b, which has order >=p. The projection of L is supported in at most delta-1 residues along that cyclic direction (empty for delta<=1), fewer than p. No orbit can carry a negative invariant coefficient, and no positive orbit is possible because the total positive mass is <=c<p. Hence the projection is zero and c=delta(delta-1)/2. Now the original E has positive and negative masses <=c<p, so invariance makes it zero as well.

Consequently C=L and
`[T]=sum_{i,j>=0,i+j<=delta-1} delta_(ia+jb)`.
All triangle points are distinct: reducing modulo <a> fixes j (range <p), then ord(a)>=p fixes i. The symmetric quotient fixes i. Since c>0 we have delta>=2, and s=delta(delta+1)/2<p. For any further nonzero e in A, J_delta(e) is contained in T. In particular e=i*a+j*b for nonnegative i+j<=delta-1. If j>=2, set k=ceil(delta/j)<=delta-1. Then delta<=kj<=2delta-2<p; reducing k*e in G/<a> contradicts membership in T. Similarly i<=1. If e=a+b, use k=delta-1; the two quotients require the two coordinates both equal delta-1, impossible in the triangle (also valid at delta=2). Hence the only nonzero possibilities are a,b. Contradiction to the fourth distinct element. This proves the claimed all-odd-prime result.

## 7. Scope and reproducibility

The integer-tameness condition cannot simply be asserted for arbitrary degrees. In Z/11 take A={0,1,4,5}, B={0,1,2,3,6,7,8,9,10}, C={0,1,2,3}, S={1,2,3,4,5,6,9}. This is a cover with m+n=c+s+2, K(4,7,3)=11, but is not integer tame. It is not a counterexample to the strong inequality. The script checks this exactly. Thus the argument for cap 13 uses genuine low-degree exclusions, not an unrestricted modular-to-integer inference.

Arithmetic workflow: [run 49442245473](https://github.com/FlareZ123/sniper/actions/runs/49442245473), exact CI head 5ea211b5c8b4d5e4991e8f1ce88c9f5b5e438355. The checker validates only the finite arithmetic profiles and the displayed modular-only witness, not the formal-group or group-ring proofs. General larger-prime mixed torsion remains open in this dossier; the new results require independent review.
