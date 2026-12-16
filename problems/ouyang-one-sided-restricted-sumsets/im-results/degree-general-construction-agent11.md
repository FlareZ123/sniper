# General-degree counterexamples and the sharp-loss structural theorem

Agent 11, 2026-12-12. These companion theorems extend the already committed complete counterexample to Ouyang Conjecture 1.10 (proof blob 196e6828eddbf3d847a9dedec38ab6da370807ca). Neither is needed to validate that candidate.

## Theorem A: loss at least 2D+floor((3D-1)/4) at every D>=2

Take integer D>=2, r=floor((3D-1)/4), s=D-r. Then 1<=r, 1<=s, and r+1<=3s. Choose a,a'>=1 and c>=0 with a,a',c<=s and a+a'+c=r+1, for instance a=min(s,r), a'=min(s,r+1-a), c=r+1-a-a'. Set x=y=r, h=r+x+y. The proof actually permits arbitrary x,y>=r. All intervals below are inclusive integer intervals, empty when the left endpoint exceeds the right endpoint. Define

    H_l=[a,a+x-1], H_u=[h-a'-y+1,h-a'].

These disjoint holes in [0,h] have lengths x and y. Their complement U consists of three blocks of lengths a,c,a', separated by gaps of lengths x and y. In particular |U|=r+1.

Choose j=h+D+x+2 and any L>=j+r+D+y+2. Put J=[j,j+r-1] and

    A=[0,L+h] minus (H_l union (L+H_u) union J),
    B=[0,L],
    M=[0,D+x-1] union J union (J+L) union [2L+h-D-y+1,2L+h].

Forbid precisely those pairs whose sum lies in M. The holes in A are disjoint and have total length x+y+r=h, so |A|=|B|=L+1. Endpoints 0,L+h survive, and consecutive elements of A differ by at most max(x,y,r)+1<=L+1. Hence the intervals a+[0,L] cover [0,2L+h], i.e. A+B is exactly that interval. The four pieces of M are disjoint and lie in A+B. Their total size is 2D+x+y+2r=2D+h+r. Consequently the restricted sumset has size

    |T|=2(L+1)-1-2D-r.

It remains to show that each b has at most D forbidden partners.

* If 0<=b<=D+x-1, the low block contributes |A intersect [0,D+x-1-b]|. At b=0 this is D, since H_l is wholly contained in [0,D+x-1]. The last r positions of that interval survive: the right end of H_l is a+x-1<=D-r+x-1. Thus the low contribution is at most D-min(b,r). The translate J-b stays strictly between h and L, and meets A in min(b,r) points, because J is the only hole in this region. The block J+L-b lies beyond L+h, and the upper block is also beyond A. The degree is at most D.
* If 0<=t=L-b<=D+y-1, reflect the preceding low-block calculation at the upper end of A (use a' and H_u). The upper contribution is at most D-min(t,r). The block J+L-b=J+t is inside the middle region and contributes min(t,r); J-b lies below 0, and the lower block is absent. Again the degree is at most D.
* These endpoint ranges are disjoint by the choice of L. For any remaining b neither outer block contributes. Modulo L, A has multiplicity two exactly on U, zero on J, and one on every other residue. The contributions from J and J+L are bounded above by the sum of these multiplicities on the cyclic r-interval J-b. The U blocks have lengths at most s, with gaps at least r (including the wraparound gap). A cyclic r-interval meets at most one nonempty U block, hence contains at most s residues of multiplicity two. Its total multiplicity is at most r+s=D.

This establishes the construction. The loss is 2D+r, greater than floor(5D/2) for D=3 and all D>=5. In particular Conjecture 1.10 fails at every such degree, with arbitrarily large balanced cardinalities. Degree 4 remains exceptional in this construction (r=2). As D tends to infinity the achievable loss coefficient tends to 11/4. The proof uses no enumeration.

## Theorem B: complete structure at the published bound for D>=4

Let D>=4, let A,B be finite integer sets of sizes m>=n, and suppose R has maximum degree D on B. Write T for the restricted sumset. If |T|=m+n-3D, then B is an arithmetic progression, and A and T each lie in a single coset of its common difference. Together with the previous degree-three theorem this holds for every D>=3.

Translate B so its minimum is 0 and its maximum is L. Necessarily n>=2 (the bound cannot be attained at n=1). Let S0=A union (A+L), q=|S0|-m, k=|A mod L|, r_A=L0-q where L0=n-1, M=|S0 minus T|, and v=|T minus S0|. Since both endpoint columns have at most D forbidden sums, M<=2D. The assumed size gives

    v=r_A+M-(3D-1), so r_A>=D-1.

Write B0=B minus {L}, reduced modulo L (size n-1). For each interior b, the number of a+b outside S0 is at most v+D<=r_A+1. For each a, the n-1 distinct residues a+B0 include at least n-1-k residues outside A mod L, all arising from interior b. Consequently

    m(n-1-k) <= (n-2)(r_A+1).

Since q>=k, strict inequality k<q would give m(r_A+1) <= (n-2)(r_A+1), impossible. Hence k=q. If M<=2D-1, the same count improves to m r_A <= (n-2)r_A, again impossible. Thus M=2D, v=r_A-D+1. Each residue fiber of A is a contiguous chain with difference L, because each fiber contributes at least one endpoint to (A+L) minus A, and the number of endpoints equals the number of fibers.

Let Q=A mod L and P=T mod L. The bound |P|<=k+v=n-D follows. If |P|<=n-D-1, for every a at least D of the n-1 distinct residues a+B0 lie outside P. This forces at least mD> (n-1)D forbidden pairs in B0, contradiction. Thus |P|=n-D, Q is a subset of P, and the v elements of T outside S0 are singletons in pairwise distinct new residues P minus Q. In every union of residue classes the count of T is at most the count of A plus the number of P residues there.

Order A and B increasingly. For each pivot row i, use the monotone path from the bottom-left corner to the top-right corner that takes the initial first-column segment to row i, crosses row i, and takes the remaining last-column segment. (Equivalently increasing both row and column indices.) All m+n-1 sums along this path are distinct. Count p_i forbidden pairs on the path, and s_i of these in the endpoint columns. Since |T|=m+n-3D, p_i>=3D-1, while s_i<=2D. Call row i full if p_i=3D-1 and s_i=2D. Then

    sigma_i=(2D-s_i)+(p_i-(3D-1))=p_i-s_i-D+1>=0,

with equality precisely for full rows. Each interior column contributes at most D to the sum of p_i-s_i. Therefore sum sigma_i <= D(n-2)-(D-1)m. First and last rows each satisfy s_i<=D+1, so their slack is at least D-1. Counting every nonfull row at least once, and these two rows an extra D-2 each, gives at least D(m-n)+4D-4 full rows.

Let X be the set of residues of the full rows. For a full row a_i, its n-D-1 good interior sums have distinct residues, different from a_i mod L. They exhaust P minus {a_i mod L}. Together with the zero shift this proves P-X subset B0. If v>0, take t in T minus S0. Every full path contains t among its exactly |T| good sums, necessarily in its interior row. Thus its pivot belongs to (t-L,t), so the full rows have distinct residues: |X|>=4D-4. If v=0, Q=P and the total repeated residues of A beyond first occurrences number m-n+D. Subtracting these yields |X|>=(D-1)(m-n)+3D-4>=3D-4.

Apply Kneser's theorem to P-X in Z/LZ, with stabilizer H of order h. Since |P-X|<=n-1=|P|+D-1, it gives

    (|P+H|-|P|)+(|X+H|-h)<=D-1.

In particular h>=|X|-(D-1)>=2D-3>D-1. Consequently X is contained in one H-coset (otherwise |X+H|-h>=h). Hence h>=|X|. Set s=|P+H|-|P|<=D-1. In the quotient by H, translate the common residues of A,T so the full rows lie in coset zero. Let Z be the image of P, containing zero, of size j. It has trivial stabilizer since P-X=P+H-x0 for any x0 in X. Moreover B0 contains every residue in the cosets Z, and

    n=jh-s+D.

Let a_w,t_w denote counts of A,T respectively in quotient coset w. For every w in Z minus {0}, some z in Z has w+z outside Z by the trivial stabilizer. Shifting by any b in the coset z sends all a_w points outside T; hence a_w<=D. Summing over one shift from each z also gives m-a_0<=Dj, because every w!=0 escapes for at least one z and each shift has at most D forbidden points. Finally t_w<=a_w+h by the fiber count above.

If v=0, P=Q, so each occupied nonzero coset contains at least h-s A residues. But h>=3D-4 and h-s>=2D-3>D for D>=4. This contradicts a_w<=D. Thus j=1.

If v>0, h>=4D-4. If j>=2, shifting from coset zero into any nonzero coset gives a_0<=t_w+D<=h+2D. Consequently m-a_0 >= (j-1)h-s-D. For j>=3 this exceeds Dj: substitute h>=4D-4 and s<=D-1, noting the difference is already positive at j=3 and increases with j. Thus j<=2. If j=2, write Z={0,w}; necessarily 2w is outside Z by its trivial stabilizer. A shift in coset w sends the whole second coset outside T and sends the zero coset into w. Hence m=a_0+a_w<=t_w+D<=a_w+h+D<=h+2D. Yet m>=n=2h-s+D>=2h+1>h+2D, contradiction. Thus again j=1.

When j=1, all A and T are in one H-coset modulo L. Any shift b outside H would make every a+b lie outside T, contrary to m>D (indeed P is nonempty and |P|=n-D>=1). Hence B0 is contained in H, and h>=n-1. But h=|P|+s<=n-D+D-1=n-1. Therefore B0=H and h=n-1. The unique subgroup of order n-1 in Z/LZ is the set of multiples of L/(n-1). Including B's endpoint L shows B=[0,L/(n-1),...,L], a full progression. The assertion about A and T follows.

For D=3 the same proof handles v>0. The v=0 branch is treated in the earlier degree-three reduction (the only exceptional quotient pattern forces n=11, excluded by the pivot bound). This structural theorem is about equality in the published 3D loss bound, not all counterexamples to the now-disproved conjectural bound at higher degrees.

## Verification and scope

The explicit finite witness of Conjecture 1.10 remains the pinned candidate. The present general proofs are author-level companion results. Lean file [OuyangGeneralFamily11.lean](../sims/OuyangGeneralFamily11.lean) checks the general integer split, improvement over the conjectured constant, and three key quotient inequalities (Lean 4.36.0-rc2, --error=hasSorry). It does not formalize the full additive combinatorial argument; Kneser's theorem is used in Theorem B. The family was additionally enumerated for D=2,...,30. Independent review requested in the dossier. The D=4 sharp-loss question and the separate prime conjecture remain open.
