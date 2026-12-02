# Entropy lower bound and compressed magnitude constructions for cluster sum indices

Unleased research handoff, 2026-12-02. Separate asymptotic frontier of [Desai–Wang, Problem 4.2](https://arxiv.org/html/2410.16494v2#S4), not the active three-clique exact census. The source v2 HTML, dated July 28, 2025, directly states the exact nK_t problem for t>=5. Builds on [the Director's balanced-sign upper construction and median-triangle lower bound](balanced-sign-director-20261202.md). No persistent-identity review, original count increment, or claim of established external novelty. Source checked and repository search found no matching entropy or compressed-design argument; broader priority remains pending.

## 1. New general lower exponent: 4/11

**Theorem.** For every integer t>=5 and positive integer n, S(n K_t)^11 >= n^4.

**Proof.** Fix any injective integer labeling and let J be a uniform random component, X_i its label in position i (use any fixed ordering of each component), Y_ij=X_i+X_j, D_ij=X_i-X_j, h=H(J)=log n, and L=log s where s is the number of distinct edge sums. Each X_i determines J, and every variable is a deterministic function of J.

Use positions 1,...,5. In what follows each named entropy is averaged arithmetically over all 120 permutations of those positions, keeping the distribution of J fixed. Write e for the mean H(Y12), d for the mean H(D12), m for the mean H(Y12,Y13), q4 for the mean joint entropy of the four crossing sums of K_{2,2} on sides {1,4}|{2,3}, and q5 for that of the six crossing sums of K_{3,2} on sides {1,4,5}|{2,3}. Then e<=L, m<=2e, and e+d>=h because Y_ij,D_ij jointly recover X_i and hence J.

If Z is determined by each of U,V, then H(U)+H(V)>=H(U,V)+H(Z), by conditional subadditivity given Z. Apply this inequality in three ways:

1. U=(Y12,Y13), V=(Y42,Y43), Z=D23. The union is K_{2,2}, so 2m>=q4+d.
2. U=the four crossing sums of that K_{2,2}, V=(Y52,Y53), Z=D23. The union is K_{3,2}, so q4+m>=q5+d.
3. U=the six crossing sums of that K_{3,2}, V=(Y14,Y15), Z=D45. This difference is recovered from Y42-Y52 and from Y14-Y15. The union contains triangle 1,4,2, whose three sums recover X_1 and J. Thus q5+m>=h+d.

Adding gives 4m>=h+3d. Consequently 8e>=h+3(h-e), or 11e>=4h. Since e<=L, exponentiation completes the proof. QED.

The bound is unconditional, applies to arbitrary injective integer labelings, and improves the prior 1/3 lower exponent to 4/11. It even bounds log n by 11/4 times the average entropy of the ten sums of any five positions, rather than merely their common palette-size bound.

### 1.1. Auxiliary conditional bound (weaker exponent 9/25, retained for its unsymmetrized refinement)

**Theorem.** For every n>=1 and t>=5,

    n^9 <= S(n K_t)^25.

This auxiliary argument gives the weaker 9/25 exponent, but supplies the conditional-entropy refinement below. This is an unrestricted labeling theorem and does not assume any digit model, additive structure of the palette, or bound on label magnitudes. The earlier finite median-triangle bound remains useful and may be combined with this bound by taking their maximum.

**Proof.** Fix an injective integer labeling of n K_t with s distinct edge sums. Choose a uniformly random component J and fix any ordering of the t vertices in each component. Let X_i be the label of its i-th vertex, Y_ij=X_i+X_j, and D_ij=X_i-X_j. Set h=log n and L=log s. Use finite Shannon entropy with any common logarithm base. Every X_i determines J, since labels are globally distinct. Every variable here is a function of J. Hence H(X_i)=h, all joint entropies are at most h, and H(Y_ij)<=L. Furthermore (D_ij,Y_ij) determines X_i, so

    H(D_ij) >= h-L.                                      (1)

Let A=Y_12, B=Y_13, C=Y_23. Their joint entropy is h: their three sums determine X_1=(A+B-C)/2 and therefore J. In particular delta=3L-h>=0.

Take D=D_45. We show that the conditional entropy of D given any two of A,B,C is at most 2 delta. For A,B, their difference is U=X_2-X_3. Put p=Y_24, q=Y_34, r=Y_25, v=Y_35. Then p-q=r-v=U and p-r=D. Thus H(p|U)=H(p,q|U)=H(p,q)-H(U)<=2L-H(U)<=delta, using (1); likewise H(r|U)<=delta. Since (A,B) determines U, conditioning reduces entropy and

    H(D|A,B) <= H(p,r|A,B) <= H(p|U)+H(r|U) <= 2 delta.

The same argument for the other two pairs uses the corresponding difference of two of X_1,X_2,X_3 and the four crossing edges to 4,5. Thus the sum of the three pair-conditional entropies of D is at most 6 delta.

For finite random variables A,B,C, conditional Shearer's inequality is
H(AB|D)+H(AC|D)+H(BC|D)>=2H(ABC|D). This follows by submodularity H(AB|D)+H(AC|D)>=H(A|D)+H(ABC|D), then conditional subadditivity H(A|D)+H(BC|D)>=H(ABC|D). Because D is a function of J and ABC determines J, H(ABC|D)=h-H(D). Apply the chain rule:

    sum_{P=AB,AC,BC} H(D|P)
      = 3H(D) + sum_P H(P|D) - sum_P H(P)
      >= 3H(D)+2(h-H(D))-6L
      = H(D)-2 delta.

Consequently H(D)<=8 delta. By (1), h-L<=H(D), so
h-L<=8(3L-h), or 9h<=25L. Exponentiation and minimization over labelings give the theorem. QED.

The proof uses only chain rules, conditioning, subadditivity and injectivity. There is no numerical or asymptotic step. It also works for arbitrary real labels, or labels in an abelian group in which multiplication by 2 is injective. For a useful local strengthening before replacing all edge entropies by L, the proof yields

    H(D_45) + 2h
      <= H(A,B)+H(A,C)+H(B,C)
         + sum_{1<=i<j<=3} [H(Y_i4,Y_j4)+H(Y_i5,Y_j5)-2H(D_ij)].

This retains pair-entropy deficits and may be useful for tighter Shannon-type inequalities. The exact unrestricted exponent remains unresolved; no claim that 4/11 is optimal.

## 2. Variable-magnitude upper bound with polynomial-in-t asymptotic constant

Write T=2k=2 ceil(t/2), alpha=(k-1)/(2k-1), and suppose b_1,...,b_T in {0,1}^d are distinct binary rows with exactly r=alpha*d agreements per pair. For every integer M>=1,

    S(n K_t) <= binom(t,2) M^r     whenever n<=M^d.        (2)

For a fixed balanced row design this gives

    limsup_{n -> infinity} S(n K_t)/n^alpha <= binom(t,2).

This is a polynomial-in-t constant, unlike the large factorial constants of the all-support signed-digit construction with d=binom(T-1,k). In particular the t=5,6 constants are <=10,15 respectively, compared with about 33.42,35.94 even after the earlier optimal 204/170 ten-bit packing improvement. The asymptotic upper exponent is unchanged.

**Proof.** Fix B=4M+1. For each vector a in {1,...,M}^d and row v<=t use the integer label

    x_v(a) = sum_{j=0}^{d-1} (2 b_vj - 1) a_j B^j.

Every signed digit vector is unique as an integer: if two differ, the largest nonzero difference dominates the sum of all smaller differences (digit differences have magnitude at most 2M, or 4M for edge sums). Equality of vertex labels would imply equal positive magnitudes coordinatewise and the same sign row. Thus all t M^d vertex labels are distinct. For each fixed edge type (u,v), the pair sum has nonzero digits only at the r agreement coordinates, each with a fixed sign and M possible magnitudes. Hence at most M^r sums per edge type across all components, giving (2). Restrict to any n components; choose M=ceil(n^(1/d)). For fixed d, M/n^(1/d)->1. QED.

This is different from independently varying the *support*: all components use the same positions, while positive magnitudes vary, so each edge type has its own fixed support and sign. It also works with the Director's original rows.

## 3. Polynomial-length optimal-ratio binary designs for every t

There is a balanced equidistant T-row design with

    p=ceil(log_2 k), Q=2^p, d=(T-1)Q <= T(T-1),
    r=(T-2)Q/2.

This replaces the exponentially many balanced-cut columns by a quadratic number, retaining the exact exponent alpha and (2). Moreover a coordinate projection on 1+p=ceil(log_2 T) bits separates all T rows, so the Director's syndrome packing construction can use these shorter designs too.

**Construction and proof.** On vertices {infinity} union Z/(T-1), for each i modulo T-1 take the perfect matching

    {infinity,i}, {i+j,i-j} (j=1,...,k-1).

These matchings partition the edges of K_T: the unique matching of a finite pair has center half their sum modulo odd T-1. In each matching assign distinct a_e in F_2^p to its k edges and fix endpoint orientations. For z in F_2^p take the column assigning a_e dot z to the first endpoint and 1+a_e dot z to the second. Every column has k ones. Two rows are opposite in all Q columns of their own matching; for each other matching their bits differ on exactly Q/2 columns since the difference of the two assigned a_e is nonzero. Their distance is Q+(T-2)Q/2=TQ/2 and their agreement count r=(T-2)Q/2. For the separating projection, in any one matching take columns z=0 and the p standard basis vectors. These evaluate the affine Boolean function indexed by the matching-edge vector and endpoint orientation; all T such affine functions differ. QED.

With any separating q-bit linear projection H, let K=ker H. For each d-support I in m positions use translated row sets b_v+z for z in K. The sign labels are disjoint by applying H. Thus, exactly as in the earlier support construction,

    S(n K_t) <= 2^r binom(m,r) if n<=2^(d-q) binom(m,d), m>=d.

The quadratic-length construction has q=1+p. It can also be used with variable magnitudes without the sign packing; the sharp asymptotic constant (2) uses a single fixed row template.

## 4. Optimal lengths for odd-prime-power T-1

If q=T-1 is an odd prime power, there are binary rows attaining the optimal possible length for exact agreement ratio:

    d=q,    r=(q-1)/2     if q=3 mod 4;
    d=2q,   r=q-1         if q=1 mod 4.

This is the classical quadratic-character difference-family construction, applied here to the cluster palette model. In particular t=7,8 use d=7 instead of 35; t=9,10 use d=18 instead of 126; t=11,12 use d=11 instead of 462. Together with (2) these give explicit finite upper bounds for every M, e.g. S(n K_9)<=36 M^8 and S(n K_10)<=45 M^8 for n<=M^18.

**Proof.** Let R,N be the nonzero squares and nonsquares in F_q, and chi the quadratic character with chi(0)=0. For a!=0,

    sum_x chi(x) chi(x+a) = -1.

Indeed for x!= -a the map x -> x/(x+a) is a bijection onto F_q excluding 1; the character of x(x+a) equals that of this quotient. The omitted x=-a contributes zero. Expanding indicators on the q-2 points x!=0,-a gives

    |R intersect (R-a)| = (q-3-chi(a)-chi(-a))/4,
    |N intersect (N-a)| = (q-3+chi(a)+chi(-a))/4.

Use vertices F_q union {infinity}. For q=3 mod 4, take the q columns whose ones are the complements in F_q of translates of R (infinity is always zero). Each column has (q+1)/2 ones, each finite point appears in (q+1)/2 columns, and each two finite points in (q+1)/4 columns, by chi(-1)=-1 and complementation. Thus all pairs, including infinity, differ on (q+1)/2 columns. For q=1 mod 4, use both families of complements of translates of R and N. Each finite point now appears q+1 times, and each two finite points appear (q+1)/2 times since the two difference counts add to (q-3)/2. Every pair differs on q+1 columns. This proves the claimed designs.

For optimality of d, exact r/d=(k-1)/(2k-1) in lowest terms forces d divisible by T-1. When T=2 mod 4, d=T-1 would give pairwise odd Hamming distances k, impossible for any three binary rows (distance parity is the XOR of their weight parities). The two constructions attain the resulting respective lower bounds. The argument applies even to the first T-1 rows, which suffices for odd t. QED.

An alternative explicit Z/9 construction avoids finite-field arithmetic: take the complements of the nine translates of each of {0,1,3,5} and {0,1,3,4}; their cyclic difference multiplicities add to 3 on every nonzero shift. The resulting 18 columns have eight agreements per pair, and columns 0,1,2,4 (in the displayed block/translate order, zero-indexed) separate the ten rows, giving at least 2^14 sign cliques per 18-support by the syndrome construction.

## 5. Exact seven/fifteen-clique support capacities, and Mersenne family

On d=T-1 coordinates for T=2^m>=8, the simplex subspace W has the T binary words
w_a=(a dot x)_{0!=x in F_2^m}, a in F_2^m. Every two distinct words have distance T/2. Its cosets give exactly 2^d/T disjoint T-cliques, optimal by counting. For t=T-1 we obtain the following exact capacities in the full signed cube (not claimed globally optimal in integer labelings):

    t=7:  C=18 on d=7, r=3;  t=8: C=16 on d=7, r=3;
    t=15: C=2184 on d=15, r=7; t=16: C=2048 on d=15, r=7.

Hence S(n K_t)<=2^r binom(m0,r) whenever n<=C binom(m0,d), m0>=d. For t=7,8 the constants are about 14.92 and 15.69 respectively (exact formula (2^r/r!)*(d!/C)^(r/d)). These improve the Director's all-balanced-cut support length 35 and constant about 262,722.

**Proof by direct-sum peeling.** If W_1,...,W_l are coordinate-permuted simplex subspaces with direct sum U, partition each U-coset as follows. In each W_1-coset remove all points except its representative indexed by the other subspaces; this is a (T-1)-clique. The remaining points form a translate of W_2+...+W_l. Repeat. Each U-coset yields 1+T+...+T^(l-1) disjoint cliques and leaves one point. All within-clique pairwise distances are T/2. For T=8, the identity simplex and its permutation (0,1,3,2,5,6,4) have trivial intersection and span the even-weight subspace of dimension 6. For T=16, the identity and the two permutations listed in the checker below have direct sum of dimension 12, verified by the finite explicit XOR-span certificate. Thus one obtains 18 and 2184 cliques respectively. All distances are even, so every clique lies in one parity class. The upper bound 2 floor(2^(d-1)/(T-1)) equals these capacities. QED.

**Infinite parameter family conditional only on the arithmetic of T.** Whenever T=2^m and q=T-1 is prime (a Mersenne prime), the even-weight subspace has a direct sum of (T-2)/m simplex subspaces. Consequently the exact capacity for t=T-1 is 2(2^(T-2)-1)/(T-1), with just one unused point in each parity class.

To prove this, index coordinates by F_T excluding zero. For each doubling orbit a modulo q in {1,...,q-1}, take

    W_a = { (Tr(b x^a))_{x!=0} : b in F_T }.

Since q is prime, x -> x^a permutes the nonzero field elements, so W_a is a coordinate-permuted simplex of dimension m, with all nonzero words of weight T/2. Doubling orbits have length m because 2 has order m mod q. For a linear relation among the W_a words, express the trace as sum_{j=0}^{m-1} b^(2^j) x^(a*2^j). Reduce exponents modulo q to 1,...,q-1. Distinct orbit representatives have disjoint exponents, and the resulting polynomial of degree at most q-1 vanishes on the q nonzero field elements. Every coefficient is zero, hence all b are zero. The sum is direct of dimension T-2, and all its words have even parity since T/2 is even. It is the entire even-weight subspace. Apply the peeling argument to its two cosets. This is an exact theorem for each Mersenne prime, not an assertion that infinitely many exist.

For power-of-two T there is also a variable-magnitude variant using the unpermuted simplex cosets. The agreement masks depend only on nonzero row differences a+b, so there are at most T-1 distinct masks; with every sign coset and M^d magnitude vectors this gives

    S(n K_t) <= (T-1)(2M)^r if n<=2^(d-log_2 T) M^d, t in {T-1,T}.

Its asymptotic constant is (T-1) T^alpha, useful for larger powers of two. Take the better of this, (2), and the all-support bounds.

## 6. Reproduction (Python 3 standard library)

The lower entropy and general design theorems are analytic, not dependent on testing. The following independently checks the finite designs, two explicit optimal packings, and the full 1024-component six-clique magnitude labeling for M=2. Run without optimized mode.

```python
from itertools import combinations, product

def matching_rows(T):
    k=T//2; p=(k-1).bit_length(); Q=1<<p; v=T-1
    cols=[]
    for i in range(v):
        matching=[(T-1,i)]+[((i+j)%v,(i-j)%v) for j in range(1,k)]
        for z in range(Q):
            col=[-1]*T
            for a,(u,w) in enumerate(matching):
                col[u]=(a&z).bit_count()%2; col[w]=1-col[u]
            cols.append(col)
    rows=[tuple(c[x] for c in cols) for x in range(T)]
    proj=[0]+[1<<i for i in range(p)]
    assert len({tuple(row[i] for i in proj) for row in rows})==T
    return rows

def check(rows):
    T=len(rows); d=len(rows[0]); r=d*(T-2)//(2*(T-1))
    assert all(sum(c)==T//2 for c in zip(*rows))
    assert all(sum(a==b for a,b in zip(u,v))==r
               for u,v in combinations(rows,2))
    return d,r

for T in range(6,102,2):
    check(matching_rows(T))
print('PASS: 48 even orders T=6,...,100')

cols=[]
for B in ({0,1,3,5},{0,1,3,4}):
    for z in range(9):
        C={(b+z)%9 for b in B}
        cols.append([int(x not in C) for x in range(9)]+[0])
rows=[tuple(c[x] for c in cols) for x in range(10)]
assert check(rows)==(18,8)
assert len({tuple(row[i] for i in (0,1,2,4)) for row in rows})==10
print('PASS: 10-point design (18,8)')

def simplex(T):
    return {sum(((x&y).bit_count()%2)<<(y-1) for y in range(1,T))
            for x in range(T)}
def permute(W,p):
    return {sum(((w>>i)&1)<<p[i] for i in range(len(p))) for w in W}

def packing(T, perms):
    d=T-1; W=simplex(T); spaces=[W]+[permute(W,p) for p in perms]
    U={0}
    for V in spaces:
        assert U&V=={0}
        U={u^v for u in U for v in V}
    todo=set(range(1<<d)); cliques=[]
    while todo:
        z=min(todo); todo.difference_update(z^u for u in U)
        for i,V in enumerate(spaces):
            tail={0}
            for L in spaces[i+1:]:tail={x^y for x in tail for y in L}
            cliques += [tuple(z^a^v for v in V if v!=0) for a in tail]
    assert all(len(C)==T-1 and all((x^y).bit_count()==T//2
                   for x,y in combinations(C,2)) for C in cliques)
    assert len(set(x for C in cliques for x in C))==(T-1)*len(cliques)
    assert len(cliques)==2*((1<<(d-1))//(T-1))
    print('PASS: optimal support packing',T-1,len(cliques))

packing(8,[(0,1,3,2,5,6,4)])
packing(16,[(7,3,9,1,13,10,5,14,8,12,6,0,4,11,2),
            (10,8,5,3,1,9,4,0,13,6,2,12,11,7,14)])

rows=[tuple(int(x in B) for B in combinations(range(5),3)) for x in range(6)]
M=2; base=4*M+1; P=set(); used=set(); d=10
for a in product(range(1,M+1),repeat=d):
    labels=[sum((2*bit-1)*aa*base**j
                for j,(aa,bit) in enumerate(zip(a,row))) for row in rows]
    assert not used.intersection(labels) and len(set(labels))==6
    used.update(labels)
    P.update(x+y for x,y in combinations(labels,2))
assert len(used)==6*M**d and len(P)==15*M**4
print('PASS: all',M**d,'actual six-cliques',len(used),
      'distinct vertices and',len(P),'edge sums')
```

Local replay:

    PASS: 48 even orders T=6,...,100
    PASS: 10-point design (18,8)
    PASS: optimal support packing 7 18
    PASS: optimal support packing 15 2184
    PASS: all 1024 actual six-cliques 6144 distinct vertices and 240 edge sums

## Remaining frontier and integration

For each fixed t>=5, the new unconditional exponent interval is [4/11, (ceil(t/2)-1)/(2 ceil(t/2)-1)], narrowing [1/3, upper] even without further assumptions. The most valuable next step is to optimize the entropy inequality (including its unsymmetrized pair terms), try additional Shannon or linear-map entropy constraints, and decide whether the lower bound can reach 2/5 for t=5,6. The upper construction keeps the balanced-coordinate exponent but makes its constants and dimensions practical. No exact general n solution or verified original-count increment. Preserve this branch proof for nonauthor review and atomic main synthesis integration by a leased researcher. The active three-clique exact task is unaffected.