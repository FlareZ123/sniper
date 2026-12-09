"""Exact degree-13 mixed-rank-six witnesses. No external dependencies."""
from itertools import product
import sys

WITNESSES = {
 3: (7, [(1,0),(0,1),(493009,1510990),(498429,705467),(1390473,650195),(788654,1541657)]),
 4: (6125881, [(1,0),(0,1),(290377,4658453),(15336210,11397628),(65241884,1863088),(41481990,17400319)]),
 5: (42, [(1,0),(0,1),(107012639,53762503),(484912837,374427682),(1085338222,167056961),(731829978,377383625)]),
 7: (52, [(1,0),(0,1),(32152688999,72551881509),(58522052455,49240327368),(89640187232,26494202683),(71198392604,93418739113)]),
 8: (83, [(1,0),(0,1),(248688537258,221615059940),(63483551219,365306158526),(493309685869,547785000143),(227446455905,338099992541)]),
}

def check(q,low,G,m=13):
    def add(a,b):return a^b if q in (4,8) else (a+b)%q
    def neg(a):return a if q in (4,8) else -a%q
    def mul(a,b):
        if q not in (4,8):return a*b%q
        z=0
        while b:
            if b&1:z^=a
            b>>=1;a<<=1
            if a&q:a^=q|3
        return z
    def digits(a):
        x=[]
        for _ in range(m):x.append(a%q);a//=q
        assert a==0
        return x
    def enc(a):
        z=0
        for x in reversed(a):z=z*q+x
        return z
    f=digits(low)+[1];red=[neg(x) for x in f[:-1]]
    def plus(a,b):return [add(x,y) for x,y in zip(a,b)]
    def smul(a,c):return [mul(x,c) for x in a]
    def shift(a):return plus([0]+a[:-1],smul(red,a[-1]))
    def times(a,b):
        z=[0]*m
        for x in b:z=plus(z,smul(a,x));a=shift(a)
        return z
    def powK(a,k):
        z=[1]+[0]*(m-1)
        while k:
            if k&1:z=times(z,a)
            a=times(a,a);k>>=1
        return z
    for a in range(q):
        z=0
        for x in reversed(f):z=add(mul(z,a),x)
        assert z
    assert powK(digits(q),q**m)==digits(q) # prime degree, no linear factors => irreducible
    g=[(digits(x),digits(y)) for x,y in G]
    ds=[[plus(times(x,v),smul(times(y,u),neg(1))) for u,v in g] for x,y in g]
    def rank(xs):
        piv={}
        for x in xs:
            for i in reversed(range(m)):
                if not x[i]:continue
                if i not in piv:
                    inv=next(y for y in range(1,q) if mul(x[i],y)==1)
                    piv[i]=smul(x,inv);break
                x=plus(x,smul(piv[i],neg(x[i])))
        return len(piv)
    count=0
    for k in range(6):
        for tail in product(range(q),repeat=5-k):
            u=[0]*k+[1]+list(tail);D=[]
            for j in range(6):
                if j==k:continue
                z=[0]*m
                for i in range(k,6):z=plus(z,smul(ds[i][j],u[i]))
                D.append(z)
            assert rank(D+[shift(d) for d in D])==10,(q,u)
            count+=1
    assert count==(q**6-1)//(q-1)
    print('PASS q=',q,'directions=',count,flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:]) if len(sys.argv)>1 else WITNESSES:
        check(q,*WITNESSES[q])
