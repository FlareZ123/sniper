#!/usr/bin/env python3
"""Consolidation of the three exact local #6333 replay stages.
Run in a disposable copy of the frozen author's source directory:
python /path/to/replay50_dense.py --workers 4
The audit module must be beside this script. Requires g++ and Python 3.10+.
"""
import argparse, csv, hashlib, subprocess, re
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from audit50_packing import PRIMES, CASE, expected_keys, returned_keys

FROZEN = {
    'histdual.cpp':'3ced0d39059fa4d52144526dcf0883d7322b91d5',
    'threshold24.hpp':'b2226982f47b6b0708e9c656980fbb67c8ceb925',
    'make_threshold24cap.py':'efbc09276ea336c82b48f51448867775a751dded',
    'shape24.hpp':'79eca9af4bfe58a7ce97996fd776f083ab48462c',
    'gapfilter-dense24.hpp':'97e617b5fa4424da9c4c4c818b47fd89a683320c',
    'runs24-dense.cpp':'b230212f056aec8f53799b6552ead52bb69c3785',
    'witness24-bit.cpp':'b09c97d882de0c27c37535a55c20702a6af83aed',
    'expected-runs24-dense.csv':'490459a2e4e7135d4f7a9cd65e39c96cf2a1df40',
}
FIELDS = ['nodes','partial','anchors','completions','leaves','corrReject','packNodes','energyReject']

def prepare():
    for path,sha in FROZEN.items():
        b=Path(path).read_bytes()
        assert hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest()==sha, path
    subprocess.run(['python3','make_threshold24cap.py'],check=True)
    for name in ['histthreshold24cap','runs24-dense','witness24-bit']:
        subprocess.run(['g++','-O3','-march=native','-std=c++17']+
                       (['-DSIZE=15'] if name=='histthreshold24cap' else [])+
                       [name+'.cpp','-o',name],check=True)

def scalar(p,lo,hi,cap,kind):
    cmd=['./histthreshold24cap',str(p),str(p),str(lo),str(hi),'15','26']
    if cap is not None: cmd.append(str(cap))
    out=subprocess.check_output(cmd,text=True)
    Path(f'scalar-{p}-{kind}.csv').write_text(out)
    rows=[list(map(int,l.split(','))) for l in out.splitlines()]
    for a in rows:
        assert len(a)==13 and a[0]==p and lo<=a[1]<=hi and 15<=a[2]<=26
        assert all(a[k]>=a[k+1] for k in range(3,11))
        if a[11]:
            assert kind=='high' and a[1]==21 and a[2] in (15,16,17)
            assert a[12]>=(13 if a[2]==17 else 12),a
        if kind=='r24plus': assert a[7]==0,a
    return rows

def one(p):
    scalar(p,21,23,None,'high')
    capped=scalar(p,14,23,7,'cap7') if p<79 else []
    scalar(p,24,p//2 if p<63 else 25,None,'r24plus')
    expected={int(r[0]):list(map(int,r[1:])) for r in list(csv.reader(open('expected-runs24-dense.csv')))[1:]}
    counts=[0]*7;surv=set()
    for cap,ws in [(20,range(8 if p<79 else 6,15)),(21,range(12,15))]:
        for w in ws:
            proc=subprocess.run(['./runs24-dense',str(p),str(w),str(cap)],text=True,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL,check=True)
            for l in proc.stdout.splitlines():
                if l.startswith('SURV '):surv.add(l)
                if l.startswith('DONE '):
                    a=[int(s.split('=')[1]) for s in l.split()[4:]]
                    assert len(a)==7
                    counts=[x+y for x,y in zip(counts,a)]
    cases=sum(int(l.split()[4]).bit_count() for l in surv)
    assert counts+[len(surv),cases]==expected[p]
    src=Path(f'survivors-{p}.txt');dst=Path(f'witness-{p}.txt')
    src.write_text('\n'.join(sorted(surv))+'\n')
    keys=expected_keys(src)
    assert len(keys)==cases
    with src.open() as f,dst.open('w') as out:
        subprocess.run(['./witness24-bit'],stdin=f,stdout=out,check=True)
    got=returned_keys(dst)
    assert keys==got.keys() and set(got.values())=={1}
    h=hashlib.sha256();sums=Counter()
    for q,m,B in sorted(keys):
        h.update(f'{q},{m},'.encode()+','.join(map(str,B)).encode()+b'\n')
    for line in dst.read_text().splitlines():
        a=CASE.fullmatch(line)
        d=dict(re.findall(r'(\w+)=(\d+)',a[4]))
        assert set(d)==set(FIELDS)
        sums.update({k:int(v) for k,v in d.items()})
    print(f'PASS p={p} keys={cases} SHA256={h.hexdigest()}',flush=True)
    return [p,cases,h.hexdigest(),*[sums[k] for k in FIELDS]],capped

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--workers',type=int,default=4)
    args=parser.parse_args()
    prepare()
    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        data=list(ex.map(one,PRIMES))
    rows=[row for row,_ in data]
    cap=[a for _,c in data for a in c]
    assert len(cap)==550 and sum(a[3] for a in cap)==1094390
    assert sum(a[7] for a in cap)==1004 and sum(a[8] for a in cap)==0
    assert sum(row[1] for row in rows)==61992
    with open('local-witness50-dense.csv','w',newline='') as f:
        out=csv.writer(f);out.writerow(['p','keys','key_sha256',*FIELDS]);out.writerows(rows)

if __name__=='__main__':main()
