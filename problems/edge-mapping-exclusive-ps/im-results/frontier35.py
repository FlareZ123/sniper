#!/usr/bin/env python3
"""A35 level 14/15: short-cycle site budgets and strict q4 profiles.
Use the pinned colour-flow level 10/11 encoder, then add all unit-row
word profiles (both parities and all hole distributions). No host-size cutoff.
"""
import argparse,itertools as it,json
from functools import lru_cache
from frontier11 import build11
import frontier128 as f128
from frontier127 import build as build_base
from strictprofiles35 import profiles as strict_profiles

def profiles(a,b,s,outgoing):
    return [z[:8] for z in strict_profiles(s).get((a,b),()) if not z[-1] or outgoing<=s-3]

def add_unit_profiles(cnf,d,all_centers):
    s,N=d['sites'],d['N'];V=range(N);sites=range(s)
    R,U,odd=(d[k] for k in ('R','U','odd'))
    A,O,Q,G=cnf.AND,cnf.OR,cnf.EQ,cnf.GE
    def r(i,a):return R.get((i,a),-1)
    def lit(z,val):return z if val else -z
    counts=[]
    for v in sites:cnf.add(G(2,U[v]))
    for v in range(s,N):
        cnf.imp(O(r(i,v) for i in sites),G(2,U[v]))
        cnf.imp(odd[v],G(4,U[v]))
    for v in sites:
        if s==3 and v==2:continue
        incoming=[i for i in sites if i!=v and r(i,v)==1]
        bad=[i for i in incoming if r(v,i)==-1]
        a,b=len(bad),len(incoming)-len(bad)
        outgoing=sum(r(v,i)==1 for i in sites if i!=v)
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
        for p,w,k,l,r0,hs,cl,cr in profiles(a,b,s,outgoing):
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
    # Full K5 exhaustion at an exposed saturated one-path centre.
    if all_centers:
        for v in range(s,N):
            size=12;js=range(size);leaves=[i for i in V if i!=v]
            ix={i:size+k for k,i in enumerate(leaves)}
            u2=Q(2,U[v]);alive=[u2]+[cnf.names['path36alive',v,j] for j in js if j]
            exposed=O(r(i,v) for i in sites)
            def eq(j,k):return alive[j] if j==k else cnf.names['path36same',v,*sorted((j,k))]
            for j in js:
                members=[A([alive[k],eq(j,k)]) for k in js]
                holes=[A([r(i,v),eq(j,ix[i])]) for i in sites]
                cnf.imp(A([alive[j],exposed]),Q(5,members+holes))
            for i in sites:
                cnf.imp(A([u2,r(i,v)]),O(A([alive[j],eq(j,ix[i])]) for j in js))
    return counts

def projection_cap(s,m):
    if s==3:return 11
    arcs=[(i,j) for i in range(s) for j in range(s) if i!=j]
    R={a for k,a in enumerate(arcs) if m>>k&1}
    h=0
    for v in range(s):
        incoming=[i for i in range(s) if (i,v) in R]
        if len(incoming)>=3:h+=1
        if len(incoming)==2:
            j=next(i for i in range(s) if i!=v and i not in incoming)
            if (v,j) not in R:h+=1
    return 10+h

def add_coarse(cnf,d):
    s,N=d['sites'],d['N'];sites=range(s)
    R,U,odd=(d[k] for k in ('R','U','odd'))
    A,O,Q,G=cnf.AND,cnf.OR,cnf.EQ,cnf.GE
    def r(i,a):return R.get((i,a),-1)
    counts=[]
    for v in sites:
        cnf.add(G(2,U[v]))
        if s==3 and v==2:continue
        incoming=[i for i in sites if i!=v and r(i,v)==1]
        bad=[i for i in incoming if r(v,i)==-1]
        a,b=len(bad),len(incoming)-len(bad)
        outgoing=sum(r(v,i)==1 for i in sites if i!=v)
        ps=profiles(a,b,s,outgoing)
        for parity in (0,1):
            if not any(z[0]==parity for z in ps):
                cnf.imp(odd[v] if parity else -odd[v],G(4,U[v]))
        counts.append({'site':v,'a':a,'b':b,'profiles':len(ps)})
    for v in range(s,N):
        cnf.imp(O(r(i,v) for i in sites),G(2,U[v]))
        cnf.imp(odd[v],G(4,U[v]))
    return counts

def main():
    p=argparse.ArgumentParser()
    p.add_argument('sites',type=int,choices=(3,4));p.add_argument('mask',type=int)
    p.add_argument('output');p.add_argument('--level',type=int,choices=(14,15,16,17,18),default=16);p.add_argument('--names')
    a=p.parse_args()
    if a.sites==4:assert a.mask.bit_count()<=5
    if a.level>=16:
        cap=projection_cap(a.sites,a.mask)
        f128.build=lambda s,m,level=3: build_base(s,m,level,n=cap)
    if a.level==18:
        cnf,d,ss,st=f128.build128(a.sites,a.mask)
        shapes=add_coarse(cnf,d)
    else:
        cnf,d,ss,st=build11(a.sites,a.mask,10 if a.level in (14,16) else 11)
        shapes=add_unit_profiles(cnf,d,a.level in (15,17))
    sha=cnf.write(a.output)
    if a.names:
        with open(a.names,'w') as f:json.dump({repr(k):v for k,v in cnf.names.items()},f)
    print(json.dumps({**{k:d[k] for k in ('sites','mask','N')},'level':a.level,'variables':cnf.n,'clauses':len(cnf.cl),'cnf_sha256':sha,'site_records':ss,'sat_records':st,'unit_profiles':shapes}),flush=True)
if __name__=='__main__':main()
