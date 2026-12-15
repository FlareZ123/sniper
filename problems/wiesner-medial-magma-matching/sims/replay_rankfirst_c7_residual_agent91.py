#!/usr/bin/env python3
"""Replay the complete residual C7 domain. Compact counts and block fingerprints."""
import argparse, base64, hashlib, math, pathlib, re, struct, subprocess, sys, tempfile, zlib
from rankfirst_layers_agent91 import encode
P=pathlib.Path(__file__).resolve().parent
R=P.parent/'im-results'
def digest(b): return hashlib.sha256(b).hexdigest()
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda:f.read(1048576),b''): h.update(b)
    return h.hexdigest()
def gitblob(p):
    b=p.read_bytes()
    return hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
def incoming(s): return [sum((m>>z)&1 for m in s)-1 for z in range(8)]
def manifest():
    pins={'rankfirst_layers_agent91.py':'295b58783b0df49c263cb2d063307db8a4474931',
          'rankfirst91.py':'3dc8c3fb881f5b0154d385181f4943730c51968a',
          'census309_agent9.py':'26a01a72ef4d78b205f22b9af1583cf2fd131b76',
          'CheckRankLRAT9.lean':'5b35df20fdfb5d457e88c86771504c9face7e35b'}
    for fn,pin in pins.items(): assert gitblob(P/fn)==pin,fn
    census=subprocess.check_output([sys.executable,str(P/'census309_agent9.py')])
    assert digest(census)=='96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
    supports=[tuple(map(int,l.split())) for l in census.decode().splitlines()]
    Q=lambda s:sum(math.comb(v,2) for v in incoming(s))
    eligible={i for i,s in enumerate(supports) if Q(s)>=7}
    inherited=set(range(640))-{322,327,354,356}
    assert len(eligible)==1294 and len(eligible&inherited)==567
    residual=eligible-inherited
    raw=zlib.decompress(base64.b64decode((R/'rankfirst-c7-compact-agent91.b64').read_text().strip(),validate=True))
    assert digest(raw)=='66655e30c35e8f7b8227c9152b475978e1857d9a85ee725305b4663edcdbc7fa'
    D={}
    for i,n,m,a in struct.iter_unpack('>HIII',raw):
        assert i not in D
        D[i]=(n,m,a)
    assert len(D)==727 and set(D)==residual and list(D)==sorted(D)
    inactive=[i for i in D if incoming(supports[i])[0]==0]
    assert len(inactive)==12 and sum(D[i][2] for i in inactive)==13017213
    assert sum(v[2] for v in D.values())==179985946
    blocks=[]
    for l in (R/'rankfirst-c7-blocks-agent91.ledger').read_text().splitlines():
        if not l or l.startswith('#'):continue
        lo,hi,n,a,ch,fh=l.split()
        ids=list(D)[32*len(blocks):32*(len(blocks)+1)]
        assert (ids[0],ids[-1],len(ids),sum(D[i][2] for i in ids))==tuple(map(int,(lo,hi,n,a)))
        assert len(ch)==len(fh)==64
        blocks.append((ids,ch,fh))
    assert len(blocks)==23 and sum(len(b[0]) for b in blocks)==727
    return supports,D,blocks
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--manifest-only',action='store_true')
    p.add_argument('--block',type=int,choices=range(23))
    p.add_argument('--timeout',type=int,default=300)
    p.add_argument('--check-timeout',type=int,default=300)
    p.add_argument('--strict-proof-fingerprints',action='store_true')
    p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean')
    a=p.parse_args()
    S,D,blocks=manifest()
    print('MANIFEST PASS',len(D),sum(v[2] for v in D.values()),flush=True)
    if a.manifest_only:return
    full=[]
    for bi,(ids,expected_cnf,expected_full) in enumerate(blocks):
        if a.block is not None and bi!=a.block:continue
        records=[]; cnfs=[]
        for i in ids:
            cuts=incoming(S[i])[0]==0; mode='cut' if cuts else 'nocut'
            n,m,actions=D[i]
            with tempfile.TemporaryDirectory() as d:
                cnf=pathlib.Path(d)/'case.cnf';lrat=pathlib.Path(d)/'case.lrat'
                c=encode(S[i],7,cuts=cuts);c.write(cnf)
                assert (c.n,len(c.clauses))==(n,m),i
                ch=sha(cnf);cnfs.append(f'{i} {ch}\n')
                s=subprocess.run([a.cadical,'-q','--lrat','--no-binary','--checkproof=2',str(cnf),str(lrat)],timeout=a.timeout)
                assert s.returncode==20,(i,s.returncode)
                k=subprocess.run([a.lean,'--run',str(P/'CheckRankLRAT9.lean'),str(cnf),str(lrat)],capture_output=True,text=True,timeout=a.check_timeout)
                match=re.search(r'LRAT check PASS: (\d+) clauses, (\d+) proof actions',k.stdout)
                assert k.returncode==0 and match and int(match[1])==m,(i,k.stdout,k.stderr)
                acts=int(match[2]);lh=sha(lrat)
                if a.strict_proof_fingerprints:assert acts==actions,i
                row=f'{i} {mode} {n} {m} {acts} {ch} {lh}\n'
                records.append(row);print('UNSAT_LRAT',row,end='',flush=True)
        assert digest(''.join(cnfs).encode())==expected_cnf,bi
        if a.strict_proof_fingerprints:assert digest(''.join(records).encode())==expected_full,bi
        full.extend(records);print('BLOCK COMPLETE',bi,len(ids),digest(''.join(records).encode()),flush=True)
    if a.block is None and a.strict_proof_fingerprints:
        assert digest(''.join(full).encode())=='65334e08c0daa33ef96e8f23fbfdad3fa75c94ddfba7a98031ca7eaab59c5105'
if __name__=='__main__':main()
