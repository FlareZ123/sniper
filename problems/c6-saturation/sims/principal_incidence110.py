#!/usr/bin/env python3
"""Finite piece reduction for principal f=2, rho=1, d=3, R=0 or 1.
All graph tests use simple paths. Proof of completeness in companion note.
Run Python 3; no dependencies."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter
import time

def library(f):
    out=set()
    for c in range(f+1):
        for b in range(1,(3 if c==0 else 2*(c+1))+1):
            n=b+c
            for ci in combinations(range(1,n-1),c):
                w=tuple(int(i in ci) for i in range(n))
                if sum(w)!=c or w[0] or w[-1]:continue
                if c and any(w[i:i+3]==(0,0,0) for i in range(n-2)):continue
                bs=[i for i in range(n) if w[i]==0]
                for ex in ([(0,)] if n==1 else product((0,1),repeat=2)):
                    ks={i:(3 if n==1 else 1+(ex[0] if i==0 else ex[1] if i==n-1 else 0)) for i in bs}
                    deg=[(i>0)+(i<n-1)+ks.get(i,0) for i in range(n)]
                    for far in combinations(bs,f-c):
                        if any(any(deg[j]==2 for j in (i-1,i+1) if 0<=j<n) for i in far):continue
                        cols=[list(combinations_with_replacement(range(2),ks[i])) for i in bs]
                        for groups in product(*cols):
                            color=dict(zip(bs,groups))
                            if any(len(set(color[i]+color[i+1]))!=1 for i in bs if i+1 in color):continue
                            ports=tuple((i,h,int(deg[i]>=3)) for i in bs for h in color[i])
                            q=2*(len(ports)-1)-b-sum(z for i,h,z in ports)
                            if q!=0:continue
                            if c==0 and b==3 and (ks[0]!=1 or ks[2]!=1):continue
                            if any(sum(z for j,h,z in ports if j==i)>2 or
                                   len({h for j,h,z in ports if j==i and z})<sum(z for j,h,z in ports if j==i)
                                   for i in far):continue
                            rev=(w[::-1],tuple(sorted((n-1-i,h,z) for i,h,z in ports)),tuple(sorted(n-1-i for i in far)))
                            out.add(min((w,ports,tuple(far)),rev))
    return sorted(out)

# Cyclic equality connector: q=r=1 implies k=b=p, so every B
# has exactly one charged port and internal degree >=2. C core also
# has degree >=2 internally. A connected unicyclic graph of minimum
# degree two is a cycle. Every B-run has length <=2, every C has a
# B neighbor, and the total length is not six. No B supports a leaf
# at distance three (it either neighbors a degree-two C or is in a
# B-run of length >=3, the latter impossible).
def cyclic_library(c):
    out=set()
    for b in range(1,2*c+1):
        n=b+c
        if not 3<=n<=5:continue
        for ci in combinations(range(n),c):
            w=tuple(int(i in ci) for i in range(n))
            if any(w[i] and w[(i-1)%n] and w[(i+1)%n] for i in range(n)):continue
            if any(not (w[i] or w[(i+1)%n] or w[(i+2)%n]) for i in range(n)):continue
            bs=[i for i in range(n) if not w[i]]
            for hs in product((0,1),repeat=b):
                hc=dict(zip(bs,hs))
                if any((i+1)%n in hc and hc[(i+1)%n]!=hc[i] for i in bs):continue
                # retain all labels; no isomorphism pruning required.
                out.add((w,tuple((i,hc[i],1) for i in bs),(),True))
    return sorted(out)

# X,Y=0,1; B=2; C=3; far leaf=4; leaf at mark=5.
# Group: colors, edges, marks charged to group, marks eligible to charge to connector.
SPECIAL=[
    ((1,0,0,1), ((0,1),(0,2),(0,3)), (1,), (2,3)),
    ((1,0,0,1,1), ((0,1),(0,2),(0,3),(0,4)), (1,3,4), (2,)),
    ((1,0,0,1,1), ((0,1),(0,2),(0,3),(3,4)), (1,3,4), (2,)),
]
REG=[None]
for h in (0,1):
    REG.append(((0,0),((0,h,0),(1,h,0)),()))
    REG.append(((0,0,0),((0,h,0),(1,h,1),(2,h,0)),()))
REG.append(((0,0),((0,1,0),(1,1,1),(1,1,1)),()))

def graph(n,edges):
    a=[0]*n
    for u,v in edges:
        if u==v or (a[u]>>v)&1:raise ValueError((u,v,'loop/duplicate'))
        a[u]|=1<<v;a[v]|=1<<u
    return a

def components(a):
    remain=(1<<len(a))-1;c=0
    while remain:
        seen=remain&-remain;front=seen;c+=1
        while front:
            u=front&-front;front^=u;z=a[u.bit_length()-1]&~seen
            seen|=z;front|=z
        remain&=~seen
    return c

def paths(a,u,d,seen=None):
    if d==0:return 1<<u
    if seen is None:seen=1<<u
    nxt=a[u]&~seen
    if d==1:return nxt
    ans=0
    while nxt:
        bit=nxt&-nxt;nxt^=bit
        ans|=paths(a,bit.bit_length()-1,d-1,seen|bit)
    return ans

def masks(a):
    ans=[]
    for i,adj in enumerate(a):
        p=paths(a,i,5)
        if p&adj:return None
        ans.append(p)
    return ans

def add_hubs(lab,E):
    n=len(lab);x=n;y=n+1;k=n+2
    e=list(E)+[(x,y)]
    e.extend((i,x+h) for i,h in enumerate(lab) if h<2)
    for _ in range(2):
        e.extend(((x,k),(k,k+1),(k+1,k+2),(k+2,y)));k+=3
    return graph(k,e)

def saturated(a):
    ps=masks(a)
    return ps is not None and all(p==((1<<len(a))-1)&~(a[i]|(1<<i)) for i,p in enumerate(ps))

def bases(si,pcs,regular):
    sl,es,ml,eligible=SPECIAL[si]
    lab=list(sl); E=list(es); leafmarks=list(ml); charged_ports=[]; free_ports=[]; portids=[]
    allpcs=pcs+([regular] if regular else [])
    for j,piece in enumerate(allpcs):
        w,P,F=piece[:3]
        cyc=len(piece)==4
        n=len(lab);lab.extend(2+t for t in w)
        E.extend((n+i,n+i+1) for i in range(len(w)-1))
        if cyc:E.append((n+len(w)-1,n))
        for t in F:E.append((n+t,len(lab)));lab.append(4)
        ids=[]
        for i,h,z in P:
            q=(n+i,h,j,len(ids))
            (charged_ports if z else free_ports).append(q);ids.append(q)
        portids.append(ids)
    merges={};force_free={};force_charge={}
    for j,piece in enumerate(allpcs):
        w,P,F=piece[:3]
        if w==(0,0,0):
            l,r=[q for q in portids[j] if q in free_ports]
            merges[r]=l
    if regular:
        rp=portids[-1]
        if len(regular[0])==2 and len(regular[1])==2:merges[rp[1]]=rp[0]
        elif len(regular[0])==2:
            if si!=0:return
            force_free[rp[0]]=0;force_charge[rp[1]]=3
    assignment={};used=set(ml)
    def cp(i):
        if i==len(charged_ports):
            yield from fp(0,[a for a in range(len(sl)) if a not in used]);return
        q=charged_ports[i];u,h,j,k=q
        opts=[a for a in eligible if a not in used and sl[a]==h]
        if q in force_charge:opts=[a for a in opts if a==force_charge[q]]
        else:opts.append(None)
        for a in opts:
            new=a is None
            if new:a=len(lab);lab.append(h)
            assignment[q]=a;used.add(a);E.append((u,a));leafmarks.append(a)
            yield from cp(i+1)
            leafmarks.pop();E.pop();used.remove(a);del assignment[q]
            if new:lab.pop()
    def fp(i,free):
        if i==len(free_ports):
            n=len(lab);ll=tuple(lab)+(5,)*len(leafmarks)
            ee=tuple(E)+tuple((a,n+i) for i,a in enumerate(leafmarks))
            try:a=graph(len(ll),ee)
            except ValueError:return
            m=components(a);rank=len(ee)-len(ll)+m
            if rank>1:return
            leafmask=sum(1<<v for v,t in enumerate(ll) if t>=4)
            coredeg=[(a[i]&~leafmask).bit_count()+int(t<2) for i,t in enumerate(ll)]
            for i,t in enumerate(ll):
                if t<4:continue
                support=(a[i]&-a[i]).bit_length()-1
                if any(coredeg[j]==2 and j not in free for j in range(len(ll)) if ll[j]<4 and a[support]>>j&1):return
            yield ll,ee,tuple(free),m,rank;return
        q=free_ports[i];u,h,j,k=q
        if q in merges:
            opts=[assignment[merges[q]]]
            if lab[opts[0]]!=h:return
        elif q in force_free:
            opts=[force_free[q]] if force_free[q] in free else []
        else:opts=[a for a in free if lab[a]==h]+[None]
        for a in opts:
            new=a is None
            if new:a=len(lab);lab.append(h);free.append(a)
            assignment[q]=a;E.append((u,a))
            yield from fp(i+1,free)
            E.pop();del assignment[q]
            if new:free.pop();lab.pop()
    yield from cp(0)

def neutral_options(lab,free,budget):
    opts=[]
    for h in (0,1):
        v=[i for i in free if lab[i]==h]
        for pair in combinations(v,2):opts.append((1,False,pair))
        for k in range(2,min(len(v),budget+1)+1):
            for S in combinations(v,k):opts.append((k-1,True,S))
    return opts

def extensions(lab,E,free,m,rank):
    budget=m-rank
    opts=neutral_options(lab,free,budget)
    def rec(lab,E,left,at):
        if left==0:
            if components(graph(len(lab),E))==1:yield lab,E
            return
        for i in range(at,len(opts)):
            cost,star,S=opts[i]
            if cost>left:continue
            ll=list(lab);ee=list(E)
            if star:
                v=len(ll);ll.append(ll[S[0]]);pairs=[(v,u) for u in S]
            else:pairs=[S]
            for u,v in pairs:
                n=len(ll);ll.extend((2,2));ee.extend(((u,n),(n,n+1),(n+1,v)))
            if masks(add_hubs(ll,ee)) is None:continue
            yield from rec(ll,ee,left-cost,i if star else i+1)
    yield from rec(lab,E,budget,0)

def possible_base(lab,E,free):
    a=add_hubs(lab,E);ps=masks(a)
    if ps is None:return False
    # For paths between old vertices a new full link costs 3; traversing
    # a new star center via two links costs >=6. Via its hub it
    # gives a length-four connection from a free mark to that hub. Allow
    # all such length-four connections and all direct length-three links,
    # with walks for their remaining length (safe relaxation).
    repair=[0]*len(a)
    for h in (0,1):
        v=[i for i in free if lab[i]==h]
        r1={i:a[i] for i in v};r2={i:0 for i in v}
        hub=len(lab)+h
        if len(v)>=2:
            for i in v:
                # old i -- 3-link -- new mark -- hub: length 4
                for x,y in ((i,hub),(hub,i)):
                    repair[x]|=a[y]
                    bit=a[x]
                    while bit:
                        k=bit&-bit;bit^=k;repair[k.bit_length()-1]|=1<<y
        for i in v:
            bit=a[i]
            while bit:
                j=bit&-bit;bit^=j;r2[i]|=a[j.bit_length()-1]
        for i,j in combinations(v,2):
            for x,y in ((i,j),(j,i)):
                repair[x]|=r2[y]
                bit=r1[x]
                while bit:
                    k=bit&-bit;bit^=k;repair[k.bit_length()-1]|=r1[y]
                bit=r2[x]
                while bit:
                    k=bit&-bit;bit^=k;repair[k.bit_length()-1]|=1<<y
    allmask=(1<<len(a))-1
    return all((ps[i]|repair[i]|adj|(1<<i))&allmask==allmask for i,adj in enumerate(a))

def main(start=0,stop=None,mode=1):
    L1,L2=library(1),library(2)
    print('libraries',len(L1),len(L2),flush=True)
    if mode==1:
        families=[[p] for p in L2]+[list(p) for p in combinations_with_replacement(L1,2)]
    else:
        C1,C2=cyclic_library(1),cyclic_library(2)
        print('cyclic libraries',len(C1),len(C2),flush=True)
        families=[[p] for p in C2]+[[p,q] for p in C1 for q in L1]
    cnt=Counter();t=time.time();survivors=[]
    for i in range(start,len(families) if stop is None else min(stop,len(families))):
        pcs=families[i]
        for si in range(len(SPECIAL)):
            for reg in (REG if mode==1 else [None]):
                for lab,E,free,m,rank in bases(si,pcs,reg):
                    cnt['base']+=1
                    if not possible_base(lab,E,free):continue
                    cnt['possible_base']+=1
                    for ll,ee in extensions(lab,E,free,m,rank):
                        cnt['final']+=1
                        a=add_hubs(ll,ee)
                        if saturated(a):
                            n=len(a);e=sum(x.bit_count() for x in a)//2
                            cnt['survivors']+=1
                            survivor=(n,e,3*e-4*n+3,tuple(ll),tuple(ee))
                            survivors.append(survivor);print('SURVIVOR',survivor,flush=True)
        if i%100==0:print('family',i,'/',len(families),dict(cnt),'sec',round(time.time()-t,2),flush=True)
    print('DONE',start,stop,len(families),dict(cnt),'sec',round(time.time()-t,2),flush=True)
    return survivors
if __name__=='__main__':
    import sys
    main(*map(int,sys.argv[1:]))
