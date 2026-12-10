#!/usr/bin/env python3
"""Exact necessary second-exterior-layer constraints after the pentagon gate."""
from pentagon_gate108 import *
from itertools import combinations, product

T=add(I,L)
def unit(i):return I[i][:]
def sub(u,v):return [a-b for a,b in zip(u,v)]
def quadratic(R,q):return -sum(q[i]*R[i][j]*q[j] for i in range(5) for j in range(5))/2
def boundary_data(l,a,m,edges,S):
    D=dmat(l,a)
    R=[[F(0) if i==j else (F(2,3) if (i-j)%5 in (1,4) else F(1))-F(D[i][j],m) for j in range(5)] for i in range(5)]
    PP=[[F(0) if i==j else quadratic(R,sub(T[i],T[j]))-sum((I[i][k]-I[j][k])*(T[i][k]-T[j][k]) for k in range(5)) for j in range(5)] for i in range(5)]
    VP=[[-3+2*(i==j)+quadratic(R,sub(I[i],T[j])) for j in range(5)] for i in range(5)]
    E={tuple(e) for e in edges};deg=[sum(i in e for e in E) for i in range(5)]
    labels={e:m*(F(2,3)-PP[e[0]][e[1]]) for e in E}
    assert all(v in (1,2) for v in labels.values())
    assert all(VP[i][i]==F(2,3)-F(a[i],m) for i in range(5))
    return PP,VP,E,deg,labels

def neighbors(mask):return tuple(i for i in range(5) if mask>>i&1)

def masks_for(PP, E, deg, S, m):
    # At most one common neighbor for a port pair (girth>=5).
    pairlist=list(combinations(range(5),2));allow=0;require=0
    for k,(i,j) in enumerate(pairlist):
        if (i,j) in E:continue
        via_port=any((min(i,t),max(i,t)) in E and (min(j,t),max(j,t)) in E for t in range(5) if t not in (i,j))
        if via_port:continue
        if m*(1-PP[i][j]) in range(2,8) and S[i][j]>=F(1,3):allow|=1<<k
        # Distance >=3 gives three disjoint cutsets of sizes 3,3,6.
        if PP[i][j]<F(5,6):require|=1<<k
    if require&~allow:return
    cand=[]
    for mask in range(1,32):
        ns=neighbors(mask)
        if len(ns)>3:continue
        pb=sum(1<<k for k,(i,j) in enumerate(pairlist) if i in ns and j in ns)
        if pb&~allow:continue
        cand.append((mask,ns,pb))
    r=[2-d for d in deg]
    def rec(start,left,used,arr):
        if not any(left):
            if used&require==require:yield tuple(arr)
            return
        for k in range(start,len(cand)):
            mask,ns,pb=cand[k]
            if used&pb or any(left[i]==0 for i in ns):continue
            ll=left[:]
            for i in ns:ll[i]-=1
            yield from rec(k,ll,used|pb,arr+[mask])
    yield from rec(0,r,0,[])

def diagonal_lowers(masks):
    lower=[F(3,6+mask.bit_count()) for mask in masks]
    if all(mask.bit_count()==1 for mask in masks):
        lb=sum(F(comb(2*k,k),3**(2*k+1)) for k in range(12))
        lower=[lb]*len(masks)
    return lower

def gate_masks(masks,S,deg):
    lower=diagonal_lowers(masks)
    for i in range(5):
        if S[i][i]<sum(lower[t] for t,mask in enumerate(masks) if mask>>i&1):return False
    for i,j in combinations(range(5),2):
        if S[i][j]<sum(lower[t] for t,mask in enumerate(masks) if (mask>>i&1) and (mask>>j&1)):return False
        for i,j in ((i,j),(j,i)):
            src=[t for t,mask in enumerate(masks) if mask>>j&1]
            if not src:continue
            max_src=max(S[j][j]-sum(lower[k] for k in src if k!=t) for t in src)
            cap=sum(max_src if mask>>j&1 else F(3-mask.bit_count(),3)*max_src for mask in masks if mask>>i&1)
            if S[i][j]>cap:return False
    return True

def label_options(masks, PP, deg, labels, m):
    opts=[]
    for mask in masks:
        ns=neighbors(mask);good=[]
        for ls in product((1,2),repeat=len(ns)):
            if len(ns)==2:
                i,j=ns;z=2*ls[0]+2*ls[1]-m*(1-PP[i][j])
                if z not in (1,2):continue
            if len(ns)==3:
                if any(m*(1-PP[ns[i]][ns[j]])!=2*ls[i]+2*ls[j]-ls[3-i-j] for i,j in combinations(range(3),2)):continue
            good.append(dict(zip(ns,ls)))
        if not good:return
        opts.append(good)
    yield from product(*opts)

def run_layers():
    stats=Counter(); survivors=[]
    for l,a,m,edges,S in run():
        PP,VP,E,deg,labels=boundary_data(l,a,m,edges,S)
        for masks in masks_for(PP,E,deg,S,m):
            stats['mask_candidates']+=1
            if not gate_masks(masks,S,deg):continue
            stats['inverse_bounds']+=1
            opts=list(label_options(masks,PP,deg,labels,m))
            if not opts:continue
            stats['labelled_masks']+=1;stats['label_options']+=len(opts)
            survivors.append((l,a,m,edges,S,masks,opts))
    print('layer stats',dict(stats))
    assert (stats['mask_candidates'],stats['inverse_bounds'],stats['labelled_masks'],stats['label_options'])==(2759,580,579,116376)
    print('original profiles',len({(l,a,m,tuple(edges)) for l,a,m,edges,S,masks,opts in survivors}))
    by=defaultdict(list)
    for l,a,m,edges,S,masks,opts in survivors:by[l,a].append((m,len(edges),masks,len(opts)))
    for (l,a),v in by.items():
        print(''.join(map(str,l)),''.join(map(str,a)),len(v),min(m for m,e,ms,n in v),max(m for m,e,ms,n in v),sorted(Counter(e for m,e,ms,n in v).items()),'mask types',len({ms for m,e,ms,n in v}),'labels',sum(n for m,e,ms,n in v))
    return survivors
if __name__=='__main__':run_layers()
