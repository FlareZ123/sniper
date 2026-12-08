"""Exact replay of seven-prefix scalar marked-cycle certificates.
Python 3 standard library only. Pass the JSON or XZ-compressed JSON file.
No modular discovery code and no numerical approximations are used.
"""
import collections,functools,itertools,json,math,sys,lzma
from pathlib import Path
K=7
P=list(itertools.permutations(range(K)))
def cycles(p):
    seen=set();out=[]
    for i in range(K):
        if i not in seen:
            j=i;block=[]
            while j not in seen:
                seen.add(j);block.append(j);j=p[j]
            out.append(tuple(block))
    return tuple(out)
CYC=[cycles(p) for p in P]
TY={p:tuple(sorted(map(len,c))) for p,c in zip(P,CYC)}
INV=[tuple(p.index(i) for i in range(K)) for p in P]
@functools.lru_cache(None)
def char(mu,typ):
    # Frobenius coefficient formula: [x^(mu+delta)] Vandermonde * p_typ.
    l=len(mu);target=tuple(mu[i]+l-i-1 for i in range(l));out=0
    for a in itertools.product(range(l),repeat=len(typ)):
        sums=[0]*l
        for i,v in zip(a,typ):sums[i]+=v
        delta=tuple(t-s for t,s in zip(target,sums))
        if sorted(delta)==list(range(l)):
            out+=(-1)**sum(delta[i]<delta[j] for i in range(l) for j in range(i+1,l))
    return out

def add(*v):return tuple(map(sum,zip(*v)))
def le(a,b):return all(x<=y for x,y in zip(a,b))
def lt(a,b):return a[0]<b[0] and le(a[1:],b[1:])
def earlier(w,t):
    if len(w)!=len(t):return len(w)<len(t)
    def go(i,rem):
        if i==len(t):return False
        return any(lt(w[j],t[i]) or (le(w[j],t[i]) and go(i+1,tuple(k for k in rem if k!=j))) for j in rem)
    return go(0,tuple(range(len(w))))
def forms(prefix,l,m):
    assert tuple(sorted(prefix))==tuple(prefix) and l>=len(prefix) and m>=max(prefix,default=1)
    assert all(x>0 for x in prefix) and l<=6
    d=l-len(prefix);rows=[(x,)+(0,)*d for x in prefix];prev=(m,)+(0,)*d
    for i in range(d):
        p=list(prev);p[1+i]=1;prev=tuple(p);rows.append(prev)
    return tuple(rows)

def disjoint(a,b):
    p,l,m=a;q,L,M=b
    if l!=L:return True
    if len(p)>len(q):return disjoint(b,a)
    if tuple(q[:len(p)])!=tuple(p):return True
    return any(x<m for x in q[len(p):])

def smooth(n):
    assert n>0
    for p in (2,3,5,7):
        while n%p==0:n//=p
    return n==1

def verify(data):
    expected={'52':14,'43':14,'331':21,'511':15,'421':35,'4111':20}
    assert set(data)==set(expected)
    rows=ids=families=0
    for s,records in data.items():
        mu=tuple(map(int,s));assert char(mu,(1,)*K)==expected[s]
        specs=[(tuple(p),l,m) for p,l,m,c in records]
        assert all(disjoint(a,b) for a,b in itertools.combinations(specs,2))
        for prefix,l,m,certs in records:
            t=forms(prefix,l,m);tkey=tuple(sorted(t));total=add(*t);g=0
            assert certs and total[0]>=K
            for arcsets,witness,claimed in certs:
                ids+=1;rows+=len(witness)
                aa=[tuple(tuple(a) for a in arcs) for arcs in arcsets]
                for arcs in aa:
                    assert len(arcs)==K and all(len(a)==len(total) and a[0]>0 and min(a)>=0 for a in arcs)
                    assert add(*arcs)==total
                W=collections.defaultdict(list)
                for ai,ri,c in witness:
                    assert 0<=ai<len(aa) and 0<=ri<len(P) and isinstance(c,int)
                    W[ai].append((P[ri],c))
                coeff=collections.Counter();ch={t:char(mu,t) for t in set(TY.values())}
                for ai,ws in W.items():
                    arcs=aa[ai]
                    for inv,cyc in zip(INV,CYC):
                        v=sum(c*ch[TY[tuple(tau[j] for j in inv)]] for tau,c in ws)
                        if v:
                            key=tuple(sorted(add(*(arcs[i] for i in block)) for block in cyc));coeff[key]+=v
                assert coeff[tkey]==claimed and claimed!=0,(s,prefix,l,m,coeff[tkey],claimed)
                assert all(not c or w==tkey or earlier(w,t) for w,c in coeff.items()),(s,prefix,l,m)
                g=math.gcd(g,claimed)
            assert smooth(g),(s,prefix,l,m,g)
            families+=1
        print(s,'families',len(records),'integer relations OK',flush=True)
    print('TOTAL',families,'families',ids,'identities',rows,'weighted rows',flush=True)

def gf_verify(data):
    all_factors=[i for i in range(1,7) for _ in range(2)]
    def q(r):return list(range(1,r+1))
    def term(acc,c,shift,den):
        factors=all_factors.copy()
        for i in den:factors.remove(i)
        poly=[0]*shift+[c]
        for i in factors:
            new=poly+[0]*i
            for j,a in enumerate(poly):new[j+i]-=a
            poly=new
        for j,a in enumerate(poly):acc[j]+=a
    defects={'52':[], '43':[], '331':[], '511':[(1,11,[1,2])], '421':[(1,9,[1])], '4111':[(1,i,[1,3]) for i in range(10,14)]}
    for s,records in data.items():
        a=collections.Counter();mu=tuple(map(int,s))
        for j in range(7):term(a,1,j,q(j))
        for p,l,m,_ in records:term(a,-1,sum(p)+(l-len(p))*m,q(l-len(p)))
        for i,c in enumerate(mu):
            for r in range(i+1):
                for tail in itertools.combinations_with_replacement(range(c,mu[0]),i-r):
                    p=tuple(reversed(tail))
                    if any(v<mu[j] for j,v in enumerate(p,r)):continue
                    term(a,-1,r*mu[0]+sum(p),q(r)+q(c-1))
        for c,h,d in defects[s]:term(a,-c,h,d)
        assert all(v==0 for v in a.values()),(s,a)
        print(s,'exact deficit generating-function identity OK',flush=True)

if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('gt7_scalar_cert52.json.xz')
    b=path.read_bytes();data=json.loads(b if b.lstrip().startswith(b'{') else lzma.decompress(b))
    verify(data);gf_verify(data)
