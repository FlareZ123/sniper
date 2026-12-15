"""Exact GF(2) replay of mixed deletion/order certificates. No dependencies."""
from itertools import product

def parity(x): return x.bit_count() & 1

def rank(xs):
    p = {}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in p: x ^= p[h]
            else: p[h]=x; break
    return len(p)

def basis(xs):
    p=[]
    for x in sorted(xs):
        if rank(p+[x])>len(p): p.append(x)
    return p

def lin(xs,x):
    r=0
    for i,a in enumerate(xs):
        if x>>i&1: r ^= a
    return r

def matrix(n, bits):
    a=[0]*n
    for (i,j),v in zip(((i,j) for i in range(n) for j in range(i,n)),bits):
        if v: a[i]|=1<<j; a[j]|=1<<i
    return a

def inverse_form(a):
    table={}
    for x in range(1<<len(a)): table[lin(a,x)]=x
    return table, lambda w,z: parity(table[w]&z)

def verify_formula(a,k,S):
    n=len(a); R=[i for i in range(n) if not S>>i&1]
    def res(w): return sum(((w>>i)&1)<<j for j,i in enumerate(R))
    ia,b=inverse_form(a); ik,c=inverse_form(k)
    D=basis(w for w in ia if res(w) in ik)
    gram=[sum((b(w,z)^c(res(w),res(z)))<<j for j,z in enumerate(D)) for w in D]
    exact=rank(a)+rank(k)-2*len(D)+rank(gram)
    direct=rank([res(a[i])^k[j] for j,i in enumerate(R)])
    assert exact==direct,(a,k,S,D,exact,direct)
    return direct,len(D),rank(gram)

def model(rows,q,d,off=0):
    n=len(rows); z=[sum(((int(x,16)>>j)&1)<<i for i,x in enumerate(rows)) for j in range(4)]
    p={}
    for x in z:
        while x:
            h=x.bit_length()-1
            if h in p: x^=p[h]
            else: p[h]=x;break
    free=[i for i in range(n) if i not in p]
    dual=[next(x for x in range(1<<n) if sum(parity(x&v)<<i for i,v in enumerate(z))==1<<j) for j in range(4)]
    u=[]
    for qj in q:
        v=sum(((qj>>k)&1)<<i for k,i in enumerate(free)); u.append(v^lin(z,sum(parity(v&w)<<i for i,w in enumerate(dual))))
    C=[((d>>i)&1)<<i for i in range(4)]
    for t,(i,j) in enumerate((i,j) for i in range(4) for j in range(i+1,4)):
        if off>>t&1: C[i]|=1<<j;C[j]|=1<<i
    A=[]
    for i in range(n):
        zi=sum(((v>>i)&1)<<j for j,v in enumerate(z));ui=sum(((v>>i)&1)<<j for j,v in enumerate(u))
        A.append(lin(u,zi)^lin(z,ui^lin(C,zi)))
    assert rank(A)==8
    return A,z,u,C

def operation(n,S,blocks,perm,diag):
    R=[i for i in range(n) if not S>>i&1]; pos={b:i for i,b in enumerate(perm)}
    assert sorted(perm)==list(range(len(blocks))) and all(blocks)
    flat=[i for b in blocks for i in range(n) if b>>i&1]
    assert flat and flat==R[R.index(flat[0]):R.index(flat[0])+len(flat)]
    cl={i:b for b,m in enumerate(blocks) for i in R if m>>i&1}
    K=[]
    for i in R:
        if i not in cl: K.append(0); continue
        bi=cl[i]; K.append(sum((((diag>>bi)&1) if bi==cl[j] else ((bi<cl[j]) != (pos[bi]<pos[cl[j]])))<<k for k,j in enumerate(R) if j in cl))
    # Within a block diagonal flag means reverse the block and set its free diagonal.
    return K

def main():
    count=0
    for n in range(4):
        for bits in product(range(2),repeat=n*(n+1)//2):
            a=matrix(n,bits)
            for S in range(1<<n):
                m=n-S.bit_count()
                for kb in product(range(2),repeat=m*(m+1)//2):
                    verify_formula(a,matrix(m,kb),S); count+=1
    print('exhaustive mixed rank identities n<=3:',count)
    examples=[('69','000000111222478c',[2235,3123,2519,2525],7,40,[1,2,20,16320,16384],[3,4,0,1,2],26),('145','000001022244489e',[114,381,2051,1003],9,260,[11,48,704,15360,16384],[0,1,4,3,2],1)]
    for ident,rows,q,d,S,blocks,perm,diag in examples:
        A,*_=model(rows,q,d);K=operation(len(rows),S,blocks,perm,diag)
        r,h,t=verify_formula(A,K,S);assert (rank(K),h,t,S.bit_count()+r)==(3,3,0,7)
        print('shape',ident,'rank K',rank(K),'intersection',h,'form rank',t,'deletion+rank',S.bit_count()+r)
if __name__=='__main__': main()
