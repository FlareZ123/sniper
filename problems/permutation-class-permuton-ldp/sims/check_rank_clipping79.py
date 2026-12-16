"""Exact rational regression of the clipped rank-CDF approximation (Agent 79)."""
from fractions import Fraction as Q
from itertools import product
import random


def clip(x, L):
    return max(Q(0), min(L, x))


def phase_cum(word, a, t, n):
    """Linearly interpolated cumulative cell count on local phase time."""
    v = t * n
    j = min(len(word), v.numerator // v.denominator)
    return (sum(x == a for x in word[:j]) + (v-j) * (j<len(word) and word[j]==a)) / n


def point_interval(start, slope, x, length):
    z = clip((x-start)/slope,length)
    return (Q(0),z) if slope > 0 else (z,length)


def cdf_segments(segments,cells,cs,rs,x,y):
    """Independent exact integration over piecewise-constant letter laws."""
    A=len(cells)
    cols=[list(a for a in range(A) if cells[a][0]==c) for c in range(len(cs))]
    rows=[list(a for a in range(A) if cells[a][1]==r) for r in range(len(rs))]
    totals=[sum(L*p[a] for L,p in segments) for a in range(A)]
    prefix=[Q(0)]*A
    out=Q(0)
    for L,p in segments:
        for a,(c,r) in enumerate(cells):
            if not p[a] or not L: continue
            intervals=[]
            for k,groups,sign,z in [(c,cols,cs[c],x),(r,rows,rs[r],y)]:
                start=sum(totals[b] for g in groups[:k] for b in g)
                start+=sum(prefix[b] if sign>0 else totals[b]-prefix[b] for b in groups[k])
                slope=sign*sum(p[b] for b in groups[k])
                intervals.append(point_interval(start,slope,z,L))
            l=max(i[0] for i in intervals);u=min(i[1] for i in intervals)
            out+=p[a]*max(Q(0),u-l)
        prefix=[v+L*q for v,q in zip(prefix,p)]
    return out


def verify(words,ps,cells,cs,rs,eps,x,y):
    n=sum(map(len,words));A=len(cells);J=len(words)
    lengths=[Q(len(w),n) for w in words]
    base=list(zip(lengths,ps))
    actual=[(Q(1,n),[Q(a==b) for b in range(A)]) for w in words for a in w]
    assert all(not w or all(ps[i][a]>0 for a in w) for i,w in enumerate(words))
    def B(i,a,t): return (phase_cum(words[i],a,t,n)-ps[i][a]*t)/eps
    def group(a,axis): return [b for b,c in enumerate(cells) if c[axis]==cells[a][axis]]
    def earlier(a,axis): return [b for b,c in enumerate(cells) if c[axis]<cells[a][axis]]
    total=Q(0);ref=Q(0);approx=Q(0);bound=Q(0)
    for i,(L,p) in enumerate(base):
        for a in range(A):
            if not p[a] or not L: continue
            base_intervals=[];approx_intervals=[];true_intervals=[]
            cut_errors=[]
            for axis,signs,z in [(0,cs,x),(1,rs,y)]:
                same=group(a,axis);prev=earlier(a,axis);s=signs[cells[a][axis]]
                start=sum(lengths[h]*ps[h][b] for h in range(J) for b in prev)
                hh=range(i) if s>0 else range(i,J)
                start+=sum(lengths[h]*ps[h][b] for h in hh for b in same)
                slope=s*sum(p[b] for b in same)
                def perturb(t):
                    return (sum(B(h,b,lengths[h]) for h in range(J) for b in prev)
                        +sum(B(h,b,lengths[h]) for h in hh for b in same)
                        +s*sum(B(i,b,t) for b in same))
                t0=clip((z-start)/slope,L)
                th=clip((z-start-eps*perturb(t0))/slope,L)
                # Independent inverse: integrate allowed time across each unit bin,
                # with zero-slope bins entirely allowed or disallowed.
                allowed=Q(0)
                for k,letter in enumerate(words[i]):
                    l=Q(k,n);v=start+slope*l+eps*perturb(l)
                    q=s*int(letter in same)
                    if q: u,vv=point_interval(v,q,z,Q(1,n));allowed+=vv-u
                    elif v<=z: allowed+=Q(1,n)
                t=allowed if s>0 else L-allowed
                assert t==clip((z-start-eps*perturb(t))/slope,L)
                delta=eps*abs(perturb(t)-perturb(t0))/abs(slope)
                assert abs(t-th)<=delta
                cut_errors.append(delta)
                fn=lambda t:(Q(0),t) if s>0 else (t,L)
                base_intervals.append(fn(t0));approx_intervals.append(fn(th));true_intervals.append(fn(t))
            endpoints=lambda I:(max(v[0] for v in I),min(v[1] for v in I))
            l0,u0=endpoints(base_intervals);lh,uh=endpoints(approx_intervals);l,u=endpoints(true_intervals)
            v0=p[a]*max(Q(0),u0-l0)
            v=phase_cum(words[i],a,max(l,u),n)-phase_cum(words[i],a,l,n)
            bh=B(i,a,max(l0,u0))-B(i,a,l0)
            vh=p[a]*max(Q(0),uh-lh)+eps*bh
            e=p[a]*2*max(cut_errors)+eps*(abs(B(i,a,max(l,u))-B(i,a,max(l0,u0)))+abs(B(i,a,l)-B(i,a,l0)))
            assert abs(v-vh)<=e
            total+=v;ref+=v0;approx+=vh;bound+=e
    assert total==cdf_segments(actual,cells,cs,rs,x,y)
    assert ref==cdf_segments(base,cells,cs,rs,x,y)
    assert abs(total-approx)<=bound


def main():
    rng=random.Random(79)
    cells=[(0,0),(0,1),(1,0),(1,1)]
    tests=0
    for _ in range(160):
        cs=[rng.choice([-1,1]) for _ in range(2)]
        rs=[rng.choice([-1,1]) for _ in range(2)]
        ps=[];words=[]
        for i in range(3):
            weights=[rng.randrange(4) for a in cells]
            if not sum(weights):weights[0]=1
            ps.append([Q(w,sum(weights)) for w in weights])
            words.append(rng.choices(range(4),weights=weights,k=rng.randrange(5)))
        if not sum(map(len,words)):continue
        for x,y in [(Q(0),Q(1)),(Q(1),Q(0)),(Q(1,2),Q(1,2)),(Q(rng.randrange(9),8),Q(rng.randrange(9),8))]:
            verify(words,ps,cells,cs,rs,Q(1,5),x,y);tests+=1
    print('exact rational signed multiphase rank-CDF and cutoff-error checks:',tests)
    # The binary word gives two increasing runs, and the sole duplicate
    # permutation is the identity with n+1 words. Check actual rectangle count.
    checked=0
    for n in range(1,11):
        perms={}
        for w in product(range(2),repeat=n):
            left=[j+1 for j,a in enumerate(w) if a==0]
            right=[j+1 for j,a in enumerate(w) if a==1]
            p=tuple(left+right);perms[p]=perms.get(p,0)+1
            k=len(left)//2;j=n//2
            assert sum(v<=j for v in p[:k])==min(k,sum(a==0 for a in w[:j]))
            checked+=1
        assert len(perms)==2**n-n
        assert perms[tuple(range(1,n+1))]==n+1
        assert all(m==1 for p,m in perms.items() if p!=tuple(range(1,n+1)))
    print('exact two-increasing-run encoding and rectangle checks:',checked)

if __name__=='__main__':main()
