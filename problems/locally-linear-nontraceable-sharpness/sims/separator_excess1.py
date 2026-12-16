"""Exact executable witnesses for the constructive parity cases.
The other parity cases use the tripartite-genus theorem in the manuscript.
No external dependencies. Python 3.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import isqrt


def edge(a,b):
    assert a != b
    return tuple(sorted((a,b)))


def cyclic(w):
    return list(zip(w,w[1:]+w[:1]))


def matching(m,a):
    # Round-robin on infinity=m-1 and residues modulo m-1.
    return sorted({edge(m-1,a)} | {edge(x,(2*a-x)%(m-1))
                  for x in range(m-1) if x != a})


def face_system(k,odd):
    # s=2k when k even, or s=2k-1 when k odd >=5.
    m = k-1 if odd else k
    assert m >= 4 and m % 2 == 0
    s = m+k
    M = [matching(m,j%2) for j in range(k)]
    if odd:
        M[-1] = matching(m,2)
    designated,faces = [],[]
    for j in range(k):
        for i,(a,b) in enumerate(M[j]):
            w=[a,m+j,b,m+(j+1)%k]
            if j%2==0 and j<2*(k//2) and i==j//2:
                designated.append((w,[True]*4))
            elif odd and j==k-1 and i==0:
                designated.append((w,[False,True,False,True]))
            else:
                faces.append(w)
    if odd:
        designated[0][1][1]=False
    return s, designated, faces


def verify_system(s, designated, faces):
    W=[w for w,_ in designated]+faces
    E=Counter(edge(a,b) for w in W for a,b in cyclic(w))
    assert set(E.values())=={2}
    H=defaultdict(set)
    for a,b in E:
        H[a].add(b); H[b].add(a)
    # Each vertex has one cyclic neighbor order, counted with multiplicity.
    corners=defaultdict(list)
    for w in W:
        for i,v in enumerate(w):
            corners[v].append(edge(w[i-1],w[(i+1)%len(w)]))
    for v in range(s):
        C=corners[v]
        assert Counter(x for p in C for x in p)==Counter({x:2 for x in H[v]})
        assert len(components(H[v],C))==1
    assert len(components(set(range(s)),E))==1
    marked=Counter(v for w,flags in designated for v,f in zip(w,flags) if f)
    assert marked==Counter(range(s))
    assert all(len(w) in (4,6) and len(w)==len(set(w)) for w in faces)
    return set(E)


def components(V,E):
    V=set(V); N=defaultdict(set)
    for a,b in E:
        if a in V and b in V:
            N[a].add(b); N[b].add(a)
    out=[]
    while V:
        Q=[V.pop()]; C=set(Q)
        for v in Q:
            new=V & N[v]; V-=new; C|=new; Q.extend(new)
        out.append(C)
    return out


def merge(s,D,F,count):
    F=[w[:] for w in F]
    used=set(); add=[]
    incid=defaultdict(list)
    for i,w in enumerate(F):
        for a,b in cyclic(w): incid[edge(a,b)].append(i)
    for (a,b),ids in sorted(incid.items()):
        if count==0: break
        if len(ids)!=2 or any(i in used for i in ids): continue
        i,j=ids; w,z=F[i],F[j]
        def path(w):
            p=w.index(a); w=w[p:]+w[:p]
            if w[1]==b: w=w[:1]+w[:0:-1]
            assert w[-1]==b
            return w
        x,y=path(w),path(z)
        hexagon=x+y[-2:0:-1]
        assert len(set(hexagon))==6
        add.append(hexagon); used.update(ids); count-=1
    assert count==0
    return [w for i,w in enumerate(F) if i not in used]+add


def lift(s,D,F):
    E=verify_system(s,D,F); original_e=len(E); nextv=s
    def add(a,b): E.add(edge(a,b))
    for w in F:
        ys=list(range(nextv,nextv+4)); nextv+=4
        for a,b in cyclic(ys): add(a,b)
        if len(w)==4:
            for i,v in enumerate(w): add(v,ys[i]); add(v,ys[(i+1)%4])
        else:
            # Split the first and third outer edges of a 4/4 annulus.
            xs=[w[i] for i in (0,2,3,5)]
            for i,v in enumerate(xs): add(v,ys[i]); add(v,ys[(i+1)%4])
            add(w[1],ys[1]); add(w[4],ys[3])
    for w,flags in D:
        ix=[i for i,f in enumerate(flags) if f]
        assert len(ix)>=2
        for i,j in zip(ix,ix[1:]+[ix[0]+len(w)]):
            segment=[w[t%len(w)] for t in range(i,j+1)]
            assert len(segment) in (2,3) and len(segment)==len(set(segment))
            for v in segment: add(v,nextv)
            nextv+=1
    h=len(F); n=nextv
    assert n==2*s+4*h and len(E)-2*n==3*(original_e-s)
    C=components(range(s,n),E)
    assert sorted(map(len,C))==[1]*s+[4]*h
    assert len(components(range(n),E))==1
    N=defaultdict(set)
    for a,b in E: N[a].add(b); N[b].add(a)
    for v in range(n):
        V=N[v]; L=[(a,b) for a in V for b in N[a]&V if a<b]
        deg=Counter(x for p in L for x in p)
        assert len(V)>=2 and len(L)==len(V)-1
        assert max(deg.values())<=2 and len(components(V,L))==1, (v,V,L)
    return n,len(E)


def planar(h):
    # Fan quadrangulation of a (2h+2)-gon.
    s=2*h+2
    return s,[(list(range(s)),[True]*s)],[[0,2*i+1,2*i+2,2*i+3] for i in range(h)]


def main():
    for h in range(1,101):
        assert lift(*planar(h))==(8*h+4,19*h+5)
    # K_3,3 explicit Hamiltonian boundary and three quadrangles.
    assert lift(6,[([0,1,2,3,4,5],[True]*6)],[[0,3,2,5],[0,1,4,3],[2,1,4,5]])==(24,57)
    checked=0
    for k in range(4,31):
        odd=k%2==1
        s,D,F=face_system(k,odd)
        h0=len(F)
        lower=(k-1)*(k-2)//2 if odd else k*(k-2)//2
        for h in range(lower+1,h0+1):
            f=merge(s,D,F,h0-h)
            n,m=lift(s,D,f)
            assert s*s-2*s>=8*h and (s-1)*(s-1)-2*(s-1)<8*h
            checked+=1
    print('100 planar constructions, K3,3 witness,',checked,'matching-system order minima: PASS')

if __name__=='__main__': main()
