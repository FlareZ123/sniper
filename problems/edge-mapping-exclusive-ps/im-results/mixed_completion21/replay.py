#!/usr/bin/env python3
"""Regenerate exact mixed projections and independently check stored RUP cores.

Standard-library-only by default. --lean additionally runs the same cores
through the pinned upstream Std LRAT checker; it never invokes a SAT solver.
Every selected core is a literal subset of the regenerated full formula.
"""
import argparse,gzip,hashlib,json,os,pathlib,re,shutil,subprocess,sys,time,zlib
from generate import load_sources,build,digest,sha
from check_rup import check

HERE=pathlib.Path(__file__).resolve().parent

def checked_gzip(path,compressed_pin,decoded_pin):
 raw=path.read_bytes()
 if sha(raw)!=compressed_pin:raise ValueError('compressed hash mismatch: '+path.name)
 data=gzip.decompress(raw)
 if sha(data)!=decoded_pin:raise ValueError('decoded hash mismatch: '+path.name)
 return data

def inflate_proof(record,destination):
 """Stream one gzip member from its original file or ordered transport parts."""
 ident=record['id'];parts=record.get('lrat_gzip_parts')
 if parts is None:
  parts=[{'filename':ident+'.lrat.gz','sha256':record['lrat_gzip_sha256']}]
 else:
  if not isinstance(parts,list) or not parts:raise ValueError('empty proof parts')
  for i,part in enumerate(parts):
   if part['filename']!=f'{ident}.lrat.gz.part{i:03d}':raise ValueError('unordered proof parts')
   if type(part.get('bytes')) is not int or not 1<=part['bytes']<=1048576:raise ValueError('bad proof part size')
 compressed,decoded=hashlib.sha256(),hashlib.sha256()
 inflater=zlib.decompressobj(31);total=0
 with open(destination,'wb') as out:
  for part in parts:
   part_hash=hashlib.sha256();size=0
   with open(HERE/part['filename'],'rb') as f:
    while True:
     block=f.read(65536)
     if not block:break
     size+=len(block);total+=len(block);part_hash.update(block);compressed.update(block)
     data=inflater.decompress(block)
     if inflater.unused_data:raise ValueError('trailing gzip data')
     out.write(data);decoded.update(data)
   if part_hash.hexdigest()!=part['sha256'] or ('bytes' in part and size!=part['bytes']):raise ValueError('proof part mismatch')
  data=inflater.flush();out.write(data);decoded.update(data)
 if not inflater.eof or inflater.unused_data or inflater.unconsumed_tail:raise ValueError('incomplete gzip proof')
 if compressed.hexdigest()!=record['lrat_gzip_sha256']:raise ValueError('concatenated compressed proof hash mismatch')
 if 'lrat_gzip_bytes' in record and total!=record['lrat_gzip_bytes']:raise ValueError('concatenated proof size mismatch')
 if decoded.hexdigest()!=record['lrat_sha256']:raise ValueError('decoded proof hash mismatch')

def compile_checker(sources,out):
 lean,leanc=shutil.which('lean'),shutil.which('leanc')
 if not lean or not leanc:raise RuntimeError('Lean and leanc must be on PATH for --lean')
 version=subprocess.check_output([lean,'--version'],text=True).strip()
 if '4.36.0-rc2' not in version:raise RuntimeError('Require Lean 4.36.0-rc2; got '+version)
 source=out/'Check127.lean';source.write_bytes((sources/'Check127.lean').read_bytes())
 cpp=out/'Check127.c';binary=out/'Check127'
 for cmd in ([lean,'--error=hasSorry','-DwarningAsError=true','-c',str(cpp),str(source)],
             [leanc,'-O3','-o',str(binary),str(cpp)]):
  run=subprocess.run(cmd,cwd=out,capture_output=True,text=True,timeout=300)
  with open(out/'compile.log','a') as f:f.write(run.stdout+run.stderr)
  if run.returncode:raise RuntimeError('checker compilation failed; see compile.log')
 return binary,version

def run_one(record,modules,out,checker=None):
 t=time.monotonic();ident=record['id'];case=out/ident;case.mkdir()
 cnf,d=build(modules,record['mask'],record['q'],record['ordinary'])
 if (cnf.n,len(cnf.cl),digest(cnf))!=(record['full_variables'],record['full_clauses'],record['full_cnf_sha256']):
  raise ValueError('regenerated full CNF differs: '+ident)
 raw=checked_gzip(HERE/(ident+'.indices.json.gz'),record['indices_gzip_sha256'],record['indices_sha256'])
 indices=json.loads(raw)
 if not isinstance(indices,list) or any(type(i) is not int for i in indices) or indices!=sorted(set(indices)) or not indices or indices[0]<1 or indices[-1]>len(cnf.cl):
  raise ValueError('invalid original-clause indices')
 core=f'p cnf {cnf.n} {len(indices)}\n'.encode()+b''.join((' '.join(map(str,cnf.cl[i-1]))+' 0\n').encode() for i in indices)
 if len(indices)!=record['core_clauses'] or sha(core)!=record['core_cnf_sha256']:raise ValueError('core reconstruction mismatch')
 corepath=case/'core.cnf';corepath.write_bytes(core)
 proofpath=case/'proof.lrat';inflate_proof(record,proofpath)
 evidence=check(corepath,proofpath)
 if evidence!=record['check']:raise ValueError('independent RUP check statistics differ')
 result={'id':ident,'mask':record['mask'],'q':record['q'],'N':d['N'],'full_cnf_sha256':record['full_cnf_sha256'],'core_cnf_sha256':record['core_cnf_sha256'],'lrat_sha256':record['lrat_sha256'],'python_rup':evidence}
 if checker is not None:
  run=subprocess.run([str(checker),str(corepath),str(proofpath)],capture_output=True,text=True,timeout=300)
  (case/'lean.log').write_text(run.stdout+run.stderr)
  if run.returncode or 'LRAT=true' not in run.stdout:raise RuntimeError('Lean LRAT rejection: '+ident)
  result['lean_lrat']={'exit_code':run.returncode,'output':run.stdout.strip()}
 result['seconds']=round(time.monotonic()-t,3)
 (case/'result.json').write_text(json.dumps(result,indent=2,sort_keys=True)+'\n')
 # The immutable compressed certificates and all hashes are retained. The
 # regenerated intermediates need not occupy checkout or CI artifact space.
 corepath.unlink();proofpath.unlink()
 print(json.dumps(result,sort_keys=True),flush=True)
 return result

def main():
 p=argparse.ArgumentParser();p.add_argument('--source-dir',type=pathlib.Path,default=HERE.parent)
 p.add_argument('--out',type=pathlib.Path);p.add_argument('--cases');p.add_argument('--lean',action='store_true');a=p.parse_args()
 out=a.out or (pathlib.Path(os.environ['SNIPER_REPLAY_OUT'])/'mixed21' if 'SNIPER_REPLAY_OUT' in os.environ else pathlib.Path('mixed21-replay'))
 out=out.resolve();out.mkdir(parents=True,exist_ok=False)
 ids=a.cases.split(',') if a.cases else [x.stem for x in sorted(HERE.glob('mixed*.json'))]
 if not ids or len(ids)!=len(set(ids)) or any(not re.fullmatch(r'mixed(17|20|48|49)-(even|odd)',x) for x in ids):raise ValueError('invalid case selection')
 sources=out/'sources';modules=load_sources(a.source_dir,sources)
 binary,version=compile_checker(sources,out) if a.lean else (None,None)
 report={'schema':1,'lean_version':version,'cases':[],'status':'running'}
 dest=out/'manifest.json'
 dest.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
 try:
  for ident in ids:
   record=json.loads((HERE/(ident+'.json')).read_text())
   if record['id']!=ident:raise ValueError('case identity mismatch')
   report['cases'].append(run_one(record,modules,out,binary))
   dest.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
  report['status']='passed'
 except Exception as exc:
  report['status']='failed';report['error']=repr(exc);raise
 finally:dest.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
 print('ALL SELECTED MIXED K=4 CERTIFICATES PASS',flush=True)

if __name__=='__main__':main()
