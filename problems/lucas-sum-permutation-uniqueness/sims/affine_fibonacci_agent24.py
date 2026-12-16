from collections import deque
from random import Random

def unique(k,S):
    if k==0: return True, frozenset()
    a=[set() for _ in range(k+1)]; b=[set() for _ in range(k+1)]
    for s in S:
        for i in range(max(1,s-k),min(k,s-1)+1):
            j=s-i; a[i].add(j); b[j].add(i)
    q=deque(i for i in range(1,k+1) if len(a[i])==1)
    used=set(); n=0
    while q:
        i=q.popleft()
        if len(a[i])!=1: continue
        j=a[i].pop(); n+=1; used.add(i+j)
        for x in b[j]:
            if x!=i:
                a[x].discard(j)
                if len(a[x])==1: q.append(x)
        b[j].clear()
    return n==k, frozenset(used) if n==k else frozenset()

def sequence(c,a,b,rng,limit=800):
    # Random feasible prefix reaching a,b; may omit the artificial target -c.
    S=[2]
    while S[-1]<a: S.append(rng.randrange(S[-1]+1,min(2*S[-1],a)+1))
    S.append(b)
    while S[-1]<limit:
        f=S[-1]+S[-2]+c
        if not S[-1]<f<=2*S[-1]: return None
        S.append(f)
    return S

def run():
    rng=Random(24); checks=0; cases=0; unique_count=0; negative=0; positive=0; absent=0
    for c in range(-8,9):
        for _ in range(8):
            a=rng.randrange(max(2,abs(c)+2),max(3,abs(c)+15)); b=rng.randrange(a+1,2*a+1)
            S=sequence(c,a,b,rng)
            if not S: continue
            cases+=1; negative+=c<0; positive+=c>0; absent+=c<=-2 and -c not in S
            T=sorted(set(S)|({-c} if c<=-2 else set()))
            cache={}
            def U(k,A):
                key=(k,A is T)
                if key not in cache: cache[key]=unique(k,A)
                return cache[key]
            for j in range(4,len(S)-1):
                J,I,H,G,F,N=S[j-4:j+2]
                # Explicit sufficient local large-scale conditions.
                if F!=G+H+c or G!=H+I+c or H!=I+J+c or N!=F+G+c: continue
                h=F-G; d=max(0,-c)
                if not (h>I and 2*h>G and 2*H-F<2 and G//2<h and (G-1)//2<h and I>d and H>d): continue
                if c>0 and not (G>H+c-1 and G<=2*H and H>I+c-1 and H<=2*I and I>J+c-1 and I<=2*J): continue
                for k in range((F+1)//2,(N-1)//2+1):
                    if k>340: break
                    got,used=U(k,S); gotT,usedT=U(k,T)
                    t=F-1-k
                    expect=False
                    if k>=G and H<=2*t<G:
                        ok,lo=U(t,T)
                        expect=ok and I not in lo and (d<2 or d not in lo)
                    assert got==gotT==expect,(c,S,j,k,t,got,gotT,expect)
                    if got:
                        assert G not in used and (d<2 or d not in used)
                        assert G not in usedT and (d<2 or d not in usedT)
                        unique_count+=1
                    checks+=1
    print(dict(cases=cases,negative=negative,positive=positive,artificial_absent=absent,checks=checks,unique=unique_count,status='PASS'))
if __name__=='__main__': run()
