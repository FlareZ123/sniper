import subprocess, struct, random, tempfile, pathlib, os
random.seed(20)
with tempfile.TemporaryDirectory() as td:
 for trial in range(120):
  f,g,h=sorted(random.sample(range(1,63),3));N=2**random.randint(7,11)
  path=pathlib.Path(td)/'p.bin';path.unlink(missing_ok=True)
  r=subprocess.run(['./fast3',str(f),str(g),str(h),str(N.bit_length()-1),str(path),'6','8'],capture_output=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
  if r.returncode:raise RuntimeError(r.stderr.decode())
  raw=path.read_bytes(); magic,n,f1,g1,h1=struct.unpack('<5Q',raw[:40]);a=int.from_bytes(raw[40:],'little');S=set();P=set();T=set()
  for x in range(1,n):
   take=x in (f,g,h) or x>h and x not in T
   assert take==bool(a>>x&1),(trial,f,g,h,x,r.stderr.decode())
   if take:T.update(x+p for p in P if x+p<n);P.update(x+s for s in S if x+s<n);S.add(x)
 print('PASS 120 seeded random independent naive restricted-sum cases')
