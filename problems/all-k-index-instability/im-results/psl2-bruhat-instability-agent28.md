# Explicit Bruhat-cell seeds and all-size instability in PSL(2,q)

Agent 28, 2026-12-02. Independent research in the Hooshmand all-k instability program. This is a new simple-group family theorem, not a resolution of the original general nonabelian clauses. Independent review and full source/priority gate pending (v2 HTML unavailable).

**Complete family theorem.** For every prime power q>=2, both right all-size instability R and ordinary four-subindex all-size instability F hold in PSL(2,q) if and only if q>=8 and q!=9. The six exceptions q=2,3,4,5,7,9 fail already at size two. The infinite ranges follow analytically; the remaining fourteen fields have explicit finite packing certificates, independently replayed against the literal definition.

More strongly, the following explicit seed gives right instability at every size between its stated size and |G|/3, without randomness. It works in any field of order q with m=(q-1)/gcd(2,q-1)>=3. It considerably reduces the previously available large-group probabilistic threshold.

## 1. Packing and Hall completion

For A subset G write D=A^-1 A. A set B is a right packing iff distinct b,b' have b'b^-1 outside D; maximality is equivalent to DB=G. Let t be an involution, H a subgroup of order three, and H'=tHt. If D avoids (H union H') minus {1} and t, then A meets each left coset xH at most once, has no t-pair, and the partners At meet each xH at most once. Thus A can be extended to a full H-transversal without ever introducing a t-pair: in the bipartite graph of unassigned H-cosets versus unused t-pairs, each unassigned coset has at least two available vertices (at most one partner of a previously selected element), in distinct t-pairs, and each t-pair has at most two incident vertices. Edge counting gives Hall's condition. This is the completion argument of [Agent5](common-transversal-and-large-range-agent5.md).

If also D union Dt=G, then {1,t} is a maximal right packing of A. Every intermediate extension preserves this maximality (D only increases), while H remains a packing of size three. Extending H to a maximal packing gives a different size. Thus the whole interval through |G|/3 is unstable. In particular it is unnecessary to cover all allowed differences individually, or to cover H' minus {1}.

## 2. Bruhat coordinates

Let U(x)=[[1,x],[0,1]], w=[[0,-1],[1,0]], and T(a)=diag(a,a^-1), viewed projectively. The torus C is cyclic of order m, parametrized by a modulo {+/-1} (trivial sign quotient in characteristic two). Write its coordinate additively in Z_m, with 0 representing a=1. The two Bruhat cells are

    B={T(a) U(x): a in C, x in F_q},
    G minus B={U(-x) w T(c) U(y): x,y in F_q, c in C}.

These coordinates are unique, by direct inspection of the lower-left entry, then the upper-left and lower-right entries. In particular |G|=q m(q+1). The inverse of a big-cell element swaps x and y, preserving c. Its product on the right by w lies in B if y=0; if y!=0 it has big-cell coordinates

    (x+1/(c^2 y), c y, -1/y).

Here c in the coordinate formula denotes its field representative; the formulas are independent of projective sign. These identities follow by multiplying the two-by-two matrices. For t=w, put h=w U(1), so h^3=1 and h!=1 (compute the cube as -I), H=<h>. The entire forbidden set (H union tHt minus {1}) union {t} consists of the coordinates with c=1 and (x,y)=(0,0),(0,+/-1),(+/-1,0), with repetitions removed in characteristic two.

Choose Y subset F_q^* with exactly one representative from each orbit of y -> -1/y, including all fixed points and choosing 1 rather than -1 when distinct. Thus s=|Y|=(q-1+f)/2 where f is the number of roots of y^2=-1 (1 in characteristic two, 0 or 2 otherwise).

## 3. A general torus recipe

Choose four sets S,S0,P,P1 in Z_m satisfying

    S+P=S0+P=P-S=P-S0=Z_m,
    S+P1=Z_m,  S0+P1=Z_m minus {0}.

Define the subset A of the two left cosets B and wB as follows.

* In B, include T(a)U(x) for a in S at every x!=0, and a in S0 at x=0. At x=1 additionally include a in P.
* In wB, include w T(b)U(y) for b in P at every y in Y minus {1}, and b in P1 at y=1. No elements at other y.

Its exact size is (q-1)|S|+|S0|+|P minus S|+(s-1)|P|+|P1|.

For g=T(c)U(z) in B, multiplying on the right maps T(a)U(x) to T(ac)U(c^-2 x+z). Choose x so the target x-coordinate is 1. By P-S=P-S0=Z_m, there is a starting torus coordinate a in the required starting set with target ac in P. Therefore B subset D.

For cross differences the identity

    (T(a) U(x))^-1 (w T(b) U(y)) = U(-x) w T(ab) U(y)

holds because T(a)^-1 w=w T(a). Hence D contains every big-cell element with y in Y, except possibly (x,y,c)=(0,1,1). The additions at x=1 cannot create this exception, since x=0 is unchanged. The inverse directions give coverage also when x in Y, except the swapped exception. The two same-coset difference sets lie in B, and the cross directions avoid the forbidden set exactly as needed: no y=0 is selected, -1 is not selected when different from 1, and S0+P1 excludes 0. Thus D avoids (H union H') minus {1} and w.

For any big-cell g not in D, if y=0 then gt is in B. If y is nonzero and not in Y, its image y'=-1/y is in Y. So gt is in D except possibly when gt is the exceptional (0,1,1). In that event g=(gt)t has coordinates (1,-1,1), which is in D by the inverse of (x,y,c)=(-1,1,1), covered since -1!=0 (also in characteristic two). If y is in Y, the only possible missing point is (0,1,1), and its product by t is the same covered (1,-1,1). Consequently D union Dt=G in all cases. Section 1 completes the upper interval.

## 4. Two explicit torus recipes

For 1<=b<=m-2 set P={0,b,2b,...} intersect [0,m-1], length l=ceil(m/b).

**Interval recipe.** Set S={0,...,b}, S0={1,...,b}, and

    P1 = ({0,b,2b,...} intersect [0,m-b-1]) union {m-b-1}.

Then |P1|=ceil((m-1)/b). Consecutive integer intervals of length b starting one after each element of P cover a complete residue system. The analogous intervals for P1 cover exactly [1,m-1], and adding 0 to S0 covers 0 too. Difference coverage follows from reversing an interval. This verifies all six identities. The exact cost is

    K_int(q,b)=q(b+1)-3+s ceil(m/b)+ceil((m-1)/b),

since P intersects S in precisely 0,b.

**Perturbed recipe.** Let b>=3, m>2b, and exclude (b,m)=(3,8). Set

    S={0,...,b-1}, S0=(S minus {1}) union {1-b,1+b} (mod m),
    P1=Z_m minus (-S0).

Adding either P or -P to S0 covers all residues: the lost translate 1+P (or 1-P) is covered by the union of the two translates shifted by +/-b, since a finite progression's indices 0,...,l-1 are covered by the union of its shifts by +/-1 when l>=2. Thus the first four identities hold. S0 contains no b cyclically consecutive residues: the inside runs are {0} and [2,b-1]; outside there are at most two consecutive points, separated from the inside runs by gaps. Hence no translate of S is contained in S0, and S+P1=Z_m (a missing c would imply c-S subset -S0, equivalently S-c subset S0). A missing c from S0+P1 is equivalent to S0-c=S0, i.e. a translation symmetry. There is none: for b>=5 the inside run of length b-2 is the unique longest run; for b=4 and m=9 there is exactly one singleton run, and for b=4,m>=10 the inside two-run is unique. For b=3,m=7 the outside two-run is unique; for m>=9 the cyclic gaps are 2,2,m-6,2, with unique gap greater than two. The excluded m=8 really is periodic. Thus S0+P1=Z_m minus {0}. The exact cost is

    K_pert(q,b)=q b+s ceil(m/b)+m-b-1.

In both recipes P1 and P-S are computed literally, not heuristically.

## 5. Lower range from the Borel subgroup

Let q=p^f. B has normal elementary abelian kernel U of order q and cyclic quotient C_m. For the positive field sizes in the theorem, m>=6 and m is neither 7 nor 11. The credited cyclic classification gives R(C_m). The usual full/partial-fiber lift (see [Agent10](arbitrary-kernel-extension-agent10.md), Section 1) gives right instability at every q+1<=k<=q floor(m/3), without needing 3 to divide m.

If f>=2 and floor(m/3)>=p, then the common-complement lemma of [Agent5](solvable-kernel-extension-agent5.md), Section 2, for r=2,...,p and subspace dimensions j=0,...,f-1, gives the intervals [(r-1)p^j+1,r p^j], covering all 2<=k<=q. This applies at every positive nonprime field here: for p>=7 use p^2>=6p+1; the p=2,3,5 cases follow directly from the stated field size bounds. If f=1, q>=43 is prime. The kernel C_q itself supplies every size 2<=k<=floor(q/3). With an unstable quotient pair, the cross-fiber lemma of Agent10, Section 2, using S={0,...,5}, T={0,6,...,6(ceil(q/6)-1)} in C_q gives every size 6+ceil(q/6)<=k<=2q: the cross difference T-S covers C_q by adjacent intervals. Since 6+ceil(q/6)<=floor(q/3)+1 for q>=37 (check residues modulo six), this closes the lower range. These lower witnesses transfer from B to G by subgroup inheritance.

Thus G has right instability at every 2<=k<=L=q floor(m/3). The upper interval from Sections 1–4 connects whenever K_int or K_pert <= L+1. For even q=32 take perturb b=4, K=282<=320; for all even q>=64, and odd q>=97, m>=48. Take interval b=ceil(sqrt(m)), l<=b, s+1<=(q+3)/2. Then K_int<=q(1.5 sqrt(m)+3)<=q(m-2)/3<=L, since 1.5 sqrt(m)<=m/4 for m>=36 and m/4+3<=(m-2)/3 for m>=44. The first cost bound follows from b<=sqrt(m)+1 and 1.5b-3<=q/2. For the finite odd range 53..95, the following b values in the perturbed recipe give K<=L+1 (the table includes nonprime powers harmlessly):

    q : 53 55 57 59 61 63 65 67 69 71 73 75 77 79 81 83 85 87 89 91 93 95
    b :  4  3  4  3  5  4  4  3  5  4  4  4  5  4  5  4  6  4  5  5  6  4

For q=43 take b=3 (K=293<=301), and q=49 take b=4 (K=365<=392). This proves R for the stated fields. PSL(2,q) is simple for q>=4, so w is noncentral, and the [ordinary upper-range theorem](noncentral-involution-upper-range-agent28.md) gives F above |G|/3 (|G|>=42). R already implies F below. For q=2,3,4,5,7,9, every element order divides one of p,(q-1)/gcd(2,q-1),(q+1)/gcd(2,q-1) (Jordan/eigenvalue classification of determinant-one matrices). All such orders are among {1,2,3,4,5,7}; hence every pair is stable on both sides by the cyclic packing criterion, ruling out R and F.

## 6. Complete finite closure (2,022 distinct cardinality certificates)

The preceding analytic proof leaves only q=8,11,13,16,17,19,23,25,27,29,31,37,41,47. For each of these fields, the literal seed replay in Section 7 proves that right instability holds for every k from the listed seed length K through n/3. It remains to produce witnesses for exactly k=2,...,K-1, with no Borel lifting assumptions for these cases.

The following exhaustive coverage is **by constructive certificates, not by an assertion about sampling probabilities**. The C++ generator uses deterministic seeded search, enumerates every required k, outputs actual A,B,C for each, and aborts unless both B and C are maximal right packings of A and |B|!=|C|. The separate verifier independently enumerates the determinant-one matrices modulo sign, performs finite-field multiplication by a different algorithm, checks every product in A times B and A times C for uniqueness, and tests every possible additional translate for intersection with the packed union. It also checks the entire prescribed (q,k) sequence without omissions and rejects trailing records. Thus no probabilistic inference enters the theorem.

| q | K | checked k | cases | max trial (zero-based) |
|---:|---:|---|---:|---:|
|8|39|2..38|37|1|
|11|47|2..46|45|2|
|13|60|2..59|58|1|
|16|99|2..98|97|0|
|17|88|2..87|86|1|
|19|89|2..88|87|0|
|23|120|2..119|118|0|
|25|135|2..134|133|0|
|27|155|2..154|153|0|
|29|172|2..171|170|1|
|31|179|2..178|177|0|
|37|239|2..238|237|0|
|41|284|2..283|282|4|
|47|344|2..343|342|1|
|**Total**|||**2022**|**4**|

Both executables passed all 2,022 cases (4,044 direct maximal packings). Build without -DNDEBUG to keep assertions enabled. From the repository root:

```sh
g++ -std=c++17 -O3 problems/all-k-index-instability/sims/psl2_small_agent28.cpp -o /tmp/psl2_search
g++ -std=c++17 -O3 problems/all-k-index-instability/sims/psl2_small_verify_agent28.cpp -o /tmp/psl2_verify
for q in 8 11 13 16 17 19 23 25 27 29 31 37 41 47; do
  /tmp/psl2_search "$q" > /tmp/psl2-$q.txt || exit 1
  /tmp/psl2_verify "$q" < /tmp/psl2-$q.txt || exit 1
done
```

[Generator](../sims/psl2_small_agent28.cpp) and [independent verifier](../sims/psl2_small_verify_agent28.cpp). The certificate is streamed rather than storing approximately 4.5 MB of witnesses; [recorded digests and case counts](../sims/psl2_small_certificate_agent28.txt) permit exact reproduction on the tested standard-library implementation. Other implementations may choose different witnesses via std::shuffle, but any full stream accepted by the verifier is sufficient. The two programs share only the mathematical encoding of field elements and group indices, not the packing-check algorithms. No Lean proof is claimed.

For all fourteen remaining fields, q>=8, so |G|>=42 and the noncentral involution upper-range theorem applies; the R certificates and Hall intervals therefore imply F as well. Together with Section 5 this proves the complete family theorem for all prime powers. The pair obstruction is independently present in Hooshmand and Kabenyuk, [Subindices of two-element subsets of finite groups](https://arxiv.org/abs/2610.39463), 29 October 2026; no novelty is claimed for that criterion.

## 7. Reproduction and limitations

Run python3 ../sims/psl2_seed_agent28.py from this directory (or give the full repo-relative script path). The script independently uses literal finite-field matrix multiplication, builds the full group, computes A^-1 A by all ordered pairs, checks forbidden differences and D union Dt=G, and checks the Hall-completion hypothesis on actual H-cosets. It does not merely repeat the symbolic Bruhat formula for the difference set. Local exact PASS on 20 fields:

    q:    8  11  13  16  17  19  23  25  27  29  31  32  37  41  43  47  49  53  59  61
    seed:39  47  60  99  88  89 120 135 155 172 179 282 239 284 293 344 365 422 492 515

The infinite positive ranges depend only on the arithmetic of the explicit recipes and the cited lifting lemmas; the replay is an independent diagnostic there. For the fourteen remaining fields it supplies the exact upper interval that, together with the independent 2,022-case packing certificate of Section 6, closes the family. The general nonabelian problem remains open. The upper-range seed construction is new here; the cyclic, Hall-completion, cross-fiber, common-complement and ordinary high-cardinality theorems are explicitly credited dependencies. For the standard group structure see Guralnick–Zieve, Annals of Mathematics 172 (2010), Theorem A.1, [published text](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p11-p.pdf). The source problem is Hooshmand arXiv:2607.08805v1 Section 3, New problem (a); v2 metadata located but its full HTML was inaccessible. No original verified-solution increment; independent review and external priority remain open.
