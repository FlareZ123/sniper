#!/usr/bin/env python3
"""Exact finite certificates for the fair two-level Penney theorem, all k>=3.

No numerical arithmetic or third-party packages.  The analytic reductions,
finite representative justification and residual-error lemma are in the
accompanying proof.  --lower-start / --lower-end allow disjoint local shards;
the default verifies the complete finite set.
"""
from argparse import ArgumentParser
from fractions import Fraction as F


def matrix(words, k, M):
    """Normalized overlap sums multiplied by 2**M, omit shifts d>M."""
    return tuple(tuple(sum(1 << (M-d)
                           for d in range(min(M, k-1)+1)
                           if a & ((1 << (k-d))-1) == b >> d)
                       for b in words) for a in words)


def inverse(m):
    n = len(m)
    a = [[F(v) for v in row]+[F(i==j) for j in range(n)]
         for i,row in enumerate(m)]
    for i in range(n):
        j = next(j for j in range(i,n) if a[j][i])
        a[i],a[j] = a[j],a[i]
        v = a[i][i]
        a[i] = [x/v for x in a[i]]
        for j in range(n):
            if i != j:
                v = a[j][i]
                a[j] = [x-v*y for x,y in zip(a[j],a[i])]
    return [row[n:] for row in a]


def transition(c, ids, w, tail):
    """Intervals for hitting each remaining target first; w=-1 means empty.

    True scaled overlap entries lie between c and c+tail, entrywise.  The
    right side of the centered equations has residual <=tail from empty,
    <=2*tail from a known previous target.  Inverse row 1-norms bound errors.
    """
    r = len(ids)
    last, xs = ids[-1], ids[:-1]
    d = [[c[i][j]-c[i][last]-c[last][j]+c[last][last] for i in xs]
         for j in xs]
    b = [(c[w][j]-c[w][last] if w>=0 else 0)-c[last][j]+c[last][last]
         for j in xs]
    R = inverse(d)
    p = [sum(x*y for x,y in zip(row,b)) for row in R]
    p.append(1-sum(p))
    R.append([-sum(R[i][j] for i in range(r-1)) for j in range(r-1)])
    e = tail*(2 if w>=0 else 1)
    rad = [e*sum(abs(x) for x in row) for row in R]
    out = [(max(F(0),v-t),min(F(1),v+t)) for v,t in zip(p,rad)]
    assert all(l<=u for l,u in out)
    assert sum(l for l,u in out)<=1<=sum(u for l,u in out)
    return out


def max_expect(intervals, vals):
    """Exact maximum of a linear form over intervals and sum(p)=1."""
    p = [l for l,u in intervals]
    cap = 1-sum(p)
    for j in sorted(range(len(vals)),key=lambda i:vals[i],reverse=True):
        d = min(cap,intervals[j][1]-p[j])
        p[j] += d
        cap -= d
    assert cap == 0
    return sum(x*y for x,y in zip(p,vals))


def upper_four(c, tail):
    """Upper bound on collecting targets 0,1 before targets 2,3."""
    ids = tuple(range(4))
    vv = []
    for i in ids:
        rem = tuple(j for j in ids if j!=i)
        vs = []
        for j in rem:
            if i//2 == j//2:
                vs.append(F(i<2))
            else:
                rr = tuple(t for t in rem if t!=j)
                assert rr[0]<2<=rr[1]
                vs.append(transition(c,rr,j,tail)[0][1])
        vv.append(max_expect(transition(c,rem,i,tail),vs))
    return max_expect(transition(c,ids,-1,tail),vv)


def upper_triple(c, tail):
    """Upper bound on collecting targets 1,2 before target 0."""
    vals = [F(0),transition(c,(0,2),1,tail)[1][1],
            transition(c,(0,1),2,tail)[1][1]]
    return max_expect(transition(c,(0,1,2),-1,tail),vals)


def prepend_reply(a,k):
    z = 1 ^ ((a>>(k-2))&1) ^ ((a>>(k-3))&1)
    return (z<<(k-1)) | (a>>1)


def verify_upper():
    # Small k: exact probabilities, try both prepended-bit replies.
    for k in range(3,9):
        N = 1<<k; mask=N-1
        worst=F(0)
        for a in range(N//2):
            replies = [(z<<(k-1))|(a>>1) for z in (0,1)]
            best=min(upper_four(matrix((a,mask^a,b,mask^b),k,k-1),0)
                     for b in replies if b not in (a,mask^a))
            assert best<=F(1,2)
            if k>=4: assert best<F(1,2)
            worst=max(worst,best)
        print('complementary upper k',k,'worst',worst,flush=True)
    # Large k: either no extra high overlaps, or a signed period <=M+1.
    M=7; K=3*M+5; t=1<<M
    generic=((t,0,0,0),(0,t,0,0),(t//2,0,t,0),(0,t//2,0,t))
    seen={generic}; worst=upper_four(generic,1)
    assert worst<F(12,25)
    for p in range(1,M+2):
        for seed in range(1<<(p-1)):
            for e in (0,1):
                pattern=[(seed>>(p-1-i))&1 for i in range(p)]
                pattern += [x^e for x in pattern]
                a=0
                for n in range(K+2*p-2):
                    a=(a<<1)|pattern[n%(2*p)]
                    k=n+2
                    if k<M+2: continue
                    for last in (0,1):
                        aa=(a<<1)|last; mask=(1<<k)-1
                        b=prepend_reply(aa,k)
                        assert b not in (aa,mask^aa)
                        c=matrix((aa,mask^aa,b,mask^b),k,M)
                        if c in seen: continue
                        seen.add(c)
                        v=upper_four(c,1)
                        assert v<F(12,25),(k,p,seed,e,last,v)
                        worst=max(worst,v)
    assert len(seen)==207
    print('all large-k complementary upper:',len(seen),
          'matrices, exact upper < 12/25; max=',worst,flush=True)


def W(x,y,l,m):
    return 1/(1+x)+1/(1+y)-1+(x*y-l*m)/((1+x)*(1+y)-(1+l)*(1+m))


def neighbors(a,k,M):
    """Words sharing a positive-length overlap at shift 1..M with a."""
    out=set()
    for d in range(1,min(M,k-1)+1):
        x=(a&((1<<(k-d))-1))<<d; y=a>>d
        for f in range(1<<d):
            out.add(x|f)
            out.add((f<<(k-d))|y)
    return out


def verify_lower(start=3,end=39):
    # Analytic cases: both P-cross-overlaps small, or isolated second word.
    eps=F(1,16); t=1-eps; s=F(3,4)/t
    assert W(t,t,s,s)==F(4608,9269)<F(1,2)
    delta=F(1,512)
    assert W(F(1,2),1-delta,2*delta,2*delta)==F(18582642,44455147)<F(1,2)
    print('generic and isolated analytic bounds:',W(t,t,s,s),
          W(F(1,2),1-delta,2*delta,2*delta),flush=True)
    L=4; M=9; K=2*(L+1+M)+M+2
    assert K==39 and 3<=start<=end<=K
    seen=set(); worst=F(0); total=0
    for k in range(start,end+1):
        N=1<<k; P=N//2-1; Q=N-2; U=N-1
        forbidden={P,Q,U}; tie={1,N//2}
        tail=0 if k<=M+1 else 1
        pairs=set()
        for B in neighbors(P,k,L)-forbidden:
            for C in (neighbors(P,k,M)|neighbors(B,k,M))-forbidden-{B}:
                if {B,C}==tie: continue  # exact tie by fair complementation
                pairs.add(tuple(sorted((B,C))))
        pairs.add((0,1)); pairs.add((0,N//2))
        total+=len(pairs)
        for B,C in pairs:
            c=matrix((P,B,C),k,M); key=(c,tail)
            if key in seen: continue
            seen.add(key)
            v=upper_triple(c,tail)
            assert v<F(123,250),(k,B,C,v)
            worst=max(worst,v)
        if k%5==0 or k==end:
            print('lower k through',k,'pairs this k',len(pairs),
                  'unique matrices so far',len(seen),flush=True)
    print('lower range',start,end,'pairs',total,'unique matrix/tail types',len(seen),
          'max=',worst,'<123/250',flush=True)


if __name__=='__main__':
    p=ArgumentParser()
    p.add_argument('--skip-upper',action='store_true')
    p.add_argument('--skip-lower',action='store_true')
    p.add_argument('--lower-start',type=int,default=3)
    p.add_argument('--lower-end',type=int,default=39)
    a=p.parse_args()
    if not a.skip_upper: verify_upper()
    if not a.skip_lower: verify_lower(a.lower_start,a.lower_end)
