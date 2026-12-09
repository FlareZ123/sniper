from itertools import combinations,product

def glue(left,marker,right,newmark):
    p=[i for i,x in enumerate(right) if x=='L'];assert len(p)==2
    a=right[p[0]+1:p[1]];b=right[p[1]+1:]+right[:p[0]]
    i=left.index(marker);pre=left[i-1][0]
    if a[0][0]!=pre:a=a[::-1];b=b[::-1]
    out=[];j=0
    for x in left:
        if x==marker:
            out.extend((a,b)[j]);j+=1
        else:out.append(x)
    return out

def chain(h):
    left=['M',('R',0),('B',0),'M',('R',0),('B',0)]
    for i in range(1,h+1):
        a,b,c,d=('R',2*i-1),('R',2*i),('B',2*i-1),('B',2*i)
        mid=['L',a,c,'L',b,c,'N',b,d,'N',a,d]
        left=glue(left,'M',mid,'N');left=['M' if x=='N' else x for x in left]
    z=2*h+1;end=['L',('R',z),('B',z),'L',('R',z),('B',z)]
    left=glue(left,'M',end,None)
    k=2*h+2;assert len(left)==4*k
    for i in range(4*k):
        if left[i-1][0]=='B' and left[i][0]=='R' and left[(i+1)%(4*k)][0]=='R':left=left[i:]+left[:i];break
    assert all(x[0]==('R' if i%4<2 else 'B') for i,x in enumerate(left))
    return [i+(k if c=='B' else 0) for c,i in left],0,k+z

def orders(w,p,q):
    k=len(w)//4;m=2*k
    out=[]
    for c,t in [(0,p),(1,q)]:
        labels=[w[4*(i//2)+2*c+i%2] for i in range(m)]
        mate=[next(j for j,x in enumerate(labels) if j!=i and x==v) for i,v in enumerate(labels)]
        st=labels.index(t);u=st;R=[0]
        while True:
            R.append(u+1 if c==0 else (u+1)%m+1);u^=1;R.append(u+1 if c==0 else (u+1)%m+1);u=mate[u]
            if u==st:break
        assert len(R)==m+1
        out.append(R)
    inv={x:i for i,x in enumerate(out[0])};return [inv[x] for x in out[1]]

def intervals(b):
    n=len(b);I=[]
    for l in range(2,n-1):
        R={frozenset((i+j)%n for j in range(l)) for i in range(n)}
        for i in range(n):
            S=frozenset(b[(i+j)%n] for j in range(l))
            if S in R:I.append(sorted(S))
    return I

def adjacency(w):
    n=len(w)//2;pos=[[i for i,x in enumerate(w) if x==v] for v in range(n)]
    return [sum(1<<j for j,(c,d) in enumerate(pos) if j!=v and ((a<c<b)!=(a<d<b))) for v,(a,b) in enumerate(pos)]

def exact_min(w,p,q):
    A=adjacency(w);m=len(A);T=(1<<p)|(1<<q);best=m
    for C in product(range(3),repeat=m-1):
        c=(0,)+C
        if sum((sum(c[v]!=c[j] for j in range(m) if A[v]>>j&1)%2)<<v for v in range(m))==T:best=min(best,*(c.count(t) for t in range(3)))
    return best

if __name__=='__main__':
    mid=[4,0,2,4,1,2,5,1,3,5,0,3];A=adjacency(mid)
    assert all(x.bit_count()==2 for x in A) and not (A[4]>>5&1)
    for C in product(range(3),repeat=6):
        if sum((sum(C[v]!=C[j] for j in range(6) if A[v]>>j&1)%2)<<v for v in range(6))==48:assert len(set(C[:4]))==3
    for h in range(0,21):
        w,p,q=chain(h);b=orders(w,p,q);I=intervals(b);assert not I
        if h<=2:
            v=exact_min(w,p,q);assert v==len(w)//6;print('h',h,'n',len(b),'literal minimum',v)
    print('21 irreducible chain constructions and all middle assignments PASS')
