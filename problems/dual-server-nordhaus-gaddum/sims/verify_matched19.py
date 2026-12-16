#!/usr/bin/env python3
"""Independent exact DIMACS regeneration from a necessary base and a coloring list."""
import sys,itertools,tempfile,shutil,hashlib
from pathlib import Path
base,witness,out=sys.argv[1:4];n=19;K=18;full=(1<<n)-1;core=full^(1<<K)
E={uv:k for k,uv in enumerate(itertools.combinations(range(n),2),1)}
def bits(S):
    while S:
        l=S&-S;yield l.bit_length()-1;S^=l
def edge(v,w):return E[tuple(sorted((v,w)))]
with open(base,'rb') as f, tempfile.TemporaryFile(mode='w+b') as body:
    p,typ,var,count=f.readline().split();assert (p,typ)==(b'p',b'cnf');var=int(var);count=int(count)
    shutil.copyfileobj(f,body);misses={}
    def clause(*cl):
        global count
        assert all(x and abs(x)<=var for x in cl)
        body.write((' '.join(map(str,cl))+' 0\n').encode());count+=1
    def miss(v,C):
        global var
        assert C and not C>>v&1
        key=v,C
        if key not in misses:
            var+=1;m=misses[key]=var
            for w in bits(C):clause(-m,-edge(v,w))
            clause(m,*(edge(v,w) for w in bits(C)))
        return misses[key]
    seen=set()
    for line in Path(witness).read_text().splitlines():
        kind,R,B=map(int,line.split());assert kind in (0,1);U=core if kind==0 else full
        assert 0<R<B<=U and not (R&B) and (R|B).bit_count()==(9 if kind==0 else 10)
        assert (kind,R,B) not in seen;seen.add((kind,R,B))
        clause(*(miss(v,C) for v in bits(U^(R|B)) for C in (R,B)))
    body.seek(0)
    with open(out,'wb') as f:f.write(f'p cnf {var} {count}\n'.encode());shutil.copyfileobj(body,f)
print('witnesses',len(seen),'vars',var,'clauses',count,'sha256',hashlib.sha256(Path(out).read_bytes()).hexdigest())
