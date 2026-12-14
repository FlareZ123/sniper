#!/usr/bin/env python3
"""Exact rank-two quadratic-square census (standard library only).
Colors are F2^2, vectors are bit masks. No group database or solver.
The manuscript proves that only dimensions 2 through 4 are necessary.
"""
from itertools import product

def good(a,b,c):
    return not a or not b or a==b or c in (0,a,b)

def admissible(q):
    return all(good(q[x],q[y],q[x^y]) for x in range(len(q)) for y in range(x))

def polar(q,x,y):
    return q[x]^q[y]^q[x^y]

def extend(q,square,cross):
    vals=[0]*len(q)
    for i in range(1,len(q)):
        bit=i&-i
        vals[i]=vals[i^bit]^cross[bit.bit_length()-1]
    return q+tuple(a^square^b for a,b in zip(q,vals))

def forms(n):
    if n==2:
        yield (0,1,2,0)
        yield (0,1,2,1)
    else:
        for q in forms(n-1):
            for w,*bs in product(range(4),repeat=n):
                Q=extend(q,w,bs)
                if admissible(Q): yield Q

def nondegenerate(q):
    return all(any(polar(q,x,y) for y in range(len(q))) for x in range(1,len(q)))

def index2(q):
    return any(all(not c or (x&u).bit_count()%2==1 for x,c in enumerate(q))
               for u in range(1,len(q)))

def orbit(q):
    n=(len(q)-1).bit_length()
    transformations=[]
    for i in range(n-1):
        a,b=1<<i,1<<(i+1)
        transformations.append(tuple(x^a^b if bool(x&a)!=bool(x&b) else x
                                     for x in range(len(q))))
    for i in range(n):
        j=(i+1)%n
        transformations.append(tuple(x^(1<<j) if x&(1<<i) else x for x in range(len(q))))
    seen={q}; queue=[q]
    for r in queue:
        images=[tuple(r[i] for i in p) for p in transformations]
        images += [tuple((0,2,1,3)[c] for c in r),tuple((0,3,2,1)[c] for c in r)]
        for s in images:
            if s not in seen: seen.add(s); queue.append(s)
    return seen

def local_interaction():
    checked=hits=0
    for c,w,bx,by,k in product(range(2),range(4),range(4),range(4),range(1,4)):
        d=3^c
        if bx in (0,d) and by in (0,d): continue
        checked+=1
        q=extend(extend((0,1,2,c),w,(bx,by)),0,(0,0,k))
        if admissible(q):
            hits+=1
            assert k==d and bx not in (0,d) and ((by not in (0,d))==(c==0))
    assert (checked,hits)==(288,24)
    return checked,hits

def main():
    print('local interaction:',local_interaction())
    Q=set(); counts=[]
    for n in (2,3,4):
        q=list(forms(n))
        good=[v for v in q if nondegenerate(v)]
        bad=[v for v in good if not index2(v)]
        Q.update(bad)
        counts.append((n,len(q),len(good),len(bad)))
    assert counts==[(2,2,2,1),(3,64,56,52),(4,1664,960,960)]
    print('dim, admissible, zero radical, no index2:',counts)
    reps=[]
    while Q:
        q=min(Q,key=lambda v:(len(v),v))
        o=orbit(q); hits=len(o&Q); Q-=o
        n=(len(q)-1).bit_length()
        sq=[q[1<<i] for i in range(n)]
        po=[polar(q,1<<i,1<<j) for i in range(n) for j in range(i+1,n)]
        reps.append((n,tuple(sq),tuple(po),tuple(q.count(i) for i in range(4)),len(o),hits))
    expected=[
      (2,(1,2),(2,),(1,2,1,0),18,1),
      (3,(1,2,0),(3,1,3),(4,2,2,0),504,12),
      (3,(1,2,0),(3,0,1),(3,3,1,1),504,20),
      (3,(1,2,1),(3,1,2),(2,4,2,0),504,20),
      (4,(1,2,0,0),(3,1,1,2,3,0),(8,4,2,2),15120,384),
      (4,(1,2,0,0),(3,1,0,3,2,1),(6,6,4,0),15120,384),
      (4,(1,2,0,1),(3,0,1,0,2,3),(4,6,6,0),5040,192)]
    assert reps==expected
    assert len({(n,fs[0],tuple(sorted(fs[1:]))) for n,s,p,fs,o,h in reps})==7
    for x in reps: print(x)
    print('PASS: local interaction and seven complete distinct cores')

if __name__=='__main__': main()
