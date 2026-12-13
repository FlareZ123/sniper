#!/usr/bin/env python3
"""Expand literal edge certificates, verify the graph data, and kernel-check each witness."""
import argparse, concurrent.futures, os, pathlib, shutil, subprocess, tempfile

ALPHABET='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
BASE=pathlib.Path(__file__).resolve().parent

def read_witnesses():
    seen=set()
    for line in (BASE/'edges.txt').read_text().splitlines():
        a,b,c,d,code=line.split();k,H,O,h=map(int,(a,b,c,d))
        assert k>=3 and k not in seen and len(code)==16*k and H!=O
        seen.add(k)
        es=[64*ALPHABET.index(code[i])+ALPHABET.index(code[i+1]) for i in range(0,len(code),2)]
        assert h+sum(es[::8])==H
        rows=[]
        for i in range(k):
            e=es[8*i:8*(i+1)]
            v=[(O if j%2==0 else H)-e[j]-(e[j+1] if j<7 else 0) for j in range(8)]
            rows.append(e+v)
        assert sorted([h]+[x for r in rows for x in r])==list(range(1,16*k+2))
        assert all(r[j]+r[j+8]+(r[j+1] if j<7 else 0)==(O if j%2==0 else H) for r in rows for j in range(8))
        yield k,H,O,h,rows

def main():
    p=argparse.ArgumentParser();p.add_argument('--lean',default=os.environ.get('LEAN','lean'));p.add_argument('--jobs',type=int,default=1);p.add_argument('--data-only',action='store_true');args=p.parse_args()
    rows=list(read_witnesses());assert [r[0] for r in rows]==list(range(3,55));print('literal PASS:',[r[0] for r in rows], 'legs:',sum(r[0] for r in rows),flush=True)
    if args.data_only:return
    with tempfile.TemporaryDirectory() as t:
        t=pathlib.Path(t)
        for name in ('Core.lean','Bound.lean','Aggregate.lean'):shutil.copyfile(BASE/name,t/name)
        env=dict(os.environ,LEAN_PATH=str(t)+(':'+os.environ['LEAN_PATH'] if os.environ.get('LEAN_PATH') else ''))
        subprocess.run([args.lean,'-DwarningAsError=true','-o','Core.olean','Core.lean'],cwd=t,env=env,check=True)
        subprocess.run([args.lean,'-DwarningAsError=true','-o','Bound.olean','Bound.lean'],cwd=t,env=env,check=True)
        def one(case):
            k,H,O,h,rs=case;dat='['+','.join('['+','.join(map(str,r))+']' for r in rs)+']'
            s=f'''import Core
namespace SpiderEight68
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def rows{k} : List (List Nat) := {dat}
theorem witness{k} : LiteralTwo {k} {H} {O} {h} rows{k} :=
  check_sound (by decide : Check {k} {H} {O} {h} rows{k})
#print axioms witness{k}
end SpiderEight68
'''
            f=t/f'W{k}.lean';f.write_text(s)
            result=subprocess.run([args.lean,'-DwarningAsError=true','-o',f'W{k}.olean',f.name],cwd=t,env=env,check=True,capture_output=True,text=True)
            assert 'sorryAx' not in result.stdout and f'witness{k}' in result.stdout
            return result.stdout.strip()
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
            for s in ex.map(one,rows):print(s,flush=True)
        subprocess.run([args.lean,'-DwarningAsError=true','Aggregate.lean'],cwd=t,env=env,check=True)
if __name__=='__main__':main()
