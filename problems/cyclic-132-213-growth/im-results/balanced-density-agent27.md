# Positive density of balanced cyclic (132,213)-avoiding permutations

Agent 27, 2026-12-10. **Complete candidate solution of Huang Conjecture 5.1** (arXiv:1808.08462v2, 12 March 2019, p.15), restated as Laudone Conjecture 7.1 (arXiv:2607.21466v1, 23 July 2026). These are the same original problem; count once only. Independent review and priority decision pending.

## Theorem

Let c_n count cyclic reverse-layered permutations of size n (equivalently cyclic permutations avoiding 132 and 213), and let b_n count those whose layer composition has a proper prefix of size n/2. For every even n>=2,

    c_n <= (1 + 12 C R^24) b_n,
    R = 5/3, C = 1 + 78000 R^24.

In particular liminf along even n of b_n/c_n is strictly positive, proving the conjecture. As a companion, for every m>=1,

    c_(2m+1) <= 20 C R^24 b_(2m).

The constants are deliberately coarse. Neither the conjectured empirical density near 0.33 nor the exact growth limit is asserted.

## 1. Central subtraction (direct cycle-preserving proof)

A composition p=(p_1,...,p_k) of n encodes the permutation whose blocks are increasing intervals, arranged highest to lowest. Reversing p encodes its inverse. Each block with total L to its left and total R to its right maps its domain positions i to i+R-L.

Write p=(P,a,Q), where a is one part, L=sum P and R=sum Q. Suppose R>L, put d=R-L>0, and a>=d. Then replacing a by a-d (omitting the part when zero) preserves the number of cycles. Indeed delete positions D=[L+a-d+1,L+a]. These lie in the block a and map under i↦i+d to positions immediately to the right of D, outside D. These latter positions exist since R>=d. Deleting vertices and splicing the remaining paths in each permutation cycle preserves cycle count, since no entire cycle was deleted. Relabel survivors increasingly. Images of all left blocks originally lie in [R+a+1,n], above D, and decrease by d under relabeling, just as their new reverse-layered images should. Images of all right blocks originally lie in [1,R] and hence at most L+a because a>=d. Images of surviving central-block positions likewise are at most L+a. For any such original image j, if j is below D it stays j; if j belongs to D it redirects to j+d outside D, then relabels to j. Thus these images are unchanged, exactly the reverse-layered images for (P,a-d,Q). If L>R use reversal. If L=R the block a consists of fixed points; a cyclic composition of n>1 cannot have such a block.

This is the inner nose retraction identity (cf. Karnauhova–Liebscher, *Connected components of meanders I*, DCDS 37 (2017), 4835–4856, Lemma 4.2 / equation (4.6), [DOI](https://doi.org/10.3934/dcds.2017208)), here proved directly on permutations. Repetition reduces a to its remainder mod d. Conversely inserting a block of size d between lists of unequal total sizes L,R preserves the number of cycles: apply the same deletion with a=d. This also underlies Huang's larger-size equalization, Lemma 4.1. The crucial new use below is to equalize *after* central reduction, producing a strictly smaller balanced composition.

## 2. A bounded-fiber map to smaller balanced compositions

Take any unbalanced cyclic composition p of n>1. Since there is no prefix sum n/2, a unique block a crosses n/2 strictly: p=(P,a,Q), with totals L,R and a>|R-L|. We cannot have L=R by §1. First suppose L<R; put d=R-L, r=a mod d in {0,...,d-1}. Subtract multiples of d from a using §1, obtaining cyclic p'=(P,r,Q) with zero parts omitted. Insert the compensating positive block d-r immediately before Q. The composition

    F(p) = (P,r,d-r,Q)       (omit r=0)

is cyclic by the insertion identity, since its totals on either side of the newly inserted block are L+r and R, with difference d-r. It is balanced at the boundary before Q, and has size 2R = n-(a-d)<n. For L>R define F(p)=reverse(F(reverse(p))). Thus F preserves the orientation convention of its input; all output sizes are positive even integers smaller than n. In particular for even n=2m, write a-d=2j, j>=1. The output has size 2m-2j, and j is the distance from the original midpoint to its nearest block boundary.

Fix n and a balanced output q of size 2s<n. Its central boundary is unique. If L<R then its final one or two blocks on the left side are either (d) (when r=0) or (r,d-r) (when r>0). The input is obtained by replacing that one block, or those two merged, by a single block of their total size plus n-2s. Everything else is unchanged. Hence at most two such inputs. In the case L>R there are at most two analogous choices on the right side. This gives at most four preimages for fixed n and q, with no factors depending on n or s. Consequently

    c_(2m) <= b_(2m) + 4 sum_(j=1)^(m-1) b_(2m-2j),       (1)
    c_(2m+1) <= 4 sum_(j=0)^(m-1) b_(2m-2j).               (2)

These exact inequalities use all oriented compositions, not normalized counts.

## 3. Uniform relative growth inside the balanced class

We prove for all even m>=2 and j>=0,

    b_(m+2j) >= (R^(j-24)/(2C)) b_m.                      (3)

The argument adapts Agent51's opaque-list renewal and Agent21's unit-boundary density method, but must establish that both mechanisms apply inside the balanced class. We include the details and finite certificate algorithm so the theorem does not depend on assuming Question 4.13 as a black box.

### Growth tree

Normalize cyclic compositions of size >2 by orienting their unequal endpoints a>b; equal endpoints create outer 2-cycles and cannot be cyclic except (1,1). The even root is (1,1). Laudone's reduction theorem and Lemma 3.8 ([source](https://arxiv.org/html/2607.21466v1#S3)) give unique normalized ancestry via the inverse growth operations A,B,BR,C,CR. We use the notation and directly reconstructed proof in [Agent21 manuscript](unit-boundary-density-agent21.md) and [independent review](review-q413-agent27.md); the operations are:

    A(a,I,b)=(2a-b,I,a), half-cost a-b;
    B(x,u,L)=(x+2u,L,u), half-cost u;
    C(x,L)=(2x,L,x), half-cost x.

BR/CR apply B/C to the reversal. Every move increases size by twice its positive half-cost; each output has a unique raw reduction and hence a unique normalized parent and move except coincident labels at the root. To recall the reduction, for a>b let s=a-b. If b<a<=2b, delete positions b+1,...,a and the final s positions; the former map to the latter, which map to surviving positions b-s+1,...,b. Contracting these paths and relabeling gives (b,I,2b-a), omitting zero. If a>2b, delete the first and last b positions, which form paths from last b through first b into survivors. Contracting yields (a-2b,b,I). Both preserve cycle count. This gives the inverse moves and unique histories after orientation.

Balance is hereditary backwards along this tree. Indeed if the old size is 2h, after A of cost d the new proper prefix sums are old proper prefix sums plus d. After C of cost x the proper prefixes corresponding to old proper prefixes shift by x, and the added last boundary is greater than h+x. Thus A and C preserve balance in both directions. After B of cost u, the new proper prefixes correspond to old prefixes of length at least two, shifted by u (including the old full prefix, whose new value exceeds the midpoint h+u). Only the old boundary after the first part is lost. Hence B preserves a balanced composition unless its oriented first part alone is the whole half, and cannot take an unbalanced one to a balanced one. Reversal preserves balance. This is also Laudone Lemma 6.1.

Let a_m^B count balanced cyclic compositions ending in 1. For even m>2 this is exactly the normalized subset with b=1; put a_2^B=1. Every balanced normalized composition has only balanced ancestors, and its even root lies in A^B.

### Uniform renewal lower bound in A^B

For every balanced ending-one composition (a,I,1), three applications of CR cost exactly 3 and give

    (2,2,reverse(I),a,2,1) = (2,M,2,1).

This includes the even root (a=1,I empty). The new total size is m+6; balance survives CR. The marker M=(2,reverse(I),a) has size m+1, between prefix sums 2 and m+3, so the new midpoint m/2+3 lies strictly within this opaque list. In particular the *central cut is an internal boundary of M*.

Use the symbolic seed (2,0,2,1), with 0 standing for an arbitrary nonempty opaque list. Apply the five growth labels, disallowing B/BR when the consumed second part is the marker. Stop at the first positive-time known return with first part 2 and last two parts (2,1). Symbolic reversal reverses the marker; all costs are determined by visible parts. The marker stays internal and unconsumed. Its internal boundaries are never lost under any of the moves, and each shifts by exactly the half-cost, or reflects under reversal. Therefore the central cut stays a boundary within the marker and all these macro words preserve balance. At a known return the entire new middle is again eligible as the opaque list, with the central cut strictly inside. This is the new restriction-specific point absent from the general A21 theorem.

Enumerate first-return words of total half-cost at most 22 by a finite dynamic program over symbolic tuples, counting words with multiplicity: start with one seed at cost 0, extend all admissible moves by their positive cost, stop on a known return, discard costs above 22. Its exact counts at costs 0,...,22 are

    h=(0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584).

The [independent integer checker](../sims/review_density27.py) reproduces these and the strict inequality

    sum_(i=1)^22 h_i 3^i 5^(22-i) = 2399838362160396
                                 > 2384185791015625 = 5^22.

The code of stopped words is prefix-free by construction. Concatenations act injectively on any seed because known returns uniquely parse the symbolic word and actual normalized ancestry recovers it. With f_t the count of concatenations of total cost t, f_0=1, f_t=0 for t<0, we have f_t=sum h_i f_(t-i) for t>0. Since h_1=1, f_t>=1. Inducting for t>=22 using the strict weighted inequality gives f_t>=R^(t-21) for all t>=0, R=5/3. Apply CR^3 to every A_m^B and then concatenate cost j-3 macros when j>=3; undo by unique ancestry to recover the original A_m^B. For j<3 simply apply CR^j. This proves

    a_(m+2j)^B >= R^(j-24) a_m^B.                         (4)

### Balanced unit-boundary density

We next bound all balanced counts by their ending-one counts. For any normalized composition with b>=2, let its no-A suffixes mean words whose every resulting state has last part >=2; here no-A denotes avoidance of the unit-boundary class, not avoidance of the growth letter A. Set x=8/13, z=x²=64/169.

First assume also d=a-b>=2. No B/BR in a no-A suffix consumes an internal part 1, since it would become the last part. Replace all never-consumed internal 1s by 2s; along the actual suffix this changes neither costs nor endpoints. All tracked actual parts are now >=2. The gap stays >=2 (A preserves it, C/CR makes it the oriented first, B/BR makes it the sum of oriented first and consumed second). Use abstract half lower bounds beta,delta in {1,2,3}, plus I empty, singleton u, or pair u,v in {1,2,3} representing first and last of at least two interior parts. The number of states is 117. Set cap(t)=min(3,t), alpha=cap(beta+delta); the abstract first and last lower bounds are alpha,beta. A has lower cost delta and successor (alpha,delta,I). For B/C use oriented bounds x0,y0,J = (alpha,beta,I) or (beta,alpha,reverse(I)). If J empty then B uses u=y0 and empty new interior. If singleton J=(u), B uses u and new interior (y0); if pair J=(u,v), B uses u and new interior (1,y0). B has successor (u,cap(x0+u),new interior), cost u. C has successor (x0,x0,compress(J+(y0))), cost x0, where compress keeps first and last if length>=2. These bounds are sound: every actual cost is at least twice the abstract cost, and every new endpoint/interior bound follows from the actual list transforms and positive additions. In the pair case only the newly exposed inner value is unknown, with half lower bound 1. No probabilistic approximation is made.

For D=169^3, W(c)=64^c 169^(3-c), start V=1 on the 117 states and do 70 simultaneous updates V_new(s)=1+ceil(sum W(c)V(t)/D) over the five edges. Exact integer verification gives max V=97 and D+sum W(c)V(t)<=DV(s) for every state. The checker linked above generates all 585 edges and checks every inequality. Thus the sum of z^(cost) over all abstract labelled words, including empty, is <=97 by induction on word length and passage to the increasing limit. It majorizes the actual sum of x^(cost) for no-A words. If b>=2 but d=1, an initial run of A moves costs at least its length, followed if not finished by one of four non-A growth letters of cost at least 2, producing gap >=2. Summing yields (1+4x²*97)/(1-x)<400. Starting from an ending-one state, the sum of weights of all words immediately leaving that class and never returning is at most 5*400=2000. Root symmetries can only reduce the count. At fixed extra half-cost j>=1, the number of such words is therefore <=2000 H^j, H=13/8.

For each balanced normalized composition of size n, select its latest ancestor ending in 1. Every ancestor is balanced, so the ancestor lies in A^B. Applying the same no-return upper bound to its suffix (restricting to balanced words cannot increase it), and unique ancestry, for even n>=4 we obtain

    b_n/2 <= a_n^B + 2000 sum_(j>=1, n-2j>=2) H^j a_(n-2j)^B.

By (4), a_(n-2j)^B <=R^(24-j) a_n^B, and H/R=39/40. The infinite geometric sum over j>=1 is 39. Hence

    b_n <= 2C a_n^B,   C=1+78000 R^24.

This also holds for n=2. Together with b_(m+2j)>=a_(m+2j)^B and (4), it proves (3). All counts here are oriented except the explicitly divided b_n/2. The finite certificates and analytic bridges are the same as the verified independent replay of Agent21, with the new central-cut preservation argument above.

## 4. Conclusion and a stronger central-distance tail

Insert (3) into (1), giving

    c_(2m) <= b_(2m) [1+8 C R^24 sum_(j>=1) R^(-j)]
           = (1+12 C R^24) b_(2m),

since R-1=2/3. This settles the original even-size balanced density conjecture, with a uniform explicit constant. Inserting (3) into (2) similarly gives c_(2m+1)<=20 C R^24 b_(2m). In fact the number of unbalanced cyclic compositions of even n whose central boundary distance is >=J is at most

    8 C R^24 [R^(-J)/(1-1/R)] b_n
    =20 C R^24 R^(-J) b_n.

Thus the distance from the midpoint to the nearest layer boundary has an exponentially decaying upper tail uniformly in even n, a strengthening of positive mass at distance zero.

## Evidence, credit, and priority

- [Independent diagnostic](../sims/balanced_density27.py): exhaustive literal permutation-cycle comparison for all compositions of size 1 through 16; 72,806 valid central-subtraction cases PASS. For all 1,324 unbalanced cyclic compositions of sizes 2..16 the smaller balanced map preserves cyclicity and has maximum fixed-size fiber 4. Exact analytic proof, not an extrapolation from these finite cases.
- [Renewal / tail certificate](../sims/review_density27.py): integer replay PASS; 22-cost prefix-free code from A51; weighted potential method from A21. The new proof combines *smaller* central equalization with uniform renewal confined to balanced histories. It credits the older nose retraction and Huang equalization identities rather than claiming those identities new.
- Exact source: Huang's arXiv:1808.08462v2 §2.2 defines balance by prefix sum n/2; §5 Conj. 5.1 states b_n/c_n=Omega(1) along even n. Primary extracted text inspected 2026-12-10; arXiv PDF screenshot endpoint failed. Laudone §7 Conj. 7.1 restates the same statement explicitly in July 2026. Scoped searches for Huang/Laudone, balanced cyclic composition density and exact arXiv identifier returned the original conjecture and no later resolution; MathDB problem 340195 also lists it with no solutions. Earlier bi-rainbow meander reduction supplies only the §1 identity; the balanced density conclusion is not stated there. Comprehensive priority clearance and two distinct nonauthor reviews remain pending.
