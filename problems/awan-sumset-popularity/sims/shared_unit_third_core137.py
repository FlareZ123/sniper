#!/usr/bin/env python3
"""Exact certificates for shared-unit-third-core-agent137.md, standard library."""
from functools import lru_cache
from itertools import product
from math import comb, gcd, isqrt, prod

# witness of order n-1, and its complete prime factorization
CERT={
199:(3,{2:1,3:2,11:1}),271:(6,{2:1,3:3,5:1}),
13009:(7,{2:4,3:1,271:1}),103:(5,{2:1,3:1,17:1}),
619:(2,{2:1,3:1,103:1}),109621:(10,{2:2,3:3,5:1,7:1,29:1}),
678553991:(11,{2:1,5:1,619:1,109621:1}),455988281953:(5,{2:5,3:1,7:1,678553991:1}),
223:(3,{2:1,3:1,37:1}),367:(6,{2:1,3:1,61:1}),
5728871:(7,{2:1,5:1,7:1,223:1,367:1}),419:(2,{2:1,11:1,19:1}),
475147:(2,{2:1,3:4,7:1,419:1}),8552647:(3,{2:1,3:2,475147:1}),
211:(2,{2:1,3:1,5:1,7:1}),2281:(7,{2:3,3:1,5:1,19:1}),
284924273:(3,{2:4,37:1,211:1,2281:1}),853:(2,{2:2,3:1,71:1}),
13649:(3,{2:4,853:1}),293:(2,{2:2,73:1}),1759:(6,{2:1,3:1,293:1}),
16493:(2,{2:2,7:1,19:1,31:1}),32987:(2,{2:1,16493:1}),
191:(19,{2:1,5:1,19:1}),6113:(3,{2:5,191:1}),3264343:(3,{2:1,3:1,89:1,6113:1}),
198881206009099951:(7,{2:1,3:1,5:2,7:1,1759:1,32987:1,3264343:1}),
5429059161636410462399:(19,{2:1,13649:1,198881206009099951:1}),
317:(2,{2:2,79:1}),1046189:(3,{2:2,11:1,13:1,31:1,59:1}),
197:(2,{2:2,7:2}),101:(2,{2:2,5:2}),809:(3,{2:3,101:1}),
16444106141:(3,{2:2,5:1,7:1,11:1,67:1,197:1,809:1}),
137:(3,{2:3,17:1}),279481:(13,{2:3,3:1,5:1,17:1,137:1}),
1301:(2,{2:2,5:2,13:1}),3257:(3,{2:3,11:1,37:1}),
1372903669:(6,{2:2,3:4,1301:1,3257:1}),194952320999:(7,{2:1,71:1,1372903669:1}),
87728544449551:(6,{2:1,3:2,5:2,194952320999:1}),
119311:(3,{2:1,3:1,5:1,41:1,97:1}),1431733:(2,{2:2,3:1,119311:1}),
233:(3,{2:3,29:1}),314227:(2,{2:1,3:3,11:1,23:2}),585719129:(3,{2:3,233:1,314227:1}),
269:(2,{2:2,67:1}),2153:(3,{2:3,269:1}),3022813:(2,{2:2,3:3,13:1,2153:1}),
443:(2,{2:1,13:1,17:1}),151:(6,{2:1,3:1,5:2}),1279:(3,{2:1,3:2,71:1}),
772517:(2,{2:2,151:1,1279:1}),968736319:(3,{2:1,3:1,11:1,19:1,772517:1}),
70380631047989:(2,{2:2,41:1,443:1,968736319:1}),1409:(3,{2:7,11:1}),
1559:(19,{2:1,19:1,41:1}),860569:(17,{2:3,3:1,23:1,1559:1}),
2333:(2,{2:2,11:1,53:1}),1810409:(3,{2:3,97:1,2333:1}),3620819:(2,{2:1,1810409:1}),
1510323588791711:(21,{2:1,5:1,7:1,11:5,37:1,3620819:1}),
467:(2,{2:1,233:1}),232567:(5,{2:1,3:1,83:1,467:1}),
15583:(5,{2:1,3:1,7:2,53:1}),463:(3,{2:1,3:1,7:1,11:1}),
896369:(3,{2:4,11:2,463:1}),5643119723309:(2,{2:2,101:1,15583:1,896369:1})
}

@lru_cache(None)
def prime(n):
    if n<=100:
        assert n>1 and all(n%d for d in range(2,isqrt(n)+1))
        return True
    a,f=CERT[n]
    assert prod(p**e for p,e in f.items())==n-1 and all(prime(p) for p in f)
    assert pow(a,n-1,n)==1
    assert all(gcd(pow(a,(n-1)//p,n)-1,n)==1 for p in f)
    return True

def factorcheck(n,f):
    assert prod(p**e for p,e in f.items())==n and all(prime(p) for p in f)

def norm(z,d):
    return z[0]**2-d*z[1]**2

def conj(z):
    return z[0],-z[1]

def mul(z,w,d,mod=None):
    a,b=z;c,e=w
    r,s=a*c+d*b*e,a*e+b*c
    return (r,s) if mod is None else (r%mod,s%mod)

def quotient(z,w,d,mod):
    a,b=mul(z,conj(w),d,mod)
    k=pow(norm(w,d),-1,mod)
    return a*k%mod,b*k%mod

def flips(gens,element,primes,d,mod):
    assert [norm(z,d) for z in gens]==primes
    assert all(all(c%p==0 for c in mul(element,conj(z),d))
               for p,z in zip(primes,gens))
    return [quotient(conj(z),z,d,mod) for z in gens]

def maskprod(ratios,mask,d,mod):
    z=(1,0)
    for i,w in enumerate(ratios):
        if (mask>>i)&1:z=mul(z,w,d,mod)
    return z

def unitgroup(mod):
    z=(1,0);H=set()
    while z not in H:
        H.add(z);z=mul(z,(3,2),2,mod)
    return H|{((-a)%mod,(-b)%mod) for a,b in H}

def bit(a,p):
    z=pow(a%p,(p-1)//2,p)
    assert z in (1,p-1)
    return int(z==p-1)

def row(c,G,R):
    return sum(bit(p,c)<<i for i,p in enumerate([2]+G+R))

def matrix(G,R,FE,fixed5=False):
    # All examples have squarefree split factors after removing fixed 5.
    rows=[sum(bit(q,p)<<(1+len(G)+j) for j,q in enumerate(R)) for p in G]
    rows += [sum(bit(p,q)<<(1+i) for i,p in enumerate(G)) for q in R]
    rows += [row(c,G,R) for c,e in FE.items()
             if c not in (2,5) and (c%4==1 or e%2)]
    if fixed5:
        rows += [row(5,G,[]),sum(bit(q,5)<<(1+len(G)+j) for j,q in enumerate(R))]
    K=[w for w in range(1<<(len(G)+len(R)+1)) if all((w&r).bit_count()%2==0 for r in rows)]
    pg=sorted({(w>>1)&((1<<len(G))-1) for w in K})
    pgmu=sorted({w&((1<<(len(G)+1))-1) for w in K})
    pr=sorted({w>>(1+len(G)) for w in K})
    return rows,K,pg,pgmu,pr

def level(x,y,D,lo,Blo,Bhi):
    assert x>=5 and y>=5 and x%2==y%2==1
    assert comb((x+3)//2,4)+comb((y+3)//2,4)==D
    assert comb(lo+4,4)==Blo<D<Bhi==comb(lo+5,4)
    assert D>8641008042600770005
    M,L=12*D+1,384*D+7;E=L-25
    S,T,P=x*x+y*y,x*x-y*y,x*y
    s,t,U=(S-10)//8,T//8,S-5
    assert norm((s,t),-1)==M and norm((U,P),2)==L
    assert x**4+y**4-10*S==E
    return M,L,E,(s,t),(U,P)

def real_example():
    x,y=532647,362303
    D=254487148201706740425
    M,L,E,A,B=level(x,y,D,279553,254484257801246170885,254487899090697242895)
    FM={13:1,199:2,13009:1,455988281953:1}
    FL={7:1,5728871:1,8552647:1,284924273:1}
    FE={2:1,3:2,5429059161636410462399:1}
    for n,f in [(M,FM),(L,FL),(E,FE)]:factorcheck(n,f)
    assert 199%4==3 and A[0]%199==A[1]%199==0
    G=[13,13009,455988281953];R=list(FL)
    assert all(p%4==1 for p in G) and all(q%8 in (1,7) for q in R)
    rs=flips([(3,-1),(2411,-205),(4445,-2367),(20441,8152)],B,R,2,199)
    assert rs==[(30,143),(108,89),(183,174),(46,19)]
    H=unitgroup(199);assert len(H)==18
    assert sum(norm((a,b),2)%199==1 for a,b in product(range(199),repeat=2))==198
    res=[maskprod(rs,m,2,199) for m in range(16)]
    assert [m for m,z in enumerate(res) if z in H]==[0,15]
    rows,K,pg,pgmu,pr=matrix(G,R,FE)
    assert rows==[48,48,0,6,6,0,0,0]
    assert pg==[0,3,4,7] and pr==[0,3,4,7,8,11,12,15]
    print("PASS real-side level",D,"old marginals",len(pg),len(pr),"torus masks",[0,15])

def shared_example():
    x,y=446985,430195;D=193146733143743523877
    M,L,E,A,B=level(x,y,D,260927,193144117920516473040,193147078800420822385)
    FM={17:1,317:1,1046189:1,16444106141:1}
    FL={11:2,279481:1,87728544449551:1}
    FE={2:1,3:1,5:3,53:1,89:1,1431733:1,585719129:1}
    for n,f in [(M//25,FM),(L//25,FL),(E//25,FE)]:
        factorcheck(n,f)
    assert all(n%25==0 for n in (M,L,E))
    assert M%125!=0 and L%125!=0
    assert x%5==y%5==0
    assert tuple(z//5%5 for z in A)==(1,0)
    assert tuple(z//5%5 for z in B)==(4,0)
    assert x%11==0 and y%11!=0 and bit(2,11)==1
    G=list(FM);R=[279481,87728544449551]
    assert all(p%4==1 for p in G) and all(q%8 in (1,7) for q in R)
    gens=[(4,1),(14,-11),(910,-467),(103054,-76315)]
    r5=flips(gens,tuple(z//5 for z in A),G,-1,5)
    r11=flips(gens,tuple(z//5 for z in A),G,-1,11)
    assert r5==[(0,1),(0,4),(4,0),(1,0)]
    assert r11==[(8,6),(1,0),(6,3),(5,8)]
    U=[(1,0),(0,1),(-1,0),(0,-1)]
    old=[m for m in range(16) if maskprod(r11,m,-1,11) in
         {(a%11,b%11) for a,b in U}]
    assert old==[0,2,13,15]
    us=[next(i for i,v in enumerate(U) if mul(v,maskprod(r5,m,-1,5),-1,5)==(1,0))
        for m in old]
    assert us==[0,1,1,2]
    rows,K,pg,pgmu,pr=matrix(G,R,FE,True)
    assert rows==[0,0,0,0,0,0,31,121,24,107,18,7,0]
    assert pgmu==[0,5,27,30] and pr==[0,1,2,3]
    assert all(2*m+(u%2) in pgmu for m,u in zip(old,us))
    new=[m for m,u in zip(old,us) if mul(U[u],maskprod(r11,m,-1,11),-1,11)
         in [(1,0),(0,10)]]
    assert new==[0,15]
    print("PASS shared-unit level",D,"old masks",old,"anchored masks",new)

def third_example():
    c=232567;x,y=c,5*c;D=4769089488594785329361
    M,L,E,A,B=level(x,y,D,581647,4769075464956683601700,4769108261943623858925)
    FM={269:1,3022813:1,70380631047989:1}
    FL={1409:1,860569:1,1510323588791711:1}
    FE={2:1,3:1,c:2,5643119723309:1}
    for n,f in [(M,FM),(L,FL),(E,FE)]:factorcheck(n,f)
    G=list(FM);R=list(FL)
    assert all(p%4==1 for p in G) and all(q%8 in (1,7) for q in R)
    rows,K,pg,pgmu,pr=matrix(G,R,FE)
    assert rows==[0,48,48,12,12,0,91,91]
    assert pg==[0,1,6,7] and pr==[0,3,4,7]
    rc=row(c,G,R)
    assert c%4==3 and rc==48 and all((rc&w).bit_count()%2==0 for w in K)
    assert x%c==y%c==0 and E%c**2==0 and E%c**3!=0
    H=isqrt(5+isqrt(L))
    assert H==1163299 and c**4>2*H*H
    assert 2*H*H//c**4==0
    assert c**8>M  # sufficient P0 Q0 C^4 > sqrt(M)
    print("PASS forced third-core level",D,"row",rc,"old marginals",len(pg),len(pr),"R(D)=2 by theorem")

def finite_scalar_checks():
    count=0
    for r in range(1,7):
        for sig in product([-1,1],repeat=r):
            classes=set()
            for b in product([0,1],repeat=r):
                z=[s*v for s,v in zip(sig,b)]
                classes.add(tuple((w-z[0])%4 for w in z))
            assert len(classes)==2**r-1
            count+=1
    core=0
    for C in range(3,50,2):
        if gcd(C,10)!=1:continue
        for X,Y in product(range(1,12,2),repeat=2):
            x,y=C*X,C*Y;S=x*x+y*y
            E=x**4+y**4-10*S
            assert E%C**2==0
            assert S%C**4==C*C*((-E//(C*C)*pow(10,-1,C*C))%(C*C))
            core+=1
    # Finite determinant/length scalar regressions on simple rectangular lattices.
    latt=0
    for A,B,n in product(range(1,8),range(1,8),range(3,30)):
        seg=[(A,-B*(A+i)) for i in range(n-1)]
        assert all(-b>=a for a,b in seg)
        assert all(abs(a*d-b*c)% (A*B)==0 and a*d-b*c<0
                   for (a,b),(c,d) in zip(seg,seg[1:]))
        L=sum(a-b for a,b in seg)
        assert 2*A*B*(n-2)**3<=L*L
        latt+=1
    print("PASS",count,"diagonal quotient cases,",core,"fourth-power core identities,",
          latt,"lattice scalar cases; certified prime nodes",prime.cache_info().currsize)

if __name__=="__main__":
    real_example()
    shared_example()
    third_example()
    finite_scalar_checks()
