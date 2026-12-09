from itertools import product,combinations
from functools import lru_cache

def check(p,kind,D=None,H=None,G=None,seq=None,case=None):
    n=5;zero=(0,)*n;pts=list(product(range(p),repeat=n))
    def sub(a,b):return tuple((x-y)%p for x,y in zip(a,b))
    def mul(c,a):return tuple(c*x%p for x in a)
    def basis(vectors):
        rows=[]
        for v in vectors:
            v=list(v)
            for i,r in rows:
                c=v[i];v=[(a-c*b)%p for a,b in zip(v,r)]
            if not any(v):continue
            i=next(i for i,x in enumerate(v) if x);c=pow(v[i],-1,p);v=tuple(x*c%p for x in v)
            rows=[(j,tuple((a-r[i]*b)%p for a,b in zip(r,v))) for j,r in rows];rows.append((i,v));rows.sort()
        return tuple(r for i,r in rows)
    def anchor(a,B):
        for r in B:
            i=next(i for i,x in enumerate(r) if x);a=sub(a,mul(a[i],r))
        return a
    def flat(P):
        a=P[0];B=basis(sub(x,a) for x in P);assert len(P)==p**len(B);return anchor(a,B),B
    def join(F,G):
        a,B=F;c,C=G;D=basis((*B,*C,sub(c,a)));return anchor(a,D),D
    blocks={}
    for t,x,y,z,w in pts:
        if kind=='pencil':
            dy,dz=D;ell=lambda a,b:(dz*a-dy*b)%p
            if t:
                c=(x+t*y+t*t*z)%p;a,b=(y+t*z)%p,z
                if c:key=('large',t,c)
                elif ell(a,b) in G:key=('transverse',a,b)
                else:key=('horizontal',t,ell(a,b))
            else:
                e=ell(y,z)
                if x==0 and e in G:key=('transverse',y,z)
                elif x==0 and e in H:key=('empty',e)
                elif x and (e-x*w)%p in H:key=('column',x,(e-x*w)%p)
                else:key=('ray',w,(e-x*w)%p)
        else:
            # In this branch Y=(u,v,z), written (x,y,z) in the loop.
            H=set(range(p))-{1};G={0}
            if t:
                c=seq[t-1]
                normal=z if c==p else (y-t*x+c*z)%p
                param=(y-t*x)%p if c==p else z
                if normal:key=('large',t,normal)
                elif param:key=('horizontal',t,param)
                else:key=('transverse',x)
            else:
                X,E=(z,y) if case==1 else (y,z)
                if X==0 and E==0:key=('transverse',x)
                elif X==0 and E in H:key=('empty',E)
                elif X and (E-X*w)%p in H:key=('column',X,(E-X*w)%p)
                else:key=('ray',w,(E-X*w)%p)
        blocks.setdefault(key,[]).append((t,x,y,z,w))
    bs=list(blocks.values());fs=list(map(flat,bs));owner={x:i for i,B in enumerate(bs) for x in B}
    A=(p-1)**2;B=2*p*p-p;R=A+B
    assert len(bs)==R and len(owner)==p**n
    assert sorted(map(len,bs))==[p*p]*B+[p**3]*A
    assert not any(all(anchor(v,B)==zero for _,B in fs) for v in pts if v!=zero)
    @lru_cache(maxsize=None)
    def closes(F):
        a,B=F
        if len(B)==n:return True
        for co in product(range(p),repeat=len(B)):
            x=tuple((a[j]+sum(c*r[j] for c,r in zip(co,B)))%p for j in range(n))
            J=join(F,fs[owner[x]])
            if len(J[1])>len(B):return closes(J)
        return False
    for i,j in combinations(range(R),2):assert closes(join(fs[i],fs[j])),(i,j,kind,D,seq,case)
    print('PASS',p,kind,D,seq,case,len(pts),R,R*(R-1)//2,flush=True)

if __name__=='__main__':
    for D,H,G in [((1,0),{0,1,3,4},{0,3}),((0,1),set(range(6)),{1,2,4}),((1,1),{0,2,4,5},{0,2,4,5})]:check(7,'pencil',D,H,G)
    for case,seq in [(1,(0,1,7,7,7,7)),(2,(0,1,7,7,7,7)),(1,(0,1,2,3,4,6)),(2,(0,1,2,3,4,6))]:check(7,'line',seq=seq,case=case)
