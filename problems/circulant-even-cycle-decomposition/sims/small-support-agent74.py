#!/usr/bin/env python3
"""Exact certificates for small alternating supports and degree-eight unit circulants.
No third-party packages, numerical tests, or SAT solver required."""
from math import gcd
from itertools import product, combinations

FORMS = [(1,3),(3,-3),(3,0),(0,3),(2,-1)]

def signature(n,x,u,v,side):
    if side == 0:
        co = [(i+j*x+s*(u+v*x)) % n for s,i,j in product(range(2),repeat=3)]
        starts, end = [0,1,4,5], lambda a:a+2
    else:
        co = [(j+i*x+s*(v+u*x)) % n for s,i,j in product(range(2),repeat=3)]
        starts, end = [0,2,4,6], lambda a:a+1
    if len(set(co)) != 8:
        return None
    starts.sort(key=co.__getitem__)
    return tuple((end(i),j,((co[j]-co[i])%n)%2)
                 for i,j in zip(starts,starts[1:]+starts[:1]))

def consistent(vertices, equations):
    adj = {v:[] for v in vertices}
    for x,y,p in equations:
        adj[x].append((y,p)); adj[y].append((x,p))
    C = {}
    for v in vertices:
        if v in C:
            continue
        C[v]=0; stack=[v]
        while stack:
            x=stack.pop()
            for y,p in adj[x]:
                z=C[x]^p
                if y in C:
                    if C[y]!=z:
                        return False
                else:
                    C[y]=z; stack.append(y)
    return True

def good(A,B):
    return A is not None and B is not None and consistent(range(8),A+B)

def candidate(n,k,l):
    return any(good(signature(n,k,u,v,0),signature(n,l,u,v,1)) for u,v in FORMS)

def easy(n,k,l):
    return k%2==l%2 or k==3 or l in (3,n-3)

def boundary(n,x):
    return any(min(q*x%n,(-q*x)%n)<=4 for q in range(1,5))

def generic_types(n,side):
    stop = (n+1)//2 if side==0 else n-1
    return {(x%2, tuple(signature(n,x,u,v,side) for u,v in FORMS))
            for x in range(2,stop) if not boundary(n,x)}

def verify_small_support():
    # The manuscript proves all types stabilize: use all odd n mod 144.
    ngeneric = nboundary = nsmall = 0
    for n in range(201,345,2):
        A,B=generic_types(n,0),generic_types(n,1)
        assert len(A)==6 and len(B)==12
        for pa,sa in A:
            for pb,sb in B:
                if pa==pb:
                    continue
                assert any(good(a,b) for a,b in zip(sa,sb)), (n,pa,pb)
                ngeneric+=1
        for k in range(2,(n+1)//2):
            if gcd(k,n)!=1 or not boundary(n,k):
                continue
            l=pow(k,-1,n)
            assert boundary(n,l)
            assert easy(n,k,l) or candidate(n,k,l), (n,k,l)
            nboundary+=1
    for n in range(19,201,2):
        for k in range(2,(n+1)//2):
            if gcd(k,n)!=1:
                continue
            l=pow(k,-1,n)
            assert easy(n,k,l) or candidate(n,k,l), (n,k,l)
            nsmall+=1
    print("PASS small supports",ngeneric,nboundary,nsmall)

def supported(n,a,b,V,EA,EB):
    equations=[]
    for step,edges in [(a,EA),(b,EB)]:
        endpoints=[x for u in edges for x in (u,(u+step)%n)]
        if len(set(endpoints))!=len(endpoints) or set(endpoints)!=V:
            return False
        inv=pow(step,-1,n)
        p=sorted(u*inv%n for u in edges)
        for x,y in zip(p,p[1:]+[p[0]+n]):
            v=(x*step+step)%n; w=y*step%n
            equations.append((v,w,(y-x)%2))
    return consistent(V,equations)

def supports(n,a,b):
    S=set()
    for t in [-1]+list(range(1,n)):
        bases=[0] if t==-1 else [0,t]
        V={(s+u+v)%n for s in bases for u in [0,a] for v in [0,b]}
        if len(V)!=4*len(bases):
            continue
        EA=[(s+v)%n for s in bases for v in [0,b]]
        EB=[(s+u)%n for s in bases for u in [0,a]]
        if supported(n,a,b,V,EA,EB):
            S.add(tuple(sorted(V)))
    # All simple alternating six-cycles beginning with an A edge at 0.
    def dfs(path,sa,sb):
        if len(path)==6:
            u=path[-1]
            if (u+b)%n==0 or (u-b)%n==0:
                eb=sb+([u] if (u+b)%n==0 else [0])
                if supported(n,a,b,set(path),sa,eb):
                    S.add(tuple(sorted(path)))
            return
        st=a if len(path)%2 else b
        for d in [st,-st]:
            u=path[-1]; v=(u+d)%n
            if v in path:
                continue
            start=u if d==st else v
            if st==a:
                dfs(path+[v],sa+[start],sb)
            else:
                dfs(path+[v],sa,sb+[start])
    dfs([0],[],[])
    out=[]
    for V in sorted(S,key=lambda s:(len(s),s)):
        if not any(set(X)<=set(V) for X in out):
            out.append(V)
    return out

# Edge order: the four n-edge factors, first two upper, last two lower,
# then n spokes. Colors 0,...,4. These are witnesses, not solver outputs relied upon.
CERTS = {
(11,1,2,3,4):"0130141212124422334433004412141412132432332342013000000",
(11,1,2,3,5):"0340323242122114411334003441233422312341241141032000000",
(11,1,2,4,5):"0131024242122443311334004433214132131443222143002100000",
(11,1,3,4,5):"0143023213124311444322004433214232132443211143002100000",
(13,1,2,3,6):"04101314141412234422332233004112241312233343342412414103200000000",
(13,1,2,4,5):"01420212424212331443311334003241232332421432441141134200130000000",
(13,1,2,4,6):"01310242321212244331144334004233341223311244223411144300210000000",
(13,1,3,5,6):"01312024242412444331113332004434121433121222243311434200013000000",
(17,1,2,3,8):"0101023242423212122334411331144334000113224412131222133323313412444443442100000000000",
(17,1,2,4,6):"0434041212121314122112334433442233003143423233434432324141411212122141003200000000000",
(17,1,2,4,7):"0434031314121314122112442233442233003423211442332412413441332132211441003200000000000",
(17,1,2,4,8):"0434031214141414122112443322332233004443131244433122431242231223113141003200000000000",
(17,1,2,5,8):"0434201214131314122113443322442233002341442123234421232343343411121141000320000000000",
(17,1,3,5,6):"0131303143213213124442214321444322003223313121312131414144243422434243000120000000000",
(17,1,3,5,7):"0213203424142142124441112333214333001344141334134423421324221223211341000320000000000",
(17,1,4,6,8):"0434130423142414122113442112333322003211321323213232444444441321321141000023000000000",
(17,1,4,7,8):"0124131243034203122033024011223440124333344024042010110420333022112243310440124110314",
}

def verify_cert(n,S,C):
    E=[(x+(i//2)*n,(x+a)%n+(i//2)*n)
       for i,a in enumerate(S) for x in range(n)]
    E += [(x,x+n) for x in range(n)]
    assert len(E)==len(C)==5*n
    at=[[] for _ in range(2*n)]
    for (x,y),c in zip(E,C):
        at[x].append(c); at[y].append(c)
    assert all(sorted(L)==list("01234") for L in at), (n,S)

def verify_degree_eight():
    count=0; used=set()
    for n in range(9,67,2):
        U=[a for a in range(1,(n+1)//2) if gcd(n,a)==1]
        if len(U)<4:
            continue
        masks={p:[sum(1<<x for x in s) for s in supports(n,*p)]
               for p in combinations(U,2)}
        full=(1<<n)-1
        allm={p:tuple(set(((m<<t)|(m>>(n-t)))&full
                          for m in ss for t in range(n)))
              for p,ss in masks.items()}
        for b,c,d in combinations(U[1:],3):
            count+=1
            pairings=[((1,b),(c,d)),((1,c),(b,d)),((1,d),(b,c))]
            if any(not(m1&m2) for p,q in pairings for m1 in masks[p] for m2 in allm[q]):
                continue
            key=(n,1,b,c,d)
            assert key in CERTS, key
            verify_cert(n,(1,b,c,d),CERTS[key]); used.add(key)
    assert used==set(CERTS), (used,set(CERTS))
    assert count==20859
    print("PASS degree eight",count,len(used))

if __name__=="__main__":
    verify_small_support()
    verify_degree_eight()
