from itertools import product
from collections import Counter

N = 8

def rank(xs):
    p = [0]*N
    r = 0
    for x in xs:
        while x:
            j = x.bit_length()-1
            if p[j]:
                x ^= p[j]
            else:
                p[j] = x
                r += 1
                break
    return r

def colspace(A):
    W={0}
    for x in A:
        if x not in W:
            W |= {y^x for y in W}
    return frozenset(W)

def transpose(A):
    return tuple(sum(((A[j]>>i)&1)<<j for j in range(N)) for i in range(N))

def add(A,B): return tuple(x^y for x,y in zip(A,B))

def app(A,x):
    y=0
    while x:
        j=(x&-x).bit_length()-1
        y^=A[j]
        x^=1<<j
    return y

I=tuple(1<<j for j in range(N))

def spaces2():
    out=[]
    for a in range(1,256):
        for b in range(a+1,256):
            if a^b>b:
                out.append((a,b,a^b))
    assert len(out)==10795
    return out

S2=spaces2()

def matrices(k,phi):
    assert (k&phi).bit_count()%2==1
    pivot=(k&-k).bit_length()-1
    free=[j for j in range(9) if j!=pivot]
    def project(x):
        if x>>pivot&1: x^=k
        return sum(((x>>j)&1)<<i for i,j in enumerate(free))
    B=[]
    for i in range(3):
        A=[]
        for j in free:
            x=(1<<j)^(k if phi>>j&1 else 0)
            A.append(project(x&(7<<(3*i))))
        B.append(tuple(A))
    assert all(rank(A)==3 for A in B)
    assert add(add(B[0],B[1]),B[2])==I
    return B

def candidates(S):
    return [t for t in S2 if sum((len(set(t)&w)+1).bit_length()-1 for w in S)==3]

def count_D(B):
    W=[colspace(A) for A in B]
    H=[colspace(transpose(A)) for A in B]
    ims=candidates(W); rows=candidates(H)
    n=0; types=Counter(); ex=None
    for im in ims:
        ii=tuple((len(set(im)&w)+1).bit_length()-1 for w in W)
        for row in rows:
            rr=tuple((len(set(row)&h)+1).bit_length()-1 for h in H)
            if any(a+b!=2 for a,b in zip(ii,rr)): continue
            h0,h1,_=row
            for u,v in product(im,repeat=2):
                if u==v:continue
                D=tuple((u if h0>>j&1 else 0)^(v if h1>>j&1 else 0) for j in range(N))
                assert rank(D)==2
                if all(rank(add(A,D))<=3 for A in B):
                    n+=1;types[ii,rr]+=1
                    if ex is None:ex=D
    return len(ims),len(rows),n,types,ex

def main():
    tally=Counter(); details=[]
    for km in range(1,8):
        if km.bit_count()<2: continue
        k=sum(1<<(3*i) for i in range(3) if km>>i&1)
        ranges=[(0,1,2) if km>>i&1 else (0,1) for i in range(3)]
        for fs in product(*ranges):
            if sum(x!=0 for x in fs)<2:continue
            phi=sum((0 if x==0 else 1<<(3*i+(x==2))) for i,x in enumerate(fs))
            if (k&phi).bit_count()%2!=1:continue
            B=matrices(k,phi)
            ni,nr,n,types,ex=count_D(B)
            key=(km.bit_count(),sum(x!=0 for x in fs),sum(bool(km>>i&1 and x==1) for i,x in enumerate(fs)))
            tally[key]+=1
            details.append((km,fs,ni,nr,n,dict(types)))
            print(km,fs,ni,nr,n,dict(types), 'ex',ex)
    assert len(details)==28 and sum(x[4] for x in details)==596
    print('types',tally,'total',len(details),'solutions',sum(x[4] for x in details))
    examples()

def examples():
    # Pure rank-only countermodels: not AU representations.
    forms=(0,0,0,1,1,2,4,7)
    A=[tuple((1<<j) if (f&x).bit_count()%2 else 0 for j,f in enumerate(forms)) for x in range(8)]
    fs=[int(x==7) for x in range(8)]
    def check(A,fs,weight):
        R=[add(A[x],I) if fs[x] else A[x] for x in range(8)]
        assert all(A[x^y]==add(A[x],A[y]) for x in range(8) for y in range(8))
        assert all(1<=rank(R[x])<=3 for x in range(1,8))
        lines={(x,y,x^y) for x in range(1,8) for y in range(x+1,8) if x^y>y}
        assert len(lines)==7
        assert sum(fs[x]^fs[y]^fs[z] for x,y,z in lines)==weight
        print('rank-only witness, defect weight',weight,'ranks',[rank(R[x]) for x in range(1,8)])
    check(A,fs,3)
    B1=tuple((1<<j) if j<3 else 0 for j in range(8))
    B2=tuple((1<<j) if 3<=j<6 else 0 for j in range(8))
    D=tuple(int(j==3) for j in range(8))
    A=[add(add(B1 if x&1 else (0,)*8,B2 if x&2 else (0,)*8),D if x&4 else (0,)*8) for x in range(8)]
    check(A,[int(x in (3,7)) for x in range(8)],4)

if __name__=='__main__': main()
