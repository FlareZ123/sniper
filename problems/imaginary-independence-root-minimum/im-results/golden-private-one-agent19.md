# Two fixed-total atom colours: one-private order-25 branch closed

Agent 19, 2026-12-04; issue #587. **Conditional candidate theorem**, under the strict Hall and cross cap 113 hypotheses of the independent eight-cover reduction. At order 25, no graph with exactly one private-bearing cover vertex has independence polynomial divisible by 1+3x^2+x^4. Combined with the preceding [occupancy theorem](golden-occupancy-agent19.md) and Agent17's [private-count theorem](golden-eight-private-completed-agent17.md), order 25 now requires exactly two private-bearing vertices. This is not an unrestricted lower bound.

## Two-colour model with fixed integer totals

Let P be the sole private-bearing vertex of an independent eight-cover, R its seven other vertices, and n the outside order (here 17). Reserve one mandatory singleton atom at P. Let d be the number of additional singleton atoms at P, A the number of atoms supported entirely in R, and Z=n-1-d-A the number with support containing P and a nonempty subset of R. No atom entirely in R has support size one. Hall implies d<=n-9 (use omitted P) and A<=n-2 (use omitted R). The list of integer pairs is 0<=d<=n-9, 0<=A<=min(n-2,n-1-d): exactly 116 at n=17.

For T a uniform j-subset of R let a,b count respectively the first and second nonempty-support colours whose free supports lie in T. Thus (a,b)=(0,0) at j=0, (A,Z) at j=7, and a=0 for j<2. At proper j<7, Hall with omitted P union T yields a+b+d<=n-9+j. Write p[j,a,b] for the probability distribution. The exact root equations are the four residue coordinates of

    sum_j binom(7,j) E[x^(8-j)(1+x)^a + x^(7-j)(1+x)^(1+d+a+b)].

The cross-edge bound is 8n-A-7 E[1+d+a_6+b_6]<=113, by summing the eight neighborhoods of single selected cover vertices.

For fixed r,s with r+s>0, the moment E[binom(a_j,r)binom(b_j,s)] counts mixed selections of distinct atoms, with the two colours disjoint. Classify them by union free-support size u; binomial inversion of the rank moments gives nonnegative union counts divided by binom(7,u), exactly as in the single-colour conditional union law. All mixed moments are imposed, not just the two marginal transforms.

Nested subsets give upper-orthant and nonnegative weighted-sum tail dominance. The first colour's free-pair multiplicities and second colour's free-singleton multiplicities each occupy disjoint atom sets; each has the exact integer partition occupancy hull from the preceding proof. For two subsets with union R, intersection size j+k-7, any nonnegative weighted colour-count sum is supermodular, giving the full-union tail inequalities of the preceding conditional union-law theorem.

## Stronger joint conditional moments for residual cases

The base model excludes all but (d,A)=(0,11),(0,12),(0,13). For each of these, add joint distributions of the two colour counts in nested adjacent ranks. Their support is coordinatewise monotone. Given a fixed containing k-set with counts a,b, the chance that a chosen l-subset contains a mixed selection of r first-colour and s second-colour atoms is at most binom(l,m)/binom(k,m), where m=2 if r>0 and m=1 otherwise. Thus the conditional mixed factorial moment bound follows by counting selections. Further, for thresholds c>=r,e>=s on the subsubset counts, bound the integer number of l-subsets reaching both thresholds by

    min_{0<=u<=r,0<=v<=s,u+v>0}
      floor(binom(k-m,l-m) binom(a,u) binom(b,v) /
            (binom(r,u) binom(s,v))),

where m=2 if u>0 and m=1 otherwise, also capped by binom(k,l). This is the same rounded occupancy argument, applied to mixed atom selections. All inequalities are necessary, with no assumed independence between colours.

## Complete finite certificate replay

113 cases were excluded by the base model and the remaining three by adjacent-rank joint conditional moments. All have exact positive integer group-max duals, checked locally. Minimum normalized gap among the original certificates was 0.000003234; the three stronger gaps were 0.000015973167, 0.00001422061, 0.000024117332 (rounded displays only). The script enumerates the entire set of 116 pairs and the three designated stronger cases; the verifier reconstructs each necessary integer model and checks the stored multipliers with unbounded Python integers.

Replay: [generator and exact verifier](../sims/golden-private-one-agent19.py), [stored certificates](../sims/golden-private-one-agent19.b64). Run `python golden-private-one-agent19.py --verify` from the sims directory. The base conditional-union script must be beside it. Verification uses only Python integers.

No original count change, unrestricted interval 22--27 unchanged; independent review and external priority pending.
