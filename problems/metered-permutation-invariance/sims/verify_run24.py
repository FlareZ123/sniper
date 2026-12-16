#!/usr/bin/env python3
"""Replay exact single-step Agent24 certificates, checking every required horizon."""
import csv,hashlib,math,os,re,subprocess,sys
def fields(s):return {k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',s)}
def census(L,p):
    return sum(math.comb(L,k)*math.perm(p,k)*2**(p-k) for k in range(min(L,p)+1))
def main():
    if len(sys.argv)<4:raise SystemExit("usage: verify_run24.py TABLE RUN24_BINARY RUN24SMALL_BINARY [threads]")
    table=list(csv.DictReader(open(sys.argv[1]),delimiter='\t'))
    env=dict(os.environ,STOP='1',OMP_NUM_THREADS=sys.argv[4] if len(sys.argv)>4 else '2')
    seen={}
    for entry in table:
        digest=entry.pop('log_sha256');d={k:int(v) for k,v in entry.items()};n,t,L,A,D,s,H=(d[k] for k in ('n','t','L','A','D','sign','H'))
        cap=d['cap'];assert cap in (10**9,32760)
        assert n-L>=t+2 and t in (10,11) and s==(1 if t==10 else -1) and A>0 and D>0
        assert t not in seen.setdefault(n,{})
        seen[n][t]=(A,D)
        argv=[sys.argv[2] if cap==10**9 else sys.argv[3],*map(str,(n,t,L,s,A,D,H))]
        r=subprocess.run(argv,env=env,check=True,capture_output=True)
        assert hashlib.sha256(r.stdout).hexdigest()==digest
        logs=[fields(line) for line in r.stdout.decode().splitlines()]
        actual=fields(r.stderr.decode())
        assert len(logs)==H+1 and H>=0
        assert actual['full']==d['full']==census(L,t)
        assert actual['total']==d['total']==sum(census(L,p) for p in range(t+1))
        scale=1
        for h,x in enumerate(logs):
            assert x['h']==h and x['phase']==(-h)%t and x['scale']==scale
            assert x['init']==cap//max(1,A,abs(A-D*t))
            assert -cap<=x['min']<=x['empty']<=x['max']<=cap
            assert x['div']==max(1,(n*max(abs(x['min']),abs(x['max']))+cap-1)//cap)
            if 23<=h<H:assert x['empty']>0
            scale*=x['div']
        assert logs[-1]['min']==d['terminal_min']>0
        assert min([x['empty'] for x in logs[:-1] if x['h']>=23] or [0])==d['min_earlier_empty']
        print('PASS',n,t,'H',H,'terminal',logs[-1]['min'],flush=True)
    for n,pair in seen.items():assert set(pair)=={10,11} and pair[10]==pair[11]
    print('PASS',len(seen),'complete street certificates')
if __name__=='__main__':main()
