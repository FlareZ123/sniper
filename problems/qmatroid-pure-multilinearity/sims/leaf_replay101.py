#!/usr/bin/env python3
"""Verify row coverage and apply both exact lift tests to every exported leaf."""
import argparse
import collections
import hashlib
import json
from pathlib import Path


def sha(path):
    h=hashlib.sha256()
    with open(path,'rb') as f:
        for chunk in iter(lambda:f.read(1<<20),b''): h.update(chunk)
    return h.hexdigest()


def main():
    p=argparse.ArgumentParser()
    p.add_argument('cases');p.add_argument('rows');p.add_argument('output')
    p.add_argument('--type',type=int,required=True);p.add_argument('--lo',type=int,required=True);p.add_argument('--hi',type=int,required=True)
    a=p.parse_args();out=Path(a.output);out.mkdir(parents=True,exist_ok=True)
    assert 0<=a.lo<a.hi<=3177 and 0<=a.type<=6
    stages=collections.Counter(); weighted=collections.Counter(); totals=collections.Counter()
    statuses=collections.Counter();last_b=-1;last_r=-1;n=raw=0;templates=None
    names=['candidates','candidates_after','nonempty','subnodes','packnodes','disjoint','fano','ground','exported']
    with open(a.cases) as cf,open(a.rows) as rf,open(out/'leaves.jsonl','w') as lf:
        for line in cf:
            case=list(map(int,line.split()));assert len(case)==13
            k,b,r,os,st=case[:5];assert k==2 and a.lo<=b<a.hi and 1<=os<=72 and os*st<=72 and 72%(os*st)==0
            assert (b>last_b and r==0) or (b==last_b and r==last_r+1)
            last_b,last_r=b,r;leaf_count=0
            while True:
                row=rf.readline().split();assert row,('missing row',n)
                if row[0]!='LEAF':break
                assert len(row)==18 and list(map(int,row[1:4]))==[n,b,r]
                assert row[4]=='B' and row[10]=='R' and row[14]=='TOP'
                B=list(map(int,row[5:10]));R=list(map(int,row[11:14]));top=list(map(int,row[15:18]))
                assert B==case[8:13] and R==case[5:8]
                J=[list(map(int,rf.readline().split())) for _ in range(7)]
                assert all(len(j)==4 and all(0<x<256 for x in j) for j in J)
                ins=dict(B=B,R=R,top=top,J=J)
                import dual_lift99 as dual
                import primal_lift101 as primal
                dr=dual.run(ins);assert dr['status'] in ('SAT','UNSAT')
                pr=None
                if dr['status']=='UNSAT':statuses['dual_unsat']+=1
                else:
                    if templates is None:templates=list(primal.graph_templates())
                    pr=primal.test_instance(ins,templates)
                    if pr['status']=='SAT-partial':statuses['both_sat']+=1
                    else:
                        assert pr['status'] in ('collision','Hall','UNSAT-partial'),pr
                        statuses['primal_unsat']+=1
                lf.write(json.dumps(dict(row=n,bidx=b,ridx=r,instance=ins,dual=dr,primal=pr),sort_keys=True)+'\n')
                leaf_count+=1
            row=list(map(int,row));assert len(row)==15 and row[:5]==[n,k,b,r,os],(n,row,case)
            stage=row[5];assert 0<=stage<=4 and all(x>=0 for x in row[6:])
            assert row[7]<=row[6] and row[14]==row[13]==leaf_count and row[11]>=row[12]>=row[13]
            assert stage==4 or not any(row[10:])
            stages[stage]+=1;weighted[stage]+=os
            totals.update(dict(zip(names,row[6:])))
            n+=1;raw+=os
        assert not rf.read().strip(),'extra output'
    assert sum(stages.values())==n and sum(weighted.values())==raw
    assert sum(statuses.values())==totals['exported']
    summary=dict(type=a.type,lo=a.lo,hi=a.hi,cases=n,raw=raw,stages=dict(stages),weighted_stages=dict(weighted),totals=dict(totals),statuses=dict(statuses),cases_sha256=sha(a.cases),rows_sha256=sha(a.rows),leaves_sha256=sha(out/'leaves.jsonl'))
    (out/'summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n')
    print(json.dumps(summary,sort_keys=True))

if __name__=='__main__':main()
