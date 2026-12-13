#!/usr/bin/env python3
"""A11 level 12/13: complete necessary q4 one-path word constraints.
Use the pinned colour-flow level 10/11 encoder, then add all unit-row
word profiles (both parities and all hole distributions). No host-size cutoff.
"""
import argparse,itertools as it,json
from functools import lru_cache
from frontier11 import build11
from unit_path_profiles11 import words,capacities

@lru_cache(None)
def profiles(a,b,s):
    out=set()
    for w in [(0,),(1,)]:
        cnt=(1,) if w==(0,) else (0,1)
        for aa,p,hs,extra in capacities(cnt,b):
            if aa==a:
                out.add((p,w,0,0,0,hs,0,0))
    for n in range(2,17-b):
        for k in range(n-1):
            for l,r in it.product(range(2),repeat=2):
                if (l and k==0) or (r and k==n-2) or (n==2 and (l or r)):continue
                # Actual distinct anomaly targets are at positions 2 and n-3.
                if l+r-int(l and r and n==5)>s-1-a-b:continue
                for w,x,cnt in words(n,k,l,r):
                    for cl,cr in it.product(range(2),repeat=2):
                        if (k>0 and not cl) or (k+1<n-1 and not cr):continue
                        H=cl*cr
                        if H and ((w[k]==0)+(w[k+1]==0)!=1):continue
                        if x+H>2:continue
                        for aa,p,hs,extra in capacities(cnt,b):
                            if aa!=a:continue
                            assert n%2==(p-1-a-b)%2
                            out.add((p,w,k,l,r,hs,cl,cr))
    return tuple(sorted(out))

def add_unit_profiles(cnf,d):
    s,N=d['sites'],d['N'];V=range(N);sites=range(s)
    R,U,odd=(d[k] for k in ('R','U','odd'))
    A,O,Q=cnf.AND,cnf.OR,cnf.EQ
    def r(i,a):return R.get((i,a),-1)
    def lit(z,val):return z if val else -z
    counts=[]
    for v in sites:
        if s==3 and v==2:continue
        incoming=[i for i in sites if i!=v and r(i,v)==1]
        bad=[i for i in incoming if r(v,i)==-1]
        a,b=len(bad),len(incoming)-len(bad)
        # Exact necessary zero-path label matching.
        if not any(aa==a for aa,p,hs,e in capacities((0,),b)):
            cnf.add(-Q(0,U[v]))
        else:
            cnf.imp(Q(0,U[v]),-odd[v])
        size=4-b+12;js=range(size);leaves=[i for i in V if i!=v]
        ix={i:size+k for k,i in enumerate(leaves)}
        u2=Q(2,U[v]);alive=[u2]+[cnf.names['path36alive',v,j] for j in js if j]
        at={(j,i):cnf.names['path36at',v,j,i] for j in js for i in leaves}
        res=[O(A([at[j,i],r(v,i)]) for i in leaves) for j in js]
        fw=[cnf.names['path36fw',v,j] for j in range(size-2)]
        am=[cnf.names['path36anom',v,j] for j in range(size-2)]
        left=[cnf.names['path11redL',v,j] for j in range(size-1)]
        right=[cnf.names['path11redR',v,j] for j in range(size-1)]
        def eq(j,k):return cnf.names['path36same',v,*sorted((j,k))]
        shapes=[]
        for p,w,k,l,r0,hs,cl,cr in profiles(a,b,s):
            n=len(w)
            z=[lit(odd[v],p),alive[n-1]]
            if n<size:z.append(-alive[n])
            z += [lit(res[j],w[j]==0) for j in range(n)]
            z += [lit(fw[j],j<k) for j in range(n-2)]
            z += [lit(am[j],(j==0 and l) or (j==n-3 and r0)) for j in range(n-2)]
            if n>=2:z += [lit(left[k],cl),lit(right[k],cr)]
            for j,h in it.combinations(range(n),2):
                if w[j] and w[h]:z.append(lit(eq(j,h),w[j]==w[h]))
            for label,h in enumerate(hs,1):
                j=w.index(label)
                z.append(Q(h,[eq(j,ix[i]) for i in bad]))
            shapes.append(A(z))
        cnf.imp(u2,O(shapes))
        counts.append({'site':v,'a':a,'b':b,'profiles':len(shapes)})
    return counts

def main():
    p=argparse.ArgumentParser()
    p.add_argument('sites',type=int,choices=(3,4));p.add_argument('mask',type=int)
    p.add_argument('output');p.add_argument('--level',type=int,choices=(12,13),default=12);p.add_argument('--names')
    a=p.parse_args()
    cnf,d,ss,st=build11(a.sites,a.mask,10 if a.level==12 else 11)
    shapes=add_unit_profiles(cnf,d)
    sha=cnf.write(a.output)
    if a.names:
        with open(a.names,'w') as f:json.dump({repr(k):v for k,v in cnf.names.items()},f)
    print(json.dumps({**{k:d[k] for k in ('sites','mask','N')},'level':a.level,'variables':cnf.n,'clauses':len(cnf.cl),'cnf_sha256':sha,'site_records':ss,'sat_records':st,'unit_profiles':shapes}),flush=True)
if __name__=='__main__':main()
