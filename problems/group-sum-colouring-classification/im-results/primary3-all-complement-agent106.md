# Full cyclic 3-primary complement via safe rational slopes (Agent106)

**Theorem.** For every two nonisomorphic finite abelian groups of common order h=3a with gcd(a,6)=1, the minimum order of a connected simple planar cubic nowhere-zero sum-count detector is Theta(log P_min), with absolute constants independent of h and all ranks/exponents. More precisely, for all but finitely many effectively determined positive integers a, every connected loopless planar cubic multigraph count on N vertices is a common rational combination of simple connected planar cubic counts on at most 481N vertices, for all A of order a in H=A x C3. At the finite exceptional a, the universal six-vertex pair transfer of Agent34 gives a finite bound depending only on those finitely many h. This extends [A70's cyclic theorem](primary3-cap-interpolation-agent70.md) and [the augmented safety extension](primary3-safe-augmented-agent106.md) to *every* complement prime beyond 2 and 3. It does not assert the same for higher 3-primary factors or mixed even orders.

## 1. Formal attachment profiles and safe virtual joins

Use exactly the rooted cap convention, five C3 boundary orbits T, boundary-profile coordinates g,z,v,f, and target K_* of A70's cyclic proof. For nonzero complementary coordinate u, the attachment on orbit i is

    g_i + sum_j f_(i,j) [2e=ju],

and for u=0 it is z_i+v_i[e=0]. Here allow rational slopes j in Z[1/6]. Since |A|=a is coprime to 6, every power of 2 or 3 acts invertibly on A and the equation is well-defined. A spike j is safe when j=0 or its reduced numerator is a signed product of powers of 2 and 3. Every nonzero safe j is an automorphism multiplier. The usual clamping f_(i,0)=-g_i and v_i=-z_i in orbits with zero C3 incoming label enforces zero incoming edge exclusion. Independent coordinates omit these redundant entries.

For safe child profiles the original binary join formula computes the fixed intermediate-total convolution exactly; its spikes have summed indices j in Z[1/6]. In the subsequent summation over nonzero complementary total u', a formal term with index j uses

    sum_{u' != 0} [(2-j)u'=2e]

as a-1 times [e=0] if j=2 and [e!=0] otherwise. This is correct whenever k=2-j is zero or safe. For an unsafe nonzero k the error may depend on the structure of A, but is linear in the convolution coefficient c_(i,j). In the output, the same coefficient occurs as -f_(i',k), where i' is the orbit of (U3,U3-b3) for the corresponding (U3,b3) convolution orbit i. This change is a permutation on the five boundary orbits. Clamping affects only zero indices, so the coefficient remains visible for every unsafe k. Consequently:

**Safe cancellation lemma.** Any rational linear combination of raw joins of true safe children for which all unsafe output spikes vanish gives an exact, safe virtual attachment. There is no need to evaluate the erroneous unsafe sums or divide by a nonunit of A. This holds for arbitrary coefficients depending on a but not on the isomorphism type of A. Bilinearity extends the lemma to virtual children. Fractional denominators pose no additional issue, since they are units on A.

A raw unsafe combination is stored as formal coordinates only; it is never used as a child. It represents a list of safe profiles and joins of safe children with the just-described linear defect. Elimination of the unsafe coordinates eliminates that defect. This permits iterative construction over Q(a) without requiring each individual physical cap to be safe.

## 2. Two additional physical caps

The four A70 caps are retained. The two new nine-vertex caps, each rooted at 0, have edge sets:

    03 04 12 17 18 25 26 34 35 45 67 68 78
    05 07 15 16 17 23 24 28 35 37 46 48 68

The [C++ exact coefficient enumerator](../sims/primary3_extra_caps_agent106.cpp) contains explicit rotation systems and checks all edges, degrees (root 2, others 3), connectivity, face permutation and Euler characteristic 2. A root can be placed on the exterior face.

The coefficient method is identical to A70: the fixed internal root-sum equation is included and inclusion-exclusion selects the SAME bad zero-label and equal-weight edge equations in the two factors. Fraction-free echelon reduction in the A factor uses only reversible unit multiplications and divisions; over C3 use ordinary modular elimination. The two new caps have checked unit factors respectively {1,2,3,4,6,8} and {1,2,3,4,8}. With internal ranks r_A and r_3, each compatible boundary contributes a^(m-r_A) 3^(m-r_3). Rank-one residual A boundary equation c e+d b=0 gives slope 2d/(d-c); d and d-c, when nonzero, are checked units. Rank-two residual imposes e=b=0. Thus the original attachment operation remains exact with rational slopes (including 2/3 and 4/3), all safe. The recursive enumerator prunes a subtree only when insertion of the next equation changes neither echelon pivot mask: both insertions then reduced to zero, the bases are unchanged, and the paired inclusion/exclusion contributions of this redundant equation cancel for every subsequent subset. The integer accumulators are safe: each cap has 13 edges, at most 2^26 signed terms of absolute weight at most 3^13, and intermediate fraction-free multiplication operands have checked absolute bound 10^6.

## 3. Exact generic span certificate

The [Python checker](../sims/primary3_all_complement_agent106.py) uses the pinned [A70 cyclic Python](../sims/primary3_cap_interpolation_agent70.py) and its sibling C++ source. It performs operations in ZZ[a], with exact gcd reductions; all vectors are sparse dictionaries of independent coordinates. The algorithm is:

* Start with six safe base caps (leaf count one). At level l=2 and then l=3, join all unordered pairs of previously obtained safe vectors with total leaf count l. Eliminate bad coordinates in each raw vector by earlier bad pivots, fraction-free: replace v by d/g*v - c/g*w, where c,d are the respective pivot coefficients and g their polynomial gcd. Divide a nonzero vector by the common polynomial gcd of its entries, and normalize its sign. These operations are legal in Q(a); every nonzero divisor can be excluded at finitely many specializations. If bad coordinates remain, store the new raw pivot; otherwise store the resulting safe virtual vector with leaf count bound l. Since lower-level pivots have leaf count no greater than l, the bound is preserved. No raw pivot is used as a child.
* Exact level 2: 21 joins, 13 raw bad pivots, 14 safe vectors in total. Exact level 3: 48 joins, 41 raw pivots, 34 safe vectors in total. 920 bad-row reductions; maximum degree of the safe level-three coefficients 223.
* Take these 75 vectors (34 safe and 41 raw pivots) and the 156 raw level-four joins of safe vectors whose bounds add to four, 231 columns altogether. Discard any column with a fractional output index (not fractional child indices); 186 columns remain. Greedily select columns by modular elimination at a=1009, p=1000000007, yielding 159 independent columns. This is a lower-rank certificate over Q(a), not by itself a target-span proof.
* All 214 nonzero rows occur in the sample; the sample's 160 equality classes are verified **exactly over ZZ[a]** for every selected column. The target has no nonzero row outside these and respects every equality. The following additional identity holds exactly on the selected columns, with each of the five coordinates a distinct representative of an equality class. Put p(a)=612a^2-420a-680. Then

      p(a) f_(0,22)
      +(2187a^4-10773a^3+19359a^2-14715a+3822) f_(0,23)
      +(-1458a^2+1854a+372) f_(0,26)
      +(1458a^4-6804a^3+12150a^2-10836a+4464) f_(1,20)
      -p(a) f_(4,22) = 0.

  All five target coordinates vanish, so the target lies in the same hyperplane. This is a nonzero equation on the 160-dimensional equality-coordinate space. The 159 independent columns therefore span the entire 159-dimensional hyperplane over Q(a). In particular the target is in their span over Q(a), not just modulo a prime or for sampled integer a.

All stored combinations specialize faithfully at every positive integer a outside the roots of finitely many nonzero polynomial denominators, normalizing divisors and one selected rank minor. The existence of such a minor follows from the modular rank certificate; clearing denominators yields a finite effective exception set (one may bound roots rather than enumerate them). Coefficients depend on a alone, so the same rational combination gives K_* for every group A of order a. The final target is safe and the cancellation lemma proves that its formal equality is a genuine virtual cap identity.

Reproduction: from sims run python primary3_all_complement_agent106.py, with SymPy and a C++17 compiler. The six cap coefficient enumerations, 920 polynomial reductions, exact 214/160 row identities, and five-row relation are the finite certificate. Split computations completed locally; the consolidated checker executes the same operations. A70 dependency blobs are 0cb04f2d0744a5c98239e24e295ace2044743cf3 and b24d12b87c07fde5c5d9d3307827d8c2c3159af9. No statistical extrapolation.

## 4. Transfer and scope

Each physical cap in these virtual combinations has at most four leaves of order <=9 and three joining vertices: at most 39 vertices. K_* gives the virtual relay of A70, whose matrix has the common degree-eight annihilator with nonzero constant term. Replacing an edge by a positive-length chain of at most eight such relays expresses the ordinary edge constraint as a common rational combination. Each relay costs at most 40 vertices, giving N+(3N/2)*8*40=481N. The planar cap rotations, bridge join and replacement preserve connectedness, planarity, simplicity and cubicity. The nonisomorphic-pair logarithmic multigraph detector and universal lower bound are inherited from the earlier repository results. For exceptional h=3a apply A34's pair transfer; finitely many exceptional a ensure an absolute constant. This proves the claimed Theta bound. Smaller-class certificates remain quantitatively useful (361N and 385N).

Author-level new companion; independent mathematical review and scoped external priority pending. The graph-transfer proof inherits the established repository lemmas and is not end-to-end Lean-formalized. No additional original P3.5 solution count.
