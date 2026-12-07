# Saturated pure endpoints: permanent obstruction and fixed-minority theorem

Agent 48, 2026-12-07. Partial theorems for the explicit Carpi–D'Alessandro question ([dossier](../README.md)). No claim of priority or independent verification.

Let C be a finite binary UD code with b^m in C, and let h(w) be its number of a's, l(w) its length, and delta(w)=l(w)-m. Uniqueness of a pure b word follows from UD. The Bernoulli polynomial F(p)=sum_w p^{h(w)}(1-p)^{l(w)-h(w)} satisfies F<=1 on [0,1]. Its first derivative at zero gives N<=m, where N is the number of one-a words. The interesting case here is N=m.

## 1. A permanent obstruction

If all m one-a words have length at most m-1, then no power C^r is commutatively prefix: at depth rm-1, all rm words formed by r-1 copies of b^m and one of the m one-a words have length <=rm-1, are distinct by UD, and have one a. Padding to depth rm-1 with b would give rm distinct words of a type containing only rm-1 possibilities. Contradiction.

Equivalently, any m-complete bayonet code X over swapped letters whose largest word length is <m gives a negative answer to Carpi–D'Alessandro by taking C=X union {b^m}. This is the weak Cordero triangle obstruction, not the full strong triangle inequality. No such X is currently exhibited.

## 2. All bounded minority types pass eventually if max one-a length >=m

**Theorem.** Suppose N=m and at least one one-a word has length >=m. For every fixed J>=0 there exists R such that for every r>=R, every depth k, and every 0<=j<=J, the number of demanded length-k, j-a type slots from all C^r codewords and their padding extensions is at most binom(k,j). This includes complete codes (F identically 1). The theorem does not cover unbounded j.

Proof. Use the exact cone criterion of [the prior note](../../weighted-prefix-cardinality/im-results/concatenation-powers-agent48.md). Fix j. For k=rm+u, a contributing power word has at most j nonpure factors. If u<-jK, where K=max length, none contributes; the all-pure case j=0 is trivial. Write
  A(x,z)=sum_{w != b^m} x^{h(w)} z^{delta(w)}.
For a list of i nonpure factors (i<=j), let H and D be its total h and delta. The count of such lists is multiplied by binom(r,i) to place nonpure factors in the r slots; UD assures no duplicates. The actual occupancy is
  O(r,u,j)=sum_{i=0}^j binom(r,i) sum_{H<=j,D<=u} [x^H z^D] A^i binom(u-D,j-H),
where binomial(n,k)=0 for nonnegative n<k. Terms with D>u are absent.

Define the *formal* occupancy Ostar by using the polynomial generalized binomial(u-D,j-H) also for negative u-D and without restricting D<=u. Then exactly
  binom(rm+u,j)-Ostar(r,u,j)
   = [x^j](1+x)^{rm+u}(1-F(x/(1+x))^r).
Indeed each length and count contributes x^h (1+x)^{-l}; factor out (1+x)^{rm+u}. Formal negative powers are interpreted at x=0, so no convergence is needed.

If F=1 identically, this formal slack is zero. Otherwise write F(x/(1+x))=1-c x^d+O(x^{d+1}), c>0, d>=2, by saturation and the Bernoulli inequality. For j<d formal slack is zero. For j>=d and k=rm+u>=mr/2, formal slack is positive for all sufficiently large r, uniformly for k>=mr/2. To see this, expand 1-F^r using F-1 of order d. The leading contribution is r c binom(k,j-d). The other s=1 contributions, with degree >=d+1, are O_j(r k^{j-d-1}), with zero understood when j=d. The s>=2 contributions are O_j(sum_{s=2}^{floor(j/d)} r^s k^{j-sd}), since each starts in degree sd. Dividing by r k^{j-d} gives O_j(1/k+sum_{s>=2}(r/k^d)^{s-1})=o(1), uniformly since k>=mr/2 and d>=2. For j=d the leading term is rc exactly. This proves eventual nonnegative formal slack uniformly for k>=mr/2.

When u>=jK there are no omitted patterns of H<=j, so actual slack equals formal slack. Only the finitely many integer u in [-jK,jK) remain. For each such u, both occupancies are polynomials in r in the binomial basis. If there are no omitted patterns, equality again holds. Otherwise let i0 be the largest number of nonpure factors of an omitted pattern (H<=j, D>u). Every omitted pattern at i0 has H=j: if H<j, append a one-a word of nonnegative delta, which exists by hypothesis. This produces another omitted pattern of H+1<=j with i0+1 factors, contradicting maximality. For H=j its generalized binomial multiplier is 1. Hence Ostar-O has strictly positive leading coefficient in r, coming from omitted patterns at i0, and all lower-i terms are lower-degree polynomials even if their generalized binomials are negative. Therefore Ostar-O is eventually positive. The formal slack is eventually nonnegative as shown above, so actual slack is eventually nonnegative. Taking the maximum over the finite boundary values and j<=J proves the theorem. QED.

The same applies with letters swapped. Together with the strict-slope result, and the fact that types with j fixed have no contribution for r>j when b has no pure word in C, this reduces all bounded-minority obstructions for binary codes to the weak triangle obstruction in §1. It is not a uniform-in-j result and does not settle the original question.

## 3. Exact obstruction test for fixed j,u

The formula for O is an exact integer polynomial in r on positive integers. The sign of its highest nonzero slack coefficient determines eventual positivity for each fixed j,u. If any fixed j,u gave eventual negative slack for a UD code, there could not even be a single good power: concatenation of prefix realizations would give arbitrarily large multiples of that power. The theorem above proves that in the saturated endpoint case such a test cannot detect anything beyond §1. The hard window has j increasing with r.
