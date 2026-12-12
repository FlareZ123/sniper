# Noncoprime boundary m=2t+4 for arithmetic pseudo-Frobenius sets

Agent 15, 2026-12-12. New analytic partial theorem, following the independently reviewed m<=2t+3 extension of A40. No bounded search is used in this proof.

**Theorem.** Suppose PF(H)={h+alpha,...,h+t alpha}, t>=2, and multiplicity m=2t+4 with gcd(m,alpha)>1. Then t<=n-1, and if equality holds the semigroup has the cyclic pure-power determinantal presentation of the original conjecture. Thus any counterexample at this first new multiplicity layer must be coprime in m and alpha. For the proof of determinantal equality we use Kien's endpoint criterion (arXiv:2609.39218, Theorem 3.7 and Corollary 3.8).

We use the gap and no-hole identities and Apéry facts in [A40's balanced theorem](balanced-apery-agent40.md). Since alpha,...,t alpha are gaps, the order q=m/gcd(m,alpha) in Z/m exceeds t. If gcd>=3 then m>=3q>=3(t+1)>2t+4 for t>=2, a contradiction. Thus gcd=2 and q=t+2. The maximal Apéry residues form a consecutive arc of q-2 positions in one parity coset, leaving two adjacent missing positions. We may reverse the step beta=±alpha and use the corresponding endpoint x=h or h+(t+1)alpha, so the maxima are x+j beta+m for 1<=j<=t. In either orientation beta and -beta are gaps. Each nonzero nonmaximal Apéry element has a nonzero nonmaximal Apéry partner summing to a maximal element. A nonzero Apéry element is a minimal generator iff it has no decomposition into two nonzero Apéry elements; such summands cannot be maximal. No maximal Apéry element divides either endpoint: subtracting x+j beta+m from x and adding m would give the gap -j beta in H.

## 1. Maxima even: strict type bound

The missing even residues are zero and one nonzero residue; choose the sign beta so that this nonzero residue is beta. Denote its Apéry element u=beta+m c with integer c>=1 (beta is a gap). The maximal residues are i beta, 2<=i<=q-1, with weights i beta+m C. The only possible partner of u into an even maximum is u, since the only other nonzero internal residues are odd. Hence 2u is the first maximum, C=2c. The weight at residue -beta is -beta+m(C+beta/2), because q beta=m beta/2. As -beta is a gap,
    
    2c+beta/2 >= 1.                                   (1)

All q odd Apéry elements are internal. Any decomposable odd element w has form w=u+v with v odd Apéry, and has an odd Apéry partner z into a maximum. Then v+z is a proper nonzero even Apéry divisor of that maximum, hence equals u. Conversely, if v+z=u for odd Apéry v,z, then (v+u)+z=2u is maximal, so v+u is itself Apéry. Thus the number of decomposable odd Apéry elements equals the number of odd Apéry divisors of u.

There is at most one such divisor. Parametrize the odd coset by i in Z with residue b+i beta, and write its Apéry weights W_i=b+i beta+m z_i for integer z_i; W_(i+q)=W_i, z_(i+q)=z_i-beta/2. If W_i divides u, then W_(i+1)=W_i+u by the converse above, so z_(i+1)=z_i+c. Two divisor indices cannot be cyclically adjacent, since the successor W_i+u>u cannot divide u. Otherwise the cyclic distance d lies in [2,q-2]=[2,t]. Take representatives i<j=i+d<i+q. The no-hole property applied to the two H-elements at indices i,j and common height max(z_i,z_j) forces z_(i+1)<=max(z_i,z_j). Since z_(i+1)=z_i+c>z_i, we have z_j>=z_i+c. The same argument for the second arc j to i+q gives z_(i+q)>=z_j+c. Hence -beta/2>=2c, contradicting (1). This proves the assertion, including either sign of beta.

At least q-1=t+1 odd Apéry elements are therefore atoms. Together with m this gives n>=t+2, strictly stronger than the required inequality. This parity case cannot achieve equality.

## 2. Maxima odd: structural reduction

All q-1 nonzero even residues are internal. Let B and A be the two missing odd Apéry elements, in consecutive residue positions so that A=B+beta+m delta. By reversing beta and swapping A,B if necessary assume delta>=0. Index the odd maxima as

    B+i beta+m C,  2<=i<=q-1,

with common height C, and the even Apéry elements as E_i=i beta+m c_i for 1<=i<=q-1. Every even element E_i must have a partner B or A. The first even residue has only A as possible top partner, hence c_1+delta=C. Write a=c_1>=1. Every i>=2 has a candidate B sum into the top, so c_i>=C by closure; to have either partner equality requires c_i=C (delta>=0). Consequently

    u=E_1=beta+m a,  C=a+delta,
    E_i=i beta+m C for 2<=i<=q-1,
    x=B+beta+m(C-1)=A+m(a-1).                         (2)

The last identity follows by taking the first maximum minus m and beta. Closure of 2u at residue 2 beta gives 2a>=C. The opposite gap -beta gives C+beta/2>=1.

We classify all internal decompositions:
- An even element decomposing into two even Apéry summands can only be E_2=2u, and then C=2a. For two ordinary indices >=2 the total height 2C>C; for u and a higher index the total a+C>C except at residue zero, which is not an Apéry decomposition. For a wrapped sum of two higher indices into any nonzero even residue the height is 2C+beta/2>=C+1, exceeding all internal heights. Finally 2u reaches E_2 as stated.
- The other possible even decompositions are the three odd pair sums 2B, B+A, 2A.
- B is always an atom. Its only possible odd decomposition is A+E_(q-1), which would require delta+C+beta/2=0, contrary to delta>=0 and the opposite-gap bound. A decomposes iff A=B+u, equivalently delta=a or C=2a.

## 3. Counting atoms and uniqueness in all equality cases

Write D for the number of decomposable maxima, so D<=t. The total embedding dimension equals 1 plus the number of internal nonzero atoms plus t-D.

**Case C<2a, delta>0.** Both odd elements are atoms, and no even pair decomposes an even Apéry element. At most two of 2B,B+A,2A can be Apéry simultaneously. Indeed, if all three are Apéry, their consecutive even indices v,v+1,v+2 cannot pass through zero, hence are ordinary consecutive indices between 1 and q-1. Their successive height increments would both be delta>0. But the only height increase among the E_i is at 1 to 2, contradiction. Thus there are at least (q-1)-2+2=q-1=t+1 internal atoms, giving n>=t+2.

**Case delta=0.** Here C=a<2a, and again both odd elements are atoms. At most three even elements decompose; hence at least (q-1)-3+2=q-2=t internal atoms. This proves n>=t+1. Equality forces all three odd pair sums to be distinct even Apéry elements and all maxima decomposable. By (2), x=A+m(a-1), and x-B=beta+m(a-1) is below u in the same residue, so B does not divide x. The only possible nonzero even Apéry divisor of x would have an odd Apéry complement B or A (not maximal); B is impossible and A would force the even residue zero. Thus no nonzero even Apéry divisor occurs. In any factorization of x the only possible odd atom is A, and no even generator other than m can appear. Since 2A is a nonzero even Apéry element it cannot divide x. Exactly one A occurs, and the remaining multiplicity slack is a-1. Uniqueness follows.

**Case C=2a.** Here delta=a>0, A=B+u and E_2=2u. If B+A=2B+u is Apéry, then 2B is also Apéry by divisibility. Their consecutive even indices cannot cross zero, and their height difference is a, so the two indices must be 1 and 2. Thus B+A=E_2, overlapping the already counted even-pair decomposition. If 2A=2B+2u were Apéry then B+A and 2B would also be Apéry, impossible by the consecutive-height argument for delta>0. It follows that at most two distinct even elements decompose: E_2 and possibly 2B. The sole odd atom is B, so the number of internal atoms is at least (q-1)-2+1=q-2=t. This proves n>=t+1.

At equality 2B must be an even Apéry element distinct from E_2. By (2), x=B+u+m(a-1). Any even nonzero Apéry divisor of x has odd Apéry complement B or A, whose respective residues force even index 1 or 0. Thus u is the only possible nonzero even Apéry divisor; no E_i with i>=2 divides x. If 2B=u, then 4B=2u=E_2 cannot divide x; the sole odd atom B is required an odd number of times, and one B has the wrong residue. Therefore exactly three B occur, with multiplicity slack a-1. If 2B is not u, then 2B cannot divide x, so precisely one B occurs. The element u is an atom, is the only possible even non-m generator, and two copies of u would yield the forbidden E_2. The residue of x forces exactly one u. Again the factorization is unique. This finishes the proof for all noncoprime cases at m=2t+4.

## Status

The proof is analytic and uses only the AP gap identities, elementary residue and factorization arguments, and the cited endpoint criterion. The coprime windows of this multiplicity layer are not settled here. Independent review and scoped priority evaluation pending; no full-original count.
