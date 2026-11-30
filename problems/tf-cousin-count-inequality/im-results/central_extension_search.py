from collections import Counter
import argparse


def base(r):
    a=1<<(2*r+1); b=a//2; p=2*a; n=2*p
    def J(v):
        for i in range(r):
            if v>>(2*i+1)&1:v^=1<<(2*i)
        return v
    def mulP(u,v):
        e=u//a;f=v//a;u%=a;v%=a
        return (e^f)*a+(u^(J(v) if e else v)^(b if e and f else 0))
    def sig(u):return (u//a)*a+(J(u%a)^(b if u//a else 0))
    def mul(u,v):
        e=u//p;f=v//p;u%=p;v%=p
        return (e^f)*p+mulP(u,sig(v) if e else v)
    return [[mul(i,j) for j in range(n)] for i in range(n)], [1<<(2*i+1) for i in range(r)]+[a,p], [i>=p for i in range(n)]


def cocycle_space(T,gens):
    n=len(T);d=len(gens)
    parent={0:None};order=[0];tree=set()
    for g in order:
        for j,s in enumerate(gens):
            h=T[g][s]
            if h not in parent:
                parent[h]=(g,j);order.append(h);tree.add((g,j))
    assert len(order)==n
    V=[[0]*d for _ in range(n)];nv=0
    for g in range(1,n):
        for j in range(d):
            if (g,j) not in tree:V[g][j]=1<<nv;nv+=1
    C=[[0]*n for _ in range(n)]
    for h in order[1:]:
        p,j=parent[h]
        for g in range(n):C[g][h]=C[g][p]^V[T[g][p]][j]^V[p][j]
    piv={}
    def add(row):
        while row:
            k=row.bit_length()-1
            if k in piv:row^=piv[k]
            else:piv[k]=row;return
    for g in range(1,n):
        for h in range(1,n):
            for j,s in enumerate(gens):
                add(C[g][T[h][s]]^C[g][h]^V[T[g][h]][j]^V[h][j])
    free=[i for i in range(nv) if i not in piv]
    coord=[0]*nv
    for i,k in enumerate(free):coord[k]=1<<i
    for k,row in sorted(piv.items()):
        v=row^(1<<k);z=0
        while v:
            bit=v&-v;v^=bit;z^=coord[bit.bit_length()-1]
        coord[k]=z
    def reduce(row):
        z=0
        while row:
            bit=row&-row;row^=bit;z^=coord[bit.bit_length()-1]
        return z
    C=[[reduce(c) for c in row] for row in C]
    assert all(C[g][s]==reduce(V[g][j]) for g in range(n) for j,s in enumerate(gens))
    assert all(C[g][T[h][s]]^C[g][h]^C[T[g][h]][s]^C[h][s]==0 for g in range(n) for h in range(n) for s in gens)
    print('order',n,'generators',d,'variables',nv,'rank',len(piv),'extension_dimension',len(free),flush=True)
    return C,len(free)


def classes(T,outside):
    n=len(T);inv=[next(j for j in range(n) if T[i][j]==0) for i in range(n)]
    rem={y for y in range(n) if outside[y] and T[y][y]==0};ans=[]
    while rem:
        y=min(rem);orb={T[T[g][y]][inv[g]] for g in range(n)}
        assert orb<=rem;rem-=orb
        cent=[g for g in range(n) if T[g][y]==T[y][g]]
        ans.append((y,cent,len(orb)))
    return ans


def masks(T, outside, C):
    out=[]
    for y,cent,sz in classes(T,outside):
        piv={}
        for g in cent:
            m=C[g][y]^C[y][g]
            while m:
                k=m.bit_length()-1
                if k in piv:m^=piv[k]
                else:piv[k]=m;break
        out.append((y,C[y][y],list(piv.values()),sum(not outside[g] for g in cent),sz))
    return out


def parity(x):return x.bit_count()&1


def search(T, gens, outside, cap=24):
    C,d=cocycle_space(T,gens);ms=masks(T,outside,C)
    print('base classes (rep, centralizer, orbit)',[(y,f,sz) for y,l,sp,f,sz in ms],flush=True)
    if d>cap:print('dimension exceeds cap');return None
    best=None;hist=Counter();interesting=[]
    for a in range(1<<d):
        h=0;fmin=None;rep=None
        for y,lf,sp,f,sz in ms:
            if parity(a&lf):continue
            split=not any(parity(a&s) for s in sp)
            h+=2 if split else 1
            F=f*(2 if split else 1)
            if fmin is None or F<fmin:fmin=F;rep=y
        if fmin is None:continue
        hist[fmin,h]+=1
        score=4*(h-1)-fmin*fmin
        row=(score,h,-fmin,a,rep)
        if best is None or row>best:best=row
        if score>0:interesting.append(row)
    print('histogram',dict(sorted(hist.items())),flush=True)
    print('best',best,'violations',len(interesting),flush=True)
    return C,d,best,interesting,hist


def lift(T,C,a,gens,outside):
    n=len(T);U=[[0]*(2*n) for _ in range(2*n)]
    for g in range(2*n):
        for h in range(2*n):U[g][h]=T[g%n][h%n]+n*((g//n)^(h//n)^parity(a&C[g%n][h%n]))
    return U,gens+[n],outside*2


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('--cap',type=int,default=24);args=p.parse_args()
    T,gens,outside=base(args.r)
    search(T,gens,outside,args.cap)
