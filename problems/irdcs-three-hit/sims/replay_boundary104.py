#!/usr/bin/env python3
"""Replay the exact finite part of the small-modulus necessity theorem.

No optimizer is imported. Static integer guides are checked by reconstructing
every literal row. A timeout, SAT, malformed output, or incomplete list fails.
The separately proved analytic tail starts at334; the prior Agent38 exact
exclusions108..144 are cited, not recomputed.
"""
from pathlib import Path
import argparse, json, os, re, subprocess, tempfile
import small_modulus_finite104 as finite

HERE=Path(__file__).resolve().parent
HARD=(152,161,170,179,188,197)
EXPECTED={152:24491,161:70256,170:36916,179:68059,188:61187,197:23096}

def unit_guide(n):
    groups=finite.literal_rows(n)
    capacity=sum(max(len(row) for row in rows) for d,rows in groups)
    return {'weights':[1]*((n+1)//2),'slack':capacity-n}

def replay(output=None,seconds=60):
    assert seconds>0
    dual_report=finite.replay(HERE/'small_modulus_finite_duals104.json')
    data=json.loads((HERE/'boundary104_deficits.json').read_text())
    assert set(data)=={str(n) for n in HARD}
    for n in range(1,108):
        data[str(n)]=unit_guide(n)
    cases=[]
    with tempfile.TemporaryDirectory(prefix='irdcs-boundary104-') as tmp:
        tmp=Path(tmp)
        guides=tmp/'guides.json';guides.write_text(json.dumps(data))
        binary=tmp/'search'
        subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-Wpedantic',
                        str(HERE/'boundary104_search.cpp'),'-o',str(binary)],check=True)
        for n in (*range(1,108),*HARD):
            cp=subprocess.run([str(binary),str(guides),str(n),str(seconds)],
                              text=True,capture_output=True,timeout=seconds+15)
            match=re.search(r'^verdict=UNSAT nodes=(\d+) maxdepth=(\d+) ',cp.stdout,re.M)
            assert cp.returncode==0 and match,(n,cp.returncode,cp.stdout,cp.stderr)
            nodes=int(match.group(1))
            if n in EXPECTED:
                assert nodes==EXPECTED[n],(n,nodes)
            cases.append({'n':n,'verdict':'UNSAT','nodes':nodes,
                          'maxdepth':int(match.group(2)),
                          'diagnostic':cp.stdout.strip()})
    early=[x for x in cases if x['n']<=107]
    assert len(early)==107
    assert sum(x['nodes'] for x in early)==84848
    assert dual_report['exact_excluded_count']==183
    assert set(finite.ORDERS)==(set(range(145,334))-set(HARD))|set(HARD)
    report={'scope':'No full4..9 exact cover with distinct d>1 and all9d>n',
            'small_lengths':[1,107],'small_search_nodes':84848,
            'reused_prior_exclusions':[108,144],
            'finite_dual_report':dual_report,'search_cases':cases,
            'analytic_tail_starts':334,'status':'PASS'}
    if output:
        output.parent.mkdir(parents=True,exist_ok=True)
        output.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({'status':'PASS','small_orders':107,'small_nodes':84848,
                      'dual_orders':183,'hard_orders':list(HARD),
                      'hard_nodes':sum(EXPECTED.values()),
                      'reused_prior_range':[108,144],'analytic_tail_from':334}))
    return report

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--seconds',type=int,default=60)
    p.add_argument('--output',type=Path,
        default=(Path(os.environ['SNIPER_REPLAY_OUT'])/'boundary104_replay.json'
                 if 'SNIPER_REPLAY_OUT' in os.environ else None))
    a=p.parse_args();replay(a.output,a.seconds)
