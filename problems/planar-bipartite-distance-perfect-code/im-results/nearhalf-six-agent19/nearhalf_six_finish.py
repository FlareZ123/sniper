#!/usr/bin/env python3
"""Exact post-filter of the six-split disk word census. Standard library only."""
import collections as C, functools as F, itertools as I, sys
import nearhalf_six as A

@F.lru_cache(maxsize=500000)
def matching_score(w):
    if not w:return 0
    t,c=w[0];best=(t in 'CE')+matching_score(w[1:])
    if t not in 'ADF':return best
    for i,(u,d) in enumerate(w[1:],1):
        if c==d and t+u in ('AA','AF','FA','DF','FD','FF'):
            best=max(best,1+matching_score(w[1:i])+matching_score(w[i+1:]))
    return best

def demand(w):
    cnt=C.Counter(t for t,c,s in w)
    K=2*cnt['F']+cnt['C']+cnt['A']+cnt['E']-cnt['D']-2*cnt['B'];assert K%3==0
    by=C.Counter(t for t,i,s in w if i==0)
    u=by['F']+by['C']-by['B'];v=by['F']+by['A']+by['E']-by['D']-by['B']
    r=max(0,-u,-v);r+=r%2
    return K,u,v,r

def matching_valid(w):
    K,u,v,r=demand(w)
    return u==v==0 or 3*matching_score(tuple((t,c) for t,c,s in w))>=3*r+K+6

def heights():
    def go(h):
        i=len(h)
        if i==9:
            yield h;return
        prev=[h[i-1]] if i%3 else []
        if i>=3:prev.append(h[i-3])
        for k in range(max(prev),min(prev)+2):yield from go(h+(k,))
    return list(go((0,)))

def mate(x):return 2-x if x>=0 else -3-x

def hletter(x,y,h):
    u,v=abs(x),abs(y);z=h[u+3*v]
    return z if ((x<0 and h[u-1+3*v]!=z)!=(y<0 and h[u+3*(v-1)]!=z)) else None

ALL=heights();assert len(ALL)==82
H=[h for h in ALL if all(h[r-1+3*r]==h[r+3*(r-1)] for r in (1,2))];assert len(H)==40
# All local height laws (and the additional invisibility condition).
for h in ALL:
    for a,b in I.product(A.Q,repeat=2):
        for s in (0,1):
            x,y=(a,b) if s==0 else (tuple(map(mate,a)),tuple(map(mate,b)))
            l=[z for u,v in zip(x,y) if (z:=hletter(u,v,h)) is not None]
            assert not l or len(l)==2 and l[0]==l[1]
for h in H:
    for x in range(-2,3):assert hletter(x,x,h) is None

A.AB.update({'U':(-1,1),'V':(-2,2)})
for t in 'UV':
    for c,s in I.product(range(3),range(2)):A.INV[t,c,s]=A.inv(t,c,s)

def letter(t,s,h):
    x,y=A.AB[t]
    if s:x,y=mate(x),mate(y)
    return hletter(x,y,h)

L={(t,s,i):letter(t,s,h) for t,s,i in I.product(A.AB,range(2),range(len(H))) for h in [H[i]]}
P={(t,s):sum(1<<(5*i+z) for i in range(len(H)) if (z:=L[t,s,i]) is not None) for t in A.AB for s in range(2)}

def emptyword(w):
    stack=[]
    for a in w:
        if stack and stack[-1]==a:stack.pop()
        else:stack.append(a)
    return not stack

def changed_word(w):
    out=[]
    for t,c,s in w:
        x,y=A.AB[t]
        if (x<0)!=(y<0):
            h=abs(x)+abs(y);out.append(h if s==0 else 5-h)
    return out

def options_parity(k):return (0,1) if k else (0,)

@F.lru_cache(None)
def parity(w,r,u,v,mode):
    c=w[0][1];z=0;q=0
    for t,i,s in w:z^=P[t,s];q^=A.INV[t,c,s]
    for bs in I.product(*(options_parity(x) for x in (r,u,v))):
        z1=z;q1=q
        for t,k,b in zip('FUV',(r,u,v),bs):
            if b:z1^=P[t,0];q1^=A.INV[t,c,0]
            if (k-b)%2:z1^=P[t,1];q1^=A.INV[t,c,1]
        # Constant edges can transport individual ring parity. Only the pairwise
        # difference is an invariant of the monochromatic component.
        if (not mode or z1==0) and ((q1>>(2*c))^(q1>>(2*((c+1)%3))))&3 == 0 and q1>>6==0:return True
    return False

@F.lru_cache(None)
def block_score(w,mode):
    a,b,c,d,e,f=[sum(t==x for t,i,s in w) for x in 'ABCDEF']
    r=max(0,b-c-f,b+d-a-e-f);r+=(r+a+b+d+f)%2
    # At r+2 all three internal counts are positive; later values have
    # the same parities and cannot make any new side parity possible.
    for r1 in (r,r+2):
        u=r1+f+c-b;v=r1+f+a+e-d-b
        if not parity(w,r1,u,v,mode):continue
        if r1==u==v==0:
            if emptyword(changed_word(w)) and (not mode or all(emptyword([z for t,c,s in w if (z:=L[t,s,i]) is not None]) for i in range(len(H)))):return 0,True
            continue
        return 1-r1,False
    return -1000000,False

@F.lru_cache(maxsize=500000)
def partition_score(w,mode):
    if not w:return 0,True
    pos=[i for i in range(1,len(w)) if w[i][1]==w[0][1]]
    best=-1000000;iso=False
    for mask in range(1<<len(pos)):
        inds=[0]+[p for i,p in enumerate(pos) if mask>>i&1]
        ww=tuple(w[i] for i in inds);s,j=block_score(ww,mode)
        for a,b in zip(inds,inds[1:]+[len(w)]):
            t,k=partition_score(w[a+1:b],mode);s+=t;j &= k
        best=max(best,s);iso |= j
    return best,iso

@F.lru_cache(None)
def valid(w,mode):
    if not w:return True
    K,u,v,r=demand(w);s,iso=partition_score(w,mode)
    if u==v==0 and iso:return True
    return 3*s>=3*r+K+6

def decode(x):return ('ABCDEF'[x//6],x%6//2,x%2)

def main():
    ct=0;ss=[]
    for l in sys.stdin:
        i,*ws=l.strip().split('|');ws=tuple(tuple(decode(int(x)) for x in w.split()) for w in ws)
        ct+=1
        if all(matching_valid(w) for w in ws):ss.append((int(i),ws))
    assert (ct,len(ss))==(43905,142),(ct,len(ss))
    print('noncrossing matching bound survivors',len(ss))
    preliminary=[(i,w) for i,w in ss if all(valid(x,False) for x in w)]
    assert len(preliminary)==136,len(preliminary)
    print('component parity and partition survivors',len(preliminary))
    final=[(i,w) for i,w in preliminary if all(valid(x,True) for x in w)]
    assert not final,final
    print('diagonal-balanced height component survivors',len(final))
    print('PASS: no isolated connected all-split six-T component')

if __name__=='__main__':main()
