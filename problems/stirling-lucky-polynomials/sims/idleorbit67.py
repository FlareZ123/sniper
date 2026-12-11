"""Independent exact check of the idle-root orbit and full e=2 bound."""
from anchor_bound67 import *


def augmented(st,d):
    z,q,p,e,T,S,B,R,top=st
    U,C=bound(st,d)
    if d%2==0 and len(S[0])==1 and T and S[0][0]<min(T) and all(min(T) not in pair for pair in R):
        A=Fraction(0)
        for j in C:
            assert j not in (S[0][0],min(T))
            h=hook(tuple(i for i in T if i!=j),tuple(i for i in S[0] if i!=j))
            A+=Fraction(h,2**(len(R)-sum(j in pair for pair in R)+1))
        U=min(U,A)
    return U


def check(nmax=8):
    states=histories=words=e2words=hard=orbits=0
    for n in range(1,nmax+1):
        for c in product(range(3),repeat=n):
            if c[-1]==0:continue
            st=state(c);z,q,p,e,T,S,B,R,top=st
            active=bool(T and len(S[0])==1 and S[0][0]<min(T) and all(min(T) not in pair for pair in R))
            if not active and e!=2:continue
            C=Counter();seen=set();rep={j:j for j in range(len(c))}
            if active:
                for a,b in R:rep[b]=a
                rep[S[0][0]]=min(T)
            for w,h,ep in hist(c):
                C[w]+=1
                if active:
                    seq=tuple(rep[j] for j,d in zip(h,w) if d%2==0)
                    key=(w,seq);assert key not in seen,(c,w,h,key)
                    seen.add(key);orbits+=1
            states+=1;histories+=sum(C.values());words+=len(C)
            for w,k in C.items():
                d=next((x for x in w if x>=2),None)
                if d is None:continue
                A=augmented(st,d);assert k<=A,(c,w,k,A)
                if e==2:
                    e2words+=1
                    if bound(st,d)[0]>factorial((p+1)//2):hard+=1
                    assert A<=factorial((p+1)//2),(c,w,A,st)
        print(n,states,histories,words,e2words,hard,orbits,flush=True)
if __name__=='__main__':check()
