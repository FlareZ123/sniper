"""Exact central-Frattini-extension enumeration and packing tests.
Deterministic, no group library. Adapted from Agent43's edge-gauge
method, generalized to d generators. All search exclusions are literal
unequal-size maximal-packing witnesses or the proved cyclic cutoff.
"""
from itertools import combinations,product,permutations
from collections import Counter,defaultdict
import random

def table(n,mul):return tuple(tuple(mul(a,b) for b in range(n))for a in range(n))
def elementary(d):return table(2**d,lambda a,b:a^b)
def closure(T,gs):
    seen={0};Q=[0]
    for a in Q:
        for g in gs:
            b=T[a][g]
            if b not in seen:seen.add(b);Q.append(b)
    return seen

def rankgens(T):
    sq=sorted({T[x][x]for x in range(len(T))}-{0});H=closure(T,sq);gs=[]
    while len(H)<len(T):
        x=next(x for x in range(len(T))if x not in H);gs.append(x);H=closure(T,sq+gs)
    assert len(closure(T,gs))==len(T)
    return tuple(gs)

def words(T,gs):
    W={0:()};Q=[0];tree=set()
    for a in Q:
        for i,g in enumerate(gs):
            b=T[a][g]
            if b not in W:W[b]=W[a]+(i,);Q.append(b);tree.add((a,i))
    assert len(W)==len(T)
    return W,tree

def insert(v,piv):
    while v:
        p=v.bit_length()-1
        if p in piv:v^=piv[p]
        else:piv[p]=v;return

def null_basis(rows,m):
    piv={}
    for v in rows:insert(v,piv)
    ps=sorted(piv.items());out=[]
    for i in range(m):
        if i in piv:continue
        v=1<<i
        for p,row in ps:
            if (v&row).bit_count()%2:v^=1<<p
        assert all((v&r).bit_count()%2==0 for r in piv.values())
        out.append(v)
    assert len(out)+len(piv)==m
    return out

def edge_extensions(H,gs):
    n=len(H);d=len(gs);W,tree=words(H,gs)
    non=[(a,i)for a in range(n)for i in range(d)if (a,i)not in tree]
    E={e:1<<j for j,e in enumerate(non)};E.update({e:0 for e in tree})
    L=[[0]*n for _ in range(n)]
    for a in range(n):
        for h in range(n):
            p=h
            for i in W[a]:L[a][h]^=E[p,i];p=H[p][gs[i]]
            assert p==H[h][a]
        assert L[a][0]==0
    rows=[L[a][h]^E[H[h][a],i]^E[a,i]^L[H[a][gs[i]]][h]
          for a,h,i in product(range(n),range(n),range(d))]
    basis=null_basis(rows,len(non));
    for mask in range(1<<len(basis)):
        u=0
        for i,v in enumerate(basis):
            if mask>>i&1:u^=v
        # All rows are satisfied by construction, guaranteeing associativity.
        assert all((u&r).bit_count()%2==0 for r in rows)
        V=[[int((L[b][a]&u).bit_count()%2)for b in range(n)]for a in range(n)]
        T=table(2*n,lambda a,b:2*H[a//2][b//2]+((a+b+V[a//2][b//2])%2))
        assert T[0]==tuple(range(2*n)) and all(T[a][0]==a for a in range(2*n))
        yield T

def orders(T):
    out=[]
    for a in range(len(T)):
        b=a;k=1
        while b:b=T[b][a];k+=1
        out.append(k)
    return out

def signature(T):
    n=len(T);o=orders(T);cs=[sum(T[a][b]==T[b][a]for b in range(n))for a in range(n)]
    return (tuple(sorted(zip(o,cs))),len({T[a][a]for a in range(n)}))

def iso(S,T):
    if signature(S)!=signature(T):return False
    n=len(S);gs=rankgens(S);W,_=words(S,gs);oS=orders(S);oT=orders(T)
    candidates=[[x for x in range(1,n)if oT[x]==oS[g]]for g in gs]
    for hs in product(*candidates):
        if len(set(hs))<len(hs):continue
        if any(oS[S[g][h]]!=oT[T[x][y]] for g,x in zip(gs,hs)for h,y in zip(gs,hs)):continue
        if len(closure(T,hs))!=n:continue
        p=[]
        for a in range(n):
            x=0
            for i in W[a]:x=T[x][hs[i]]
            p.append(x)
        if len(set(p))!=n:continue
        # Generator edges suffice to prove homomorphism, since all elements
        # are words in the gs and the candidate map sends 0 to 0.
        if all(p[S[a][g]]==T[p[a]][h]for a in range(n)for g,h in zip(gs,hs)):return True
    return False

def bits(x):
    while x:
        z=x&-x;x^=z;yield z.bit_length()-1

def differences(T,iv,A):return frozenset(T[iv[a]][b]for a in A for b in A)
def neighbors(T,D,H):
    # Compact induced graph on H; H sorted and contains identity first.
    pos={x:i for i,x in enumerate(H)}
    return tuple(sum(1<<pos[T[d][v]]for d in D)for v in H)

def greedy(N,order):
    B=C=0
    for v in order:
        if not (C>>v&1):B|=1<<v;C|=N[v]
    assert C==(1<<len(N))-1 and all(N[v]&B==1<<v for v in bits(B))
    return B

def spectrum(N):
    n=len(N);F=(1<<n)-1;out={};seen=set()
    def dfs(B,C):
        if B in seen:return
        seen.add(B)
        if C==F:
            out.setdefault(B.bit_count(),B);return
        free=F^C;u=min(bits(free),key=lambda u:(N[u]&free).bit_count())
        for v in bits(N[u]&free):
            dfs(B|1<<v,C|N[v])
            if len(out)>1:return
    dfs(1,N[0]);assert out
    return out

def literal(T,A,B):
    U={T[a][b]for a in A for b in B}
    assert len(U)==len(A)*len(B)
    assert all(any(T[a][b]in U for a in A)for b in range(len(T)))

def stability(T,k,quick=150):
    n=len(T);iv=[row.index(0)for row in T]
    if max(orders(T))>=3*k:return False,False,('cyclic',max(orders(T)))
    if n<2*k:return True,True,None
    rng=random.Random(137817+n*102+k+sum(orders(T)));seen=set()
    # Fast negative witness search. Every returned witness is directly checked.
    if n>=3*k:
        for i in range(quick):
            A=(0,*rng.sample(range(1,n),k-1));D=differences(T,iv,A)
            if D in seen:continue
            seen.add(D);N=neighbors(T,D,list(range(n)));out={}
            for j in range(10):
                L=list(range(n));rng.shuffle(L);B=greedy(N,L);out[B.bit_count()]=B
                if len(out)>1:
                    packs=[tuple(bits(b))for b in out.values()]
                    for B in packs:literal(T,A,B)
                    return False,False,('right',A,packs)
    cache={};full=True;fullw=None;tot=0
    def get(D):
        if D in cache:return cache[D]
        H=sorted(closure(T,list(D)));h=len(H);N=neighbors(T,D,H)
        if h<3*k:
            # At most two translates; singleton iff D=H.
            out={1 if len(D)==h else 2:None}
        else:out=spectrum(N)
        vals={s*(n//h):b for s,b in out.items()};cache[D]=vals
        return vals
    for tail in combinations(range(1,n),k-1):
        A=(0,*tail);D=differences(T,iv,A);D2=differences(T,iv,tuple(iv[a]for a in A));s=get(D);t=get(D2)
        if len(s)>1 or len(t)>1:
            # Exact local size spectra, then literal full packings via cosets.
            AA=A if len(s)>1 else tuple(iv[a]for a in A);DD=D if len(s)>1 else D2;ss=s if len(s)>1 else t
            H=sorted(closure(T,list(DD)));cos=[];rem=set(range(n))
            while rem:
                x=min(rem);cos.append(x);rem.difference_update(T[h][x]for h in H)
            packs=[tuple(T[H[v]][x]for x in cos for v in bits(b))for b in ss.values()]
            for B in packs:literal(T,AA,B)
            return False,False,('right',AA,packs)
        if s.keys()!=t.keys():full=False;fullw=(A,tuple(s),tuple(t))
        tot+=1
    return True,full,('fullmismatch',fullw,'tested',tot,'D',len(cache)) if not full else ('tested',tot,'D',len(cache))

def run(k,maxn):
    dmax=k-1; survivors=defaultdict(list);counts=[]
    # Start elementary groups and extend at fixed minimal generating rank.
    for d in range(1,dmax+1):
        T=elementary(d);ok,full,w=stability(T,k)
        assert ok and full;survivors[2**d].append((T,full))
    for n in (2**a for a in range(2,maxn.bit_length())):
        C=[];reps=retained=0;bad=0;freq=Counter()
        for H,_ in survivors[n//2]:
            gs=rankgens(H);d=len(gs)
            if not d:continue
            for T in edge_extensions(H,gs):
                reps+=1
                if len(rankgens(T))!=d:continue
                retained+=1
                # Exact isomorphism before costly positive checks.
                if any(iso(S,T)for S,_ in survivors[n]):continue
                # Early exponent cutoff; exact stability, no unproved search rejection.
                ok,full,w=stability(T,k)
                if not ok:bad+=1;continue
                assert all(T[T[a][b]][c]==T[a][T[b][c]]for a,b,c in product(range(n),repeat=3))
                survivors[n].append((T,full));freq[(d,full)]+=1
                assert full
        counts.append((n,reps,retained,bad,len(survivors[n]),sum(f for _,f in survivors[n])))
        print('LEVEL',k,counts[-1],flush=True)
        if not survivors[n] and n>=2**dmax:break
    return survivors,counts

def cyclic(n):return table(n,lambda a,b:(a+b)%n)
def direct(T,S):
 m=len(S);return table(len(T)*m,lambda a,b:T[a//m][b//m]*m+S[a%m][b%m])
def meta(n,m,r,t=0):return table(n*m,lambda a,b:((a//m+pow(r,a%m,n)*(b//m)+t*((a%m+b%m)//m))%n)*m+(a+b)%m)
def ev_semidirect(p,d,m,act):
 n=p**d
 def add(a,b):return sum(((a//p**i+b//p**i)%p)*p**i for i in range(d))
 P=[list(range(n))]
 for _ in range(m-1):P.append([act(x)for x in P[-1]])
 assert all(act(x)==y for x,y in zip(P[-1],P[0]))
 return table(n*m,lambda a,b:add(a//m,P[a%m][b//m])*m+(a+b)%m)
UT=table(27,lambda i,j:9*((i//9+j//9)%3)+3*((i//3+j//3)%3)+(i%3+j%3+(i//9)*(j//3%3))%3)
Q8=meta(4,2,3,2)
A4=ev_semidirect(2,2,3,lambda x:((x&1)^((x>>1)&1))*2+(x>>1))
# A4 action order3: 1->2,2->3,3->1
C3xS3=direct(cyclic(3),meta(3,2,2))
DihE3=ev_semidirect(3,2,2,lambda x:sum((-(x//3**i%3)%3)*3**i for i in range(2)))
E2xA4=direct(cyclic(2),A4)
# diagonal action of order3 on two binary pairs
E4C3=ev_semidirect(2,4,3,lambda x: (((x&1)^((x>>1)&1))*2+((x>>1)&1)) + 4*((((x>>2)&1)^((x>>3)&1))*2+((x>>3)&1)))
def perm_group(n,even=False):
 P=list(permutations(range(n)))
 if even:P=[p for p in P if sum(p[i]>p[j]for i in range(n)for j in range(i+1,n))%2==0]
 pos={p:i for i,p in enumerate(P)}
 return table(len(P),lambda a,b:pos[tuple(P[a][P[b][i]]for i in range(n))])
def semi(T,S,act):
 # S cyclic, action aut of T
 m=len(S);P=[list(range(len(T)))]
 for _ in range(m-1):P.append([act[x]for x in P[-1]])
 assert all(act[x]==y for x,y in zip(P[-1],P[0]))
 return table(len(T)*m,lambda a,b:T[a//m][P[a%m][b//m]]*m+S[a%m][b%m])
def mappings(T):
 n=len(T);gs=rankgens(T);W,_=words(T,gs)
 for hs in product(range(n),repeat=len(gs)):
  if len(closure(T,hs))!=n:continue
  p=[]
  for a in range(n):
   x=0
   for i in W[a]:x=T[x][hs[i]]
   p.append(x)
  if len(set(p))!=n:continue
  if all(p[T[a][g]]==T[p[a]][h]for a in range(n)for g,h in zip(gs,hs)):yield p

def hom2(T):
 gs=rankgens(T);W,_=words(T,gs)
 for hs in product(range(2),repeat=len(gs)):
  p=[sum(hs[i]for i in W[a])%2 for a in range(len(T))]
  if all(p[T[a][b]]==(p[a]+p[b])%2 for a in range(len(T))for b in range(len(T))):yield p

def C3semiR(T,f):
 n=len(T)
 return table(3*n,lambda a,b:((a//n+(-1)**f[a%n]*(b//n))%3)*n+T[a%n][b%n])

# Sparse Frobenius groups: multiplication in F_q[X]/(X^d + ...).
def frobenius(q,p,d,f):
    n=q**d;digits=[q**i for i in range(d)]
    def add(a,b):
        if q==2:return a^b
        return sum(((a//u+b//u)%q)*u for u in digits)
    def neg(a):
        if q==2:return a
        return sum((-(a//u)%q)*u for u in digits)
    def tx(a):
        lead=a//digits[-1];b=(a*q)%n
        if q==2:return b^(f if lead else 0)
        return sum(((b//u-lead*(f//u))%q)*u for u in digits)
    P=[list(range(n))]
    for _ in range(p-1):P.append([tx(x)for x in P[-1]])
    assert all(tx(x)==y for x,y in zip(P[-1],P[0]))
    assert all(P[1][x]!=x for x in range(1,n))
    def mul(x,y):
        a,i=divmod(x,p);b,j=divmod(y,p)
        return add(a,P[i][b])*p+(i+j)%p
    def inv(x):
        a,i=divmod(x,p);return neg(P[-i%p][a])*p+(-i)%p
    return n*p,mul,inv

def frobenius_witness(k,q,p,d,f):
    n,mul,inv=frobenius(q,p,d,f)
    A=(0,p,1,p+1) if k==4 else (0,p,1,p+1,2*p)
    assert len(set(A))==k
    D={mul(inv(a),b)for a in A for b in A}
    N=[tuple(mul(d,x)for d in D)for x in range(n)]
    found={}
    for seed in range(30):
        L=list(range(n));x=seed
        for i in range(n-1,0,-1):
            x=(6364136223846793005*x+1442695040888963407)&((1<<64)-1)
            j=(x>>32)%(i+1);L[i],L[j]=L[j],L[i]
        C=set();B=[]
        for v in L:
            if v not in C:B.append(v);C.update(N[v])
        U={mul(a,b)for a in A for b in B};assert len(U)==k*len(B)
        assert all(any(mul(a,b)in U for a in A)for b in range(n))
        found[len(B)]=seed
        if len(found)>1:
            print('FROB',k,q,p,d,n,A,found,flush=True);return
    raise AssertionError('No literal witness found')

def reject(T,k,name):
    ok,full,w=stability(T,k);assert not ok,(k,name,w)
    print('EXCLUDE',k,name,len(T),w,flush=True)

def accept(T,k,name):
    ok,full,w=stability(T,k);assert ok and full,(k,name,w)
    print('ACCEPT',k,name,len(T),w,flush=True)

def main():
    S4,c4=run(4,16);S5,c5=run(5,64)
    assert c4==[(4,2,1,0,2,2),(8,10,8,0,5,5),(16,86,81,81,0,0)]
    assert c5==[(4,2,1,0,2,2),(8,10,8,0,5,5),(16,86,81,2,12,12),(32,1268,1256,1201,3,3),(64,1664,1661,1661,0,0)]
    # The eight-order types are precisely these five.
    G8=[cyclic(8),direct(cyclic(4),cyclic(2)),elementary(3),meta(4,2,3),Q8]
    assert all(sum(iso(T,U)for U,_ in S5[8])==1 for T in G8)
    # Of the 14 order-16 types, the two excluded are cyclic and dihedral.
    # Enumerate ALL extensions of the order-eight groups, including the
    # elementary group (rank can increase when the kernel is not Frattini).
    G16=[]
    for T in G8:
        for U in edge_extensions(T,rankgens(T)):
            if not any(iso(V,U)for V in G16):G16.append(U)
    assert len(G16)==14
    for T in G16:
        excluded=iso(T,cyclic(16)) or iso(T,meta(8,2,7))
        assert sum(iso(T,U)for U,_ in S5[16])==int(not excluded)
        if excluded:reject(T,5,'C16 or D16')
    H16=ev_semidirect(2,2,4,lambda x:((x&1)<<1)+(x>>1))
    G32=[direct(cyclic(4),elementary(3)),direct(Q8,elementary(2)),direct(H16,cyclic(2))]
    assert all(sum(iso(T,U)for U,_ in S5[32])==1 for T in G32)
    common=[('UT27',UT),('C9:C3',meta(9,3,4)),('C7:C3',meta(7,3,2)),('D22',meta(11,2,10)),('C11:C5',meta(11,5,3)),('C5:C4_inv',meta(5,4,4)),('C5:C4_faith',meta(5,4,2)),('D18',meta(9,2,8)),('C3xS3',C3xS3),('DihE3',DihE3),('A4xC2',E2xA4),('E2^4:C3',E4C3),('D10xC2',direct(meta(5,2,4),cyclic(2)))]
    for k in (4,5):
        for name,T in common:reject(T,k,name)
        for name,T in [('D10',meta(5,2,4)),('S3',meta(3,2,2)),('D8',meta(4,2,3)),('Q8',Q8)]:accept(T,k,name)
        for p,d,f in [(5,4,15),(7,3,3),(11,10,1023)]:frobenius_witness(k,2,p,d,f)
    for name,T in [('D14',meta(7,2,6)),('A4',A4),('C3:C4',meta(3,4,2)),('S3xC2',direct(meta(3,2,2),cyclic(2)))]:
        reject(T,4,name);accept(T,5,name)
    for name,T in [('S4',perm_group(4)),('A5',perm_group(5,True)),('D26',meta(13,2,12)),('C13:C3',meta(13,3,3)),('C7:C4inv',meta(7,4,6)),('D14xC2',direct(meta(7,2,6),cyclic(2))),('A4xC3',direct(A4,cyclic(3))),('V4:C9',semi(elementary(2),cyclic(9),[0,2,3,1]))]:reject(T,5,name)
    frobenius_witness(5,2,13,12,4095)
    # Find a degree-3 polynomial giving an order-13 fixed-free map over F3.
    for f in range(27):
        try: frobenius(3,13,3,f)
        except AssertionError:continue
        break
    else:raise AssertionError('No ternary order-13 action')
    frobenius_witness(5,3,13,3,f)
    n_hom=0
    for i,T in enumerate(G8):
        for j,f in enumerate(hom2(T)):
            reject(C3semiR(T,f),5,f'C3semiR8 {i} {j}');n_hom+=1
    assert n_hom==22
    counts=Counter()
    for n in (4,8,16):
        for i,(T,_) in enumerate(S5[n]):
            if len(rankgens(T))!=2:continue
            acts=[f for f in mappings(T)if f!=list(range(n)) and all(f[f[f[a]]]==a for a in range(n))]
            for j,f in enumerate(acts):
                H=semi(T,cyclic(3),f);counts[n]+=1
                if n==4:accept(H,5,f'QsemiC3 {n} {i} {j}')
                else:reject(H,5,f'QsemiC3 {n} {i} {j}')
    assert counts=={4:2,8:8,16:8}
    print('ALL K4/K5 FINITE GROUP CERTIFICATES PASSED',flush=True)

if __name__=='__main__':main()
