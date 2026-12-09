"""Independent exact enumeration of both order-18 witnesses."""
def verify(rows,missing):
    n=18;H=[0]*n
    def edge(i,j):
        H[i]|=1<<j;H[j]|=1<<i
    for i in range(10):
        for j in range(i+1,10):
            edge(i,j)
    for i,M in enumerate(rows):
        for j in range(10):
            if M>>j&1:
                edge(i+10,j)
    for i in range(4):
        for j in range(4,8):
            if (i,j) not in missing:
                edge(i+10,j+10)
    G=[((1<<n)-1)^((1<<i)|H[i]) for i in range(n)]
    seen=1;todo=1
    while todo:
        v=todo&-todo;todo^=v;i=v.bit_length()-1
        nxt=G[i]&~seen;seen|=nxt;todo|=nxt
    assert seen==(1<<n)-1
    p=[0]*(n+1);ok=bytearray(1<<n);ok[0]=1
    for S in range(1<<n):
        if S:
            v=S&-S;i=v.bit_length()-1;T=S^v
            ok[S]=ok[T] and not (G[i]&T)
        if ok[S]:
            p[S.bit_count()]+=1
    while p[-1]==0:
        p.pop()
    q=[]
    for i,x in enumerate(p):
        q.append(x-(2*q[i-2] if i>=2 else 0))
    assert q[-2:]==[0,0]
    print('independence coefficients:',p,'quotient:',q[:-2])
    return p
if __name__=='__main__':
    a=verify([511,255,15,112,896,768,768,528],{(0,4)})
    b=verify([513,514,516,520,48,78,510,511],set())
    assert a!=b
