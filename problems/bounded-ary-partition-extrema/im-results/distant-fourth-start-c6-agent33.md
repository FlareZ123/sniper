# Distant fourth-start obstructions at sparse weight six

Agent33, 2026-12-05. Author-level analytic extension of [local c6](local-delayed-c6-agent33.md) and [all local weights](local-delayed-all-weights-agent33.md), not unrestricted c6 or a new original count.

## Exact conclusions

Fix L>=7, h>=2, e=L^h. Consider binary p=A_L U with
U=(1+z^L)(1-z^e+z^(2e))+z^t+z^(e-L+a)+z^(e+b)+z^(e+L+d),
2L<=t<=e-2L, 1<=d<=b<=a<=L-1.
This is the entire distant-left fourth-start case of the fixed pure equal-delay two-negative architecture. Indeed the three starts covering the subtraction must lie in the three consecutive central bands and their residues satisfy d<=b<=a by interval coverage. Any fourth start outside the previous local window is on one side, which we can reflect to the left. Binary disjointness with the outer low block gives t>=2L. Conversely the displayed inequalities ensure binary p. If the radix product is eventually nondecreasing then:

* h=2 is impossible: the c6 theorem at e=e'=L^2 now holds without the central-window restriction. There are exactly (L-1)(2L-1) signed masks of this fixed architecture with that delay.
* Every h>=2 excludes t=2L, and every h>=3 excludes 2L<t<L^2-L.
* Every h>=2 excludes t mod L in 2,...,L-3. It also excludes residues 1 and L-2 unless a=b=d=L-1.

Remaining distant possibilities at h>=3 have t>=L^2-L and residue 0 or L-1, or residue 1/L-2 with all three central residues L-1. Equal pure delay is assumed, not proved for distant fourth starts; no general c6 exhaustion claimed.

## Uniform low-digit carry model

Write each monomial of U as z^(e u+s), with short exponent s and high symbol u in {0,1,2}. Outer short digits 0,L have signed high polynomial f=1-y+y^2, extra short t has high symbol zero, and central short digits -L+a,b,L+d have high symbol one. For the finite product Q_k=product_(0<=j<k) U(z^(L^j)), let R_(k,r) be its radix-L^k residue-r section. Its terms arise by processing the k low radix digits of r, with integer carry c starting zero. At position j choose short s, require s+c congruent to target digit mod L, update carry to (s+c-target digit)/L, and multiply by x^(u e L^j/L^k) with the monomial sign. When k<=h all these exponents are integral. The final carry contributes x^c. This follows by telescoping the short-digit carry equalities; no infinite expansion or finite-prefix inference. Since B=Q_k B(z^(L^k)), b_(L^k m+r)=[x^m]R_(k,r) B(x).

For zero target digits, omitting t, the carry states are 0,1,2: carry 0 goes to 0/1 with f_(e L^j/L^k); carry 1 or 2 goes to 0,1,2 with x^(e L^j/L^k) precisely when the relevant central residue equals L-1 or L-2, respectively. Carry 2 can first be reached only from carry 1 via the high central start with d=L-1. In particular it is unreachable if d<L-1. This observation controls both distant-start residue obstructions and exact low coefficients.

## Whole-residue exclusions

Put q=L^(h-1), R=R_(h-1,0). If t mod L is 2,...,L-3, no first occurrence of t in a zero-section path is possible: the prior carry is 0,1,2, and t+c is not divisible by L. The same holds for residue 1, and for residue L-2 when d<L-1 (carry 2 unreachable before a first t). Thus R is the section with t omitted. Its exponents have residues 0,1,2 modulo L, or only 0,1 when d<L-1. Through degree <L^2 it equals (1+x)f_L for h>=3 as every positive high symbol at positions j>=1 has degree >=L^2; for h=2 this is also exact through L^2 (indeed R=(1+x)f_L). Therefore R[L]=R[L+1]=-1.

For t not divisible by L put n=t+L or t+L+1 as specified below. In all cases n<=e-L, below the first central start. The exact truncation B through n is C+z^t H, where C=product_(j>=1)(1+z^(L^j)), H=product_(j>=2)(1+z^(L^j)); scaled t factors start above n. C has only residue zero and H's first nonconstant degree is L^2. Consequently the t term contributes -1 at shift L or L+1. If t residue 2, choose n=t+L+1 (residue 3); if residue 3,...,L-3, choose n=t+L. These residues are absent from R C. If d<L-1 and t residue 1 or L-2, choose respectively n=t+L+1 or t+L, also absent from R C. In every case b_(q n)=-1. This proves the claimed all-delay residue obstructions.

## All smaller distant positions

For h=2, e=L^2, R_(1,0)=(1+x) f_L + 1_(L|t) x^(t/L). If t>2L, B through t+L (or +1 in the case t=2L+1) is 1+x^L+x^t, since the higher binomial starts at e. Multiplying by (1+x)f_L gives scalar (1+x)(1+x^(3L)), and t term (1+x)x^t f_L. At n=t+L there is -1 with no scalar compensation except t=2L+1, in which case n=t+L+1 gives -1. The extra residue-zero monomial, if present, has t/L<L and cannot contribute at n: its shifts of 0,L,t are different. Hence b_(L n)=-1.

For h>=3 and 2L<t<L^2-L, n=t+L+1_(t mod L=1)<L^2. In the zero carry word of length h-1, every high symbol at position j>=1 has degree at least L^2, so only high-zero transitions there matter. Prior to a t occurrence, the only low carries are 0 and 1 (central transitions are excluded in this range). If t=kL, 3<=k<=L-2, the extra transition 0->k is possible only at the last stage: k cannot continue with a high-zero symbol. If t=kL-1, 3<=k<=L-1, only 1->k is possible, also last stage. No other t residue can occur. At position 0 the outer f_L factor survives only on paths continuing in carry zero, or (in the second case) entering the last extra transition. Hence exactly through degree <L^2,
R=(1+x+x^k)f_L for t=kL or kL-1,
and R=(1+x)f_L otherwise.
B through n is 1+x^L+x^t. The product f_L B is 1+x^(3L)+x^t-x^(t+L)+x^(t+2L). If t=kL, unit residue zero selects the negative at n=t+L; shifts by 1,k cannot compensate. If t=kL-1, neither shift 1 nor k of a positive term hits t+L: the only nontrivial equality would be (k-2)L=k+1, impossible for 3<=k<L and L>=7. For all other residues the sole possible scalar compensation at t+L is t=2L+1; the extra +1 shift in n for residue 1 avoids this and still selects the negative. Thus b_(q n)=-1 for the entire claimed low distant range.

## The endpoint t=2L: arbitrary-delay three-state proof

Here use k=h, q=L^(h-1), and low target r=0 or q. The short extra is 2L, so all zero-digit carries remain in {0,1,2}. For any coefficient m<e-L, B(x) can be replaced by product_(j>=1)(1+x^(L^j)+x^(2L^j)) through m: no central/negative/higher factors enter. At each position j>=1 multiply the carry matrix by the matching factor g_j=1+x^(L^j)+x^(2L^j). For the zero-digit transitions, f_(L^j)g_j=1+x^(2L^j)+x^(4L^j); the other rows have x^(L^j)g_j. At stage zero the incoming carry is zero, giving the matrix V with rows indexed by short high exponent 0,1,2:
    V = [[1,1,1],[-1,-1,0],[1,1,0]].
Each row gives the signed output vector over carries 0,1,2. Define C with two rows
    C[1]=(1_(a=L-1),1_(b=L-1),1_(d=L-1)),
    C[2]=(1_(a=L-2),1_(b=L-2),1_(d=L-2)).
For j>=1 let A_i be the coefficient matrix of digit exponent i L^j after multiplying g_j:
* row 0 is (1,1,1) for i=0,2; (0,0,1) for i=1; (0,0,0) for i=3; (1,1,0) for i=4;
* rows 1,2 are the corresponding rows of C for i=1,2,3, zero otherwise.
For low word r=q, the last target digit is 1 instead of zero. It is needed only if a=b=L-1,d<L-1. Replace the last A_i by D_i:
* row 0 is (0,1_(d=1),0) for i=1,2,3, zero otherwise;
* row 1 is the above row 0 of A_i;
* row 2 is (1,1,0) for i=1,2,3, zero otherwise.
These entries follow from the carry equation: carry 0 can use only the upper central start of residue 1; carry 1 uses the three low choices; carry 2 uses the two central starts of residue L-1. All final carries are still 0,1,2.

For m=u+sum_(j=1..h-1) i_j L^j, let W=V A_(i1)...A_(i_(h-1)), replacing its last matrix by D for r=q. No radix overflow occurs: higher digit exponents are <=4<L, and initial exponent plus final carry is <=4. Hence the exact coefficient b_(e m+r) equals sum_(k+s=u) W[k,s], k,s in {0,1,2}. All witness m below satisfy m<=4 sum_(j<h) L^j<e-L, so the truncation used is valid.

Encode a,b,d by 1 for L-1, 2 for L-2, 0 otherwise. In the following table a cell is (higher word i1...i_(h-1), units u); star means use r=q and last matrix D, otherwise r=0. For h>=4 prepend h-4 zeros to the displayed three-digit word. Every cell gives exactly -1 by the displayed three-by-three matrix products.

| Type (a,b,d) | h=2 | h=3 | h>=4 |
|---|---|---|---|
| 000 | 1,3 | 01,3 | 001,3 |
| 200 | 1,3 | 01,1 | 001,1 |
| 100 | 1,1 | 01,1 | 001,1 |
| 220 | 1,3 | 41,3 | 021,3 |
| 120 | 1,3 | 13,2 | 021,1 |
| 110, d=1 | 3,2* | 03,2* | 003,2* |
| 110, d>1 | 1,3* | 21,3* | 021,3* |
| 222 | 1,3 | 01,3 | 001,3 |
| 122 | 1,3 | 01,3 | 001,3 |
| 112 | 1,3* | 01,3 | 001,3 |
| 111 | 1,3 | 01,3 | 001,3 |

The ten ordered types are exhaustive; 110 is split only by d=1. Extra leading zeros preserve the product since A_0 is idempotent and every h>=4 word begins with zero. This proves the endpoint obstruction for every h, including all boundary central residues and composite radices. Together with the previous smaller-position proof it closes every remote t at h=2.

## Diagnostics and limits

Run python3 im-results/check-distant-c6-agent33.py. Independent exact coefficient recursion checked 6,517 endpoint witnesses (all central triples, L=7,...,12, h=2,...,8); 63,560 h2 distant positions; 43,308 lower-window higher-delay witnesses; 27,954 whole-residue witnesses at representative distant positions. The finite three-state proof is analytic for all h, not an extrapolation. Remaining distant residues and unequal/nonpure delays require new work; independent review and external priority pending.
