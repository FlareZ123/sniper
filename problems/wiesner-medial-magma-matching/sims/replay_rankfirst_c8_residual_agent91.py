#!/usr/bin/env python3
"""Replay precisely the residual C8 domain, with checked CNF and LRAT fingerprints."""
import argparse, base64, hashlib, math, pathlib, re, struct, subprocess, sys, tempfile
from rankfirst_c8_agent91 import encode
P=pathlib.Path(__file__).resolve().parent
R=P.parent/'im-results'
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda:f.read(1048576),b''): h.update(b)
    return h.hexdigest()
def gitblob(p):
    b=p.read_bytes()
    return hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
def manifest():
    pins={'rankfirst_c8_agent91.py':'0c53412c72affef70d4005fb7fde43186c5c14ba',
          'rankfirst91.py':'3dc8c3fb881f5b0154d385181f4943730c51968a',
          'census309_agent9.py':'26a01a72ef4d78b205f22b9af1583cf2fd131b76',
          'CheckRankLRAT9.lean':'5b35df20fdfb5d457e88c86771504c9face7e35b'}
    for fn,pin in pins.items(): assert gitblob(P/fn)==pin,fn
    census=subprocess.check_output([sys.executable,str(P/'census309_agent9.py')])
    assert hashlib.sha256(census).hexdigest()=='96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
    supports=[tuple(map(int,l.split())) for l in census.decode().splitlines()]
    def incoming(s): return [sum((m>>z)&1 for m in s)-1 for z in range(8)]
    def Q(s): return sum(math.comb(v,2) for v in incoming(s))
    eligible={i for i,s in enumerate(supports) if Q(s)>=8}
    assert len(eligible)==520
    inherited=set(range(640))-{322,327,354,356}
    residual=eligible-inherited
    assert len(residual)==283
    raw=b''.join(base64.b64decode((R/f'rankfirst-c8-active-star-agent91-part{i}.b64').read_text().strip(),validate=True) for i in range(1,8))
    assert hashlib.sha256(raw).hexdigest()=='42cbf3976d9f72d473c343ee483fee54172b452669a03ea7c3b784938bc0801c'
    active={}
    for i,n,m,a,ch,lh in struct.iter_unpack('>HIII32s32s',raw):
        assert i not in active
        active[i]=(n,m,a,ch.hex(),lh.hex())
    assert len(active)==271 and list(active)==sorted(active)
    text=''.join(' '.join(map(str,(i,*v)))+'\n' for i,v in active.items())
    assert hashlib.sha256(text.encode()).hexdigest()=='458689a5238852e94de9ad5362646ca75a0d1c46a3052dc20f6f4495bf992719'
    inactive={}
    for l in (R/'rankfirst-c8-inactive-star-agent91.ledger').read_text().splitlines():
        if not l or l.startswith('#'):continue
        i,n,m,a,ch,lh=l.split()
        assert int(i) not in inactive
        inactive[int(i)]=(int(n),int(m),int(a),ch,lh)
    assert set(active)=={i for i in residual if incoming(supports[i])[0]>0}
    assert set(inactive)=={i for i in residual if incoming(supports[i])[0]==0}
    assert sum(v[2] for v in active.values())==34950181
    assert sum(v[2] for v in inactive.values())==4614517
    return supports,dict(sorted((active|inactive).items()))
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--manifest-only',action='store_true')
    p.add_argument('--shards',type=int,default=1);p.add_argument('--shard',type=int,default=0)
    p.add_argument('--timeout',type=int,default=120);p.add_argument('--check-timeout',type=int,default=180)
    p.add_argument('--strict-proof-fingerprints',action='store_true')
    p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean')
    a=p.parse_args()
    assert a.shards>0 and 0<=a.shard<a.shards
    S,D=manifest()
    print('MANIFEST PASS',len(D),sum(v[2] for v in D.values()),flush=True)
    if a.manifest_only:return
    for i in list(D)[a.shard::a.shards]:
        n,m,actions,cnf_hash,lrat_hash=D[i]
        with tempfile.TemporaryDirectory() as d:
            cnf=pathlib.Path(d)/'case.cnf';lrat=pathlib.Path(d)/'case.lrat'
            c=encode(S[i]);c.write(cnf)
            assert (c.n,len(c.clauses),sha(cnf))==(n,m,cnf_hash),i
            s=subprocess.run([a.cadical,'-q','--lrat','--no-binary','--checkproof=2',str(cnf),str(lrat)],timeout=a.timeout)
            assert s.returncode==20,(i,s.returncode)
            k=subprocess.run([a.lean,'--run',str(P/'CheckRankLRAT9.lean'),str(cnf),str(lrat)],capture_output=True,text=True,timeout=a.check_timeout)
            match=re.search(r'LRAT check PASS: (\d+) clauses, (\d+) proof actions',k.stdout)
            assert k.returncode==0 and match and int(match[1])==m,(i,k.stdout,k.stderr)
            if a.strict_proof_fingerprints:assert (int(match[2]),sha(lrat))==(actions,lrat_hash),i
            print(i,'UNSAT_LRAT',n,m,match[2],cnf_hash,sha(lrat),flush=True)
    print('SHARD COMPLETE',a.shard,a.shards)
if __name__=='__main__':main()
