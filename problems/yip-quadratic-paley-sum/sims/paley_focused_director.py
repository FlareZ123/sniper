import itertools, time, sys

def prime_power(q):
    p=next(x for x in range(2,q+1) if q%x==0)
    e=0; a=q
    while a%p==0: a//=p;e+=1
    assert a==1
    return p,e

def field(p,n):
    q=p**n
    digs=[]
    for i in range(q):
        x=i;v=[]
        for _ in range(n):v.append(x%p);x//=p
        digs.append(v)
    powp=[p**i for i in range(n)]
    def pack(v): return sum(x*p**i for i,x in enumerate(v))
    def mulmod(a,b,f):
        c=[0]*(2*n-1)
        for i,x in enumerate(digs[a]):
            if x:
                for j,y in enumerate(digs[b]):c[i+j]=(c[i+j]+x*y)%p
        for k in range(2*n-2,n-1,-1):
            t=c[k]
            if t:
                for j in range(n):c[k-n+j]=(c[k-n+j]-t*f[j])%p
        return pack(c[:n])
    # Primitive polynomials: if X generates all q-1 nonzero residues then the quotient is a field.
    for f in itertools.product(range(p),repeat=n):
        if f[0]==0:continue
        a=1;seen=set()
        for _ in range(q-1):
            if a==0 or a in seen:break
            seen.add(a);a=mulmod(a,p,f)
        if len(seen)==q-1 and a==1:break
    else: raise RuntimeError('no primitive polynomial')
    def add(a,b):return pack([(x+y)%p for x,y in zip(digs[a],digs[b])])
    def mul(a,b):return mulmod(a,b,f)
    return f,add,mul

def check(r, target=None):
    if target is None: target=r
    p,e=prime_power(r);q=r*r;f,add,mul=field(p,2*e)
    sq={mul(a,a) for a in range(q)}
    assert len(sq)==(q+1)//2
    root=next(a for a in range(1,q) if a not in sq)
    vs=[a for a in range(1,q) if a!=root and add(a,root) in sq]
    adj=[]
    for i,a in enumerate(vs):adj.append(sum(1<<j for j,b in enumerate(vs) if i!=j and add(a,b) in sq))
    # Exact decision using greedy coloring upper bound: enumerate all extensions of root.
    nodes=0
    def rec(P,C):
        nonlocal nodes
        nodes+=1
        if len(C)>=target-1:return C
        if P.bit_count()+len(C)<target-1:return None
        order=[];bounds=[];rest=P;col=0
        while rest:
            col+=1;avail=rest
            while avail:
                bit=avail&-avail;i=bit.bit_length()-1
                order.append(i);bounds.append(col)
                rest^=bit;avail^=bit;avail&=~adj[i]
        for i,cl in reversed(list(zip(order,bounds))):
            if len(C)+cl<target-1:return None
            b=1<<i
            x=rec(P&adj[i],C+[i])
            if x is not None:return x
            P^=b
        return None
    t=time.monotonic();z=rec((1<<len(vs))-1,[]);elapsed=time.monotonic()-t
    if z is not None:
        A=[root]+[vs[i] for i in z];assert len(A)==target and 0 not in A and all(add(a,b) in sq for a,b in itertools.combinations(A,2));print('WITNESS',r,target,f,A,flush=True);return False
    print('excluded',r,target,'p,e',p,e,'f',f,'root',root,'n',len(vs),'nodes',nodes,'sec',round(elapsed,3),flush=True);return True
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--max':
        for r in map(int,sys.argv[2:]):
            for t in range(r,1,-1):
                if not check(r,t):break
    else:
        for r in map(int,sys.argv[1:]):
            if not check(r):break
