#!/usr/bin/env python3
"""Literal graph diagnostics for adaptive disconnected reserves (stdlib only).
Uses the earlier A86 exact negative-pair lift, not a census proof.
"""
from collections import defaultdict
from itertools import product
from palette_reserve86 import degrees, full_forbidden, parity_tree, verify_no_usable_star, literal_lift


def family(mode, size):
    if mode == 'exclusive':
        q=size; assert q>=5 and q%4==1
        h=3*q; shapes=[(7,7)]*q
    elif mode == 'thin2':
        h=size; assert h>=7 and h%4==3
        q=2; shapes=[(3,4)]*2
    elif mode == 'anchor3':
        h=size; assert h>=7 and h%4==3
        q=3; shapes=[(3,5),(3,4),(3,4)]
    else: raise ValueError(mode)
    W=list(range(1,h+1)); C=[]; raw=[(0,w,False,None) for w in W]; cover={(0,w) for w in W}
    color={0:0,**{w:1 for w in W}}; n=h+1
    for i,(l,r) in enumerate(shapes):
        L=list(range(n,n+l)); R=list(range(n+l,n+l+r)); n+=l+r; C.append(L+R)
        color.update({x:0 for x in L}); color.update({x:1 for x in R})
        for u in L:
            for v in R: raw.append((u,v,False,None)); cover.add((u,v))
        if mode=='exclusive':
            for w,indices in zip(W[3*i:3*i+3],[(0,1,2,3),(0,1,4,5),(2,3,4,5)]):
                raw.extend((w,L[j],False,None) for j in indices)
        elif mode=='anchor3' and i==0:
            # Three triangle edges once; remaining h-3 rows use one pair.
            for j,w in enumerate(W):
                a,b=[(0,1),(1,2),(2,0)][j] if j<3 else (0,1)
                raw.extend([(w,L[a],False,None),(w,L[b],False,None)])
        else:
            for j,w in enumerate(W): raw.append((w,L[j] if j<2 else L[2],False,None))
    for u,v in sorted(cover): raw.extend([(u,v,True,None)]*2)
    assert n%4==2
    return n,full_forbidden(n,raw,cover),W,C,color


def solve(model,mode):
    n,edges,W,C,color=model; d=degrees(n,edges); B=[x//2%2 for x in d]
    comp={u:i for i,L in enumerate(C) for u in L}; Wset=set(W)
    center=defaultdict(list); groups=defaultdict(lambda:defaultdict(list)); internal=defaultdict(list)
    for i,(u,v,k,F) in enumerate(edges):
        if u==0: assert v in Wset; center[v].append(i)
        elif u in Wset: assert v in comp; groups[u][comp[v]].append(i)
        else: assert comp[u]==comp[v]; internal[comp[u]].append(i)
    q=len(C); p=[]
    for c,L in enumerate(C):
        p.append((sum((d[u]-1)//2 for u in L)+len(internal[c])+sum(len(groups[w].get(c,[])) for w in W))%2)
    if mode=='anchor3': assert p[0]==1
    targetmask=sum(x<<i for i,x in enumerate(p))
    def options(w,a):
        ks=center[w]; k=len(ks); gs=sorted(groups[w]); caps=[len(groups[w][c]) for c in gs]
        for b in range(2):
            if any(not edges[i][2] and (a^b)==(B[0]^B[w]) for i in ks): continue
            safe=[i for i in ks if not edges[i][2] or edges[i][3]!=(a,b)]
            for j in range(min(3,len(safe))+1):
                r=((d[w]-1)//2-k+j+2*b)%4
                for counts in product(*(range(min(3,x)+1) for x in caps)):
                    if sum(counts)%4!=r: continue
                    mask=sum((z%2)<<c for c,z in zip(gs,counts))
                    yield j,mask,safe[:j],dict(zip(gs,counts))
    if mode=='exclusive':
        response={w:0 for w in W}
        for c in range(q): response[next(w for w in W if c in groups[w])]=p[c]<<c
        j={w:(response[w].bit_count()-((d[w]-1)//2-len(center[w])))%2 for w in W}
        J=sum(j.values())%4
        a=next(a for a in range(2) if J==((d[0]+1)//2+2*a)%4)
        path=[next(o for o in options(w,a) if o[:2]==(j[w],response[w])) for w in W]
    else:
        for a in range(2):
            states={(0,0):[]}
            for w in W:
                nex={}
                for o in options(w,a):
                    j,mask,_,_=o
                    for (s,m),path in states.items(): nex.setdefault(((s+j)%4,m^mask),path+[o])
                states=nex
            key=(((d[0]+1)//2+2*a)%4,targetmask)
            if key in states: path=states[key]; break
        else: raise AssertionError('adaptive star failed')
    bits={}
    for w,(j,mask,sel,counts) in zip(W,path):
        for i in center[w]: bits[i]=int(i in sel)
        for c,L in groups[w].items():
            for k,i in enumerate(L): bits[i]=int(k<counts[c])
    for c,L in enumerate(C):
        assert sum(bits[i] for w in W for i in groups[w].get(c,[]))%2==p[c]
        base={u:0 for u in L}
        for w in W:
            for i in groups[w].get(c,[]): base[edges[i][1]]^=1-bits[i]
        ids=internal[c]
        for i in ids: base[edges[i][1]]^=1
        E=[edges[i][:2] for i in ids]
        desired={u:((d[u]-1)//2%2)^base[u] for u in L}
        bits.update(dict(zip(ids,parity_tree(L,E,desired))))
    assert len(bits)==len(edges)
    red=[0]*n
    for i,(u,v,k,F) in enumerate(edges): red[u]+=bits[i]; red[v]+=1-bits[i]
    spin=[(2*r-dd)%8 for r,dd in zip(red,d)]
    f=[((s+1)//2)%2 for s in spin]; hi=[((s-(2*z-1))%8)//4 for s,z in zip(spin,f)]
    assert f==[1]+[0]*(n-1)
    for i,(u,v,k,F) in enumerate(edges):
        if f[u]==f[v]: continue
        if not k: assert (hi[u]^hi[v])!=(B[u]^B[v])
        else: assert bits[i]==0 or (hi[u],hi[v])!=F
    verify_no_usable_star(n,edges)
    return literal_lift(model,bits,red)


if __name__=='__main__':
    for mode,sizes in [('exclusive',range(5,22,4)),('thin2',range(7,24,4)),('anchor3',range(7,24,4))]:
        out=[solve(family(mode,s),mode) for s in sizes]
        print(mode,len(out),'literal vertices',sum(x[0] for x in out),'literal edges',sum(x[1] for x in out))
    print('PASS')
