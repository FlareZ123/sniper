"""Reproduce the four exact signed all-length n=22,23 certificates."""
import os,subprocess,sys
exe=sys.argv[1]
for n,t,sign,a,b,caps,terminal,minimum,state in [
 (23,9,1,98,140,[1]*10+[2,11],(26,1241,23491,19,28276),15603,265785976),
 (23,10,-1,98,140,[1]*9+[2,12],(46,5,26648,21,29917),7700,441507116),
 (22,9,1,94,130,[1]*12+[10],(36,1354,23493,20,30822),6908,472630861),
 (22,10,-1,94,130,[1]*9+[2,11],(30,118,24571,20,30900),13478,441507116)]:
 p=subprocess.run([exe,str(t),'100',str(sign),str(a),str(b),*map(str,caps)],env=dict(os.environ,OMP_NUM_THREADS=os.environ.get('OMP_NUM_THREADS','4')),capture_output=True,check=True,text=True)
 rows=[tuple(map(int,l.split())) for l in p.stdout.splitlines()]
 assert f'state={state} ' in p.stderr,p.stderr
 assert [r[0] for r in rows]==list(range(1,terminal[0]+1))
 assert rows[-1]==terminal,rows[-1]
 assert min(r[2] for r in rows if r[0]>=21)==minimum>0
 assert terminal[1]>0
 print('PASS',n,t,terminal,'prefix minimum',minimum,flush=True)
