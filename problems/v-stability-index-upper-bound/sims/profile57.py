from itertools import product,combinations_with_replacement
from collections import defaultdict, Counter
import sys

def le(a,b): return all(x<=y for x,y in zip(a,b))
def insert_min(V,a):
    if not any(le(b,a) for b in V):
        V[:]=[b for b in V if not le(a,b)];V.append(a)
def check(n,d,u,v,E=3):
    H=[(s+t,tuple(s*x+t*y for x,y in zip(u,v))) for s,t in product(range(d),repeat=2)]
    groups=defaultdict(list)
    for h,a in H:groups[tuple(x%d for x in a)].append((h,a))
    R=max(h for h,a in H if not any(g<h and le(b,a) for g,b in groups[tuple(x%d for x in a)]))
    def cap(a):return max(h+sum((x-y)//d for x,y in zip(a,b)) for h,b in H if le(b,a))
    opts=[]
    for i in range(n):
        D=defaultdict(list)
        for js in combinations_with_replacement([j for j in range(n) if j!=i],E):
            c=Counter(js)
            for h,b in H:
                w=tuple(x+c[l]-int(l==i) for l,x in enumerate(b))
                insert_min(D[tuple(x%d for x in w)],w)
        opts.append(D)
    common=set(opts[0]).intersection(*(set(D) for D in opts[1:]))
    onsets=[]; anyE=False; cnt=0; transient=0
    for r in sorted(common):
        env=[tuple([-1]*n)]
        for D in opts:
            nxt=[]
            for a,b in product(env,D[r]):insert_min(nxt,tuple(map(max,a,b)))
            env=nxt
        for a in env:
            cnt+=1
            assert all(x>=0 for x in a) and (sum(a)+1-E)%d==0
            k=(sum(a)+1-E)//d
            if k<1:
                assert k==0
                continue
            if cap(a)>=k:continue
            anyE=True
            assert all(cap(tuple(x+int(j==i) for j,x in enumerate(a)))>=k for i in range(n))
            p=2*(d-1)
            axes=tuple(i for i in range(n) if cap(tuple(x+d*p*int(j==i) for j,x in enumerate(a)))<k+p)
            if axes:onsets.append((k,a,axes))
            else:transient+=1
    return R,anyE,min(onsets,default=None),cnt,transient

def main(path):
    stats=defaultdict(Counter)
    for line in open(path):
        n,d,*r=map(int,line.split());u,v=tuple(r[:n]),tuple(r[n:]);R,ever,ray,cnt,transient=check(n,d,u,v)
        st=stats[n,d];st['aligned']+=1;st['ever']+=ever;st['rays']+=ray is not None;st['env']+=cnt;st['transient']+=transient
        if ray:st['maxKminusR']=max(st.get('maxKminusR',-100),ray[0]-R)
        print(n,d,u,v,'R',R,'E3',ever,'ray',ray,'envelopes',cnt,'transient',transient,flush=True)
        assert not ever or (ray is not None and ray[0]<=R), (n,d,u,v,R,ray)
    print(dict(stats))
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else '/tmp/aligned57.txt')
