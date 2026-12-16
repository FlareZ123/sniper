#!/usr/bin/env python3
"""Exact census for the finite five-index-stable group classification.

Run: python3 five-stable-census-agent111.py [--witness-json FILE]
Requires a C++17 compiler and the adjacent kstable111.cpp and
three-stable-census-agent111.py (group arithmetic). All finite witnesses
are validated by literal disjointness and maximality of translates.
"""
import itertools, math, random, json, pathlib, tempfile, subprocess, sys
import importlib.util
spec=importlib.util.spec_from_file_location("three",pathlib.Path(__file__).with_name("three-stable-census-agent111.py"))
mod=importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
A=mod.direct; C=mod.cyclic; D=mod.cyclic_action

def gen_set(T,gens):
    seen={0}; order=[0]
    for v in order:
        for t in gens:
            w=T[v][t]
            if w not in seen:seen.add(w);order.append(w)
    return order

def gauge_ext(T):
    n=len(T); gens=[]
    for a in range(1,n):
        if a not in gen_set(T,gens):gens.append(a)
    k=(n-1)**2
    def var(x,y):
        return 0 if not x or not y else 1<<((x-1)*(n-1)+y-1)
    eq=[var(x,y)^var(T[x][y],z)^var(y,z)^var(x,T[y][z])
        for x in range(1,n) for y in range(1,n) for z in range(1,n)]
    seen={0}; order=[0]
    for x in order:
        for t in gens:
            y=T[x][t]
            if y not in seen:
                seen.add(y);order.append(y);eq.append(var(x,t))
    R={}
    for v in eq:
        for p in sorted(R):
            if (v>>p)&1:v^=R[p]
        if v:
            p=(v&-v).bit_length()-1
            for j in R:
                if (R[j]>>p)&1:R[j]^=v
            R[p]=v
    free=[j for j in range(k) if j not in R]
    for bits in range(1<<len(free)):
        v=sum(((bits>>i)&1)<<j for i,j in enumerate(free))
        for p,row in R.items():
            if (v&row).bit_count()%2:v^=1<<p
        assert all(not ((v&e).bit_count()%2) for e in eq)
        def f(x,y):return int(bool(v&var(x,y)))
        E=tuple(tuple(2*T[x//2][y//2]+((x+y+f(x//2,y//2))%2)
                      for y in range(2*n)) for x in range(2*n))
        yield E

def pgens(T):
    gens=[]; H=[0]
    for a in range(1,len(T)):
        if a not in H:
            # greedy elements outside generated subgroup may be Frattini -> not minimal
            gens.append(a);H=gen_set(T,gens)
    # remove redundant generators (minimal generating tuple is basis mod Frattini for p-groups)
    i=len(gens)-1
    while i>=0:
        q=gens[:i]+gens[i+1:]
        if len(gen_set(T,q))==len(T):gens=q
        i-=1
    return gens

def ranksig(T):
    n=len(T)
    orders=[len(gen_set(T,[a])) for a in range(n)]
    center=[a for a in range(n) if all(T[a][b]==T[b][a] for b in range(n))]
    square=set(T[a][a] for a in range(n))
    commuting=sorted(sum(T[a][b]==T[b][a] for b in range(n)) for a in range(n))
    return (tuple(sorted(orders)),tuple(sorted(orders[a] for a in center)),len(square),tuple(commuting))

def isomorphic(T,S,gens=None):
    if gens is None:gens=pgens(T)
    n=len(T); orderT=[len(gen_set(T,[a])) for a in range(n)]; orderS=[len(gen_set(S,[a])) for a in range(n)]
    H=[gen_set(T,gens[:j]) for j in range(len(gens)+1)]
    centralT=[sum(T[a][b]==T[b][a] for b in range(n)) for a in range(n)]
    centralS=[sum(S[a][b]==S[b][a] for b in range(n)) for a in range(n)]
    choices=[[b for b in range(1,n) if orderT[a]==orderS[b] and centralT[a]==centralS[b]] for a in gens]
    def visit(gs,mp):
        j=len(gs)
        if j==len(gens):return True
        a=gens[j]
        for b in choices[j]:
            if b in mp.values():continue
            if any((T[a][t]==T[t][a])!=(S[b][u]==S[u][b]) for t,u in mp.items()):continue
            ims=gs+[b]; src=gens[:j+1]
            new={0:0}; rev={0:0}; good=True
            for x in H[j+1]:
                y=new[x]
                for t,u in zip(src,ims):
                    z=T[x][t];w=S[y][u]
                    if z in new:
                        if new[z]!=w:good=False;break
                    elif w in rev:good=False;break
                    else:new[z]=w;rev[w]=z
                if not good:break
            if good and visit(ims,new):return True
        return False
    return visit([],{0:0})

def dedup(Ts,maxrank=None):
    buckets={}; out=[]
    for T in Ts:
        gs=pgens(T)
        if maxrank is not None and len(gs)>maxrank:continue
        sig=ranksig(T)
        B=buckets.setdefault(sig,[])
        if not any(isomorphic(T,S,gs) for S in B):
            B.append(T);out.append(T)
    return out

def greedy_sizes(T,A,tries=32):
    N=mod.neighborhoods(T,A); n=len(T); full=(1<<n)-1
    # randomized greedy, order descending and ascending included
    a=list(range(n)); out={}
    for trial in range(tries):
        if trial==1:a.reverse()
        elif trial>=2:random.Random(trial).shuffle(a)
        D=0;B=[]
        for x in a:
            if not (D>>x)&1:
                D|=N[x];B.append(x)
        assert D==full
        out.setdefault(len(B),tuple(B))
        if len(out)>1:return out
    return out

def permgroup(gens):
    def mul(a,b):return tuple(a[b[i]] for i in range(len(a)))
    I=tuple(range(len(gens[0]))); V=[I]; seen={I:0}
    for v in V:
        for t in gens:
            w=mul(v,t)
            if w not in seen:seen[w]=len(V);V.append(w)
    return tuple(tuple(seen[mul(a,b)] for b in V) for a in V)

def homs_cyclic(P,m):
    gens=pgens(P); H=gen_set(P,gens)
    for img in itertools.product(range(m),repeat=len(gens)):
        mp={0:0};good=True
        for x in H:
            for a,b in zip(gens,img):
                y=P[x][a]; w=(mp[x]+b)%m
                if y in mp and mp[y]!=w:good=False;break
                mp[y]=w
            if not good:break
        if good:yield [mp[i] for i in range(len(P))]

def cyclic_kernel(p,P,h):
    root=next(g for g in range(1,p) if len({pow(g,i,p) for i in range(p-1)})==p-1)
    n=len(P)
    return tuple(tuple(((x//n+pow(root,h[x%n],p)*(y//n))%p)*n+P[x%n][y%n]
                       for y in range(p*n)) for x in range(p*n))

def module_neighborhoods_k(p,r,coeff,A0):
    d=len(coeff);n=p**d
    digits=[tuple((v//p**j)%p for j in range(d)) for v in range(n)]
    def encode(v):return sum((a%p)*p**j for j,a in enumerate(v))
    def add(x,y):return encode(a+b for a,b in zip(digits[x],digits[y]))
    def neg(x):return encode(-a for a in digits[x])
    def act(v):
        a=digits[v]
        return encode((a[j-1] if j else 0)-a[-1]*coeff[j] for j in range(d))
    pw=[list(range(n))]
    for _ in range(1,r):pw.append([act(v) for v in pw[-1]])
    assert [act(v) for v in pw[-1]]==pw[0]
    # companion matrix has cyclic vector and polynomial degree d; order conditions establish minimal irreducible
    assert len(set(pw[1]))==n and all(pw[j]!=pw[0] for j in range(1,r))
    def mul(x,y):
        v,i=divmod(x,r);w,j=divmod(y,r)
        return add(v,pw[i][w])*r+(i+j)%r
    def inv(x):
        v,i=divmod(x,r);j=(-i)%r
        return pw[j][neg(v)]*r+j
    D0={mul(inv(a),b) for a in A0 for b in A0}
    N=[{mul(t,x) for t in D0} for x in range(n*r)]
    assert all(x in N[y] for x,nb in enumerate(N) for y in nb)
    return N,mul


def verify_table(T):
    n=len(T)
    assert all(T[0][i]==T[i][0]==i for i in range(n))
    assert all(len(set(row))==n for row in T)
    assert all(T[T[x][y]][z]==T[x][T[y][z]]
               for x in range(n) for y in range(n) for z in range(n))

def validate(n,mul,AA,B):
    assert len(AA)==5 and len(set(AA))==5 and len(set(B))==len(B)
    assert all(0<=a<n for a in AA) and all(0<=b<n for b in B)
    occ={mul(a,b) for a in AA for b in B}
    assert len(occ)==5*len(B)
    assert all(any(mul(a,v) in occ for a in AA) for v in range(n))

def exact_witness(T,AA):
    N=mod.neighborhoods(T,AA); n=len(T); full=(1<<n)-1
    comp=[full^r for r in N]; out={}
    def bk(p,x,S):
        if len(out)>1:return
        if not (p|x):out.setdefault(len(S),S);return
        px=p|x
        pivot=max((i for i in range(n) if (px>>i)&1),
                  key=lambda i:(p&comp[i]).bit_count())
        cand=p&~comp[pivot]
        while cand:
            b=cand&-cand; i=b.bit_length()-1; cand^=b
            bk(p&comp[i],x&comp[i],S+(i,))
            p^=b;x|=b
            if len(out)>1:return
    # right translations make the graph vertex-transitive.
    bk(comp[0],0,(0,))
    assert len(out)>1
    return out

witnesses=[]
def record(name,T,AA,found):
    n=len(T); B,C0=list(found.values())[:2]
    assert len(B)!=len(C0)
    for X in (B,C0):validate(n,lambda a,b:T[a][b],AA,X)
    witnesses.append(dict(name=name,table=T,A=AA,B=B,C=C0))
    return sorted((len(B),len(C0)))

def run_tables(exe,Ts,k=5,full=False):
    inp=f"{len(Ts)} {k}\n"+"\n".join(str(len(T))+"\n"+"\n".join(" ".join(map(str,row)) for row in T) for T in Ts)
    p=subprocess.run([exe]+(['full'] if full else []),input=inp,text=True,capture_output=True,check=True)
    ans=p.stdout.splitlines(); assert len(ans)==len(Ts)
    return ans

def check_census(exe):
    P8=[C(8),A(C(4),C(2)),A(A(C(2),C(2)),C(2)),D(4,2,3),mod.Q8()]
    G16=dedup(E for T in P8 for E in gauge_ext(T))
    assert len(G16)==14
    S16=[]; bad16=[]
    for j,(T,res) in enumerate(zip(G16,run_tables(exe,G16,full=True))):
        verify_table(T)
        if res.startswith("STABLE"):S16.append(T)
        else:
            assert res.startswith("UNSTABLE")
            AA=tuple(map(int,res.split(":")[0].split()[1:]))
            record(f"order16_{j}",T,AA,exact_witness(T,AA));bad16.append(T)
    assert len(S16)==12 and len(bad16)==2
    assert all(any(isomorphic(T,S) for S in bad16) for T in [C(16),D(8,2,7)])
    print("order 16: 14 groups, 12 full-stable; exactly C16 and D16 excluded",flush=True)

    G32=dedup((E for T in S16 for E in gauge_ext(T)),maxrank=4)
    assert len(G32)==46
    S32=[]
    for j,(T,res) in enumerate(zip(G32,run_tables(exe,G32,full=True))):
        verify_table(T)
        if res.startswith("STABLE"):S32.append(T)
        else:
            assert res.startswith("UNSTABLE")
            AA=tuple(map(int,res.split(":")[0].split()[1:]))
            record(f"order32_{j}",T,AA,exact_witness(T,AA))
    desired=[A(C(4),A(C(2),A(C(2),C(2)))),
             A(mod.vector_action(2,2,4,lambda v:(v[1],v[0])),C(2)),
             A(mod.Q8(),A(C(2),C(2)))]
    assert len(S32)==3 and all(any(isomorphic(T,S) for S in S32) for T in desired)
    print("order 32 rank <=4: 46 candidates from stable parents, 3 full-stable",flush=True)

    G64=dedup((E for T in S32 for E in gauge_ext(T)),maxrank=4)
    assert len(G64)==48
    rng=random.Random(111)
    for j,T in enumerate(G64):
        verify_table(T)
        for _ in range(100):
            AA=(0,)+tuple(sorted(rng.sample(range(1,64),4)))
            out=greedy_sizes(T,AA,tries=8)
            if len(out)>1:break
        assert len(out)>1,j
        record(f"order64_{j}",T,AA,out)
    print("order 64 rank <=4: all 48 candidates have literal unstable witnesses",flush=True)
    return P8,S16,S32

def check_small(exe,P8):
    G12=[C(12),A(C(6),C(2)),D(6,2,5),D(3,4,2),
         mod.vector_action(2,2,3,lambda v:(v[1],v[0]^v[1]))]
    smallstable=[D(3,2,2),D(4,2,3),mod.Q8(),D(5,2,4),
                 G12[2],G12[3],G12[4],D(7,2,6),
                 A(A(C(3),C(3)),C(3))]
    assert all(s.startswith("STABLE") for s in run_tables(exe,smallstable,full=True))
    print("all nonabelian groups <=14 and C3^3 full-stable",flush=True)

    S4=permgroup([(1,0,2,3),(1,2,3,0)])
    A5=permgroup([(1,2,0,3,4),(1,2,3,4,0)])
    assert len(S4)==24 and len(A5)==60
    G24=dedup([E for T in G12 for E in gauge_ext(T)]
              +[cyclic_kernel(3,P,h) for P in P8 for h in homs_cyclic(P,2)]
              +[S4])
    assert len(G24)==15
    small=[(f"order24_{j}",T) for j,T in enumerate(G24)]
    small += [("C15",C(15)),("C19",C(19)),("C9xC3",A(C(9),C(3))),
              ("Heis3",mod.heis3()),("C9:C3",D(9,3,4)),
              ("C9:C2",D(9,2,8)),("C9xC2",A(C(9),C(2))),
              ("C3^2xC2",A(A(C(3),C(3)),C(2))),
              ("C3^2:C2_mix",mod.vector_action(3,2,2,lambda v:(-v[0]%3,v[1]))),
              ("C3^2:C2_inv",mod.vector_action(3,2,2,lambda v:(-v[0]%3,-v[1]%3))),
              ("V4:C9",mod.vector_action(2,2,9,lambda v:(v[1],v[0]^v[1]))),
              ("A4xC3",A(G12[-1],C(3))),
              ("C2^4:C3",mod.vector_action(2,4,3,lambda v:(v[1],v[0]^v[1],v[3],v[2]^v[3]))),
              ("C4^2:C3",mod.vector_action(4,2,3,lambda v:(-v[1]%4,(v[0]-v[1])%4))),
              ("A5",A5)]
    for p in (5,7):
        for P in (C(4),A(C(2),C(2))):
            for h in homs_cyclic(P,p-1):
                small.append((f"C{p}:P4_{len(small)}",cyclic_kernel(p,P,h)))
    for p in (11,13):
        small += [(f"C{2*p}",C(2*p)),(f"D{2*p}",D(p,2,p-1))]
    for p,r in ((7,3),(13,3),(11,5)):
        for h in homs_cyclic(C(r),p-1):
            if any(h):small.append((f"C{p}:C{r}_{len(small)}",cyclic_kernel(p,C(r),h)))
    results=run_tables(exe,[T for _,T in small])
    for (name,T),res in zip(small,results):
        assert res.startswith("UNSTABLE"),(name,res)
        AA=tuple(map(int,res.split(":")[0].split()[1:]))
        print(name,len(T),record(name,T,AA,exact_witness(T,AA)))
    T81=A(A(C(3),C(3)),A(C(3),C(3)))
    AA=(0,1,3,9,27)
    print("C3^4",record("C3^4",T81,AA,greedy_sizes(T81,AA,50)))
    for p,AA in [(5,(0,7,14,18,23)),(7,(0,13,14,21,32)),
                 (11,(0,28,41,106,118)),(13,(0,50,55,81,127))]:
        T=A(C(p),C(p))
        print(f"C{p}^2",record(f"C{p}^2",T,AA,greedy_sizes(T,AA,32)))
    print("all small mixed/odd obstructions PASS",flush=True)

def check_modules():
    cases=[(2,5,[1]*4),(2,7,[1,1,0]),(2,11,[1]*10),(2,13,[1]*12),
           (2,9,[1,0,0,1,0,0]),(3,13,[2,2,0])]
    for p,r,c in cases:
        AA=(0,1,2,r,r+1)
        N,mul=module_neighborhoods_k(p,r,c,AA)
        n=len(N);found={}
        for ordering in (range(n),range(n-1,-1,-1)):
            covered=set();B=[]
            for v in ordering:
                if v not in covered:covered.update(N[v]);B.append(v)
            assert len(covered)==n
            bs=set(B);assert all(N[v]&bs=={v} for v in B)
            validate(n,mul,AA,B);found[len(B)]=B
        assert len(found)==2,(p,r)
        print("irreducible",p,r,len(c),n,sorted(found),flush=True)

def main():
    with tempfile.TemporaryDirectory() as td:
        exe=str(pathlib.Path(td)/"checker")
        subprocess.run(["g++","-O3","-std=c++17",str(pathlib.Path(__file__).with_name("kstable111.cpp")),"-o",exe],check=True)
        P8,_,_=check_census(exe)
        check_small(exe,P8)
        check_modules()
    print("FIVE-INDEX EXACT CENSUS PASS",len(witnesses),"literal small witnesses",flush=True)
    if len(sys.argv)==3 and sys.argv[1]=="--witness-json":
        pathlib.Path(sys.argv[2]).write_text(json.dumps(witnesses,separators=(",",":")))

if __name__=="__main__":main()
