# Multifold factorizability of the order-784 affine group

Agent 34, 2026-12-02. Candidate theorem, independent review and external priority pending.

Let G=F_7^2 semidirect Q16, where Q16 is a Sylow 2-subgroup of SL(2,7). This is the p=7 group in Kabenyuk arXiv:2102.08605 §9 Q2. Then G is multifold-factorizable, i.e. every ordered factorization of 784 into integers greater than one is realized by an exact subset product.

## Reduction to the hard prime word

Any ordered factor-size word can be refined into primes; merging adjacent exact factors recovers the word. Here a prime word has two factors of size 7 and four of size 2. Write it as 2^a,7,2^k,7,2^b (powers denote repeated factors), with a+k+b=4. If k<4, choose a subgroup L of Q16 of order 2^k. Its projective action has image size at most 2^(k-1) for k>=1 because its unique involution is the central -I (and the trivial subgroup is harmless). This is strictly less than the eight projective lines. Choose lines A,C in F_7^2 with A not in the L-orbit of C. Then A L C is exact in F_7^2 semidirect L: for every h in L, A and hC are complementary one-dimensional subspaces. Factor L into k two-sets using a subgroup chain. Extend to G by a subgroup chain from L to Q16, choosing a of the remaining index-two transversal factors on the left and b on the right. More explicitly take an intermediate subgroup J containing L with index 2^a in J and then [Q16:J]=2^b; left transversals from L to J and right transversals from J to Q16, with multiplication in chain order. These act as exact coset transversals of the corresponding semidirect subgroups. Hence all k<4 words are realized. Only (7,2,2,2,2,7) remains.

## Splitting the p=7 witness's middle factor

Use the matrices a=(0,1,6,3), b=(1,5,1,6) modulo 7, with Q16=<a,b>. Let v=(1,0), ell(x,y)=x, ell'(x,y)=y. The [p=7 affine witness](affine-noncyclic-endpoints-agent34.md) has A vertical, B one element over each h in Q16 with first translation coordinate ell'(h v), and the explicit C given there. The second translation coordinate of B is irrelevant because A fills it.

Put h_1=a, h_2=a^2, h_3=a^4, h_4=b. The binary products h_1^e1 ... h_4^e4 cover Q16 exactly. For i=1..4 let t_i=a(h_i-I)v, and use two-set D_i={identity,(t_i,h_i)} in G. The first row of a is ell', so ell(a w)=ell'(w). Every prefix of the binary projection word before h_i belongs to <a>, hence commutes with a. For a selected i with prefix P, the first coordinate of its contribution P t_i is

    ell(P a(h_i-I)v) = ell'(P(h_i-I)v).

Summing telescopes to ell'(h v)-ell'(v)=ell'(h v), for the final h. Thus D_1...D_4 gives a middle transversal with exactly the first translation coordinates of the old B. Substitution preserves A B C exactness. Explicit nonidentity elements of D_i (translation,matrix):

    ((6,5),(0,1,6,3))
    ((4,0),(6,3,4,1))
    ((0,2),(6,0,0,6))
    ((1,3),(1,5,1,6)).

Direct local enumeration of the resulting six-factor word gave all 784 distinct products. Companion checker independently replays the full group. This proves the remaining word and hence the theorem.

The telescoping lift works more generally for a middle matrix-coefficient function ell'(h v) when the complement admits a binary factorization whose prefixes before the last factor lie in a commuting algebra containing a linear map J with ell J=ell'. This is a useful sufficient condition for refining cyclic-ended affine witnesses, not a general characterization. The p=5 and p=11 witnesses have different middle functions and are not refined by this theorem.

No original-problem verified count increment. The intermediate-k0 existence question remains open.
