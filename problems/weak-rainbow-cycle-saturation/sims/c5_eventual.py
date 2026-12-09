"""Exact certificate for eventual C5 formula at every n >= 36."""
from cycle_cegis import solve,attach

def chain(t,k=4):
    E=[]; n=1; h=0
    for _ in range(t):
        E=attach(E,n,h,2*k)
        h=n+k-1; n+=2*k-1
    return E,n

def seed(b):
    E,n=chain(5)
    assert n==36 and 36<=b<=42
    if b>n:
        P=[0]+list(range(n,b))+[1]
        E+=list(zip(P,P[1:]))
    return E

if __name__=='__main__':
    for b in range(36,43):
        E=seed(b); F=attach(E,b,4,8)
        assert len(E)==b-1+(b+5)//7
        assert all(tuple(sorted(e)) not in {tuple(sorted(f)) for f in E} for e in [(1,3),(3,5)])
        a,seq,s=solve(b,E,list(range(len(E))),4)
        c,seq2,s2=solve(b+7,F,list(range(len(F))),4)
        assert a and c,(b,a,c)
        print('b',b,'seed edges',len(E),'seed steps',len(seq),'extension steps',len(seq2),'stats',s,s2,flush=True)
