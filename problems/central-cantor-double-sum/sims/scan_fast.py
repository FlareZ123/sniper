#!/usr/bin/env python3
import json,subprocess,sys,concurrent.futures,os
from cubic_pisot import parameters
P=json.load(open(sys.argv[1])) if len(sys.argv)>1 and sys.argv[1]!='all' else list(parameters())
cap=sys.argv[2] if len(sys.argv)>2 else '1000000'
workers=int(sys.argv[3]) if len(sys.argv)>3 else 3
limit=float(sys.argv[4]) if len(sys.argv)>4 else 180

def run(p):
 try:
  x=subprocess.run(['./net_fast',*map(str,p),cap],capture_output=True,text=True,timeout=limit)
  if x.returncode:return {'p':p,'status':'error','why':str(x.returncode)+' '+x.stderr[:300]}
  return json.loads(x.stdout)
 except subprocess.TimeoutExpired:return {'p':p,'status':'timeout'}
 except Exception as e:return {'p':p,'status':'error','why':repr(e)}
with concurrent.futures.ThreadPoolExecutor(workers) as e:
 for f in concurrent.futures.as_completed([e.submit(run,p) for p in P]):print(json.dumps(f.result()),flush=True)
