from math import comb
from collections import Counter

def layers(n,q):
    m=sum(n); r=m//2
    a=[[0]*q for _ in range(r+1)];a[0][0]=1
    j=0
    for x,k in enumerate(n):
        for _ in range(k):
            j+=1
            for s in range(min(r,j),0,-1):
                d=a[s];p=a[s-1]
                for y in range(q): d[y]+=p[(y-x)%q]
    return a

def d_matrix(n,q,A=None):
    if A is None:A=layers(n,q)
    r=sum(n)//2
    out=[]
    for i,ni in enumerate(n):
        if not ni:out.append([0]*q);continue
        e=[1]+[0]*(q-1)
        for k in range(1,r):e=[A[k][y]-e[(y-i)%q] for y in range(q)]
        out.append([e[(y-i)%q] for y in range(q)])
    return list(map(list,zip(*out)))

def parity_masks(n):
    q=8;m=sum(n);r=m//2;N=comb(m,r);D=d_matrix(n,q);c=[i*x for i,x in enumerate(n)]
    rhs=[(N//16*(2*y+8)-sum(d*x for d,x in zip(row,c)))%16 for y,row in enumerate(D)]
    if any(v%8 for v in rhs):return []
    masks=[]
    for mask in range(256):
        if any((mask>>i)&1 and n[i]==0 for i in range(8)):continue
        if all(sum(d*((mask>>i)&1) for i,d in enumerate(row))%2==v//8 for row,v in zip(D,rhs)):masks.append(mask)
    return masks

if __name__=='__main__':
    exact=[];live=[]
    for ln in open('c8_stage1.txt'):
        n=tuple(map(int,ln.split()));A=layers(n,8)
        if len(set(A[-1]))==1:
            exact.append(n);masks=parity_masks(n)
            if masks:live.append((n,masks))
    print('exact',len(exact),'incidence_compatible',len(live))
    from math import prod
    tot=0
    for n,masks in live:
        num=prod(x+1 for x in n);restricted=sum(prod((x-((mask>>i)&1))//2+1 for i,x in enumerate(n)) for mask in masks)
        print(n,len(masks),num,restricted);tot+=restricted
    print('total after parity',tot)
    assert len(exact)==len(live)==18
    for n in exact:
        for i,x in enumerate(n):
            assert x >= (sum(n[i%2::2])-3)//4
    with open('c8_live.txt','w') as f:
        for n,masks in live:f.write(' '.join(map(str,n))+' : '+' '.join(map(str,masks))+'\n')
