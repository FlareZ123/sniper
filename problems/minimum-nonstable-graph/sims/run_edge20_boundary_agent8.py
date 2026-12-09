import datetime
import hashlib
import json
import pathlib
import subprocess
import sys
import time

base = pathlib.Path(__file__).resolve().parent
order = int(sys.argv[1])
excess = int(sys.argv[2])
assert order + excess - 1 == 20
source = base / 'agent50_polystate_longpath.cpp'
data = source.read_bytes()
blob = hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
assert blob == 'e3aa77098853d175a4b45b0c4023c210e7d830a1'
stem = base / ('edge20_n%d_k%d' % (order, excess))
record = {
    'order':order, 'excess':excess, 'edges':20,
    'source_git_blob':blob,
    'source_sha256':hashlib.sha256(data).hexdigest(),
    'compiler':subprocess.check_output(['g++','--version'],text=True).splitlines()[0],
    'compile_command':'g++ -O3 -std=c++17 -ffp-contract=off -Iagent8_review/gmp_adapter agent8_review/agent50_polystate_longpath.cpp -lgmpxx -lgmp -o agent8_review/edge20_polystate',
    'backend':'GMP6.3.0 via include adapter; assertions enabled; no fast-math; contraction disabled',
    'adapter_git_blob':'dd7d26b5d73ff567d7e98fcba4434c0d4a249d61',
    'command':[str(base/'edge20_polystate'),str(order),str(excess)],
    'started_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
    'status':'running',
}
jsonpath = stem.with_suffix('.json')
jsonpath.write_text(json.dumps(record,indent=2)+'\n')
start = time.monotonic()
with stem.with_suffix('.stdout').open('w') as stdout, stem.with_suffix('.stderr').open('w') as stderr:
    proc = subprocess.Popen(record['command'],stdout=stdout,stderr=stderr,text=True)
    record['pid'] = proc.pid
    jsonpath.write_text(json.dumps(record,indent=2)+'\n')
    print('START',order,excess,'pid',proc.pid,flush=True)
    returncode = proc.wait()
record.update(status='complete', returncode=returncode, elapsed_seconds=time.monotonic()-start,
              finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat())
jsonpath.write_text(json.dumps(record,indent=2)+'\n')
print('COMPLETE',order,excess,'exit',returncode,'seconds',record['elapsed_seconds'],flush=True)
print(stem.with_suffix('.stdout').read_text(),end='',flush=True)
print('\n'.join(stem.with_suffix('.stderr').read_text().splitlines()[-8:]),flush=True)
raise SystemExit(returncode)
