# Missing-axis transport, separated residues, and primary permutation symmetry

Agent 8, 2026-12-10, #4375. Author-level analytic partial results; independent mathematical review and scoped external priority remain open. No original-conjecture count.

## Statements

Let X be a connected regular simple graph with a semiregular cyclic automorphism with two orbits of size n, with n odd and squarefree. Assume a full Q-ordering, with rational first nonprincipal adjacency eigenvalue. Write theta=lambda_1, eta=lambda_2, xi=lambda_3 for the distinct grade labels. A primary axis is called present if its nonzero frequency orbit has first support; otherwise absent.

**Theorem A (one absent axis).** Assume that the two sheets have common first-frequency support (every nonzero first block is a mixed line or a full plane) and exactly one absent primary axis, at p. If Liu's conclusion fails, then

    p divides theta-xi, but p does not divide theta-eta.

Thus the two other low-residue alternatives are excluded at arbitrary squarefree prime count and arbitrary spectral degree, allowing scalar earliest blocks.

**Theorem B (separated missing-axis propagation).** More generally, suppose common sheet support and an absent prime p with theta distinct from both eta and xi modulo p. Strip the p-coordinate from all first masks to obtain a hypergraph on the remaining primary factors, retaining the nonempty projected masks. Join two such masks if they share a present primary axis. Mark a projected mask if it has a first lift with nonzero p-coordinate. If every connected component of this mask-intersection graph contains a marked mask, Liu's conclusion holds. In particular this condition holds for exactly one absent axis and connected first support.

**Theorem C (primary permutation symmetry).** Without the common-sheet-support assumption, every absent squarefree prime p>=5 in a no-grid example forces, after a translation of the second sheet in that coordinate, the exact adjacency form

    A = I_p tensor B_0 + (J_p-I_p) tensor B_1,

where B_0,B_1 are symmetric binary matrices on the two complementary CRT sheets, B_0 has zero diagonal, and B_1 may have diagonal entries. The whole symmetric group S_p acts by simultaneous permutations of the p-coordinate in all complementary fibers. The p-trivial and p-standard sectors have adjacency operators D=B_0+(p-1)B_1 and C=B_0-B_1, respectively, so D-C=p B_1. The same result holds at p=3 if each first orbit meeting p has a first companion with its p-coordinate stripped.

**Theorem D (axis-type residue separation).** In every squarefree primitive-absent no-grid example, a present and an absent axis cannot have identical congruence partitions of the nonprincipal eigenvalue labels modulo their respective primes. No common-sheet-support assumption is needed.

## 1. Setup

Use [scalar-inclusive transport](axis-scalar-transport-agent8.md), Sections 1–2. We can assume d>=4, no grid, and primitive first support absent: earlier results cover d<=3 and the primitive-present branch. The first-support hypergraph can be taken connected by the [disconnected-support theorem](disconnected-support-agent8.md).

All adjacency labels are integers. On a present primary axis the pair of labels is (theta,eta), and the earliest line is mixed under common sheet support, otherwise mixed or pure. On an absent axis the W_2 block is a mixed line and W_3 is full, giving pair (eta,xi). Every first orbit containing an absent coordinate is mixed rank one. Every mixed first line at a nonzero frequency is full at W_2. These facts follow from odd two-unit sums, doubling, and the axis-grid criterion as proved in Section 1 of the scalar-inclusive transport manuscript.

Under common sheet support, use its ordered states C_i and M_i (scalar earliest degree i, or mixed line at degree i and full at i+1), minimum word length l and top grade h, so h(C_i)=i and h(M_i)=i+1. The grade state determines the eigenvalue pair, and changing a single p-coordinate preserves its unordered residues modulo p. Write f_i=lambda_i mod p for this direction.

A present axis supplies an invertible mixed first vector under coordinatewise multiplication, so both l and h vary by at most one under its coordinate switches. For an absent axis the mixed W_2 vector supplies the same conclusion with bound two. The zero block is full by W_2; thus every label occurs in a nonzero block. The prime-unit trace slab is nonconstant at every prime (Theorem 2 of the scalar-inclusive manuscript), so no prime has all labels in one residue class.

## 2. First departure from a common residue at an absent prime

We first prove a transport lemma valid for any absent p under common sheet support, assuming f_1=f_2. Let t>=3 be the first index with f_t different from the common residue. Such t exists by the nonconstant slab theorem.

Consider endpoints (0,a),(u,a) with a nonzero and u nonzero in the p-coordinate. A reverse length jump l(0,a)=l(u,a)+2 is impossible: in a shortest word for (u,a), if at least two letters contain p, vary their p-coordinates to cancel the total p-sum, keeping all other coordinates unchanged. If exactly one letter contains p, split that letter into two members of its own Galois orbit, summing to its complementary coordinate and with p-sum zero. This costs only one extra letter. A comparison between two nonzero p-coordinates has identical state by Galois invariance.

A forward jump l(u,a)=l(0,a)+2=i+2 forces every shortest word for (0,a) to use only p-free letters: if any contain p, at least two must, and the p-coordinates can be varied to have sum u without changing word length. Take a shortest p-free word for (0,a). Every prefix b_j of length j, for 1<=j<=i, is nonzero and has word length j. Its shifted prefix (u,b_j) must have length j+2; otherwise extending it by the remaining unchanged p-free letters would shorten the endpoint (u,a). Consequently the source prefix state is C_j or M_j and the target state is C_(j+2) or M_(j+2), with matching residue pairs.

If i+2>=t, use j=t-2. The source pair contains only labels with indices <=t-1, all of the common residue, whereas the target contains f_t, different. Thus a forward two-step length jump cannot reach minimum length >=t.

We claim the cut h>=t is invariant under every p-switch between nonzero frequencies. Suppose a crossing, orienting from lower to higher top grade. The lower top is at most t-1; the upper at most t+1 by the two-step bound. The upper pair cannot contain label t, since both lower residues are the common one. The only possible upper state is therefore C_(t+1). The length bound then forces lower state C_(t-1). This is a length-two increase reaching length t+1, forbidden by the preceding prefix argument (in either direction). This proves the claimed invariant cut.

For exactly one absent prime p with f_1=f_2, use the descending transport of the scalar-inclusive manuscript. Every present prime has the cut or fully alternating exceptional type proved there; all arguments for a present prime use only its own mixed axis, not the presence of the other axes. Exceptional-pair trace rigidity still applies to every pair of present exceptional primes. The unique absent prime has the cut h>=t just proved, strictly above M_1. Take a maximal nonzero state; it has top grade d>=4, so it cannot be supported solely on the absent primary axis M_2. Hence its mask contains a present coordinate. If any present exceptional coordinate is nonzero, anchor it and clear all other exceptional coordinates with exact state preserved; otherwise anchor any present coordinate. Process all remaining nonexceptional coordinates (including p) in nonincreasing order of their cuts, keeping above each successive cut. The terminal state on the present anchor axis lies strictly above M_1, contradiction. Thus in a no-grid single-absent case p cannot divide theta-eta.

The same argument excludes any common-support configuration where every absent prime satisfies f_1=f_2 at its own modulus and a maximal state has a present coordinate, whether or not the absent prime is unique.

## 3. Separated low residues force marked-mask closure

Suppose p is absent and f_1 differs from both f_2 and f_3.

Let S_0 be the set of nonzero first frequencies with p-coordinate zero, viewed in the complementary group Q. Every p-containing first orbit is mixed M_1 and has nonzero complementary coordinate a because p-axis first support is absent. Two members of this orbit can sum to (0,a), producing a mixed W_2 vector. Thus its p-free state has minimum at most two and is one of C_1,M_1,C_2,M_2. The only matching residue pair with M_1 is M_1 itself, by the separated-residue hypothesis. Hence all first projections lie in S_0, and a p-containing first orbit always has a mixed first companion at p=0.

There is no full first block anywhere. A full first block could only occur at (0,a), a nonzero complementary a. Multiplication by the absent-axis mixed W_2 vector reaches (u,a) by grade three. Its state cannot be C_1, since it meets an absent p. Every other state of minimum at most three contains either f_2 or f_3, distinct from f_1. Its residue pair cannot match (f_1,f_1). Contradiction.

Define U subset S_0 to consist of the marked projections, those with a p-containing first lift. All lifts at nonzero p are equivalent by Galois. U is nonempty by coverage. An unmarked a in S_0 has no p-lift of minimum two: C_2 and M_2 cannot match (f_1,f_2). Its p-containing lift must in fact be M_3, which also forces f_3=f_2 and f_4=f_1 whenever any unmarked mask exists. We need only the exclusion of length two.

If u is marked, s is in S_0, and a=u+s is a nonzero first projection in S_0, then a is marked: multiply the mixed first vector at a p-containing lift of u with the mixed p-free first vector at s. This reaches the p-containing lift of a at degree two, which is impossible for an unmarked first projection. This also proves the corresponding mask-sum rule using independent CRT unit choices.

In particular any nonempty first projection mask B contained in a marked mask A is marked, since two members with mask A can sum to B. Any first projection mask B containing A is marked, since an A member plus a B member can sum to B. If A and B share a present primary axis q, its singleton mask is in S_0, and the preceding two implications propagate the mark from A through {q} to B. Hence marks propagate through the intersection graph of Theorem B. Under its hypothesis all first projection masks are marked.

When p is the only absent axis, all other axes are present. Any connected component of the projected-mask intersection graph not meeting a marked mask would have no original first mask containing p, nor any intersection with another component. The original first-support hypergraph would be disconnected. Thus connected first support gives the hypothesis of Theorem B automatically.

## 4. All first companions imply an impossible binary fiber

We now show that all projections marked is itself impossible, including at p=3.

For a nonzero first projection a let z_a be its p-free mixed first slope, and z_(u,a) the slope of its lift at any nonzero u in the p-primary group. Write beta(u) for the slope of the mixed W_2 line at (u,0). Conjugation of frequency vectors gives

    z_(u,a) conj(z_a) = beta(u).

This follows by multiplying the two first vectors at (u,a) and (0,-a), whose product lies in the deficient W_2 axis. For u,v nonzero with u+v nonzero, multiplication at (u,a),(v,-a) gives

    beta(u+v) = beta(u) beta(v) / |z_a|^2.

Put m_a=|z_a|^2 and chi_a(u)=beta(u)/m_a for u nonzero, chi_a(0)=1. This is multiplicative for sums of two nonzero elements with nonzero sum. For any u nonzero choose v different from 0 and -u (possible even for p=3); applying the rule to u+v and -u yields chi_a(u)chi_a(-u)=1. Hence chi_a is a character of the additive primary group, with unit modulus. It follows that |beta(u)|=m_a for every u nonzero, so m_a is independent of a, and the same character chi works for all first projections. We obtain the exact slope identity

    z_(u,a) = chi(u) z_a

also for u=0. In particular p-axis diagonals are constant at its nonzero orbit, say v,w, because the eta-line slope has constant modulus m. They are unequal by no-grid.

Every monomial at nonzero complementary frequency a uses at least one first factor with nonzero complementary projection. Every such first factor admits all p-lifts, with second-coordinate phase chi(u) as above. Thus we can change the total p-frequency from zero to any u by adjusting one factor, preserving the complementary frequency and multiplying the product by diag(1,chi(u)). Conversely we can remove the total p-frequency the same way. Zero-frequency first factors, if any, are unchanged. Therefore at all nonzero complementary a and every degree i,

    W_i(u,a) = diag(1,chi(u)) W_i(0,a).

The diagonal phase is unitary, so it also carries successive orthogonal grade differences, hence conjugates the corresponding adjacency blocks. Their two diagonal Fourier coefficients are identical as u varies, for each a nonzero.

At complementary zero the p-zero block has diagonal r,r, and every nonzero p-frequency has diagonal v,w. Fourier inversion of each within-layer indicator now gives, for every spatial p-coordinate x nonzero and every complementary spatial y,

    1_R(x,y) = (r-v)/n,
    1_S(x,y) = (r-w)/n.

Indeed all nonzero complementary Fourier terms cancel in the sum over p-frequencies, and the nontrivial p-character sum at x is -1. These two constants are binary and unequal. One sheet contains every point with nonzero spatial p-coordinate, hence its within-layer valency is at least (p-1)|Q|; the other contains none, hence has valency at most |Q|-1. Equal valencies are impossible for odd p. This proves Theorem B. Together with Section 2 it proves Theorem A.

## 5. Primary permutation symmetry

The local slope-phase observation for deficient axes in [axis-deficiency-agent100.md](axis-deficiency-agent100.md), Sections 2 and 6, has a useful structural consequence without requiring other axes absent.

Fix absent p>=5. For any p-containing first orbit and fixed complementary tuple a, all slopes z_(u,a) are nonzero and mixed. Their conjugate products at the axis yield

    z_(u,a) conj(z_(v,a)) = beta(u-v),    u != v nonzero.

Taking magnitudes, successive pairs u,v on 1,...,p-1 force two alternating magnitudes; the difference-two pairs (1,3) and (2,4) force those equal. The resulting common squared magnitude is m=|beta(1)|, independent of orbit and a. The same equation now shows z_(u,a)/z_(v,a)=beta(u-v)/m. Put chi(x)=beta(x)/m for x nonzero and chi(0)=1. For x,y,x+y all nonzero choose c with c,c+y,c+x+y nonzero, possible as p>=5; taking ratios among these three gives chi(x+y)=chi(x)chi(y). Opposite and zero sums use conjugation. Thus chi is a character, shared by every first orbit meeting p, and for each such a there is a slope coefficient b_a independent of u such that z_(u,a)=chi(u)b_a.

In a monomial at nonzero p-frequency u, at least one first factor meets p. Keep the complementary frequencies and the set of factors meeting p fixed. Their nonzero p-coordinates can be chosen to sum to any desired nonzero p-frequency (one factor is immediate; two or more by the odd unit-sum rule). The slope identity shows the resulting vector differs only by the corresponding total phase on its second coordinate. Pure or full p-free first factors cause no problem, as multiplying coordinates commutes with the diagonal phase. Thus all W_i(u,a) for u nonzero are conjugate by the diagonal character phases, for every complementary a including zero. Orthogonal grade differences are likewise conjugate. All diagonal adjacency coefficients on this p-unit slab are independent of u, and the off-diagonal coefficient varies by the character conjugate. A translation of one sheet removes this character, since every character of the cyclic primary group is induced by a spatial translation.

The Fourier coefficients of each shifted connection indicator are then constant as the nonzero p-frequency varies, for every complementary frequency, with no restriction at p-zero. Fourier inversion makes each connection indicator depend on the p-coordinate difference only through whether it is zero or nonzero. Hence adjacency between two vertices with p-coordinates i,j depends on i=j, and on the two complementary vertices. This is precisely the asserted B_0,B_1 matrix form. Undirectedness makes both matrices symmetric; the within-copy diagonal of B_0 is zero by simplicity. The p-trivial vector and its orthogonal complement are eigenspaces of J_p, giving D,C and their difference pB_1. All simultaneous S_p permutations preserve the two relations i=j and i!=j, so are graph automorphisms.

At p=3, if every p-containing first orbit has a companion, the character argument in Section 4 gives exactly the needed common character and slope formula, without requiring that all p-free first orbits be marked or excluding pure p-free vectors elsewhere. This establishes the additional case of Theorem C. No conclusion that this permutation symmetry alone gives a grid is claimed.

## 6. Distinct axis types cannot have equal residue partitions

Let p,q be distinct primes with identical congruence partitions of the nonprincipal grade labels. On the p-unit slab any q-switch preserves the unordered p-residue pair, since it preserves the q-residue partition counts. The partial ternary Fourier-digit lemma of the scalar-inclusive manuscript converts this to exact trace invariance. In particular L(p+q)=L(p) at frequencies with the indicated singleton or two-coordinate masks. Symmetrically L(p+q)=L(q). If p is absent and q present, these axis traces are eta+xi and theta+eta, respectively, impossible. This proves Theorem D for arbitrary first shapes.

More generally if the partition modulo q refines that modulo p, the p-unit trace is exactly invariant under q-coordinate changes. Under common sheet support and present q, this implies exact state invariance on the p-unit slab: the min and top grades change by at most one. Two distinct possible states with those bounds either have a common label (so equal traces would equate distinct other labels), or are both scalar at distinct grades (also different traces). The only apparent disjoint mixed/scalar pair C_i,M_(i+1) has top-grade difference two and is forbidden. Therefore any present coordinate dominated by p can be stripped from a p-containing first mask without changing its state. This gives another necessary restriction on first masks meeting an absent prime.

## Verification and scope

[AbsentAxis8.lean](../sims/AbsentAxis8.lean), exact Git blob e98688d3e4bc0869ee0b01efa567b939c59de7c1, was checked locally using Lean 4.36.0-rc2 with warningAsError=true. Five named declarations PASS using only propext, Quot.sound and/or Classical.choice. They check the separated first-pair implications, the two-step prefix and top-cut arithmetic, and the incompatible binary-fiber valencies. The group-character, graph, Fourier, support propagation and transport bridges are handwritten analytic proofs.

These results do not settle the remaining one-absent-axis common-support case where p divides theta-xi and not theta-eta. Multiple absent axes can also disconnect the intersection graph through absent-axis intersections; pure first lines remain outside the common-support transport. The permutation symmetry reduction and axis-type residue separation hold without common support, in the stated scopes. Independent review and external novelty checking remain open; no unrestricted original-conjecture claim.
