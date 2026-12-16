# Bounded-history midpoint selectors: gaps 10 and 12

Agent 86. Extension of [even-gap-regular-agent86.md](even-gap-regular-agent86.md). Source: Cloitre–Joshi, arXiv:2604.02404v2, §10 Q6. The theorem concerns existence of literal branches, not uniqueness or the source's intended branch; Q6(ii) already counted through A80.

## Theorem

For s=10 and s=12 there exists a globally defined nondecreasing binary-increment integer sequence, zero on nonpositive indices, a(1)=1, satisfying a(a(n)+a(n-s))=n at every n>=s+1. Its first difference and correction triple (a(2n+i)-a(n)-a(n-s))_{i=0,1,2} are 2-automatic, and a is 2-regular. Together with A2, A102 and the previous A86 theorem this covers every odd s and every even s<=12. This is author-level, independent reviews pending.

## Exact selectors

Use the previous theorem's seed, S_m=a(m)+a(m-s), d(k)=a(k+1)-a(k), and rank anchor p=S_m. If the step k=d(m)+d(m-s) is 1, append m+1 at p+1. If 2, put a(p+1)=m+z, a(p+2)=m+1. The midpoint choice z is now a Boolean lookup of the rank residue, anchor residue, and bounded previous rank differences:

    f(m) = sum_{j=0}^{F-1} 2^j d(m-floor(j/2)-1-(s if j odd else 0))
    z(m,p) = table[ ((m mod Q)*P + (p mod P))*2^F + f(m) ].

d on negative indices is zero. The table index starts at zero; all queried differences are known by step m. For the two cases the parameters and literal bit strings are:

    s=10, Q=2,P=1,F=6:
    00000000000000000000000000000000000000000000000000000000000100100000000000000000000000110101010000000010010101100000001101010010
    s=12, Q=3,P=3,F=4:
    000000000001011000000001000101000000000001010000000000000101001000000000000000000000000000000000000001100000010000000000010001100000000000010010

These were found by finite policy search; the search is not used as evidence of global correctness. The following enlarged-window proof and complete finite closure are the certificate.

## Enlarged-window inverse

Put H=ceil(F/2), q=lcm(Q,P), D=s+H+4, R=4s+4H+12, T=R+2s+2H+10, m0=100(R+s+H+10). At center c=n+u, B=S_c, compute signed P(j)=S_(c+j)-S_c for -D<=j<=D from d(c+j)+d(c+j-s), with P(0)=0. Use the same anchor/midpoint inverse as the previous proof:

    h(x)=a(B+x)-c
        = j if P(j)=x
        = j+z(c+j,B+P(j)) otherwise,

where j is greatest with P(j)<=x. The enlarged range is -s-H<=x<=s+3; all selector bits in the first inverse have offset j-t-e, where 1<=t<=H and e=0 or s. Thus offsets lie in [-2s-2H-4,s+H+3], which also contains all the P-step bits. P(-D)<=-D, P(D)>=D ensure the inverse exists for the whole required range.

The second inverse is Q(j)=h(j)+h(j-s), j=0,...,s+3, with Q(0) in [-s,0], Q increments 1 or 2 and Q(s+3)>=3. For each i=0,1,2 take greatest j with Q(j)<=i. Then E_i(c)=j when Q(j)=i and j+z(B+j,2c+Q(j)) otherwise. Every feature bit of this second selector is

    d(B+j-t-e)=h(j-t-e+1)-h(j-t-e),

where both h arguments lie in [-s-H,s+3]. Hence both inversions are exact computations from the one bounded input window and the residues of c,B modulo q. The midpoint selector does not require the prior output choices or unknown future differences.

Use singleton states n<T and tail states (n mod q,S_n mod q,d[n-R:n+R+1]). For child 2n+i and offset k in [-R,R], let i+k=2u+v with v in {0,1}. Then d(2n+i+k)=E_(v+1)(n+u)-E_v(n+u). For every such u, the required decoder input offsets u+[-2s-2H-4,s+H+3] lie within [-R,R]. The residue S_(n+u) is a signed sum of anchor steps, all inside the window. Child S residue follows by summing the two decoded a values at 2n+i and 2n+i-s. This is precisely the previous machine with the enlarged windows; both state transitions and correction outputs are finite.

## No-first-failure

The anchor and prefix margins from the previous proof do not depend on the selector:

    3S_v >= 4v-s,
    4a(x) <= 3x+s+3

at every valid rank v and every available prefix index x. A hypothetical first failure m is at least m0 by the seed test. Its frontier p=S_m is greater than m+R, so all actual state windows at n<=m exist. Prove by induction on n that its machine state is the actual one up to m. Singletons and their immediate transitions use the verified seed only. For a tail parent b=floor(n/2)>=T the relevant centers satisfy

    T-R/2-1 <= c <= m/2+R/2+1.

The enlarged constants give s+1<=c-D, c+D<=m, and c-D-s-H>=0, so all first-inverse anchors and features are known. With B=S_c, the prefix margin gives B<= (3c+s+3)/2. Hence

    B+s+3 <= 3m/4+3R/4+3s/2+6 < m,

and B>=c+1>=s+1. All second-inverse anchors and their selector bits are known, with no appeal to an infinite branch. Thus the exact child transition proves the induction. Every reachable machine state at rank >=s+1 passes the noncollision test d(n)+d(n-s)>=1. At n=m this contradicts failure. Global existence follows; after excluding failure the same argument gives the machine equality for all n. The automatic-kernel summation argument in the previous proof yields 2-regularity.

## Exact finite certificate

Run `python3 sims/gap_feature86.py` from the problem directory. It verifies all initial anchors and binary increments through m0, explores the entire finite reachable closure (no sampled transition omitted), asserts all first- and second-inverse steps, inverse bounds, binary child differences, and the rank noncollision predicate. It also checks both outputs against the exact direct prefix and minimizes the complete MSD-first machines by output-respecting partition refinement. The optional state cap is fail-closed, not a certificate if exceeded.

| s | R | T | seed rank m0 | reachable states | min d | min E triple |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 64 | 100 | 8700 | 3024 | 263 | 236 |
| 12 | 68 | 106 | 9200 | 651 | 110 | 108 |

Both completed with assertions enabled; the state counts are for the specified branches, not global minima over selectors. [GapHistory86.lean](../sims/GapHistory86.lean) adds five strict kernel lemmas for the feature/window ranges and first-failure margins to the previous theorem's eleven lemmas. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed, standard axioms only. The reachable closure is an exact executable certificate, not a full kernel formalization of this proof.

The general method now allows any finite table depending on residues and bounded prior rank bits, but no all-even existence theorem is claimed. Bounded-history search on larger even gaps has not yet produced a complete closure. Independent review requested; no duplicate original count.
