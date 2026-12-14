#!/usr/bin/env python3
"""Discover integer proof guides, then run an independent exact C++ checker.
The LP output is never an UNSAT certificate: only exhaustive integer search is.
"""
from pathlib import Path
import argparse, hashlib, json, os, subprocess, sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix

HERE=Path(__file__).resolve().parent
def rows(n):
    return [(d,[tuple(range(a,n,d)) for a in range(d) if 4<=len(range(a,n,d))<=9])
            for d in range(max(2,n//9+1),(n+2)//3)
            if any(4<=len(range(a,n,d))<=9 for a in range(d))]
def guide(n):
    rr=rows(n);h=(n+1)//2;m=len(rr)
    ri=[];ci=[];va=[];index=0
    for j,(d,group) in enumerate(rr):
        for row in group:
            for x in row:ri.append(index);ci.append(min(x,n-1-x));va.append(1)
            ri.append(index);ci.append(h+j);va.append(-1);index+=1
    obj=np.r_[-np.array([2 if 2*i+1<n else 1 for i in range(h)]),np.ones(m)]
    mat=coo_matrix((np.array(va,dtype=float),(ri,ci)),shape=(index,h+m)).tocsr()
    z=linprog(obj,A_ub=mat,b_ub=np.zeros(index),
              bounds=[(-1,-1)]+[(-20,20)]*(h-1)+[(0,None)]*m,method='highs')
    assert z.success,(n,z.message)
    w=[int(round(x*1000000)) for x in z.x[:h]]
    ww=[w[min(i,n-1-i)] for i in range(n)]
    cap=[max(0,max(sum(ww[x] for x in row) for row in group)) for d,group in rr]
    slack=sum(cap)-sum(ww)
    assert slack>=0
    return {'weights':w,'slack':slack}
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--seconds',type=int,default=180)
    p.add_argument('--part',choices=('search','duals','primal'),default='search')
    a=p.parse_args();a.out.mkdir(parents=True,exist_ok=True)
    if a.part=='duals':
        import small_modulus_finite104 as finite
        dual_path=a.out/'small_modulus_finite_duals104.json'
        finite.discover_duals(dual_path,90)
        checked=finite.replay(dual_path)
        report={'part':'duals','dual_weights':json.loads(dual_path.read_text()),'finite_proof':checked}
        (a.out/'boundary104_results.json').write_text(json.dumps(report,indent=2)+'\n')
        return
    if a.part=='primal':
        import boundary_A_segment_primal104 as primal
        certificate,receipt=primal.discover()
        report={'part':'boundary-A-primal','certificate':certificate,'receipt':receipt}
        (a.out/'boundary104_results.json').write_text(json.dumps(report,indent=2)+'\n')
        print(json.dumps(receipt),flush=True)
        return
    source=(HERE/'boundary104_search.cpp').read_bytes()
    source_blob=hashlib.sha1(b'blob '+str(len(source)).encode()+b'\0'+source).hexdigest()
    assert source_blob=='a82e0664ed80978b3c47b53b0fc8760cbd8028ba'
    data=json.loads((HERE/'boundary104_deficits.json').read_text())
    for n in (170,179,188,197):
        data[str(n)]=guide(n)
        print('GUIDE',n,'slack',data[str(n)]['slack'],flush=True)
    guides=a.out/'boundary104_deficits.json'
    guides.write_text(json.dumps(data,indent=2)+'\n')
    binary=a.out/'boundary104_search'
    subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-Wpedantic',
                    str(HERE/'boundary104_search.cpp'),'-o',str(binary)],check=True)
    report={'scope':'No full 4..9-hit exact cover with distinct d>1 and 9*d>n',
            'weights':data,'cases':[]}
    for n in (152,161,170,179,188,197):
        cp=subprocess.run([str(binary),str(guides),str(n),str(a.seconds)],
                          text=True,capture_output=True,timeout=a.seconds+30)
        case={'n':n,'returncode':cp.returncode,'stdout':cp.stdout,'stderr':cp.stderr,
              'completed':cp.returncode==0 and 'verdict=UNSAT' in cp.stdout,
              'source_blob':os.environ.get('SEARCH_SOURCE_BLOB','')}
        report['cases'].append(case)
        (a.out/'boundary104_results.json').write_text(json.dumps(report,indent=2)+'\n')
        print('RESULT',json.dumps(case),flush=True)
    report['all_excluded']=all(x['completed'] for x in report['cases'])
    (a.out/'boundary104_results.json').write_text(json.dumps(report,indent=2)+'\n')
    print('ALL_EXCLUDED',report['all_excluded'],flush=True)
if __name__=='__main__':main()
