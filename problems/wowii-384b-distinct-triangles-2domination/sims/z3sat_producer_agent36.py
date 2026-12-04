#!/usr/bin/env python3
"""Untrusted Z3 SAT proof producer, matching prior strict-cut-direct settings."""
import ctypes as ct,os,sys,time
from pathlib import Path
z=ct.CDLL('libz3.so.4');z.Z3_get_full_version.restype=ct.c_char_p
z.Z3_mk_config.restype=ct.c_void_p;z.Z3_mk_context.argtypes=[ct.c_void_p];z.Z3_mk_context.restype=ct.c_void_p
z.Z3_eval_smtlib2_string.argtypes=[ct.c_void_p,ct.c_char_p];z.Z3_eval_smtlib2_string.restype=ct.c_char_p
z.Z3_del_context.argtypes=[ct.c_void_p];z.Z3_del_config.argtypes=[ct.c_void_p]
cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
with open(sys.argv[1]) as f:
 for line in f:
  if line.startswith('p '):n=int(line.split()[2]);break
 cs=[tuple(map(int,line.split()[:-1])) for line in f if line.strip() and not line.startswith('c')]
path=str(Path(sys.argv[2]).resolve());timeout=int(sys.argv[3]) if len(sys.argv)>3 else 120000
opts=f'(set-option :timeout {timeout})(set-option :sat.drat.file "{path}")(set-option :sat.drat.binary false)'
opts+=''.join(f'(set-option :sat.{k} false)' for k in ('elim_vars','elim_vars_bdd','probing','probing_binary','asymm_branch','ate','scc','scc.tr','subsumption','dyn_sub_res','enable_pre_simplify'))
opts+='(set-option :sat.simplify.delay 1000000000)'
if os.getenv('NOMIN')=='1':opts+='(set-option :sat.minimize_lemmas false)(set-option :sat.backtrack.conflicts 4294967295)(set-option :sat.backtrack.scopes 4294967295)(set-option :sat.probing_cache false)'
if os.getenv('SEED'):opts+='(set-option :sat.random_seed '+os.environ['SEED']+')'
def lit(x):return 'v'+str(x) if x>0 else '(not v'+str(-x)+')'
text=opts+''.join(f'(declare-const v{i} Bool)' for i in range(1,n+1))
text+=''.join('(assert '+('false' if not c else lit(c[0]) if len(c)==1 else '(or '+' '.join(map(lit,c))+')')+')' for c in cs)
t=time.monotonic();res=z.Z3_eval_smtlib2_string(ctx,(text+'(check-sat-using sat)').encode()).decode().strip();print('SOLVER',z.Z3_get_full_version().decode(),res,'seconds',round(time.monotonic()-t,2),flush=True)
z.Z3_del_context(ctx)
