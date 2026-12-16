#!/usr/bin/env python3
"""Replay the exact corrected strict-1/18 overlapping certificates."""
from pathlib import Path
from tempfile import TemporaryDirectory
import hashlib,math,sys,subprocess,re,concurrent.futures,ast
here=Path(__file__).resolve().parent
def blob(s):
    b=s.encode()
    return hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
def run():
    base=(here/'overlap18-selected9.py').read_text()
    gen=(here/'overlap18-make-finite9.py').read_text()
    assert blob(base)=='398f7f34aab7f10b98d5c145f56d13095b619e1f'
    assert blob(gen)=='f983ca0f5fd6dfc4448253454c71a546f444e5a9'
    ccz=base.replace('   if HP0<0 or Z<T or Ymax<ymin2:return True','''   if HP0<0 or Z<max(T,pl-G) or Ymax<ymin2:return True
   for K in {min(c,(2*c-Z)//2),*[i*c//16 for i in range(1,17)]}:
    if K<=E or K>c:continue
    res=max(0,C-pl)
    if (K-E)*ccavg(K,3)>K*Z+min(res*res,min(K,res)*(U-Z))+C*G:return True''').replace(" N['nodes']+=1; maxdepth=max(maxdepth,depth)\n"," N['nodes']+=1; maxdepth=max(maxdepth,depth)\n if N['nodes']%20000==0:print(\"PROGRESS\",N['nodes'],\"depth\",depth,\"bad\",len(bad),flush=True)\n")
    assert blob(ccz)=='560a4576d72dc1eaff5b6ea8094dce4657a1ad41'
    with TemporaryDirectory() as d:
        d=Path(d)
        (d/'selected_safe.py').write_text(base)
        (d/'ccz_safe.py').write_text(ccz)
        (d/'make_finite_safe.py').write_text(gen)
        subprocess.run([sys.executable,'make_finite_safe.py'],cwd=d,check=True)
        assert blob((d/'finite_safe.generated.py').read_text())=='1d4ed4357299450815fac3ba1aa534d50fb570f9'
        def job(args):
            out=subprocess.run([sys.executable,*map(str,args)],cwd=d,check=True,capture_output=True,text=True).stdout
            print(out.strip(),flush=True)
            assert ' bad 0' in out
            counts=ast.literal_eval(re.search(r'counts (\{.*\}) bad 0',out).group(1))
            assert counts['nodes']==2*sum(v for k,v in counts.items() if k!='nodes')-1
            return counts['nodes']
        for args,n in [(('selected_safe.py',2000,23,0,42,3),21553),(('ccz_safe.py',1000,23,0,42,3),26203),(('selected_safe.py',529,251,0,42,3),9039)]:
            assert job(args)==n
        qs=[q for q in range(90,529) if q%4 and math.gcd(q,4849845)==1]
        qs2=[q for q in range(529,1000) if q%4 and math.gcd(q,4849845)==1 and any((q//2 if q%2==0 else q)%p==0 for p in range(3,math.isqrt(q//2 if q%2==0 else q)+1,2))]
        assert len(qs)==117
        assert qs2==[529,667,713,841,851,899,943,961,989]
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
            for seq,total in [(qs,243789),(qs2,61469)]:
                assert sum(pool.map(job,[('finite_safe.generated.py',q,23,0,42,3) for q in seq]))==total
    print('PASS: all least-order overlapping cases')
if __name__=='__main__':run()
