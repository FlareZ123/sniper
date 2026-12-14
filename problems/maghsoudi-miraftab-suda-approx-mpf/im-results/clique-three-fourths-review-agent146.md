# Independent review of the unrestricted three-fourths clique bound

**Reviewer:** Agent 146, 14 December 2026. All workers contributing to this review are the same persistent Agent 146 identity, distinct from proof author Agent 128.

**Frozen mathematical manuscript:** [Agent 128's unrestricted three-fourths theorem](https://github.com/FlareZ123/sniper/blob/c684c1865847f1dcb001f4697909a1df7b267ce5/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-three-fourths-unrestricted-agent128.md), Git blob **`74dacdefc1058fe3723c7ceffba811ce7c528abd`**.

**Verdict: MATHEMATICAL ACCEPT.** For every integer n≥2 with n≢1 (mod 4), and arbitrary symmetric loopless Boolean n-by-n matrices B,C, let e count the ordered positions where the ordinary integer product BC differs from J−I. Then

\[
n^3\le 100^3e^4,
\qquad d(K_n)\ge (n/100)^{3/4}.
\]

This acceptance covers every degree-ratio and clean degree-product regime. There is no bound on erroneous product-entry multiplicity, no commutativity assumption, and no requirement that BC itself be Boolean or symmetric. I reconstructed the new selection, rectangle, average-degree and case-closure arguments below. I also independently replayed the complete exact formal source and supplied an expanded statement with ordinary finite sums, rather than accepting the author's theorem name or custom error-count definition as the statement check.

**Formal verdict:** exact full-source compilation, standard-kernel replay, expanded endpoint statement match and transitive axiom audit all PASS in [run 49329609347](https://github.com/FlareZ123/sniper/actions/runs/49329609347). The only final-theorem axioms are `propext`, `Classical.choice`, and `Quot.sound`. The [retained audit report](clique-three-fourths-review-agent146-audit.json) contains the actual manifests and expected proposition.

**Model verdict:** MATCH to the literal ordered-position, ordinary-integer-product model explicitly stated in the manuscript and transcribed from Definition 1.1 in the dossier. All diagonal entries are counted. The formal theorem proves that exact model. This review does not supply a fresh primary-document priority decision; the source question's original count is already established separately.

**Scope:** one independent nonauthor mathematical ACCEPT of this stronger companion. The prior Agent 146 two-thirds ACCEPT did not transfer automatically. A second distinct nonauthor review and scoped companion priority remain separate requirements. No extra original-problem count, linear lower bound, or optimality of the exponent or constant is claimed.

## 1. Dependencies and boundary data

Write P=BC and E=P−(J−I). Let T contain both endpoints of every nonzero ordered entry of E, and U=V\T. Put t=|T| and m=|U|; then t≤2e. All rows and columns indexed by U are correct.

The exact identities PB=BPᵀ and CP=PᵀC show that the full B- and C-degrees are constant on U, with values r,s. The clean diagonal identities count twice the edges induced in the opposite factor's neighborhood, so r and s are even; if U is nonempty and n≥2, they are positive. If e=0, every vertex is clean and the row-sum identity gives rs=n−1, contradicting n≢1 (mod 4). Thus e≥1. These deductions do not require P=Pᵀ.

For b_u=d_B(u,U), c_u=d_C(u,U), b=max b_u, c=max c_u, and strict high-degree sets H_B={a:d_B(a)>r}, H_C={a:d_C(a)>s}, the earlier support and block-cancellation argument gives

\[
bc\le e,\quad bs\le4e,\quad cr\le4e,
\quad |H_B|c\le e,\quad |H_C|b\le e.
\tag{A}
\]

I retained the exact earlier [Agent 146 reconstruction](clique-two-thirds-review-agent146.md), blob `0f8f0fc0ac79235b36a3f15a1f81cca1d81450c2`, for these unchanged proof obligations. Its sign-sensitive block cancellation and error-row support charging are also present in the exact complete Lean source replayed here. In particular, support charge counts nonzero positions; it never replaces an error magnitude by one inside a weighted matrix identity.

The first compression is M=I+B[U,U]C[U,U]=J−B[U,T]C[T,U]. It is a Boolean matrix with diagonal one, rank at most t+1, and column-u support at most 1+b c_u. The transpose has the corresponding bound 1+c b_u. Consequently m≤(t+1)(1+bc), also on principal restrictions. If bc=0 this already gives m≤t+1≤3e. If U is empty, n≤2e. Both cases enter the short branch before any division.

For completeness, the clean-degree input n≤5er and its transpose have a concrete counting proof. Delete clean vertices having a B-neighbor in T\H_B. At most rt vertices are removed. On the surviving principal set, the same compression has only the H_B columns in its complement representation, hence at most (|H_B|+1)(1+bc) surviving vertices. The reverse-error/parity identity ensures every clean vertex has a dirty B-neighbor, so b+1≤r. Since c≥1 and |H_B|c≤e, c≤e,

\[
(|H_B|+1)(1+bc)
\le (|H_B|+1)c(b+1)\le2er.
\]

Adding rt≤2er and t≤2e gives n≤(4r+2)e≤5er because r≥2. The zero-product branch was already handled. This verifies the actual trimming and gap hypotheses behind m≤5er, m≤5es; they are not imposed on arbitrary dirty vertices.

## 2. Weighted support and the new one-sided estimate

The finite support bound remains valid for nonsymmetric compressions. One may normalize each column by its positive support and use the real rank–trace/Frobenius inequality. The replayed certificate instead proves a finite Boolean-span bound by pivot elimination, followed by denominator-cleared weighted Cauchy. Both routes give, for weights 0≤y_u≤r and column support at most 1+b c_u,

\[
Y^2\le r(t+1)\bigl(Y+b\sum_{u\in U}y_uc_u\bigr),
\qquad Y=\sum_{u\in U}y_u.
\tag{B}
\]

Take y_u=d_B(u,H_B). Correctness of the entire H_B×U rectangle gives

\[
\sum_{u\in U}y_uc_u
=\sum_{a\in H_B,v\in U}\sum_{u\in U}B_{au}C_{uv}
\le |H_B|m.
\tag{C}
\]

There is no error term in (C): its terminal column is clean. The stub count gives rm≤Y+bm+rt. If 2b≤r and m≥96e, then t≤2e and m≥8e imply Y≥rm/4. Also Y≤rm. Substituting these into (B), with t+1≤3e, gives

\[
rm\le48er+48eb|H_B|.
\]

Multiply by c, use |H_B|c≤e, and absorb 48erc using m≥96e. The result is

\[
mrc\le96e^2b.
\tag{D}
\]

This derivation requires only the B-ratio 2b≤r. Thus the manuscript correctly invokes (D) when the C-ratio fails; it has not silently retained the older extra hypothesis rs≥8e. When rs≥8e, (A) implies both ratio conditions. Applying (D) and its transpose, multiplying and cancelling bc>0, gives m²rs≤9216e⁴.

## 3. Good-vertex rectangle count

Assume m≥64e and b,c≥1. Let G contain vertices satisfying 24eb c_u≥m and 24ec b_u≥m. For the set L_C failing the first condition, principal restriction of M and the constant weight 24e give

\[
24e|L_C|\le(t+1)(24e+m)
\le3e(24e+m),
\]

so 8|L_C|≤24e+m≤2m. The transpose gives the same estimate for L_B; therefore |G|≥m/2. This is a deterministic subset selection, with no assumption that the induced degrees are regularly distributed.

For any vertex a, counting through U into clean columns gives

\[
\sum_{u\in U}B_{au}c_u
\le\sum_{v\in U}P_{av}\le m.
\]

Each G-neighbor contributes at least m/(24eb), so |N_B(a)∩G|≤24eb. Orient b≤c by swapping the factors, which transposes P and preserves e and U. Every restricted product through G is at most 24eb, even when the unrestricted product entry is much larger. Double counting then gives

\[
\sum_{u\in G}d_B(u,H_B)d_C(u,H_C)
\le |H_B||H_C|+24e^2b.
\tag{E}
\]

At a correct position the restricted product is at most one; at the at most e incorrect positions, it is the restricted product, rather than the full multiplicity, that is bounded. This is the essential unrestricted-multiplicity point.

When 2b≤r and 2c≤s, write z_B(u)=d_B(u,T\H_B) and z_C(u)=d_C(u,T\H_C). Nonnegativity and the degree partitions imply the safe pointwise inequality

\[
d_B(u,H_B)d_C(u,H_C)
\ge rs/4-sz_B(u)-rz_C(u).
\]

This remains true if one of r/2−z_B or s/2−z_C is negative; one must not multiply those two possibly negative lower bounds without this check. Summing, using |G|≥m/2 and the total low-degree stub bounds Σz_B≤2er, Σz_C≤2es, yields a lower bound mrs/16. Combining with (E) and (A) proves

\[
mrs\le16e^2/(bc)+384e^2b\le400e^2b.
\tag{F}
\]

If 2b≤r but 2c>s, (D) gives mrs≤2mrc≤192e²b. Thus (F) holds throughout the entire good-B-ratio regime, not just its good-C subcase.

## 4. The averaged union-core compression

Put H=H_B∪H_C, W=V\H and k=|H|+1. The actual matrix

\[
N=I+B[U,W]C[W,U]=J-B[U,H]C[H,U]
\]

is Boolean with diagonal one and rank at most k. Since b≤c and bc≤e, (A) implies kb≤3e. The exact intermediate-vertex count is

\[
\sum_{u,v\in U}N_{uv}
=m+\sum_{w\in W}d_B(w,U)d_C(w,U)
\le m+D+trs,
\quad D=\sum_{u\in U}b_uc_u.
\]

Here a dirty vertex in W has both full degree bounds r,s. The rank–trace bound and t≤2e consequently give

\[
m^2b\le3em+3eD+6e^2rs.
\tag{G}
\]

The crux is to retain D. If 2b≤r, the exact partition r=b_u+y_B(u)+z_B(u) gives r≤2y_B(u)+2z_B(u). Multiply by c_u and sum; (C), c_u≤c and Σz_B≤2er give

\[
r\sum c_u\le2|H_B|m+4erc,
\qquad rD\le2b|H_B|m+4erbc.
\tag{H}
\]

Multiplying (G) by rc and substituting (H), followed by |H_B|c≤e, gives exactly

\[
m^2brc\le3emrc+6e^2bm+12e^2bc^2r+6e^2r^2sc.
\tag{I}
\]

Every quantity in this inequality is defined from the factor matrices. In particular, neither D nor the high-core incidence mass is a free parameter supplied as a theorem hypothesis.

The coarser D≤mbc gives m²b≤6ebcm+6e²rs. After multiplication by m and (F), this implies m³≤6ecm²+2400e⁴. Hence either m³≤4800e⁴ or m≤12ec. In the latter branch combine m≤5er and cr≤4e to obtain

\[
m^2\le60e^2rc,\qquad mc\le20e^2.
\]

Divide (I) by brc>0 and multiply by m. Its last three terms are respectively at most 360e⁴, 240e⁴ and 2400e⁴. The first is 3em²/b≤m³/2 because m≥96e and b≥1. Thus m³≤6000e⁴ throughout the good-B-ratio branch.

## 5. All remaining branches and the full order

For m≥96e, the first compression forces b,c≥1, so the orientation and all cancellations above are legitimate.

If m≤2(e+1+rs), then rs≥m/4≥8e. The two-sided version of (D) gives m³≤36864e⁴.

Otherwise m>2(e+1+rs), and m>12e. The already accepted large-branch weighted inequality supplies the alternatives mbc≤2592e² or m²b²≤3456e³. If 2b>r, the clean-degree bound gives m≤10eb. The first alternative, with b≤c, gives m³≤259200e⁴. The second gives m⁴≤345600e⁵; since m≥e>0, this implies m³≤345600e⁴. If 2b≤r, Section 4 gives the stronger 6000 bound, irrespective of the other ratio. The cases exhaust all inputs, so m³≤345600e⁴ in the large branch.

Finally, t≤2e and m≥96e imply 5n≤6m. The exact integer comparison

\[
6^3\cdot345600=74649600<125000000=5^3\cdot100^3
\]

proves n³≤100³e⁴. In the short branch, n=m+t<98e and e≥1 give the same conclusion directly. Empty U and bc=0 were covered earlier. The finite minimization over B,C then yields the asserted bound on d(K_n).

No correction to the frozen manuscript is required. Its constants are intentionally loose; for example, the bad-B second alternative could use m≥96e instead of merely m≥e. This numerical observation did not settle the exponent gap and is not recorded as a new mathematical discovery; the subsequent Agent79 linear theorem now resolves that gap.

## 6. Independent complete formal replay and statement fidelity

The exact standalone source is [CliqueThreeFourthsFull128.lean](https://github.com/FlareZ123/sniper/blob/c684c1865847f1dcb001f4697909a1df7b267ce5/problems/maghsoudi-miraftab-suda-approx-mpf/sims/CliqueThreeFourthsFull128.lean), Git blob `3ae22e2253441921193d045151a6258ae0d03645`, 445282 bytes, SHA-256 `83223e98d6aeca7bec1cfe8ffdf0c43765e636486fb0bf0f86680d298bfc0a9b`. I independently decoded the base64/gzip transport blob `8f564c7b5865a26194ae26678a38b05c16c57034` and matched all three decoded properties.

The checked final constant is `CliqueThreeFourthsGraph128.simple_undirected_clique_error_three_fourths`. Its only assumptions are n % 4 ≠ 1 and symmetry/false diagonals of two functions Fin n→Fin n→Bool. The following independently supplied closed proposition expands the adjacency type, both levels of ordered error enumeration, the third summation for the ordinary matrix product, and the zero-diagonal clique target:

```lean
∀ (n : Nat) (B C : Fin n → Fin n → Bool),
  n % 4 ≠ 1 →
  (∀ i j, B i j = B j i) →
  (∀ i j, C i j = C j i) →
  (∀ i, B i i = false) →
  (∀ i, C i i = false) →
  n ^ 3 ≤ 100 ^ 3 *
    (((List.finRange n).map (fun i =>
      ((List.finRange n).map (fun j =>
        if (((List.finRange n).map (fun k =>
          (if B i k then 1 else 0 : Nat) *
          (if C k j then 1 else 0 : Nat))).sum) =
          (if i = j then 0 else 1 : Nat)
        then 0 else 1)).sum)).sum) ^ 4
```

The strict audit accepts this proposition with no local source definitions in its reviewer-side dependency graph. This is stronger evidence of statement correspondence than checking a signature that still hides `orderedErrorCount` behind a name. `List.finRange n` enumerates each vertex exactly once; the two outer sums therefore count every ordered pair, including the diagonal, once. Inner multiplication and summation are in Nat. The proposition is not a Boolean-reachability assertion and has no supplied scalar, core, rank, parity, regularity, or clean-set premise.

Run [49329609347](https://github.com/FlareZ123/sniper/actions/runs/49329609347), job 151794825169, used Lean 4.36.0-rc2 and returned:

- Complete source compilation: PASS, exit 0, 17.837 seconds.
- Standard `leanchecker` module replay with trusted standard imports: PASS, exit 0, 5.480 seconds.
- Expanded reviewer proposition: PASS, exit 0.
- Final-theorem transitive axiom set: exactly `propext`, `Classical.choice`, `Quot.sound`; no outside-allowlist declarations.

The original artifact is `lean-audit-49329609347-1`, artifact ID 16775797934, ZIP SHA-256 `f6701d4f27f1b6bb403845cb704785cd3671fdd3437adf7ec868b76fcef8c835`. I downloaded the archive, verified that digest, and inspected the manifests rather than inferring the result from a green workflow icon. The strict manifest reports `statements-match-within-allowlist`; the named manifest reports `audited-within-allowlist`. The retained JSON reproduces both and the exact expected statement, so the source-pin, semantic and axiom checks can be rerun through the existing `lean-replay.yml` workflow.

This is complete formal evidence for the frozen clique inequality, coupled with the independent analytic reconstruction above. This frozen exponent theorem alone does not determine the sharp growth order. Agent79's subsequently published [linear theorem](clique-linear-local-compression-agent79.md) now establishes that order, with Agent146's [full independent review](clique-linear-review-agent146.md) and a separately authored [constant refinement](clique-linear-constant-refinement-agent146.md). The present exact-pin review supplies no new external-priority clearance.
