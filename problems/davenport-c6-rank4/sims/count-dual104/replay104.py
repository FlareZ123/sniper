#!/usr/bin/env python3
"""Replay A104 downstream computations; upstream classifications remain separate.
--reuse-completed-logs checks prior long-run logs, not a fresh long-run replay.
"""
import argparse, base64, hashlib, json, lzma, os, re, struct, subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from rawstats import add, sc, basis
p=argparse.ArgumentParser();p.add_argument('--reuse-completed-logs',action='store_true');p.add_argument('--jobs',type=int,default=4);p.add_argument('--lean',default='lean');a=p.parse_args()
os.chdir(Path(__file__).resolve().parent)
assert a.jobs>=1

def digest(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def run(cmd,out=None,err=None):
    print('RUN',*cmd,flush=True)
    if out is None: subprocess.run(cmd,check=True)
    else:
        with open(out,'w') as f,open(err or out+'.err','w') as g: subprocess.run(cmd,stdout=f,stderr=g,check=True)
def par(tasks):
    with ThreadPoolExecutor(max_workers=a.jobs) as e: list(e.map(lambda t:run(*t),tasks))
for src in ('puncture104','moment104','swap104','direct104','countpoly','fullcount'):
    run(['g++','-O3','-std=c++17',src+'.cpp','-o',src])
raw=lzma.decompress(base64.b64decode(Path('labels104.xz.b64').read_bytes()))
assert hashlib.sha256(raw).hexdigest()=='689e80629b054ca999fe7aba2ff62b1ca8ed1cb2c1ccf8abe764ae71997a55a4'
labels=list(struct.iter_unpack('<12H',raw));assert len(labels)==1488
paths=['raw77/direct-domains77.txt','rawone/case-01/direct-domains.out','rawzero/case-01/direct-domains.out']
hashes=['197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95','4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82','4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376']
for i,(lo,hi) in enumerate([(0,522),(522,778),(778,1488)]):
    Path(f'labels{i}.txt').write_text(''.join(' '.join(map(str,x))+'\n' for x in labels[lo:hi]))
    Path(paths[i]).parent.mkdir(parents=True,exist_ok=True)
par([(['./puncture104','generate',f'labels{i}.txt',str(i)],paths[i]) for i in range(3)])
for p,h in zip(paths,hashes):assert digest(p)==h,(p,digest(p))
run(['./moment104'],'moment104.tsv')
assert digest('moment104.tsv')=='0f9f8c7a334ab896e05860a85c4bb07d22dae319ecc6539a09ed265d599bdb0c'
run(['python3','classify104.py'],'classify104.log')
run(['./swap104'],'swap104.log','swap104.err')
assert digest('swap104-domains.txt')=='d214e5cd14e951a989a65720748fec4f285db5138fa50cccf554f21b1fa7d1ed'
assert 'initially excluded 1384' in Path('swap104.err').read_text()
assert 'iter 0 removed 1773' in Path('swap104.err').read_text()
run(['python3','fixed104.py'],'fixed104.log')
fixed=json.loads(Path('fixed104.json').read_text()); assert [(s,i,len(ws)) for s,i,y,ws in fixed]==[(0,0,630),(0,13,0),(0,14,0),(0,20,1026),(2,674,1352)]
for s,i,y,ws in fixed:
    for m,w in ws:
        assert sum(m)==13 and all(0<=v<=3 for v in m)
        n=[2*v+1 for v in m];assert 0<sum(w)<38 and all(0<=v<=k for v,k in zip(w,n))
        x=0;b=0;total=0
        for j in range(12):
            x=add(x,sc(y[j],w[j]));total=add(total,sc(y[j],n[j]));b^=(j+4) if w[j]%2 else 0
        assert (x,b,total)==(0,0,0)
orient=[]; residual=Counter()
for l in Path('swap104-domains.txt').read_text().splitlines():
    s,i,tag,*v=l.split();s,i=int(s),int(i);assert tag=='Y';v=list(map(int,v));y=v[:12];k=12;ds=[]
    while k<len(v):n=v[k];ds.append(v[k+1:k+n+1]);k+=n+1
    assert len(ds)==12;residual[s]+=1
    if s!=0:continue
    double=[j for j in range(3) if sorted(Counter(y[4*j:4*j+4]).values())==[2,2]]
    for last in range(3):
        ab=[j for j in double if j!=last]
        if len(ab)!=2:continue
        perm=[4*j+k for j in ab+[last] for k in range(4)]
        yy=[y[j] for j in perm];dd=[ds[j] for j in perm];orient.append((100*i+last,yy,dd))
assert residual=={0:103,2:1} and len(orient)==119
skip=[]
for j,(i,y,ds) in enumerate(orient):
    if max(map(len,ds[8:]))<=14:continue
    b,W=basis(y[:8]);assert len(b)==3 and all(len(d)==1 for d in ds[:8])
    assert sum(x not in W for x in y[8:])==1 and max(map(len,ds[8:]))==501
    skip.append((j,i))
assert skip==[(24,3102),(45,7702),(49,8102),(61,13102)]
if not a.reuse_completed_logs:
    par([(['./countpoly','0','1'],'count0.log'),(['./countpoly','1','4'],'count123.log')])
for i,(x,n) in enumerate([(44,53),(33,45),(519,564),(1305,2748)]):
    log=Path('count0.log' if i==0 else 'count123.log').read_text()
    assert f'RESULT {i} excluded {x} / {n}\n' in log
    assert len(re.findall(rf'^excluded {i} ',log,re.M))==x
    assert len(re.findall(rf'^survive {i} ',log,re.M))==n-x
if not a.reuse_completed_logs:par([(['./fullcount',str(i),str(i+1)],f'full{i}.log') for i in range(4)])
for i,n in enumerate([216,89,194,1532]):
    log=Path(f'full{i}.log').read_text();assert f'FULL RESULT {i} excluded {n} / {n}\n' in log
    assert len(re.findall(rf'^full excluded {i} ',log,re.M))==n
ranges=[(0,30),(30,60),(60,90),(90,119)]
if not a.reuse_completed_logs:par([(['./direct104',str(lo),str(hi)],f'direct104v3-{lo}-{hi}.log') for lo,hi in ranges])
tot=[0]*8; seen=set();sk=[]
for lo,hi in ranges:
    lines=Path(f'direct104v3-{lo}-{hi}.log').read_text().splitlines();assert len(lines)==hi-lo
    for l in lines:
        typ,j,i,*stats=l.split();j,i=int(j),int(i);assert lo<=j<hi and j not in seen and i==orient[j][0];seen.add(j)
        if typ=='skip':sk.append((j,i));continue
        assert typ=='case' and len(stats)==1
        v=list(map(int,stats[0].split(',')));assert len(v)==8
        tot=[x+y for x,y in zip(tot,v)]
assert seen==set(range(119)) and sk==skip
assert tot==[9315,7445,18026213,9146100,4404,419,851224,0],tot
for f in ('Original104.lean','Exterior104.lean','CountDual104.lean','Bridge104.lean'):
    run([a.lean,'--error=hasSorry','-DwarningAsError=true',f])
print('PASS: all downstream checks and 119 orientations; separate upstream classification dependencies remain.')
