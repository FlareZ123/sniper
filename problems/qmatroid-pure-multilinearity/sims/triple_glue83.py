from itertools import product,combinations
from collections import Counter,defaultdict
I=33825
TYPES=[(4698,9135),(4698,9149),(4698,9644),(4698,10141),(4698,10158),(4699,9189),(4699,9686)]
ALL=(1<<15)-1
def app(m,v):
    z=0
    for i in range(4):
        if v>>i&1:z^=(m>>(4*i))&15
    return z
def span(b):
    s=[0]
    for x in b:s += [v^x for v in s]
    return s
def dot(x,y):return (x&y).bit_count()%2
def gl(m):return len({app(m,p) for p in range(16)})==16
def prepare(B):
    assert all(gl(m) for m in span(B)[1:])
    K=[]
    for p in range(1,16):
        ks=[k for k in range(1,16) if all(not dot(p,app(m,k)) for m in B)]
        assert len(ks)==1;K.append(ks[0])
    assert len(set(K))==15
    def ev(m):return sum(dot(p,app(m,k))<<(p-1) for p,k in enumerate(K,1))
    basis=[];images={0}
    for i in range(16):
        v=ev(1<<i)
        if v not in images:images|={v^u for u in images};basis.append(v)
    rn={}
    for a,f in product(range(1,16),repeat=2):
        r=sum((a if f>>j&1 else 0)<<(4*j) for j in range(4))
        rn.setdefault(ev(r),[]).append((a,f))
    assert 0 not in rn
    return K,ev,basis,images,rn
def census():
    for i,(D,F) in enumerate(TYPES):
        B=[I,D,F];K,ev,basis,images,rn=prepare(B)
        proj={};cnt=Counter();sig=Counter()
        masks=sorted(rn)
        for A in masks:
            for Bm in masks:
                lo=A^Bm; hi=A|Bm
                for E in masks:
                    if E&lo!=lo or E&~hi:continue
                    cnt['local']+=1
                    free=A&Bm&E; forcedzero=A&Bm&~E
                    known=ALL^free; rhs=known^forcedzero
                    if free not in proj:proj[free]={z&known for z in images}
                    if rhs not in proj[free]:continue
                    cnt['feasible']+=1
                    for (a,f),(b,g),(e,h) in product(rn[A],rn[Bm],rn[E]):
                        rank=(len(set(span([a,b,e]))).bit_length()-1,len(set(span([f,g,h]))).bit_length()-1)
                        sig[rank]+=1
                        cnt['factor_feasible']+=1
        assert (len(basis),len(rn),cnt['local'],cnt['feasible'],cnt['factor_feasible'])==[
            (11,189,8253,693,1809),(13,225,7485,2877,2877),(12,213,8301,1545,2253),
            (10,141,7197,364,2107),(12,210,7692,1932,2829),(13,225,7245,2205,2205),
            (13,225,8520,1764,1764)][i]
        print('TYPE',i,'image_rank',len(basis),'unique_masks',len(rn),cnt,'signatures',dict(sorted(sig.items())),flush=True)
def row(m,p):return sum(dot(p,app(m,1<<i))<<i for i in range(4))
def from_rows(rs,n):return sum(((rs[j]>>i)&1)<<(n*i+j) for i in range(n) for j in range(n))
def mat_vec(m,v,n):return app(m,v) if n==4 else __import__('functools').reduce(int.__xor__,[(m>>(8*i))&255 for i in range(8) if v>>i&1],0)
def inv4(m):return sum(next(v for v in range(16) if app(m,v)==1<<i)<<(4*i) for i in range(4))
def make_W(B,S,a,f,b,g,e,h):
    p0=next(p for p in range(1,16) if not dot(p,a) and not dot(p,b) and not dot(p,e))
    inv=inv4(from_rows([row(S,p0),*[row(m,p0) for m in B]],4))
    W=[]
    for p in range(1,16):
        A=from_rows([row(S,p),*[row(m,p) for m in B]],4)
        af=f if dot(a,p) else 0; bg=g if dot(b,p) else 0; eh=h if dot(e,p) else 0
        m=0
        for i in range(8):
            k1=(1<<i)&15;k2=((1<<i)>>4)&15
            x=app(A,k1)^dot(bg,k2);y=app(A,k2)^dot(af,k1)^dot(af^bg^eh,k2)
            m|=(app(inv,x)|(app(inv,y)<<4))<<(8*i)
        assert len({mat_vec(m,v,8) for v in range(256)})==256
        W.append(m)
    return W,p0
def irreducible(W):
    M=[W[(1<<i)-1] for i in range(4)]
    for v in range(1,256):
        basis=[0]*8;queue=[]
        def add(x):
            while x:
                i=x.bit_length()-1
                if basis[i]:x^=basis[i]
                else:basis[i]=x;queue.append(x);return
        add(v)
        j=0
        while j<len(queue) and len(queue)<8:
            x=queue[j];j+=1
            for m in M:add(mat_vec(m,x,8))
        if len(queue)<8:return False
    return True
def rank(xs):
    piv={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)
def fiber_stats(W):
    M=[W[(1<<i)-1] for i in range(4)]
    ws=[[mat_vec(m,v,8) for v in range(256)] for m in M]
    fs=defaultdict(list)
    for l in range(1,256):
        K=tuple(v for v in range(1,256) if not any(dot(l,w[v]) for w in ws))
        assert len(K)==15;fs[K].append(l)
    flags=[]
    for K,U in fs.items():
        if len(U)!=7:continue
        H={v for v in range(256) if all(not dot(l,v) for l in U)}
        rows={}
        for l in range(1,256):
            h=tuple(dot(l,v) for v in sorted(H))
            if not any(h):continue
            if h in rows:continue
            rr=rank([sum(dot(l,w[k])<<i for i,w in enumerate(ws)) for k in K])
            rows[h]=rr
        prof=Counter(rows.values());assert sum(prof.values())==31
        sing=[h for h,r in rows.items() if r<4];ss=set(sing);nline=sum(tuple(a^b for a,b in zip(h,j)) in ss for h,j in combinations(sing,2))//3
        flags.append((K,U,prof,nline))
    return tuple(sum(len(u)==(1<<d)-1 for u in fs.values()) for d in range(1,5)),flags
def witnesses():
    examples=[(6,14,6,14,6,14,2392,1),(10,10,5,5,3,3,19300,15),
              (7,12,13,9,2,6,2660,5),(3,4,7,15,4,12,18741,3),
              (11,3,7,12,4,15,19010,3),(14,8,6,13,7,15,2808,6),
              (10,6,2,10,12,5,20418,1)]
    expected=[(228,2,3,0),(222,4,3,0),(234,0,3,0),(234,0,3,0),(219,5,3,0),(192,14,3,0),(234,0,3,0)]
    for i,((D,F),params) in enumerate(zip(TYPES,examples)):
        a,f,b,g,e,h,S,p0=params
        W,pp=make_W([I,D,F],S,a,f,b,g,e,h)
        assert pp==p0 and irreducible(W)
        stats,flags=fiber_stats(W)
        assert stats==expected[i] and len(flags)==3
        assert all(prof=={1:1,3:8,4:22} for K,U,prof,nline in flags)
        print('witness',i,params,stats,'singular lines',[f[3] for f in flags],flush=True)
if __name__=='__main__':
    census()
    witnesses()
    print('PASS')
