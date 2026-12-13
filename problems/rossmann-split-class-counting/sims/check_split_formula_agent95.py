from itertools import combinations
from fractions import Fraction

def graph(n, nbrs):
    a=[0]*(n+len(nbrs))
    for i in range(n): a[i]=((1<<n)-1)^(1<<i)
    for j,N in enumerate(nbrs):
        a[n+j]=N
        for i in range(n):
            if N>>i&1: a[i]|=1<<(n+j)
    return a

def raw(q,a):
    m=sum(x.bit_count() for x in a)//2
    f=0
    for U in range(1<<len(a)):
        left=U; closed=U; c=0
        for i in range(len(a)):
            if U>>i&1: closed|=a[i]
        while left:
            c+=1; front=left&-left; left^=front
            while front:
                v=(front&-front).bit_length()-1
                front^=1<<v
                added=a[v]&left; left^=added; front|=added
        k=m+c-closed.bit_count()
        assert k>=0
        f+=(q-1)**U.bit_count()*q**k
    return f

def split_z(q,n,nbrs):
    return sum((q-1)**S.bit_count()*q**sum(not (S&N) for N in nbrs) for S in range(1<<n))

def bip_z(q,n,nbrs):
    return sum((q-1)**(S.bit_count()+T.bit_count()) for S in range(1<<n) for T in range(1<<len(nbrs)) if all(not ((T>>j&1) and (S&N)) for j,N in enumerate(nbrs)))

def split_identity(q,n,nbrs):
    a=graph(n,nbrs); m=sum(x.bit_count() for x in a)//2
    Z=split_z(q,n,nbrs)
    assert Z==bip_z(q,n,nbrs)
    assert raw(q,a)*q**n==q**m*((q+1)*Z-q**(len(nbrs)+1))

def masks(n): return [((1<<i)|(1<<j)) for i,j in combinations(range(n),2)]
def edge_types(n,E,S):
    cc=sum(S&e==e for e in E)
    uu=sum(S&e==0 for e in E)
    return cc,len(E)-cc-uu,uu

def decode(z,w,q,n,r):
    L=Fraction(q**r,w**r)-1
    p=Fraction(z,w**(r*n)); coeff=[]
    for k in range(n,-1,-1):
        a=p//L**k; coeff.append(a); p-=a*L**k
    assert p==0
    return coeff[::-1]

def check_reduction(q,n,E):
    w=q-1; t=n+1; B=q**t
    exact=[0]*(len(E)+1); count=[0]*(n+1)
    joint={}
    for S in range(1<<n):
        a,b,c=edge_types(n,E,S)
        exact[c]+=w**S.bit_count()
        joint[a,b,c]=joint.get((a,b,c),0)+w**S.bit_count()
        if c==0: count[n-S.bit_count()]+=1
    Z=split_z(q,n,[e for e in E for _ in range(t)])
    for val in exact:
        assert Z%B==val; Z//=B
    assert Z==0
    A,B,C=q,2*q-1,q*q+q-1
    m=len(E); bases={A**a*B**b*C**(m-a-b) for a in range(m+1) for b in range(m-a+1)}
    assert len(bases)==(m+1)*(m+2)//2
    for k in (1,2):
        v=sum(z*(A**a*B**b*C**c)**k for (a,b,c),z in joint.items())
        if n+k*m<=11:
            Es=[]
            for i,e in enumerate(E):
                for j in range(k):
                    node=1<<(n+i*k+j)
                    Es.extend([node|u for u in (e&-e,e^(e&-e))])
            assert split_z(q,n+k*m,Es)==v
    r=w*(n+2); wr=w**r; qr=q**r; z=sum(a*(qr-wr)**i*wr**(n-i) for i,a in enumerate(count))
    assert decode(z,w,q,n,r)==count

if __name__=='__main__':
    ns=0; nr=0
    for n in range(5):
        for b in range(4):
            for bits in range(1<<(n*b)):
                nbrs=[(bits>>(i*n))&((1<<n)-1) for i in range(b)]
                for q in (2,3,4,5):
                    split_identity(q,n,nbrs); ns+=1
    for n in range(6):
        es=masks(n)
        for bits in range(1<<len(es)):
            E=[e for j,e in enumerate(es) if bits>>j&1]
            for q in (2,3,4,5,7):
                check_reduction(q,n,E); nr+=1
    print('Split identity cases:',ns,'; exact reduction cases:',nr)
