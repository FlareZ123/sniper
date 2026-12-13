"""Independent exact two-terminal kernel and diameter-deficit-2 diagnostics."""
from functools import lru_cache
from itertools import product
from collections import Counter, deque
from fractions import Fraction

@lru_cache(None)
def U(t,w):
    if t==0:return (1,)*(w+1)
    f=U(t-1,w)
    return tuple((f[i-1] if i>0 else 0)+(f[i+1] if i<w else 0) for i in range(w+1))

def nbr(i,w):return tuple(j for j in (i-1,i+1) if 0<=j<=w)
def inter(labels,w):
    s=set(range(w+1))
    for i in labels:s.intersection_update(nbr(i,w))
    return tuple(s)

@lru_cache(None)
def power(i,j,t,w):
    if t==0:return int(i==j)
    return sum(power(k,j,t-1,w) for k in nbr(i,w))

def literal_entry(kind,p,q,w,i,j):
    if kind=='same':
        opts=inter((i,j),w)
        return sum(len(inter(js,w))**(p-2) for js in product(opts,repeat=q))
    if kind=='adj' and abs(i-j)!=1:return 0
    return sum(len(inter((j,)+js,w))**(p-1) for js in product(nbr(i,w),repeat=q-1))

def formula(kind,p,q,w,i,j):
    if w==0:return 0
    B_i=int(i==0 or i==w);B_j=int(j==0 or j==w)
    if kind=='same':
        P=2**(p-2);Q=2**q
        return P*power(i,j,2,w)+int(i==j)*((Q-2)*(1-B_i)-(P-1)*(int(i==1)+int(i==w-1)))
    P,Q=2**(p-1),2**(q-1);A=int(abs(i-j)==1)
    if kind=='adj':return A*(P+Q-1-(Q-1)*B_i-(P-1)*B_j)
    return power(i,j,3,w)+A*(P+Q-4-(Q-2)*B_i-(P-2)*B_j)

def norm(kind,p,q):
    if kind=='same':return 4*2**(p-2)+2**q-2
    S=2**(p-1)+2**(q-1)
    return 2*(S-1) if kind=='adj' else 2*S

@lru_cache(None)
def kernel(kind,p,q,w):
    z=[]
    for i in range(w+1):
        for j in range(max(0,i-3),min(w,i+3)+1):
            v=formula(kind,p,q,w,i,j)
            if v:z.append((i,j,v))
    return tuple(z)

@lru_cache(None)
def H_path(t,w):return sum(U(t,w)) if w>=0 else 0

def H(kind,p,q,a,b,w):
    f,g=U(a,w),U(b,w)
    return sum(f[i]*v*g[j] for i,j,v in kernel(kind,p,q,w))

def diagnostics():
    entries=cases=widths=0
    for kind in ('same','adj','missing'):
        for p in range(2 if kind!='adj' else 1,7):
            for q in range(2 if kind=='missing' else 1,7):
                for w in range(1,9):
                    for i,j in product(range(w+1),repeat=2):
                        assert literal_entry(kind,p,q,w,i,j)==formula(kind,p,q,w,i,j),(kind,p,q,w,i,j)
                        entries+=1
                for a,b in product(range(13),repeat=2):
                    L=a+b+p+q-1;N=norm(kind,p,q)*2**(a+b);h=0
                    for w in range(1,L+1):
                        Hnew=H(kind,p,q,a,b,w)
                        C=Hnew-h;h=Hnew
                        cp=H_path(L,w)-H_path(L,w-1)
                        assert C*2**L>=cp*N,(kind,p,q,a,b,w,C,cp,N)
                        widths+=1
                    assert h-H(kind,p,q,a,b,L-1)==N
                    cases+=1
    grad=prodcount=fib=0
    for w in range(3,30):
        for t in range(101):
            f,g=U(t,w),U(t,w-1);D=[f[i]-(g[i] if i<w else 0) for i in range(w+1)]
            assert all(D[i]>=D[1] for i in range(1,w))
            assert all(2*x>=f[1] for x in f)
            grad+=1
            j=[U(t+k,w)[0]-U(t+k,w-1)[0] for k in range(3)]
            assert j[2]>=j[0]+j[1]
            fib+=1
        for a,b in product(range(41),repeat=2):
            B=U(a,w)[1]*U(b,w)[1]-U(a,w-1)[1]*U(b,w-1)[1]
            J=U(a+b+1,w)[0]-U(a+b+1,w-1)[0]
            assert B<=2*J
            prodcount+=1
    print('PASS kernel entries',entries,'tail cases',cases,'CDF widths',widths,'depth-one bounds',grad,'product differences',prodcount,'Fibonacci steps',fib,flush=True)

def atlas_deficit2():
    count=inequalities=0;types=Counter()
    for D in range(1,11):
        indices=list(range(D+1));sets=[()]+[(i,) for i in indices]+[(i,i+2) for i in indices if i+2<=D]
        for X,Y,e in product(sets,sets,(0,1)):
            if X>Y:continue
            if not X and (not e or not Y):continue
            if not Y and (not e or not X):continue
            if e and X and Y and (X[0]-Y[0])%2==0:continue
            if e and X and Y and max(abs(i-j) for i in X for j in Y)>3:continue
            n=D+3;x=D+1;y=D+2
            adj=[[] for _ in range(n)]
            for i,j in [(i,i+1) for i in range(D)]+[(i,x) for i in X]+[(i,y) for i in Y]+([(x,y)] if e else []):
                adj[i].append(j);adj[j].append(i)
            dist={0:0};queue=deque([0])
            while queue:
                i=queue.popleft()
                for j in adj[i]:
                    if j not in dist:dist[j]=dist[i]+1;queue.append(j)
            if dist.get(D)!=D or len(dist)!=n:continue
            hist=Counter()
            for signs in product((-1,1),repeat=D):
                labels=[0]
                for z in signs:labels.append(labels[-1]+z)
                mn,mx=min(labels),max(labels)
                def allowed(S):
                    if not S:return set(range(mn-2,mx+3))
                    Z={labels[S[0]]-1,labels[S[0]]+1}
                    for j in S[1:]:Z&={labels[j]-1,labels[j]+1}
                    return Z
                for a,b in product(allowed(X),allowed(Y)):
                    if e and abs(a-b)!=1:continue
                    hist[max(mx,a,b)-min(mn,a,b)]+=1
            N=sum(hist.values());C=0
            assert N>0
            for w in range(1,n):
                C+=hist[w]
                cp=H_path(n-1,w)-H_path(n-1,w-1)
                assert C*2**(n-1)>=cp*N,(D,X,Y,e,w)
                inequalities+=1
            count+=1
            types[e,len(X),len(Y)]+=1
    print('PASS literal deficit-two graphs',count,'CDF inequalities',inequalities,'types',dict(sorted(types.items())),flush=True)

if __name__=='__main__':
    diagnostics()
    atlas_deficit2()
