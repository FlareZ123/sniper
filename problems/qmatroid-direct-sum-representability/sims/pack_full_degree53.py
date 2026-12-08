#!/usr/bin/env python3
"""Lossless compact evidence (except wall time) for the ternary full-degree sieve.
Each line: ratio index, r, eight integer counters, base64 little-endian records.
A record stores b,c,d,u,v,w,pivot,rank. All five latter fields fit uint8.
Reconstruct transcripts and Lean input certificates with the unpack command.
"""
import argparse,base64,json,re,struct
from pathlib import Path
KEYS='cores3 f3visit split3 cores4 f4after fullcore good maskcalls'.split()
RECORD=struct.Struct('<HHHBBBBB')
REPS=[3,9,12,15,33,36,39,42,45,48,81,90,93,96,99,102,105,120,123,132,144,147,156,159,261,273,279,303,312,315,336,348,375,378,423,771,888,1089]

def pack(logs,certs,start,end):
    for i in range(start,end):
        r=REPS[i]; path=logs/f'ratio-{i}.txt'
        rows=path.read_text().splitlines(); assert rows[0]==f'ratio index={i} r={r} start=0 end=6561'
        s={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)(?: |$)',rows[-1])}
        fs=sorted(tuple(map(int,line.split()[1:])) for line in rows[1:-1] if line.startswith('FINALIST '))
        ds=json.loads((certs/f'ratio-{i}.json').read_text()); mp={tuple(a[:5]):a[5:] for a in ds}
        assert len(rows)==len(fs)+2 and len(fs)==len(mp)==s['fullcore'] and s['good']==0
        assert (certs/f'ratio-{i}.pass').exists()
        packed=[]
        for ii,rr,b,c,d,u,rank in fs:
            assert ii==i and rr==r and 0<=rank<8
            v,w,p=mp[(r,b,c,d,u)];packed.append(RECORD.pack(b,c,d,u,v,w,p,rank))
        print(i,r,*(s[k] for k in KEYS),base64.b64encode(b''.join(packed)).decode() or '-')

def unpack(path,out):
    out.mkdir(parents=True,exist_ok=True); seen=set();totals=[0]*len(KEYS);allcert=[]
    for ln in path.read_text().splitlines():
        if not ln.strip() or ln.startswith('#'):continue
        vals=ln.split();assert len(vals)==11
        i,r,*s=map(int,vals[:-1]);assert 0<=i<38 and r==REPS[i] and i not in seen;seen.add(i)
        stats=dict(zip(KEYS,s));assert stats['good']==0
        raw=base64.b64decode(vals[-1],validate=True) if vals[-1]!='-' else b''
        assert len(raw)==RECORD.size*stats['fullcore']
        rows=[f'ratio index={i} r={r} start=0 end=6561'];cert=[];keys=set()
        for b,c,d,u,v,w,p,rank in RECORD.iter_unpack(raw):
            assert max(b,c,d)<6561 and max(u,v,w)<243 and p<5 and rank<8 and (v or w)
            assert (b,c,d) not in keys;keys.add((b,c,d))
            rows.append(f'FINALIST {i} {r} {b} {c} {d} {u} {rank}')
            cert.append([r,b,c,d,u,v,w,p])
        rows.append('TOTAL '+' '.join(f'{k}={stats[k]}' for k in KEYS))
        (out/f'ratio-{i}.txt').write_text('\n'.join(rows)+'\n')
        (out/f'ratio-{i}.json').write_text(json.dumps(cert,separators=(',',':'))+'\n')
        allcert.extend(cert);totals=[a+b for a,b in zip(totals,s)]
    (out/'all-certs.json').write_text(json.dumps(allcert,separators=(',',':'))+'\n')
    print('ratios',len(seen),'complete',seen==set(range(38)))
    print('TOTAL',dict(zip(KEYS,totals)))
    assert len(allcert)==totals[KEYS.index('fullcore')]

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);sub=p.add_subparsers(dest='cmd',required=True)
    a=sub.add_parser('pack');a.add_argument('logs',type=Path);a.add_argument('certs',type=Path);a.add_argument('start',type=int);a.add_argument('end',type=int)
    b=sub.add_parser('unpack');b.add_argument('file',type=Path);b.add_argument('out',type=Path)
    z=p.parse_args()
    if z.cmd=='pack':pack(z.logs,z.certs,z.start,z.end)
    else:unpack(z.file,z.out)
