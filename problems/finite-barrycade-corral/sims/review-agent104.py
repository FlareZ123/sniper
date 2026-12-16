"""Independent exact reconstruction of A101's fixed proof a23f7146.
No imports from the author constructor; no probabilistic checking."""
from itertools import accumulate

def verify(h,n,rows):
    W=n*(n+1)//2
    assert len(rows)==h
    seen=set()
    for s,w in rows:
        assert sorted(w)==list(range(1,n+1)), (h,n,s,w)
        joints=[(s+j)%W for j in accumulate([0]+w[:-1])]
        assert len(set(joints))==n
        assert not (set(joints)&seen),(h,n,s,set(joints)&seen)
        seen.update(joints)
    assert len(seen)==h*n
    if n==2*h-1: assert seen==set(range(W))
    return True

base={(2,2):[2,3,1,4],(2,3):[2,6,1,4,3,5],(3,3):[3,4,2,5,1,6],(3,4):[3,6,4,5,1,8,2,7],(3,5):[3,7,1,10,2,9,4,6,5,8]}

def band(j,t):
    # Iterative outer shells of size j, avoiding recursion limit.
    a=t
    while a>=2*j:a-=j
    g=base[j,a][:]
    while a<t:
        g=[x+2*a if x>j else x for x in base[j,j]]+[x+j for x in g]
        a+=j
    return g

def outer(q,t,j):return [x+2*(q-t) if x>t else x for x in band(j,t)]
def z(l,u,r):return [x for i in range(r) for x in (l+i,u-i)]

def graceful(q):
    c={0:12,1:9,2:10,3:15}[q%4];k=(q-c)//4;assert k>=0
    if c==9:
        B=2*k+5; rest=outer(q,2*k+4,2)+z(2*k+6,6*k+13,k+1)+[3*k+7]+z(3*k+8,5*k+12,k+2)
    elif c==10:
        B=2*k+6;rest=outer(q,2*k+3,2)+[2*k+5,6*k+17,2*k+4,6*k+15]+z(2*k+7,6*k+14,k+1)+[3*k+8]+z(3*k+9,5*k+13,k+2)
    elif c==12:
        B=2*k+6;rest=outer(q,2*k+4,3)+[2*k+7,6*k+20,2*k+5,6*k+19]+z(2*k+8,6*k+17,k+1)+[3*k+9]+z(3*k+10,5*k+16,k+3)
    else:
        B=2*k+9;rest=outer(q,2*k+4,3)+[2*k+7,6*k+23]+z(2*k+5,6*k+26,2)+[2*k+8,6*k+22]+z(2*k+10,6*k+21,k+2)+[3*k+12]+z(3*k+13,5*k+19,k+3)
    g=[q+B,B,q+1]+rest
    assert sorted(g)==list(range(1,2*q+1))
    assert sorted(abs(a-b) for a,b in zip(g,g[1:]))==list(range(1,2*q))
    return B,g

def odd(q):
    h=2*q+1;n=4*q+1;B,g=graceful(q);p=q+1-B
    t=g+[x+2*q for x in g[::-1]]
    i=t.index((-q)%n);t=t[i:]+t[:i]
    assert t[:5]==[x%n for x in (-q,-p-q,-p,-p-2*q,-p-3*q)]
    d=[(b-a)%n for a,b in zip(t,t[1:]+t[:1])]
    assert sorted(d)==list(range(1,n))
    A,b,C,D=d[:4];assert (A,b,C,D)==(n-p,q,n-2*q,n-q)
    tail=d[4:]
    patch=[[A,n,D,b,C],[b,A,n,C,D],[b,n,A,C,D]]+[[A,n,b,C,D],[b,n,A,C,D]]*((h-3)//2)
    return [(-q+k*n,w+tail) for k,w in enumerate(patch)]

atoms=dict(a=[0],b=[1,0],c=[1,2,0],d=[2,0,1],e=[2,1,0],f=[1,3,0,2])
words={7:'ddae',9:'daeace',11:'bceacce',13:'aedaceaeae',15:'acedbeaedae',17:'beaeaebeaface',23:'beafacfaeacfbeace'}
def exceptional(h):
    if h==3:return [(0,[1,2,3,4,5]),(8,[1,2,3,5,4]),(12,[1,4,3,2,5])]
    n=2*h-1;L=n-2
    starts=[0,1]+list(range(2,L,2)); I=set(range(L))-set(starts)
    if h==5:f=[5,3,8,11,13,9,7]
    else:
        r=[]
        for a in words[h]:r.extend([len(r)+x for x in atoms[a]])
        f=[L+1]+[2*x+3 for x in r]
    assert len(f)==L and set(f)==I|{L+s for s in starts}
    assert sorted(y-x for x,y in enumerate(f))==[a for a in range(1,n+1) if a not in (3,L)]
    orbit=[];x=0
    while x not in orbit:orbit.append(x);x=f[x]%L
    assert x==0 and len(orbit)==L
    paths={}
    for s in starts:
        w=[];x=s
        while x<L:y=f[x];w.append(y-x);x=y
        paths[s]=(x-L,w)
    rows=[]
    for s in starts:
        x=s;w=[]
        for _ in range(h):x,ww=paths[x];w.extend(ww)
        assert x==s;w.extend([L,3] if x==1 else [3,L]);rows.append((s,w))
    return rows

def even(h):
    if h==2:return [(0,[3,2,1]),(1,[1,2,3])]
    n=2*h-1;m=h//2
    A={0:[h,2*h-2],m:[n],m+1:[h-2,h-1]}
    for s in range(1,m):a=2*s-1;A[s]=[2*h-2-a,a]
    for s in range(m+2,h):a=2*(h-s);A[s]=[a,2*h-2-a]
    pi={s:s+sum(w)-n for s,w in A.items()}
    assert set(pi.values())==set(range(h))
    B={h-1-pi[s]:w[::-1] for s,w in A.items()}
    rows=[]
    for s in range(h):
        x=s;w=[]
        for k in range(h):
            v=(A if k%2==0 else B)[x];x+=sum(v)-n;w.extend(v)
        assert x==s;rows.append((s,w))
    return rows

def higher(h,n):
    if h==1:return [(0,list(range(1,n+1)))]
    A=[]
    for j in range(1,h):
        a=2*j if j<(h+1)//2 else 2*j+1
        A.append([2*h-a+1,a+1])
    A.append([h+1,1]);rows=[]
    for s in range(h):
        w=[a for k in range(h) for a in A[(s+k)%h]]+list(range(2*h+1,n+1))
        rows.append((s,w))
    return rows

def optimal(h):
    if h==1:return [(0,[1])]
    if h%2==0:return even(h)
    if h in (3,5,7,9,11,13,15,17,23):return exceptional(h)
    return odd((h-1)//2)

if __name__=='__main__':
    for q in [9,10]+list(range(12,2001)):graceful(q)
    for h in range(1,251):
        verify(h,2*h-1,optimal(h));verify(h,2*h,higher(h,2*h));verify(h,2*h+3,higher(h,2*h+3))
    for h in [501,502,1001,1002]:verify(h,2*h-1,optimal(h))
    print('PASS: 1991 graceful parameters, 754 independent literal corrals; exact finite exceptions all passed.')
