#!/usr/bin/env python3
"""Exact transfer maps for width-three concentric ring stacks.
Pair indices 0=01, 1=02, 2=12. -1 means the old path closes.
An omitted ring permits the all-closed map; this is sufficient for the
existence criterion, without claiming it is the only possible map.
"""
from itertools import combinations, product
from collections import deque
P = tuple(combinations(range(3), 2))
ZERO = (-1,-1,-1)

def maps(incoming, shift=0, selected=True):
    if not selected: return (ZERO,)
    I=tuple(sorted(incoming)); O=tuple(v for v in range(6) if v not in I)
    assert len(I)==len(O)==3
    reflect={p for p,(i,j) in enumerate(P) if (I[i]-I[j])%6 in (1,5)}
    result=set()
    for bits in product(range(2),repeat=3):
        n={}
        for i,v in enumerate(I):
            nbr=[(v-1)%6,(v+1)%6]
            if bits[i]: nbr.reverse()
            for p,u in zip((p for p,ij in enumerate(P) if i in ij),nbr):
                n[i,p]=u
        f=[]
        for p,(i,j) in enumerate(P):
            x,y=n[i,p],n[j,p]
            if p in reflect:
                if (x,y)!=(I[j],I[i]): break
                f.append(-1)
            else:
                if x not in O or y not in O or x==y: break
                q=tuple(sorted(((O.index(x)+shift)%3,(O.index(y)+shift)%3)))
                f.append(P.index(q))
        else:
            vals=[x for x in f if x>=0]
            assert len(vals)==len(set(vals))
            result.add(tuple(f))
    assert result
    return tuple(sorted(result))

def image(mask,f):
    return sum(1<<f[i] for i in range(3) if (mask>>i)&1 and f[i]>=0)

def periodic_reset(period):
    """Returns a finite killing word (phase,map) or None for periodic tail.
    Starting at phase zero is enough: from any phase reach phase zero first.
    """
    assert period
    q=deque([(0,7)]); parent={(0,7):None}
    while q:
        phase,mask=q.popleft()
        for f in period[phase]:
            nxt=((phase+1)%len(period),image(mask,f))
            if nxt not in parent:
                parent[nxt]=((phase,mask),f)
                if nxt[1]==0:
                    word=[]
                    while parent[nxt] is not None:
                        old,g=parent[nxt]; word.append((old[0],g)); nxt=old
                    return list(reversed(word))
                q.append(nxt)
    return None

def selftest():
    from periodic_cdc import cap,ring,periodic_decide
    # Independent full path/conflict/mark state machine comparison.
    total=0; positives=0
    for I in combinations(range(6),3):
        gaps=sorted(((I[(i+1)%3]-I[i])%6 for i in range(3)))
        good=0
        for s in range(3):
            fs=maps(I,s)
            word=periodic_reset([fs]); a=word is not None
            b,n=periodic_decide([cap(3,True,I)],[ring(3,I,I,True,s)])
            assert a==b,(I,s,fs,word,a,b)
            if a:
                m=7
                for _,f in word: m=image(m,f)
                assert m==0
                assert len(word)<=2
            good+=a; total+=1; positives+=a
        assert good==(2 if gaps==[1,1,4] else 0),(I,gaps,good)
    assert total==60 and positives==12
    print('All 60 constant selected ring patterns/shifts agree with full state machine; 12 extend.')
    print('A:',maps((0,2,4)), 'C:',maps((0,1,2)), 'M:',maps((0,1,3)))
    # No need to search large omitted-ring state spaces: the explicit arcs give zero.
    assert all(maps(I,s,False)==(ZERO,) for I in combinations(range(6),3) for s in range(3))

if __name__=='__main__': selftest()
