#!/usr/bin/env python3
"""Independent exact finite diagnostics for the analytic theta threshold.

No third-party dependencies.  Tests are bounded, not the proof of all orders.
"""
import itertools as it
import json
from pathlib import Path

def bits(x):
    while x:
        z=x&-x
        yield z
        x-=z

def subsize(x,k):
    return (sum(c) for c in it.combinations(tuple(bits(x)),k))

def theta(lengths):
    edges=[];n=2
    for L in lengths:
        path=[0]+list(range(n,n+L-1))+[1]
        n+=L-1
        edges+=list(zip(path,path[1:]))
    adj=[0]*n
    for a,b in edges:adj[a]|=1<<b;adj[b]|=1<<a
    return adj

def component(mask,root,adj):
    seen=root;front=root
    while front:
        z=front&-front;front-=z
        nxt=adj[z.bit_length()-1]&mask&~seen
        seen|=nxt;front|=nxt
    return seen

def connected(S,adj):return bool(S) and component(S,S&-S,adj)==S

def face_family(facets,k):
    return [sorted({T for F in facets for T in subsize(F,j)}) for j in range(k+1)]

def rank_binary(cols):
    piv={}
    for x in cols:
        while x:
            t=x.bit_length()-1
            if t in piv:x^=piv[t]
            else:piv[t]=x;break
    return len(piv)

def rank_prime(cols,p):
    piv={}
    for col in cols:
        x={i:v%p for i,v in col.items() if v%p}
        while x:
            t=max(x);a=x[t]
            if t in piv:
                for i,v in piv[t].items():
                    x[i]=(x.get(i,0)-a*v)%p
                    if not x[i]:x.pop(i,None)
            else:
                inv=pow(a,-1,p)
                piv[t]={i:v*inv%p for i,v in x.items()};break
    return len(piv)

def boundary_rank(faces,j,p):
    # Boundary from j-element faces to (j-1)-element faces.
    if j==1:return int(bool(faces[1]))
    rows={F:i for i,F in enumerate(faces[j-1])}
    if p==2:
        return rank_binary(sum(1<<rows[F^z] for z in bits(F)) for F in faces[j])
    return rank_prime(({rows[F^z]:(1 if i%2==0 else -1)
                        for i,z in enumerate(bits(F))} for F in faces[j]),p)

def growth_word(S,root,adj):
    reached=root;word=[root.bit_length()-1]
    while reached!=S:
        available=0
        for z in bits(reached):available|=adj[z.bit_length()-1]
        available&=S&~reached
        assert available
        v=available&-available;reached|=v;word.append(v.bit_length()-1)
    return tuple(word)

def verify_rooted_shelling(adj,r):
    n=len(adj);V=(1<<n)-1
    gens=[S for S in subsize(V,r) if connected(S,adj)]
    def key(S):
        if S&1:return 0,growth_word(S,1,adj)
        assert S&2
        assert S&adj[0]
        return 1,growth_word(S,2,adj)
    gens.sort(key=key)
    old=set();ridges=set();order=[]
    for S in gens:
        F=V^S
        R=sum(z for z in bits(F) if F^z in ridges)
        if order:assert R and R not in old,(n,r,S,R)
        q=F
        while True:
            old.add(q)
            if not q:break
            q=(q-1)&F
        for z in bits(F):ridges.add(F^z)
        order.append(F)
    return len(order)

def main():
    checks=[];positive=0;facets_checked=0;boundary=0
    for p in range(2,6):
        for lens in it.combinations_with_replacement(range(2,5),p):
            adj=theta(lens);n=len(adj)
            if n>13:continue
            V=(1<<n)-1;r0=n-p-1
            row={'lengths':lens,'n':n,'p':p,'threshold':n-p}
            if r0>=2:
                ff=[V^S for S in subsize(V,r0) if connected(S,adj)]
                faces=face_family(ff,p+1)
                betti={}
                for field in (2,3):
                    beta=len(faces[p])-boundary_rank(faces,p,field)-boundary_rank(faces,p+1,field)
                    assert beta==1,(lens,r0,field,beta)
                    betti[str(field)]=beta
                row['boundary_betti_p_minus_1']=betti;boundary+=1
            for r in range(max(2,n-p),n):
                facets_checked+=verify_rooted_shelling(adj,r);positive+=1
            checks.append(row)
    summary={'tuples':len(checks),'boundary_homology_checks_per_field':boundary,
             'fields':[2,3],'positive_shellings':positive,
             'facets_in_positive_shellings':facets_checked,'status':'PASS'}
    print(json.dumps(summary,sort_keys=True))
    with Path(__file__).with_suffix('.json').open('w') as f:
        json.dump({'summary':summary,'cases':checks},f,indent=2)

if __name__=='__main__':main()
