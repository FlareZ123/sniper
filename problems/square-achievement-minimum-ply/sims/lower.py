#!/usr/bin/env python3
"""Exact QF_LIA coverage for the all-size 11-ply defense.
Compile lower.cpp first. Run: python3 lower.py --jobs 4
Requires a C++20 compiler and the Z3 shared library (tested 4.13.3).
Only final UNSAT in every domain is success; search failure/UNKNOWN is fatal.
"""
import argparse
import concurrent.futures
import ctypes as C
import ctypes.util
import json
from pathlib import Path
import re
import subprocess
import time

z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
P=C.c_void_p; S=C.c_char_p; I=C.c_int

def api(name,restype,*argtypes):
    f=getattr(z,name); f.restype=restype; f.argtypes=list(argtypes); return f

mk_config=api('Z3_mk_config',P)
set_config=api('Z3_set_param_value',None,P,S,S)
mk_context=api('Z3_mk_context',P,P)
del_config=api('Z3_del_config',None,P)
del_context=api('Z3_del_context',None,P)
mk_solver=api('Z3_mk_solver',P,P)
solver_inc_ref=api('Z3_solver_inc_ref',None,P,P)
solver_dec_ref=api('Z3_solver_dec_ref',None,P,P)
solver_from_string=api('Z3_solver_from_string',None,P,P,S)
check=api('Z3_solver_check',I,P,P)
get_model=api('Z3_solver_get_model',P,P,P)
model_to_string=api('Z3_model_to_string',S,P,P)
reason=api('Z3_solver_get_reason_unknown',S,P,P)
solver_push=api('Z3_solver_push',None,P,P)
solver_pop=api('Z3_solver_pop',None,P,P,C.c_uint)
names=['n','a','b','d','u','v','e']
DECL=''.join(f'(declare-const {x} Int)\n' for x in names)

def ne(p,q):
    return f'(not (and (= {p[0]} {q[0]}) (= {p[1]} {q[1]})))'
def inb(p):
    return f'(and (<= 0 {p[0]}) (< {p[0]} n) (<= 0 {p[1]}) (< {p[1]} n))'
def plus(x,s):
    return f'({"+" if s==1 else "-"} {x} d)'
def smtint(v):
    return str(v) if v>=0 else f'(- {-v})'

def domain(spec):
    x1=('a','b'); o1=('(+ a 1)','(+ b 1)')
    cs=['(>= n 21)','(<= 0 a)','(<= a b)','(< (* 2 b) n)','(= e 0)']
    if spec[0]=='generic':
        mode=spec[1]
        x2=('d','u') if mode==0 else (('(+ a d)','b') if mode==1 else ('a','(+ b d)'))
        ps=[x1,x2,o1];cs.append('(= v 0)')
        if mode==0:
            cs += ['(not (= d a))','(not (= u b))','(not (= (- d a) (- u b)))','(not (= (- d a) (- b u)))']
        else:
            cs += ['(not (= d 0))','(= u 0)']
    else:
        _,sx,sy,line=spec
        x2=(plus('a',sx),plus('b',sy))
        o2=('a',x2[1]) if (sx,sy)!=(1,-1) else (x2[0],'b')
        ps=[x1,x2,o1,o2,('u','v')];cs.append('(>= d 1)')
        cs.append({1:'(= u a)',2:'(= v b)',3:f'(= u {x2[0]})',4:f'(= v {x2[1]})',5:f'(= v (+ b (* {smtint(sx*sy)} (- u a))))'}[line])
    cs += [inb(p) for p in ps]
    cs += [ne(p,q) for i,p in enumerate(ps) for q in ps[i+1:]]
    return '(and '+' '.join(cs)+')'

class Solver:
    def __init__(self,timeout):
        cfg=mk_config();set_config(cfg,b'timeout',str(timeout).encode())
        self.ctx=mk_context(cfg);del_config(cfg);self.s=mk_solver(self.ctx)
        solver_inc_ref(self.ctx,self.s);solver_from_string(self.ctx,self.s,DECL.encode())
    def close(self):
        solver_dec_ref(self.ctx,self.s);del_context(self.ctx)
    def add(self,expr):
        solver_from_string(self.ctx,self.s,('(assert '+expr+')\n').encode())
    def model(self):
        r=check(self.ctx,self.s)
        if r==0:raise RuntimeError('Z3 UNKNOWN: '+reason(self.ctx,self.s).decode())
        if r==-1:return None
        assert r==1
        s=model_to_string(self.ctx,get_model(self.ctx,self.s)).decode()
        d={k:int(re.sub(r'[()\s]','',v)) for k,v in re.findall(r'\b(\w+)\s*->\s*(\(-\s*\d+\)|-?\d+)',s)}
        if any(k not in d for k in names):raise RuntimeError(s)
        return [d[k] for k in names]

SPECS=[('generic',m) for m in range(3)]+[('diagonal',sx,sy,line) for sx in (1,-1) for sy in (1,-1) for line in range(1,6)]

def run_one(spec,binary,trace_dir,timeout,limit,replay):
    tag='_'.join(map(str,spec));path=Path(trace_dir)/(tag+'.jsonl')
    command=[binary,'generic',str(spec[1])] if spec[0]=='generic' else [binary,'diagonal',str(spec[1]),str(spec[2]),'0',str(spec[3])]
    solver=Solver(timeout);solver.add(domain(spec));t=time.monotonic();i=0;maxn=0;total=0
    proc=subprocess.Popen(command,stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    try:
        with path.open('r' if replay else 'w') as f:
            while i<limit:
                if replay:
                    line=f.readline()
                    if not line:
                        if solver.model() is not None:raise RuntimeError('incomplete replay')
                        break
                    model=json.loads(line)
                else:
                    model=solver.model()
                    if model is None:break
                proc.stdin.write(' '.join(map(str,model))+'\n');proc.stdin.flush()
                header=proc.stdout.readline().strip()
                if not header.startswith('OK '):raise RuntimeError(f'{tag}: failed sample {model}: {header}')
                g=proc.stdout.readline().strip()
                assert len(g)==int(header.split()[2])
                # Validate the exact sample belongs to the domain and guard,
                # and was not already covered. The symbolic prover establishes
                # validity of the entire region, not merely this sample.
                solver_push(solver.ctx,solver.s)
                solver.add('(and '+g+' '+' '.join(f'(= {k} {smtint(v)})' for k,v in zip(names,model))+')')
                assert solver.model()==model,(tag,model)
                solver_pop(solver.ctx,solver.s,1)
                if not replay:f.write(json.dumps(model,separators=(',',':'))+'\n');f.flush()
                solver.add('(not '+g+')');i+=1;maxn=max(maxn,model[0]);total+=len(g)
                if i%100==0:print(f'{tag}: {i} regions, {time.monotonic()-t:.1f}s',flush=True)
            else:raise RuntimeError(f'{tag}: region limit reached')
        print(f'{tag}: UNSAT, {i} regions, max sample n={maxn}, {total} guard bytes, {time.monotonic()-t:.1f}s',flush=True)
        return [tag,i,maxn,total]
    finally:
        proc.stdin.close();proc.wait();solver.close()

def main():
    p=argparse.ArgumentParser();p.add_argument('--binary',type=Path,default=Path(__file__).with_name('lower'));p.add_argument('--trace-dir',type=Path,default=Path('lower-traces'));p.add_argument('--timeout',type=int,default=120000);p.add_argument('--limit',type=int,default=100000);p.add_argument('--jobs',type=int,default=1);p.add_argument('--domain',choices=['_'.join(map(str,s)) for s in SPECS]);p.add_argument('--replay',action='store_true');a=p.parse_args()
    a.trace_dir.mkdir(parents=True,exist_ok=True)
    specs=[s for s in SPECS if a.domain is None or '_'.join(map(str,s))==a.domain]
    with concurrent.futures.ProcessPoolExecutor(max_workers=a.jobs) as ex:
        futures=[ex.submit(run_one,s,str(a.binary.resolve()),str(a.trace_dir),a.timeout,a.limit,a.replay) for s in specs]
        rows=[f.result() for f in futures]
    print(json.dumps(rows,indent=2));print(f'PASS: {len(rows)} exact UNSAT domains')
if __name__=='__main__':main()
