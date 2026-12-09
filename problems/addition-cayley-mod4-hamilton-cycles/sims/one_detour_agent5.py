"""Exact one-detour replay, Agent5. Imports the exact one-hole cap formulas."""
from one_hole_agent5 import cap,rotate,components,compressed,perm_count
from math import gcd

def relabel_detour(D,t,z):
    a=(t-z)%D
    if not a:return None
    R=z-(z+D-1-t)//D
    M=rotate(cap(D,t),-R,D)
    u=next(y if x==0 else x for x,y in M if 0 in (x,y))
    v=next(y if x==1 else x for x,y in M if 1 in (x,y))
    if u==1:return None
    M=[(x,y) for x,y in M if 0 not in (x,y) and 1 not in (x,y)]+[(0,1),(u,v)]
    order=[0]+list(range(a+1,D))+list(range(2,a+1))+[1]
    mp={x:i for i,x in enumerate(order)}
    return tuple(sorted(tuple(sorted((mp[x],mp[y]))) for x,y in M))

def detour(D,t,L,z):
    a=(t-z)%D
    if not a or z+a>=L:return None
    h=(z-L)%D
    if h<D//2:return None
    M=relabel_detour(D,t,z)
    if M is None:return None
    g=D-1-a; L2=L-z-a-1; R2=L2-(L2+D-1-g)//D
    return components(D,rotate(M,-R2,D)+rotate(cap(D,h),-1,D))

def actual_detour(D,m,t,z):
    L=m-2*D; n=2*m+1; b=D+1; k=D//2; j=D-1-t; a0=(t-z)%D
    assert a0 and z+a0<L
    h=(z-L)%D; assert k<=h<D
    E=[]; U=lambda i:(-i)%n; V=lambda i:i+1
    def add(x,y):
        assert x!=y and (x+y)%n in (0,1,b)
        E.append(tuple(sorted((x,y))))
    for i in range(D):
        c=i not in (j,t); l=i!=t; p=i>j; a=2-p-l; pn=i>=j
        if a:add(U(i),V(i))
        if pn:add(V(i),U(i+1))
        if l:add(U(i),V(i+D))
        if c and i<D-1-i:add(V(i),V(D-1-i))
    p=1; occ=set(range(D))-{t}
    for w in range(L):
        i=D+w; v0=0 in occ
        if w==z:
            a=1; l=0; pn=0; assert p and v0
        elif p and v0:a=0; l=1; pn=1
        elif p and not v0:a=1; l=0; pn=1
        elif not p and v0:a=1; l=1; pn=0
        else:a=1; l=1; pn=1
        assert p+a+l==2 and v0+a+pn==2
        if a:add(U(i),V(i))
        if l:add(U(i),V(i+D))
        if pn:add(V(i),U(i+1))
        occ={s-1 for s in occ if s>0}
        if l:occ.add(D-1)
        p=pn
    assert p and occ==set(range(D))-{h}
    I=m-D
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

def main():
    cnt=good=0
    for D in range(4,26,2):
        for L in range(D,3*D,2):
            for t in range(D//2,D):
                for z in range(L):
                    q=detour(D,t,L,z)
                    if q is None:continue
                    assert q==actual_detour(D,L+2*D,t,z)
                    cnt+=1; good+=q==1
    assert (cnt,good)==(13902,2658)
    shift=mid=par=0
    for k in range(2,50):
        D=2*k
        for j in range(1,k):
            assert relabel_detour(D,k,j)==rotate(cap(D,k+j-1),-1,D)
            shift+=1
        if k%2==0:
            for q in range(1,2*k+1):
                d=gcd(k,q+1); L=q*D+k
                assert detour(D,k,L,1)==(2 if d==1 else d-1)
                mid+=1
            if k<=16:
                for q in (2,4):
                    L=q*D+k
                    for t in range(k,D):
                        for z in range(L):
                            c=detour(D,t,L,z)
                            if c is not None:
                                assert c%2==0
                                par+=1
    for p,t,z in [(29,2,1),(61,2,1)]:
        assert actual_detour(4,(p-1)//2,t,z)==1
    print('actual comparisons',cnt,'Hamiltonian',good,'shifted caps',shift,'midpoints',mid,'parity tests',par,'prime witnesses 2 PASS')

if __name__=='__main__':main()
