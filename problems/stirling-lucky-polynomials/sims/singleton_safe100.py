#!/usr/bin/env python3
"""Integer certificates for paired cyclic singleton flips, P47."""
from collections import Counter, defaultdict, deque
from itertools import product
import argparse


def step(S,g):
    return tuple(sorted([x+2*(x>g) for x in S]+[g+1,g+2])[1:])


def expand(D,s):
    out=Counter()
    for S,v in D.items():
        h=S[0] if S else 1
        for g in range(2*len(S)+1):
            if ('A' if g<h else 'B')==s:
                out[step(S,g)]+=v
    return out


def histories(w):
    D=Counter({():1})
    for s in w: D=expand(D,s)
    return D


def encode(S): return sum(1<<(x-1) for x in S)


def transport(p, num=27, den=25):
    # scaled capacities, not floating optimization
    L,R=histories(p+'AA'),histories(p+'BA')
    M=2*(len(p)+2)+1
    source,sink=('s',),('t',)
    cap=defaultdict(Counter)
    def add(u,v,c): cap[u][v]+=c; cap[v][u]+=0
    for S,v in L.items(): add(source,('L',S),num*v*(M-S[0]))
    for T,v in R.items(): add(('R',T),sink,den*v*(M-T[0]))
    tot=sum(cap[source].values())
    for S in L:
        for T in R:
            if all(a<=b for a,b in zip(S,T)): add(('L',S),('R',T),tot)
    flow=0
    while True:
        parent={source:None}; Q=deque([source])
        while Q and sink not in parent:
            u=Q.popleft()
            for v,c in cap[u].items():
                if c>0 and v not in parent: parent[v]=u; Q.append(v)
        if sink not in parent: break
        u=sink; delta=tot
        while u!=source: delta=min(delta,cap[parent[u]][u]);u=parent[u]
        u=sink
        while u!=source:
            v=parent[u];cap[v][u]-=delta;cap[u][v]+=delta;u=v
        flow+=delta
    assert flow==tot,(p,flow,tot)
    E=[]
    for S in L:
        for T in R:
            c=cap[('R',T)][('L',S)]
            if c: E.append((encode(S),encode(T),c))
    return sorted(E),flow


def ballot(w):
    h=0
    for s in w:
        h+=1 if s=='A' else -1
        if h<0:return False
    return True


def singleton(w):
    assert w.count('A')==w.count('B')+1
    u=[i for i,s in enumerate(w) if s=='A' and ballot(w[i+1:]+w[:i])]
    assert len(u)==1
    return u[0]


def verify(nmax):
    # Enumerate literal gap histories compressed only by word and final state.
    D={'':Counter({():1})};pairs=0;cells=0
    for n in range(1,nmax+1):
        E={}
        for w,d in D.items():
            for s in 'AB':
                q=expand(d,s)
                if q:E[w+s]=q
        D=E
        H={w:sum(d.values()) for w,d in D.items()}
        row=Counter()
        for w,v in H.items():row[w.count('B')]+=v
        if n>=3:
            for j in range((n-3)//2+1):assert row[j+1]>row[j],(n,j)
        if n<9:continue
        # All singleton cylinders from AA and the fixed four-sign AB prefixes.
        ps=['AA']+['AB'+''.join(x) for x in product('AB',repeat=2)]
        for p in ps:
            N=n-len(p)
            if N<3 or N%2==0:continue
            for u in product('AB',repeat=N):
                w=''.join(u)
                if w.count('A')!=w.count('B')+1:continue
                i=singleton(w)
                v=w[:i]+'B'+w[i+1:]
                if i<N-1:
                    assert 25*H[p+v]>=27*H[p+w],(p,w,v)
                    cells+=1
                else:
                    assert w[-2:]=='BA'
                    wp=w[:-2]+'AB';ip=singleton(wp)
                    assert ip<N-1
                    vp=wp[:ip]+'B'+wp[ip+1:]
                    assert 25*(H[p+w]-H[p+v])<2*H[p+wp]
                    assert H[p+v]+H[p+vp]>H[p+w]+H[p+wp]
                    pairs+=1
    print('paired singleton checks',pairs,'nonterminal checks',cells,'rows through',nmax,'PASS')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--nmax',type=int,default=10);ap.add_argument('--lean',action='store_true');a=ap.parse_args()
    for p in ('AA','AAA','AAB','ABA'):
        E,F=transport(p)
        print(p,'scaled flow',F,'edges',len(E))
        if a.lean:
            print('def cert'+p+' : List Edge := [')
            print(',\n'.join('  '+', '.join(str(x).replace(' ','') for x in E[i:i+5]) for i in range(0,len(E),5)))
            print(']')
    for n in range(9,201):
        for h in range(1,n):
            d=n-1-h
            assert 25*(n-2-d*d)<h*(3*n-4+d)
    print('scalar diagnostics PASS')
    verify(a.nmax)

if __name__=='__main__':main()
