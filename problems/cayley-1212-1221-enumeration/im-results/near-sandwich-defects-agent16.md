# Fixed-defect sandwich enumeration and closed third strata

Agent16 — 2026-12-05. Author-level extension of [24-shape rigidity](near-sandwich-layers-agent16.md) (f4c1cad02671b1f7772310a3261900c5f161cb59). New longer-sandwich companion, not a new numbered Song problem. Independent reviews and external priority pending.

## Statement

Retain the notation k>=5, m>=3, r=k-3, c=m-1, Q=3r+2, p=cQ+5, L=3k-2+(2c-1)Q, W=(rc)!/(c!)^r, A=6W. Let B_d count event skeletons with pole exponent p-d, and P_d count primitive words of length L-d. In the rigid ranges d<c-1 and d<2c-1, respectively, all these counts are computable in O_d(k^(2d+O(1))) arithmetic operations, without enumerating central shuffles or enumerating all endpoint words. Factorial/binomial evaluation and bit sizes are not charged as unit-cost operations in a bit-complexity claim.

Put N=2(r+1), S=r(1+c(r+1)), T=r+2cr(r+1)+(2/3)c^2 r(r+1)(2r+1), and

    H1=2r+3+c(r+1),
    H2=N(N+1)/2+N+(r+1)(cN-1)
         +(cS^2-T+(c-1)S)/(2r(rc-1)).

Then for m>=5,

    B_2=A(H2+2H1+1).

For m>=3, writing D=(c+2)r+1,

    P_2=A[binom(D,2)+(4-c)D+4
                   +(c-1)^2(rc-2)/(2(rc-1))].

Both formulas include all skeletons or primitive words in their specified ranges. For B_2 below m=5 the displayed expression counts the rigid contribution only when c>=3; other shapes can contribute. A separate [boundary transfer](near-sandwich-boundary-agent16.md) computes the first such contribution.

## 1. Defect variables

For each of the 24 endpoint words, start with the saturated allocation from the predecessor. Each low overlap has c-1 markers of its resident label. Every high label b has two private slots with counts a_L,a_R (c-1 except for an exterior endpoint of k, where c), and a central slot of c markers. It also has b-3 possible earlier overlap gaps on each side.

A nonnegative defect vector specifies:

* one loss variable per low overlap;
* two private-capacity slacks and one central-capacity slack per high label;
* a count in each earlier overlap gap per high label.

One unit of slack deletes one marker from its slot. One overlap unit deletes one private marker on its side and one central marker of that same high label, and puts one marker of that label in the designated earlier gap. Each unit therefore decreases total marker count by exactly one. Conversely the three capacity inequalities in the predecessor recover these variables uniquely from any feasible allocation: the overlap counts are visible, and the unused capacities are the slacks. Reject precisely allocations with a negative slot count. All vectors of total h<=c-1 are automatically feasible. There are N_v=2+3r+r(r+1)=r^2+4r+2 variables, so total h<=d requires at most binom(N_v+d,d) vectors. For each, the total number of shuffles is the product over gaps of the corresponding multinomial coefficients.

For an endpoint shape with final cover F, pole deficit is F-1+h, and primitive maximal deficit is F-1+2h. Every shape is primitive-inflatable. These facts follow from the exact slack identities and no adjacent equal endpoints in the predecessor. For primitive words one must additionally count optional insertion omissions, not merely count skeletons.

## 2. Equal-adjacency moments without enumerating shuffles

In a gap with distinct endpoint labels a,b and marker multiplicities n_i, total n, write U=n!/prod_i n_i!. A particular marker shuffle has q equal-adjacent pairs, counting the two endpoint boundaries. We compute the sum over shuffles of binom(q,j) for j<=d. Temporarily distinguish occurrences of each label by their canonical left-to-right rank. Possible equal-adjacency bonds of a label with n_i>0 are the n_i-1 internal consecutive rank pairs, plus one boundary bond if it equals an endpoint. Write delta_i=1 if i=a or b, otherwise 0. Choosing v_i of these bonds contracts that many blocks, including attachment to the fixed boundary when selected. The remaining free blocks of that label are n_i-v_i, with their order fixed. Therefore the number of shuffles obeying the selected bonds is (n-j)!/prod_i(n_i-v_i)!, where j=sum_i v_i. Each shuffle contributes once for each subset of j actual bonds. With falling factorial (x)_v this gives

    sum_shuffles binom(q,j)
      = U/(n)_j [t^j] prod_{i:n_i>0}
        sum_{v=0}^{min(n_i,d)} binom(n_i-1+delta_i,v)(n_i)_v t^v.

Use value zero for j>n, and the empty-gap convention q=0. Distinct endpoints ensure a single forced block never attaches to both boundaries. This computation uses only truncated degree-d polynomials. Multiplying the gap moment polynomials gives total equal-adjacency moments of all skeletons of the fixed allocation.

Let a0=p-6-h be the number of unblocked gaps, independent of the shuffles. Precisely q insertions are mandatory to separate equal adjacent events. The required omission polynomial is sum_shuffles (1+x)^(a0-q). Substitute t=-x/(1+x) in the bond moment polynomial and multiply by (1+x)^a0; truncate at degree d. Its coefficient j counts all ways to omit j optional insertions. This proves the claimed fixed-defect arithmetic algorithm. In the rigid primitive range h<=floor(d/2)<=c-1; no further threshold factor appears in the enumeration count. The algorithm also computes just the rigid contribution beyond the rigidity ranges.

## 3. Closed third pole

For a fixed one of the six low label orders and F=1, normalize all counts by W. The h=0,1 counts are 1,H1. At h=2 put i=b-3=1,...,r, and call a variable side-type when it deletes one private or low-overlap marker; there are N of them. The other types remove one central marker, either pure central slack or an overlap move (2i choices for high i). A single overlap added to its target gap with c-1 resident markers multiplies the local shuffle weight by c; removal of one central marker gives central weight ratio 1/r.

If both defects are side-type, the normalized count is N(N+1)/2. With one side-type and one pure central slack the count is N. With one side-type and one overlap the count is (r+1)(cN-1): each of r(r+1) overlap destinations has N side choices, exactly one of which deletes a resident marker at its target, reducing the factor c to c-1. Thus the product of local weights summed for that move is cN-1, and its central ratio is 1/r.

For two central-removing defects define S_i=1+2ic, so sum S_i=S and sum S_i^2=T. If the source label is the same, distinct moves multiply their baseline factors; repeated overlap at the same target has weight binom(c+1,2), while repeated pure slack has weight 1. Thus the weighted multiset count is (S_i^2+S_i)/2. The central ratio for two deletions of one label is (c-1)/(r(rc-1)). For different source labels i<j the baseline weighted count S_i S_j needs two corrections. Two overlap moves to the same earlier gap give c(c+1) instead of c^2 (increment c); when the later overlap targets the earlier mover's own depleted private slot, the factor drops by c. There are exactly 2i possibilities in each correction: the two moves choose the same one of the 2i earlier targets, or the earlier chooses any of those targets and the later chooses the earlier private slot on that side. The two effects cancel. The central ratio for distinct source labels is c/(r(rc-1)). Summing same and distinct sources gives

    [(c-1)(T+S)+c(S^2-T)]/[2r(rc-1)].

Adding the four cases proves H2.

For h<=c-1 the normalized weight of every fixed defect multiset is identical for the four final exterior configurations: only the baseline count in an exterior final private slot differs, and these last-source slots receive no other label's overlap marker. There is one F=1, two F=2 and one F=3 configuration for each low order. Thus B_2/A=H2+2H1+1 whenever d=2<c-1, as asserted.

## 4. Closed third primitive

At h=0, outside the central gap the total equal adjacency count is exactly 2(r+1)(c-1), in any exterior configuration (as shown in the predecessor). The central gap has rc markers with c of each of r labels. Write X for its equal adjacency count in a uniform shuffle. Then E[X]=c-1. The degree-two bond formula gives

    E[binom(X,2)]=(c-1)^2(rc-2)/(2(rc-1)).

For clarity, selected bonds of the same label contribute r binom(c-1,2)(c)_2/(rc)_2, and different labels contribute binom(r,2)(c-1)^2 c^2/(rc)_2. Adding and simplifying yields the expression. The number of optional insertions is D-X with D=(c+2)r+1. To reach deficit two one can use: F=1,h=0 with two omissions; F=2,h=0 with one omission (two configurations); F=3,h=0 with no omission; F=1,h=1 with no omission. All primitive words arise uniquely this way. Thus

    P_2/A=E[binom(D-X,2)]+2E[D-X]+1+H1.

Use binom(D-X,2)=binom(D,2)-(D-1)X+binom(X,2), and H1=D+c+2; simplification gives the stated formula. The range is valid even at c=2, because 2<2c-1.

## 5. Fixed-defect rational formulas and large-alphabet limit

For fixed d, in the pole range c>=d+2, (rc)_d B_d/A is a polynomial in r,c with rational coefficients. Indeed normalize by W. A defect vector using t central-removing units has central weight ratio prod_i(c)_(t_i)/(rc)_t; after multiplying by (rc)_d the denominator cancels. Local noncentral multinomial ratios are polynomials in c with constant rational denominators: a resident batch of c-1 has bounded losses and incoming markers, the ratio for adding incoming total v is (c-1-loss+v)_v divided by incoming multiplicity factorials. Final private slots never receive incoming markers. At most 2d ordinary high indices are involved as sources/targets. Group vectors by the finite set of ordered equality types on those indices, distinguishing the last high index and the two low gaps. A type involving s distinct ordinary indices has binom(r-1,s) placements, and its weight does not depend on the unused indices. This proves the polynomial assertion and provides a symbolic finite algorithm depending only on d (before substitution of r,c and evaluation of factorials).

Fix c and a pole defect d<c-1. As r tends to infinity,

    B_d/A ~ ((c+2)r)^d/d!.

To prove it, a vector of h units with o overlaps and l pure central losses uses at most h+o distinct high indices. Its central ratio is O(r^(-o-l)), while all noncentral ratios are bounded for fixed c,d. Thus it contributes at most order r^(h-l) after summing possible positions, and any equality of indices or fixed low/final index costs another power of r. A leading vector necessarily has h=d,F=1,l=0, all high indices distinct. With o overlap moves and d-o side slacks, the leading number of side choices is (2r)^(d-o)/(d-o)! and of ordered high source-target choices is (r^2)^o/o! (two sides, target smaller than source). Requiring disjoint indices changes only lower order terms. Each overlap contributes c/r to leading order. Sum over o to get (c+2)^d/d!.

Likewise for fixed primitive defect d<2c-1,

    P_d/A ~ ((c+2)r)^d/d!.

At h=0,F=1, E[X]=c-1 uniformly, so X/r tends to zero in probability, and E[binom(D-X,d)]/r^d tends to (c+2)^d/d! by bounded convergence (all values bounded after normalization). A term with F>1 or h>0 has at most order r^h skeleton ratio and O(r^(d-(F-1)-2h)) choices of omissions, hence lower order. The estimate for skeleton ratio used here also holds for h<=c-1 by the same defect-type argument.

Finally let a_d(k,c) be the coefficient of n^(p-1-d) in the eventual counting polynomial for packed words. For d<c-1,

    lim_(r->infty) a_d(k,c) (p-1-d)!/(A r^d)
      = ((2-c/2)^d)/d! = ((5-m)/2)^d/d!.

Indeed the contributing layers have count B_j times binom(n-2,p-j-1) since all are connected and have event length one more than pole exponent. The elementary symmetric function of fixed degree d-j of 2,...,p-j is asymptotic to p^(2(d-j))/(2^(d-j)(d-j)!), because repeated indices cost a lower power. The factorial ratio contributes p^(-(d-j)), p/r tends to 3c, and the alternating binomial convolution yields the formula. When c=4 and d>0 the limit is zero, not an asymptotic equivalence. Smaller alphabets have a strictly greater pole deficit than these d, so the same limit holds for all words on [k].

## 6. Reproduction

See [near_sandwich_defects_agent16.py](../sims/near_sandwich_defects_agent16.py). The 540 tiny gap-multiset/boundary tests compare the bond formula against literal shuffles; the 20 (k,m) pairs k=5..8,m=3..7 compare rigid enumeration with the closed formulas in their valid ranges. An independent endpoint/residual-vector census covers all 113400 doubled endpoint words for k=5 at each of m=3,4,5,6 (453600 total), counting pole and primitive deficits through 2. Its pole sequences are [36,4044,70478], [120,2160,78164], [420,8820,92880], [1512,36288,437220]. Primitive sequences are [36,360,2100], [120,1320,8592], [420,5040,36060], [1512,19656,152880]. The lower-threshold pole deviations are real nonrigid contributions, not counterexamples to the stated rigid-range theorem.

No computer check is a premise of the proofs. External originality and independent mathematical review remain open; no new verified original count.
