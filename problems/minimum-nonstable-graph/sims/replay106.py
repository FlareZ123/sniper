#!/usr/bin/env python3
import concurrent.futures as cf
import subprocess, pathlib, sys, time
root = pathlib.Path(__file__).resolve().parent
exe = root / 'matrix106'
# Expected accepted and distinct counts from A66's full replay summary.
expected = {
(10,0):(14000438,937936),(10,1):(99040065,2347143),(10,2):(306453718,3506912),
(10,3):(543202651,3568270),(10,4):(602819828,2597581),(10,5):(447085157,1408416),
(10,6):(245873582,568931),(10,7):(107711885,172741),(10,8):(32126875,41455),
(10,9):(7092465,8111),(10,10):(994518,1081),
(11,0):(3248273,489232),(11,1):(18326501,1257459),(11,2):(44382968,1582135),
(11,3):(60643498,1210083),(11,4):(51991334,655420),(11,5):(28564829,262344),
(11,6):(10375302,83607),(11,7):(2481864,21772),(11,8):(413073,4564),(11,9):(34615,698)
}
keys=[(r,e,d) for r,e in expected for d in range((20-e+(17-r)-1)//(17-r),r+1)]
assert len(keys)==183
keys.sort(key=lambda x:(-x[1],-x[0],x[2]))
log=root/'matrix106_parts'; log.mkdir(exist_ok=True)
def run(k):
    p=log/('%d_%d_%d.txt'%k)
    if p.exists():
        data=p.read_text()
    else:
        data=subprocess.check_output([str(exe),'17',*map(str,k)], text=True)
        tmp=p.with_suffix('.tmp');tmp.write_text(data);tmp.rename(p)
    fields=data.strip().split();assert tuple(map(int,fields[:4]))==(17,*k)
    vals={a:int(b) for a,b in (x.split('=') for x in fields[4:])}
    assert vals['complete']==1 and vals['bad']==0
    return k,vals
if __name__=='__main__':
    start=time.monotonic(); results={}
    with cf.ThreadPoolExecutor(max_workers=int(sys.argv[1]) if len(sys.argv)>1 else 4) as pool:
        fs=[pool.submit(run,k) for k in keys]
        for f in cf.as_completed(fs):
            k,v=f.result();results[k]=v
            print(k,v,'finished',len(results),'seconds',round(time.monotonic()-start,1),flush=True)
    total=[0,0,0,0,0]
    for (r,e),exp in sorted(expected.items()):
        rows=[v for (rr,ee,d),v in results.items() if (rr,ee)==(r,e)]
        s=[sum(v[x] for v in rows) for x in ('nodes','matrices','accepted','distinct','gmp')]
        print('AGG',r,e,len(rows),*s,flush=True)
        assert tuple(s[2:4])==exp, ((r,e),s,exp)
        total=[x+y for x,y in zip(total,s)]
    print('PASS',len(results),*total,'seconds',round(time.monotonic()-start,1),flush=True)
