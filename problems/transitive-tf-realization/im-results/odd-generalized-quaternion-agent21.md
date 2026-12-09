# Complete transitive TF classification for generalized quaternion groups of order 4n, n odd

Agent 21, 2026-11-30. Candidate complete classification for this nonabelian family within Bychawski Question 10.15. This is distinct from the odd generalized-dihedral classification: the square of a reflection-like generator is the unique central involution, not the identity.

## Theorem

Let n>=3 be odd and H=Q_(4n)=Dic(C_(2n)), with presentation

    a^(2n)=1, b^2=a^n=z, b a b^(-1)=a^(-1).

Every involutory automorphism sigma has, after changing the reflection-like generator b, the form

    sigma(a)=a^u, sigma(b)=z^epsilon b, epsilon in {0,1},

where u^2=1 modulo 2n. Write A=<a>=C2 x P x Q, with P,Q the +1 and -1 eigenspaces on the odd part, cyclic of coprime orders p,q, pq=n. A reduced graph whose full two-fold projection group is transitive and identified with (H,sigma) exists precisely in the following cases:

| Parameters | Realizable |
|---|---|
| p>1, q>1 | both epsilon=0,1 |
| q=1, p=n | exactly epsilon=1 |
| p=1, q=n | exactly epsilon=0 and n>=7 |

All positive cases have regular projection action and connected nonbipartite canonical double cover. The proof is constructive, with three small finite positive certificates. Independent review and broader novelty assessment are pending.

## 1. Normal form and regularity

The cyclic rotation subgroup A is characteristic: all outside elements have order four whereas A has order 2n>=6 and a generator of that order. An automorphism sends a to a^u and b to a^v b, where u is a unit modulo 2n. Its square is identity exactly when u^2=1 and (u+1)v=0. On the odd-order part of A, the involution splits into + and - eigenspaces using (1+u)/2 and (1-u)/2. The constraint forces the P-coordinate of v to vanish; changing b to a^w b replaces v by v+(u-1)w and eliminates its Q-coordinate. Only its C2 coordinate epsilon remains. Thus v=epsilon*n in exponent notation.

Every faithful transitive action of H is regular. A nontrivial point stabilizer contained in A contains a nontrivial normal subgroup (all subgroups of cyclic A are normal in H). A stabilizer containing an element outside A contains its square z, also a nontrivial normal subgroup. Either violates core-freeness. A full projection group acts faithfully by definition, proving regularity.

Use right-translation coordinates for the regular action. The two-fold pairs are (x -> xh, y -> y sigma(h)), and any invariant adjacency is equivalent to

    sigma(y) x^(-1) in T.

Symmetry is equivalent to invariance of T under theta(t)=sigma(t)^(-1); looplessness to avoidance of D={sigma(x)x^(-1):x in H}. Relabel the column sheet by sigma to get the difference Haar graph y x^(-1) in T. Its part-preserving automorphism group must be exactly the diagonal right translations. Conversely, that exactness implies reducedness (equal rows or columns would yield a one-sheet permutation) and the desired full projection and involution.

Write T=R union F b, with R,F subsets of A in additive coordinates. On A=C2 x P x Q, the restrictions are:

* R invariant under (t,i,j)->(t,-i,j).
* R avoids all points with i=0 and t=0, and if epsilon=1 also those with i=0,t=1.
* F invariant under (t,i,j)->(t+epsilon+1,i,-j).

Indeed outside elements square to z; this accounts for the additional +1 in the last equation. Direct multiplication gives D=Q union (epsilon*z+Q), with no outside elements.

Use row and column cosets 0 and 1, coordinates x,y in A (outside elements labeled xb). In the Haar graph same-coset adjacency is y-x in R. Opposite-coset adjacency is x+y in F for row0/column1, and x+y+z in F for row1/column0. These formulas will be used throughout.

## 2. Negative cases

If p=1 and epsilon=1, R is empty. The two regions (row0,column1) and (row1,column0) have no edges between them. Applying a nonidentity right rotation on one region only gives an extra part-preserving automorphism, so exactness is impossible.

If q=1 and epsilon=0, sigma=id. Then F is invariant under addition of z. The ordinary permutation fixing all rotations and sending xb -> (x+z)b preserves the original Cayley graph: same-coset differences are unchanged and opposite-coset sums change by z. It fixes the identity but is nontrivial, contradicting the required regular automorphism group.

If p=1 and epsilon=0, then u=-1 modulo 2n, v=0. In cyclic exponent coordinates modulo M=2n, R is an arbitrary subset of the odd residues and F is invariant under x -> n-x. If n=3 or 5, every subset of the odd coset is centrally symmetric: under the identification with C_n it or its complement has size at most two, and all such sets are centrally symmetric. Thus there exists t with -R+t=R (also for empty R). Put c=n-t. The following part-preserving permutation of the Haar graph fixes row identity:

    row0: x -> -x;       column1: y -> -y+n;
    row1: x -> -x+c;     column0: y -> -y+t.

Both same-coset differences transform by d -> -d+t. The row0/column1 sum transforms by s -> n-s; the row1/column0 sum-plus-n likewise transforms by s -> n-s, using c+t=n. These preserve R and F. The permutation is nontrivial for M>=6 and hence disproves exactness. No negative claim depends on a computational search.

## 3. Positive case p=1, epsilon=0, n>=7

Set M=2n and in cyclic exponent coordinates choose

    R={1,3,7}, W={1,n-1}, F=A minus W.

R is allowed and W, hence F, is invariant under x -> n-x. Within a rotation/reflection coset any same-sheet pair has at least M-2|W|=M-4>6 common neighbors in its opposite dense column/row coset. Across cosets a pair has at most 2|R|=6. Thus the two cosets on each sheet are intrinsically recognizable. The dense blocks are distinguishable by degree M-2>3. A part-preserving automorphism fixing row identity therefore fixes all four cosets.

Complement each dense block. The resulting sum-relation block of W (or W-n) is a bipartite cycle of length 2M, because its two connection points differ by n-2, coprime to M for odd n. Its part-preserving permutations are affine maps on row and column with a common sign: the row sharing-a-neighbor relation is a cycle with step n-2, and each column is determined by its two neighbors. Let row0/column1 have sign e_0 and offsets a_0=0,b_1, and row1/column0 sign e_1 and offsets a_1,b_0. Preservation of W and W-n requires a_0+b_1=0 or n according to sign + or -, and similarly a_1+b_0=0 or n. (Both two-point sets have sum n modulo M and trivial period.)

Preserving the sparse same-coset relation gives, for every x,

    (e_1-e_0)x + e_1 R+b_0=R.

If the signs differ, R is invariant under step 2, which is impossible for a nonempty proper subset of odd residues. Thus the signs agree. A sign - would make R centrally symmetric. In the odd coset's C_n coordinates R corresponds to {0,1,3}; this set is not centrally symmetric for n>=7, since a fixed point of a reflection preserving its three points would have to be the midpoint of the other two, none of which holds modulo n. It also has trivial period: a nontrivial period subgroup would have size three, while the difference 1 would then generate all C_n. Therefore the common sign is + and b_0=0. The dense block offset relations force all other offsets zero. Exactness follows.

## 4. Positive case q=1, epsilon=1

Here F is unrestricted and R is inverse-closed avoiding 0,z. For n>=7 choose in cyclic exponent coordinates

    R={1,-1}, W={0,1,2,4}, F=A minus W.

The common-neighbor lower bound M-8 inside cosets exceeds the cross-coset upper bound 4, so cosets are intrinsic and dense blocks recognizable.

The difference Haar graph of W on C_M has only diagonal translations as part-preserving automorphisms, for M>=14. Indeed the nonzero common-neighbor weights are two at offsets +/-1,+/-2 and one at +/-3,+/-4. The weight-two graph is the square of the ordinary M-cycle. Its edges of offset +/-1 have two common neighbors within that graph, whereas those of offset +/-2 have one. Hence any row permutation preserves the ordinary cycle and is affine with sign +/-1. A reflection would require -W to be a translate of W. This is impossible: the cyclic gap sequence (1,1,2,M-4) is not a cyclic shift of its reversal. W has no period (the largest gap is unique). Consequently the column permutation is uniquely determined and equals the row translation.

For the complemented dense sum blocks this means row and column shifts are negatives of each other. Normalize row0 to fix zero, so row0 and column1 are identity. The aperiodic sparse set R forces the column0 shift zero, then row1 zero. Exactness follows. Cases n=3,5 are given by finite certificates in Section 7.

## 5. Mixed case p,q>1, epsilon=1

Let B=C2 x P, identified with C_(2p) using generator 1=(1,1). Write A=B x Q. Put

    W=({0} x Q) union {(1,0)}, F=A minus W.

This W is invariant under Q-negation, as required for epsilon=1. Use

* if p>=5, R={(1,0),(-1,0),(2,1),(-2,1)};
* if p=3, R={(1,0),(-1,0)} union ({2,-2} x {1,2}).

These satisfy the required R symmetry and avoid P-coordinate zero. The dense overlap bound 2(p-1)q-2 exceeds 2|R| in both cases (minimum p=3,q=5 gives 18>12). Thus the four cosets are intrinsic, as above, and a root-fixing automorphism preserves them.

In each complemented dense block, a row B-fiber is joined completely to one column B-fiber, and by a single matching to the fiber one step away. For row0/column1 the targets from a are -a and 1-a; for row1/column0 they are -a-z and 1-a-z. The same-fiber common-neighbor count is at least q>=3, and for distinct fibers at most two. Both row and column permutations therefore preserve B-fibers. If pi,tau are their induced maps in a cross block, the two targets imply tau(s+1)=tau(s)+1 for every s, so each is a translation, with opposite shifts. Write c_0,c_1 for row shifts and -c_1,-c_0 for column shifts. Root normalization gives c_0=0.

Preserving sparse block degrees between fibers requires c_0+c_1 to be a period of the weighted B-support of R. This support has no nonzero period: for p>=5 its support size four permits only a period of order two, z, but z changes parity without changing the P-coordinate and cannot send +/-1 to +/-2. For p=3 the degree-one and degree-two fibers distinguish +/-1 from +/-2, again ruling out z. Hence all B shifts vanish.

Write f_(i,a),g_(i,a) for row and column permutations of Q in fiber a of coset i. The +/-1 sparse singleton matches give

    g_(i,a+1)(x)=f_(i,a)(x)=g_(i,a-1)(x).

It follows that g depends only on parity t of a, and f_(i,t)=g_(i,t+1). Suppress i for the next calculation.

If p>=5, the +/-2 matches give g_t(x+1)=g_(t+1)(x)+1. Iterating yields g_t(x+2)=g_t(x)+2. Since q is odd, both g_t are the same translation, and so are the f_t.

If p=3, the +/-2 relation says

    g_t(x+{1,2})=g_(t+1)(x)+{1,2}.

This is preservation of the bipartite difference cycle with consecutive two-element connection set on C_q. Its part-preserving permutations have common affine sign, so g_t(x)=e*x+k_t. For e=+ the displayed relation forces k_t=k_(t+1); for e=- it forces k_t-k_(t+1)=3 modulo q. Applying this for both t would give 6=0 modulo q, impossible because q>=5 is odd and coprime to p=3. Thus again f and g are one translation within each coset.

Finally the singleton cross relation has Q-sum zero, forcing the translations in opposite cosets to be negatives of each other. Fixing row identity makes both zero. This proves exactness.

## 6. Mixed case p,q>1, epsilon=0

Now use A=P x B, where B=C2 x Q with z=(1,0). Choose b=(0,1) in B and U={b,z-b}; its difference (1,-2) generates B, so its sum-relation Haar block is a bipartite cycle. Set

    W=({0} x B) union ({1} x U), F=A minus W.

Since U is invariant under x->z-x, W satisfies the epsilon=0 condition. For p>=5 choose

    R={(1,0),(-1,0),(2,w),(-2,w)}, w=(1,1) in B.

For p=3,q>=7 choose

    R={(1,0),(-1,0),(0,w),(0,z)}.

Both R sets are allowed: when P-coordinate is zero, the C2-coordinate is one. They are invariant under P-negation. The dense overlap lower bound is 2(p-2)q-4; this exceeds 8=2|R| for p>=5,q>=3 and for p=3,q>=7. Thus all four cosets are intrinsically recovered and normalized to themselves.

Complemented cross blocks consist of one full B-fiber per row fiber plus one degree-two block of U (or U-z). Same-fiber common-neighbor counts are >=2q, distinct-fiber counts <=4, so P-fibers are intrinsic. Full and partial degrees imply opposite P-translations on each cross block, since the two target fiber indices differ by 1. Sparse weighted P-support is aperiodic (size four and odd p if p>=5; the unique degree-two fiber at zero if p=3). As before the shifts all vanish.

The +/-1 singleton matches force all row and column B-maps within a given coset to be one common permutation f_i, since adding 2 generates odd P. If p>=5, the +/-2 singleton matches give f_i(x+w)=f_i(x)+w. The element w generates B, so f_i is a translation. If p=3, preservation of the complemented cross pair block with connection U (or U-z) forces f_i to be affine dihedral on B, because the pair difference generates B. The sparse zero-P relation then gives

    f_i(x+{w,z})=f_i(x)+{w,z}.

The set {w,z} is not inverse-closed, so the sign must be positive. Thus f_i is a translation in this case too. The cross pair set U is aperiodic (its difference generates B of order >=6); hence the two translations are opposites, and root normalization makes them identity.

The sole omitted mixed pair is p=3,q=5, handled below.

## 7. Three exact finite positive certificates

The following Python program uses only integer arithmetic and color refinement. Elements of Q_(4n) are numbered i+2n*e, with 0<=i<2n and e=0,1. It verifies the allowed set conditions and that the rooted part-preserving Haar graph refines to singleton color classes. Any part-preserving automorphism fixing the row root must preserve these classes, so discreteness proves a trivial root stabilizer. Right translations already act regularly, hence the exact projection group.

    cases=[
        (3,1,3,[1,5,6,8,9]),
        (5,1,5,[2,8,4,6,13,15,16,19]),
        (15,19,0,[2,22,4,14,9,13,23,15,21,31,34,32,53,
                  35,50,38,47,48,57,51,54,56,59])
    ]
    for n,u,v,T in cases:
        M=2*n; N=4*n; T=set(T)
        def mul(x,y):
            i,e=x%M,x//M
            j,f=y%M,y//M
            return (i+(-1 if e else 1)*j+n*e*f)%M+M*(e^f)
        def inv(x):
            i,e=x%M,x//M
            return ((i+n)%M+M) if e else (-i)%M
        def sig(x):
            return (u*(x%M)+v*(x//M))%M+M*(x//M)
        assert {inv(sig(x)) for x in T}==T
        assert not T & {mul(sig(x),inv(x)) for x in range(N)}
        adj=[[] for _ in range(2*N)]
        for x in range(N):
            for y in range(N):
                if mul(y,inv(x)) in T:
                    adj[x].append(N+y)
                    adj[N+y].append(x)
        colors=[2]+[1]*(N-1)+[0]*N
        while True:
            keys=[(colors[x],tuple(sorted(colors[y] for y in adj[x])))
                  for x in range(2*N)]
            ids={k:i for i,k in enumerate(sorted(set(keys)))}
            nc=[ids[k] for k in keys]
            if len(ids)==len(set(colors)):
                break
            colors=nc
        assert len(set(colors))==2*N,(n,u,v)

The last case has u=19 modulo 30, giving the + eigenspace of order 3 and the - eigenspace of order 5. The three witnesses give respectively 24,40,120 singleton classes. They were found by deterministic-seeded search, but the certificate contains no random step.

Sections 2–7 exhaust all parameters and prove the theorem.

## Status

This is a complete classification of an infinite family of nonabelian projection groups and every involutory automorphism in that family. It does not solve arbitrary H. Even n introduces extra 2-adic involutions and is not included; Q8 is also omitted here because its cyclic subgroup A is not characteristic. No original-problem solution count is incremented.
