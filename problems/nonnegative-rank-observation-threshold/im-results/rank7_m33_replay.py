#!/usr/bin/env python3
"""Replay the exact completed m=33 rank-seven certificate; default checks coverage."""
import argparse, concurrent.futures, gzip, hashlib, itertools, json, pathlib, subprocess, tempfile
ROOT=pathlib.Path(__file__).resolve().parent
SOURCES=json.loads(gzip.decompress((ROOT/'rank7-m33-sources.json.gz').read_bytes()))
COUNTS=json.loads(gzip.decompress((ROOT/'rank7-m33-leaves.json.gz').read_bytes()))
HASHES={
'rank7_m33.cpp':'688263868e334f6a8ac35a541d812cf45a45eb9c04aff95949f93ec3e09b461d',
'rank7_m33_v2.cpp':'8e07c3bbd4e163341d1af60cc0f5e96206a029eaed612583c4ed8daadf33c9dd',
'rank7_m33_v3.cpp':'9793fd0ab9c0123e2285ed4d227c10ec3314f0361bef26ba9e981f127c25844c',
'rank7_m33_v4.cpp':'5e9c06599d2177a2b69234fa9ca718fd246d290d0ee25638f296524a12e515fb'}
def seq(n):
    return sorted([tuple(reversed(x)) for x in itertools.combinations_with_replacement(range(2,6),n) if sum(x)==33],reverse=True)
S={n:seq(n) for n in range(8,17)}
KEYS=[(p,q,i,j) for p in range(8,14) for q in range(p,min(16,26-p)+1)
      for i,a in enumerate(S[p]) for j,b in enumerate(S[q]) if p!=q or a>=b]
def version(k):
    p,q,i,j=k
    if p==q==8 or (p==8 and q==9 and (i<4 or (i==4 and j<=8))):return 1
    if p==8 and (q==9 or (q==10 and i<6)):return 2
    if p==8 and q==10 and i==6 and j<=5:return 3
    return 4
def check():
    assert set(SOURCES)==set(HASHES)
    for n,s in SOURCES.items():assert hashlib.sha256(s.encode()).hexdigest()==HASHES[n]
    assert len(KEYS)==len(set(KEYS))==len(COUNTS)==3474
    assert all(type(x)==int and x>=-1 for x in COUNTS)
    assert COUNTS.count(-1)==2002 and sum(x for x in COUNTS if x>=0)==2904777
    assert [sum(version(k)==v for k in KEYS) for v in range(1,5)]==[105,153,6,3210]
    print('COVERAGE PASS: 3474 keys, 2002 skips, 2904777 residuals')
def main():
    p=argparse.ArgumentParser();p.add_argument('--replay',action='store_true');p.add_argument('--jobs',type=int,default=4);p.add_argument('--dimension',nargs=2,type=int);a=p.parse_args()
    check()
    if not a.replay:return
    with tempfile.TemporaryDirectory() as d:
        d=pathlib.Path(d);bins={}
        for v in range(1,5):
            n='rank7_m33.cpp' if v==1 else f'rank7_m33_v{v}.cpp'
            src=d/n;src.write_text(SOURCES[n]);exe=d/f'check{v}'
            subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True);bins[v]=exe
        def run(pair):
            k,expect=pair
            out=subprocess.check_output([str(bins[version(k)]),*map(str,k)],text=True)
            assert not any(l.startswith('BAD ') for l in out.splitlines()),(k,out)
            lines=[l.split() for l in out.splitlines() if l.startswith(('COUNT ','SKIP '))]
            assert len(lines)==1 and tuple(map(int,lines[0][1:5]))==k,(k,out)
            t=lines[0]
            if t[0]=='SKIP':assert expect==-1,(k,expect)
            else:assert int(t[11])==expect and int(t[12])==0,(k,expect,out)
            return k
        tasks=[x for x in zip(KEYS,COUNTS) if not a.dimension or x[0][:2]==tuple(a.dimension)]
        with concurrent.futures.ThreadPoolExecutor(a.jobs) as ex:
            for k in ex.map(run,tasks):pass
        print('REPLAY PASS',len(tasks),'keys')
if __name__=='__main__':main()
