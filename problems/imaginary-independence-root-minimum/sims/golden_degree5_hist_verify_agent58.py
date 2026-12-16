#!/usr/bin/env python3
"""Order-25 degree-five exclusion via exact residual shape histogram census."""
import pathlib, subprocess, tempfile
P=pathlib.Path(__file__).resolve().parent
D={11:[(10000000,-6973972,-3896946,3084190)],
   12:[(10000000,-463967,-3959389,243234),(10000000,202554,-3970013,970),(10000000,211699,-3970963,209)],
   13:[(10000000,6422950,-3965270,-2634060),(10000000,6433860,-3933941,-2635229),(10000000,6582114,-3946846,-2679448)]}
def X(v):a,b,c,d=v;return(-d,a,b-3*d,c)
B=[(1,0,0,0)]
for j in range(1,27):B.append(tuple(a+b for a,b in zip(B[-1],X(B[-1]))))
with tempfile.TemporaryDirectory() as td:
    exe=pathlib.Path(td)/'hist'
    subprocess.run(['g++','-std=c++17','-O3',str(P/'golden_degree5_hist_agent58.cpp'),'-o',str(exe)],check=True)
    types=[];H={}
    for line in subprocess.check_output([str(exe),'hist','8'],text=True).splitlines():
        z=line.split()
        if z[0]=='T':
            i,k,code=map(int,z[1:]);assert i==len(types);types.append((k,code))
        else:
            assert z[0]=='H';n,q,e=map(int,z[1:4]);h=dict(tuple(map(int,x.split(':'))) for x in z[4:]);assert sum(h.values())==n
            H.setdefault(n,[]).append((q,h))
    assert len(types)==53 and len(set(types))==53
    assert {n:len(v) for n,v in H.items()}=={5:34,6:150,7:802,8:5681}
    t6=types.index((5,1023));proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    for r,dirs in D.items():
        n=25-r-6;cap=4 if r<13 else 5
        hh=[h for q,h in H[n] if q<=cap];assert len(hh)=={11:5591,12:780,13:149}[r]
        scores=[None]*len(hh);ids={i for h in hh for i in h}|{t6};total=0
        for w in dirs:
            support={}
            for i in sorted(ids):
                k,code=types[i];print(r,k,code,*w,file=proc.stdin,flush=True)
                z=list(map(int,proc.stdout.readline().split()));assert len(z)==6 and z[0]==sum(a*b for a,b in zip(w,z[1:5]));support[i]=z[0];total+=z[5]
            core=60*sum(a*b for a,b in zip(w,B[r]))+6*support[t6]
            for i,h in enumerate(hh):
                q=core+sum(c*support[j] for j,c in h.items());scores[i]=q if scores[i] is None else max(q,scores[i])
        assert min(scores)>0,(r,min(scores))
        print(r,len(hh),'histograms',len(dirs),'directions',total,'nodes; min margin',min(scores))
    proc.stdin.close();assert proc.wait()==0
    print('PASS all 6520 residual histograms; degree-five exteriors excluded through order 25')
