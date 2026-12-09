#!/usr/bin/env python3
"""Exact enumeration of normalized coherent co-deletion charts, N=p+q+2.
Each chart is encoded by its p low elements and sole middle element.
Reversal is quotiented only for p=q and signed=True. The chart deleting 0
is fixed, without loss by relabeling; other charts are oriented to it.
"""
import argparse

def bits(mask):
    while mask:
        x=mask&-mask; yield x.bit_length()-1; mask-=x

def solve(p,q,signed=False):
    if signed and p!=q: raise ValueError('reversal requires equal blocks')
    m=p+q; n=m+2; full=(1<<n)-1
    f=[full^(1<<i) for i in range(n)]
    L=sum(1<<j for j in range(1,p+1)); z=p+1
    chart0=(L,z); H=f[0]^L^(1<<z)
    def cut(chart,j):
        low,piv=chart; jbit=1<<j
        return (low^jbit^(1<<piv)) if (low&jbit) else low
    def equiv(a,b,base): return a==b or (signed and a==(base^b))
    domains=[[chart0]]
    for i in range(1,n):
        X=cut(chart0,i); Y=(f[0]&f[i])^X
        opts=[(X,0)]
        opts += [(X^(1<<x)^1,x) for x in bits(X)]
        opts += [(X,y) for y in bits(Y)]
        assert len(opts)==m+1
        domains.append(opts)
    gluable=set()
    def add_global(low,a,b,high):
        o=list(bits(low))+[a,b]+list(bits(high)); assert len(set(o))==n
        charts=[]
        for i in range(n):
            v=[x for x in o if x!=i]; cl=(sum(1<<x for x in v[:p]),v[p])
            if signed and i and cut(cl,0)!=cut(chart0,i):
                v=v[::-1]; cl=(sum(1<<x for x in v[:p]),v[p])
            assert cl in domains[i]
            charts.append(cl)
        gluable.add(tuple(charts))
    add_global(L,0,z,H); add_global(L,z,0,H)
    for a in bits(L): add_global(L^(1<<a)^1,a,z,H)
    for b in bits(H): add_global(L,z,b,H^(1<<b)^1)
    assert len(gluable)==n
    comp={}
    for i in range(1,n):
        for j in range(1,n):
            if i==j: continue
            base=f[i]&f[j]
            comp[i,j]=[sum(1<<b for b,B in enumerate(domains[j]) if equiv(cut(A,j),cut(B,i),base)) for A in domains[i]]
    choices=[0]+[-1]*(n-1)
    count=bad=0; witness=None; observed=set()
    def dfs(active):
        nonlocal count,bad,witness
        if not active:
            cs=tuple(domains[i][choices[i]] for i in range(n)); count+=1
            if cs not in gluable:
                bad+=1
                if witness is None: witness=cs
            else: observed.add(cs)
            return
        i,avail=min(active.items(),key=lambda t:(t[1].bit_count(),t[0]))
        for a in bits(avail):
            new={j:d&comp[i,j][a] for j,d in active.items() if j!=i}
            if all(new.values()):
                choices[i]=a; dfs(new)
        choices[i]=-1
    dfs({i:(1<<len(domains[i]))-1 for i in range(1,n)})
    assert observed==gluable
    print(f'{"J" if signed else "I"} p={p} q={q} N={n}: coherent={count}, gluable={len(gluable)}, obstructing={bad}',flush=True)
    if witness:
        print('  witness:', [''.join(str(x)+',' for x in list(bits(a))+[z]+list(bits(f[i]^a^(1<<z))))[:-1] for i,(a,z) in enumerate(witness)],flush=True)
    return count,bad

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--max-m',type=int,default=10);a.add_argument('--max-r',type=int,default=10); args=a.parse_args()
    for m in range(2,args.max_m+1):
        for p in range(1,m//2+1):
            c,b=solve(p,m-p); assert b==0
    for r in range(2,args.max_r+1):
        c,b=solve(r,r,True); assert (b>0)==(r==2)
