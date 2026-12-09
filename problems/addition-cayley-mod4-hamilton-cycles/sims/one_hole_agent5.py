"""Exact one-hole strip replay, Agent5. Python 3 standard library."""
from collections import defaultdict

def pairs(edges, term):
    adj=defaultdict(list)
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    assert all(len(v)==(1 if k in term else 2) for k,v in adj.items())
    seen=set(); out=[]
    for x in term:
        if x in seen: continue
        q=x; prev=None; seen.add(q)
        while True:
            ns=[a for a in adj[q] if a!=prev]
            if not ns: break
            assert len(ns)==1
            prev,q=q,ns[0]; assert q not in seen; seen.add(q)
        assert q in term and q!=x
        out.append((term[x],term[q]))
    assert len(seen)==len(adj)
    return canon(out)

def canon(p): return tuple(sorted(tuple(sorted(x)) for x in p))

def low(D,t):
    j=D-1-t; term={('x',-1):0}
    for i in range(D):
        if i!=t: term[('x',i)]=len(term)
    E=[]
    for i in range(D):
        c=i not in (j,t); l=i!=t; p=i>j; a=2-p-l; pn=i>=j
        assert a+pn+c==2 and a in (0,1)
        if a:E.append((('u',i),('v',i)))
        if pn:E.append((('v',i),('u',i+1) if i<D-1 else ('x',-1)))
        if l:E.append((('u',i),('x',i)))
        if c and i<D-1-i:E.append((('v',i),('v',D-1-i)))
    return pairs(E,term)

def high(D,h):
    k=D//2; term={('x',-1):0}
    for i in range(D):
        if i!=h:term[('x',i)]=len(term)
    E=[(('x',-1),('u',0))]; p=1
    for i in range(D):
        c=i!=k; L=i!=h; a=2-p-c; pn=p+c-L
        assert a+pn+L==2 and a in (0,1) and pn in (0,1)
        if a:E.append((('u',i),('v',i)))
        if pn:E.append((('v',i),('u',i+1)))
        if L:E.append((('v',i),('x',i)))
        if c and i<D-i:E.append((('u',i),('u',D-i)))
        p=pn
    return pairs(E,term)

def cap(D,t):
    k=D//2; j=D-1-t
    return canon([(i+1,(-i)%D) for i in range(j)]+[(j+1,j+2)]+[(i+2,(D+1-i)%D) for i in range(j+1,k)])

def rotate(P,R,D):return canon(((a+R)%D,(b+R)%D) for a,b in P)

def components(n,E):
    g=list(range(n))
    def f(i):
        while g[i]!=i:
            g[i]=g[g[i]]; i=g[i]
        return i
    for a,b in E:g[f(a)]=f(b)
    return len({f(i) for i in range(n)})

def compressed(D,t,L):
    h=(t-L)%D
    if h<D//2:return None
    R=L-(L+D-1-t)//D
    return components(D,rotate(cap(D,t),-R,D)+rotate(cap(D,h),-1,D))

def actual(D,m,t):
    L=m-2*D; h=(t-L)%D; k=D//2
    assert L>=0 and k<=t<D and k<=h<D
    n=2*m+1; b=D+1; j=D-1-t; E=[]
    U=lambda i:(-i)%n
    V=lambda i:i+1
    def add(x,y):
        assert x!=y and (x+y)%n in (0,1,b)
        E.append(tuple(sorted((x,y))))
    for i in range(D):
        c=i not in (j,t); l=i!=t; p=i>j; a=2-p-l; pn=i>=j
        if a:add(U(i),V(i))
        if pn:add(V(i),U(i+1))
        if l:add(U(i),V(i+D))
        if c and i<D-1-i:add(V(i),V(D-1-i))
    for z in range(L):
        i=D+z; hole=(t-z)%D
        if hole==0:add(U(i),V(i))
        else:add(U(i),V(i+D))
        add(V(i),U(i+1))
    p=1; I=m-D
    for i in range(D):
        c=i!=k; Li=i!=h; a=2-p-c; pn=p+c-Li
        if a:add(U(I+i),V(I+i))
        if pn:add(V(I+i),U(I+i+1))
        if c and i<D-i:add(U(I+i),U(I+D-i))
        p=pn
    assert len(E)==n and len(set(E))==n
    deg=[0]*n
    for x,y in E:deg[x]+=1; deg[y]+=1
    assert all(d==2 for d in deg)
    return components(n,E)

def perm_count(k,s,d):
    P=[(s-d)%k]+[(i-d-1)%k for i in range(1,s+1)]+[(i-d)%k for i in range(s+1,k)]
    assert sorted(P)==list(range(k))
    return components(k,list(enumerate(P)))

def main():
    count=good=caps=perms=0
    for D in range(4,38,2):
        for t in range(D//2,D):
            assert cap(D,t)==low(D,t)
            assert rotate(cap(D,t),-1,D)==high(D,t)
            caps+=2
        for L in range(5*D):
            for t in range(D//2,D):
                z=compressed(D,t,L)
                if z is None:continue
                assert z==actual(D,L+2*D,t)
                count+=1; good+=z==1
    for k in range(2,30):
        D=2*k
        for s in range(k):
            for q in range(2*k):
                r=s; L=q*D+r; delta=(q+1-r)%k
                assert compressed(D,k+r,L)==perm_count(k,s,delta)
                perms+=1
                if s:
                    r=D-s; L=q*D+r; delta=(r-q-2)%k
                    assert compressed(D,k,L)==perm_count(k,s,delta)
                    perms+=1
            assert perm_count(k,s,1)==1+(s%2)
    for p,b,t in [(89,21,15),(317,23,15),(541,49,24),(13709,1959,979)]:
        assert actual(b-1,(p-1)//2,t)==1
    print('caps',caps,'actual comparisons',count,'Hamiltonian',good,'endpoint permutations',perms,'prime witnesses 4 PASS')

if __name__=='__main__':main()
