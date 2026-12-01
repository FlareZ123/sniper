#!/usr/bin/env python3
"""Solver-free replay: catalogue selection, independent subset sums, exact kernel.
Requires C++17 and SymPy. Run from any directory; pass m to select a certificate.
"""
import ast,base64,hashlib,json,math,pathlib,subprocess,sys,tempfile,zlib
from sympy import ZZ
from sympy.polys.matrices import DomainMatrix
HERE=pathlib.Path(__file__).resolve().parent

def factor(n):
    n=abs(n); assert n; out={}; d=2
    while d*d<=n:
        if n%d==0:
            k=0
            while n%d==0:n//=d;k+=1
            out[d]=k
        d=3 if d==2 else d+2
    if n>1:out[n]=1
    return out

def graph(t):
    edges=[]; n=0
    def visit(t):
        nonlocal n
        assert isinstance(t,tuple)
        r=n;n+=1
        for block in t:
            assert isinstance(block,tuple)
            children=[visit(child) for child in block]
            assert len(children) in (1,3,5,7)
            path=[r]+children; edges.extend(zip(path,path[1:]))
            if len(children)>1:edges.append((children[-1],r))
        return r
    assert visit(t)==0
    return n,edges

def replay(c,gen,ev,tmp):
    m=c['m']; cap=c['branch_cap']; pc=c['prime_cap']; mc=c['max_cycle']
    # The normalized states and port sums are integer quotients of signed subset
    # sums. This generous bound covers all intermediate absolute products/sums.
    assert 4*(m+1)**cap < 2**126 and cap<=20 and mc<=8
    cat=tmp/f'catalog-{m}.txt'
    with cat.open('wb') as out:
        subprocess.run([gen,str(m),str(cap),str(pc),str(mc)],stdout=out,check=True)
    raw=cat.read_bytes(); assert hashlib.sha256(raw).hexdigest()==c['catalog_sha256']
    lines=raw.decode('ascii').splitlines(); assert len(lines)==c['catalog_rows']
    bits=zlib.decompress(base64.b64decode(c['selection_zlib_base64'],validate=True))
    assert len(bits)==(len(lines)+7)//8
    assert int.from_bytes(bits,'little')>>len(lines)==0
    selected=[i for i in range(len(lines)) if bits[i//8]>>(i%8)&1]
    assert len(selected)==c['support']
    graphfile=tmp/f'graphs-{m}.txt'; cols=[]; sizes=[]; negative=[]
    with graphfile.open('w') as f:
        for i in selected:
            a,b,n,desc=lines[i].split(' ',3);a,b,n=map(int,(a,b,n))
            assert a and b>0 and a!=b and math.gcd(a,b)==1 and n<=cap
            nn,edges=graph(ast.literal_eval(desc));assert n==nn
            f.write(f'{i} {a} {b} {n} {len(edges)} '+' '.join(str(v) for e in edges for v in e)+'\n')
            r=factor(a)
            for p,k in factor(b).items():r[p]=r.get(p,0)-k
            assert all(p<=pc for p in r)
            cols.append({p:k for p,k in r.items() if k});sizes.append(n);negative.append(a<0)
    # Independent exhaustive enumeration of selected graph edge lists, not the DP.
    with graphfile.open() as f:
        result=subprocess.run([ev,str(m)],stdin=f,check=True,text=True,capture_output=True).stdout.strip()
    assert sum(2**n for n in sizes)==c['subsets']
    assert result==f'PASS {len(selected)} connected bipartite cactus graphs, {c["subsets"]} subsets'
    print(result,flush=True)
    primes=sorted(set().union(*(r.keys() for r in cols)));pi={p:i for i,p in enumerate(primes)};dod={}
    for j,r in enumerate(cols):
        for p,k in r.items():dod.setdefault(pi[p],{})[j]=ZZ(k)
    A=DomainMatrix(dod,(len(primes),len(cols)),ZZ)
    ns=A.nullspace().to_Matrix();assert ns.rows==1
    w=list(map(int,ns.tolist()[0]));g=math.gcd(*w);w=[k//g for k in w]
    if w[0]<0:w=[-k for k in w]
    assert all(k>0 for k in w)
    if sum(k for k,neg in zip(w,negative) if neg)%2:w=[2*k for k in w]
    assert sum(k for k,neg in zip(w,negative) if neg)%2==0
    assert all(sum(r.get(p,0)*k for r,k in zip(cols,w))==0 for p in primes)
    assert sum(w)==int(c['total']) and sum(n*k for n,k in zip(sizes,w))==int(c['cost'])
    print(f'PASS -{m}: {len(selected)} nontrivial ratios, {len(primes)} primes, positive primitive kernel; exact signed product 1',flush=True)

if __name__=='__main__':
    cs=[json.loads(line) for line in (HERE/'cactus_wide_certificates_agent50.jsonl').read_text().splitlines() if line.strip()]
    if len(sys.argv)>1:cs=[c for c in cs if c['m']==int(sys.argv[1])]
    assert cs
    with tempfile.TemporaryDirectory() as t:
        tmp=pathlib.Path(t); gen=tmp/'generator';ev=tmp/'evaluator'
        subprocess.run(['g++','-std=c++17','-O3',str(HERE/'cactus_search_wide_agent50.cpp'),'-o',gen],check=True)
        subprocess.run(['g++','-std=c++17','-O3',str(HERE/'cactus_subset_verify_agent50.cpp'),'-o',ev],check=True)
        for c in cs:replay(c,gen,ev,tmp)
