"""Deterministic sparse lower-table certificate and kernel-only Lean replay.

Usage: python cactus_kernel_agent67.py --out /tmp/cactus67-build --jobs 2
Use --generate-only to emit untrusted Lean input without compiling.
Requires Python 3 and Lean 4.36.0-rc2 with Std. No pickle input, no native_decide.
The output directory must be new or empty; generated data and logs are not
committed. Discovery is not trusted by the final theorem.
"""
import argparse
import concurrent.futures
import os
import shutil
import subprocess
import sys
import time
from collections import defaultdict, deque
from pathlib import Path
from cactus_closure_agent2 import Model, bits, product

if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(0)

def sparsify(m, roots, blocks, T, W, cert):
    N=m.N; L=3*N
    states=[F for h,s,F in roots+blocks]+T+W
    nR,nB,nT,nW=len(roots),len(blocks),len(T),len(W)
    r=lambda i:i;b=lambda i:nR+i;t=lambda i:nR+nB+i;w=lambda i:nR+nB+nT+i
    rev=defaultdict(list)
    for i in range(nR):
     h,s,F=roots[i]
     rev[b(cert['bridge'][i])].append(('bridge',i,h))
     rev[t(cert['trans'][i])].append(('trans',i,h))
     for j in range(nB):rev[r(cert['sum'][i][j])].append(('sum',i,b(j)))
    for i in range(nT):
     for j in range(nT):rev[w(cert['pair'][i][j])].append(('mul',t(i),t(j)))
    for i in range(nW):
     rev[b(cert['close'][i])].append(('close',w(i)))
     for j in range(nT):rev[w(cert['extend'][i][j])].append(('mul',w(i),t(j)))
    # Full and selected transposes for transition right operands.
    def transpose(A):
     out=[0]*L
     for i,row in enumerate(A):
      for j in bits(row):out[j]|=1<<i
     return out
    trans={t(i):transpose(A) for i,A in enumerate(T)}
    sel=[ [0]*len(F) for F in states]
    st={k:[0]*L for k in trans}; queue=deque(); counts=[0]*len(states)
    def add(k,i,j):
     assert states[k][i]>>j&1,(k,i,j)
     if sel[k][i]>>j&1:return
     sel[k][i]|=1<<j;counts[k]+=1;queue.append((k,i,j))
     if k in st:st[k][j]|=1<<i

    def first(x):return (x&-x).bit_length()-1

    def complete_bit(h,q,ports):return first(m.need[h,ports][q])
    for i,(h,s,F) in enumerate(roots):
     if s==2:
      q=cert['accept'][i]; add(i,q,complete_bit(h,q,()))
    steps=0
    while queue:
     k,i,j=queue.popleft();steps+=1
     if steps%100000==0:print('step',steps,'pending',len(queue),'selected',sum(counts),flush=True)
     if k==cert['leaf']:assert m.r0[i]>>j&1
     for op in rev[k]:
      ty=op[0]
      if ty=='mul':
       _,a,bid=op
       poss=states[a][i]&trans[bid][j]; assert poss
       sa,sb=sel[a][i],st[bid][j]
       mid=first(poss&sa&sb or poss&(sa|sb) or poss)
       add(a,i,mid);add(bid,mid,j)
      elif ty=='sum':
       _,a,bid=op; p=m.targets[i]; marker=p.marker; v=m.ps[marker][j]; options=[]
       for x in bits(states[a][i]):
        yy=m.idx[marker].get(m.pminus(marker,v,m.ps[marker][x]));
        if yy is not None and states[bid][i]>>yy&1:
         options.append(((sel[a][i]>>x&1)+(sel[bid][i]>>yy&1),x,yy))
       assert options;_,x,y=max(options);add(a,i,x);add(bid,i,y)
      elif ty=='bridge':
       _,a,h=op; opts=[]
       for x in range(3):
        if not(m.port[(x,)][i]>>j&1):continue
        for q in bits(m.adj[i]&m.feasible(h,states[a],(x,))):
         y=complete_bit(h,q,(x,));opts.append((sel[a][q]>>y&1,q,y))
       assert opts;_,q,y=max(opts);add(a,q,y)
      elif ty=='trans':
       _,a,h=op; x,p=divmod(i,N); y,q=divmod(j,N)
       assert m.adj[p]>>q&1; u=complete_bit(h,q,(x,y));add(a,q,u)
      elif ty=='close':
       _,a=op;opts=[]
       for x,y in product(range(3),repeat=2):
        if not(m.port[x,y][i]>>j&1):continue
        poss=states[a][x*N+i]&(m.adj[i]<<(y*N))
        if poss:
         b1=first(poss&sel[a][x*N+i] or poss);opts.append((sel[a][x*N+i]>>b1&1,x*N+i,b1))
       assert opts;_,u,v=max(opts);add(a,u,v)
    print('Done',steps,sum(counts[:nR+nB]),sum(counts[nR+nB:]),'R',sum(counts[:nR]),'B',sum(counts[nR:nR+nB]),'T',sum(counts[nR+nB:nR+nB+nT]),'W',sum(counts[nR+nB+nT:]),flush=True)
    # Independent complete closure check for the unchanged choice indices.
    for i,(h,s,_) in enumerate(roots):
     F=tuple(sel[i]);assert s!=2 or m.feasible(h,F,())
     assert m.sub(sel[b(cert['bridge'][i])],m.bridge(h,F));assert m.sub(sel[t(cert['trans'][i])],m.trans(h,F))
     for j in range(nB):assert m.sub(sel[r(cert['sum'][i][j])],m.combine(F,tuple(sel[b(j)])))
    for a,choices in [(t,cert['pair']),(w,cert['extend'])]:
     for i,row in enumerate(choices):
      for j,k in enumerate(row):assert m.sub(sel[w(k)],m.mul(tuple(sel[a(i)]),tuple(sel[t(j)])))
    for i in range(nW):assert m.sub(sel[b(cert['close'][i])],m.close(tuple(sel[w(i)])))
    assert m.sub(sel[cert['leaf']],m.r0)
    print('all sparse closure obligations passed',flush=True)
    return sel

def generate(m, roots, blocks, T, W, cert, sel):
    N=m.N; assert N==182
    nR,nB,nT,nW=len(roots),len(blocks),len(T),len(W)
    assert (nR,nB,nT,nW)==(31,4,17,221)
    M=sorted({x for A in sel for x in A}); index={v:i for i,v in enumerate(M)}
    assert len(M)<=2**14 and M[0]==0
    print('dictionary size',len(M),'max support',max(x.bit_count() for x in M),flush=True)
    assert max(x.bit_count() for x in M)<64

    def pack(vals,w):
        n=0
        for i,x in enumerate(vals):
            assert 0<=x<2**w,(i,x,w)
            n|=x<<(w*i)
        return n

    def packed_rows(A):return pack([index[x] for x in A],14)

    def balanced(arr,var='i',off=0):
        if len(arr)==1:return str(arr[0])
        mid=len(arr)//2; cut=off+mid
        return f'(if {var} < {cut} then {balanced(arr[:mid],var,off)} else {balanced(arr[mid:],var,cut)})'

    def tabledef(name,ty,vals,guard=None):
        guard=guard or str(vals[0]); n=len(vals)
        return f'def {name} (i : Nat) : {ty} :=\n  if i < {n} then {balanced(vals)} else {guard}\n'

    def chunkdef(name,vals,w,c=16):
        chunks=[pack(vals[i:i+c],w) for i in range(0,len(vals),c)]
        # Chunk selection is logarithmic depth; avoid massive arrays in the kernel.
        return tabledef(name+'Chunks','Nat',chunks,'0')+f'def {name} (i : Nat) : Nat := slot ({name}Chunks (i/{c})) {w} (i%{c})\n'

    def vec(v):return '⟨'+','.join(map(str,v))+'⟩'

    opts='set_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option exponentiation.threshold 10000000\n'
    header='import CactusKernel67\nnamespace CactusData67\nopen CactusClosure2 CactusKernel67\n'+opts
    out=[header]
    markers=['some .red','some .green','some .blue']
    out.append(tabledef('targets','Target',[f'⟨{markers[p.marker] if p.marker>=0 else "none"},{vec(p.q)},{p.degree}⟩' for p in m.targets]))
    out.append(tabledef('exactProj','Vec',[vec(v) for v in m.ps[-1]],'⟨0,0,0⟩'))
    out.append(tabledef('highProj','Vec',[vec(v) for v in m.ps[0]],'⟨0,0,0⟩'))
    out.append('def projections (i j : Nat) : Vec := if i<20 then exactProj j else highProj j\n')
    out.append(chunkdef('masks',M,546))
    supports=[len(list(bits(x))) + 64*pack(list(bits(x)),10) for x in M]
    w=max(x.bit_length() for x in supports)
    out.append(chunkdef('supportCode',supports,w))
    out.append('def support (i : Nat) : List Nat :=\n  let c := supportCode i\n  (List.range (c%64)).map (fun j => slot (c/64) 10 j)\n')
    out.append(chunkdef('compat',m.adj,182))
    rev=[sum(1<<j for j,x in enumerate(m.adj) if x>>i&1) for i in range(N)]
    assert list(m.adj)==rev
    out.append('def env : Env := ⟨targets,projections,masks,support,compat,compat⟩\n')
    ports=[w for n in range(3) for w in product(range(3),repeat=n)]
    assert len(ports)==13
    R=[]
    for i,(h,s,_) in enumerate(roots):
        f=tuple(sel[i]); masks=[m.feasible(h,f,ports_) for ports_ in ports]
        R.append(f'⟨{h},{s},{packed_rows(f)},{pack(masks,182)}⟩')
    B=[f'⟨{h},{s},{packed_rows(sel[nR+i])}⟩' for i,(h,s,_) in enumerate(blocks)]
    out.append(tabledef('rs','RootState',R))
    out.append(tabledef('bs','BlockState',B))
    out.append(tabledef('ts','Nat',[packed_rows(A) for A in sel[nR+nB:nR+nB+nT]],'0'))
    out.append(tabledef('ws','Nat',[packed_rows(A) for A in sel[nR+nB+nT:]],'0'))
    for name,key in [('bridgeChoice','bridge'),('transChoice','trans'),('closeChoice','close')]:
        out.append(f'def {name} (i : Nat) : Nat := slot {pack(cert[key],8)} 8 i\n')
    for name,key,c in [('sumChoice','sum',4),('pairChoice','pair',17),('extendChoice','extend',17)]:
        out.append(f'def {name} (i j : Nat) : Nat := slot {pack([v for row in cert[key] for v in row],8)} 8 (i*{c}+j)\n')
    out.append(f'def catalog : Catalog := ⟨env,rs,bs,ts,ws,{cert["leaf"]},bridgeChoice,sumChoice,transChoice,pairChoice,extendChoice,closeChoice⟩\n')
    out.append('end CactusData67\n')
    Path('CactusData67.lean').write_text(''.join(out))
    print('data bytes',Path('CactusData67.lean').stat().st_size,flush=True)


    # Unique adjacency neighbourhood for each colour-slice row mask.
    MASK=(1<<182)-1
    nb={0:0}
    def neighborhood(v):
        if v not in nb:
            a=0
            for i in bits(v):a|=m.adj[i]
            nb[v]=a
        return nb[v]
    hoods=[[neighborhood((a>>(182*x))&MASK) for x in range(3)] for a in M]
    assert len(hoods)==len(M)
    H=sorted(set(x for row in hoods for x in row));hd={v:i for i,v in enumerate(H)}
    print('hood distinct',len(H),flush=True)
    assert H[0]==0
    hw=max(1,(len(H)-1).bit_length())

    def chunkhex(name,vals,w,c=16):
        chunks=[hex(pack(vals[i:i+c],w)) for i in range(0,len(vals),c)]
        return tabledef(name+'Chunks','Nat',chunks,'0')+f'def {name} (i : Nat) : Nat := slot ({name}Chunks (i/{c})) {w} (i%{c})\n'

    phead='import CactusPacked67\nimport CactusData67\nnamespace CactusPackedData67\nopen CactusClosure2 CactusKernel67 CactusPacked67 CactusData67\n'+opts
    Path('CactusHoodData67.lean').write_text(phead+chunkhex('hoodMasks',H,182)+chunkhex('hoodIndex',[hd[v] for row in hoods for v in row],hw,128)+'def hood (i x : Nat) : Nat := hoodMasks (hoodIndex (3*i+x))\ndef penv : PEnv := ⟨env,hood⟩\nend CactusPackedData67\n')
    # Full 99,372-bit planes. Each definition is a literal, not a trusted result.
    # Write small modules to keep parser/elaborator memory bounded.
    relStates=sel[nR+nB:]
    planeImports=[]; planeNames=[]
    for start in range(0,len(relStates),8):
        mod=f'CactusPlanes67_{start}'; lines=[phead]
        for i,A in enumerate(relStates[start:start+8],start):
            P=[];Nn=[]
            for x in range(3):
                v=[(a>>(182*x))&MASK for a in A]
                P.append(hex(pack(v,182)));Nn.append(hex(pack([neighborhood(a) for a in v],182)))
            nm=f'planes{i}';planeNames.append(nm)
            lines.append(f'def {nm} : Planes := ⟨fun i => {balanced(P)}, fun i => {balanced(Nn)}⟩\n')
        lines.append('end CactusPackedData67\n');Path(mod+'.lean').write_text(''.join(lines));planeImports.append(mod)
    # Common factorized transition contains the sparse transition in every source.
    fs=[[MASK]*9 for j in range(nT)]
    for i,j in enumerate(cert['trans']):
        h,s,_=roots[i];F=tuple(sel[i])
        for k in range(9):fs[j][k]&=m.feasible(h,F,ports[k+4])
    facImports=[];facNames=[]
    for start in range(0,len(fs),4):
        mod=f'CactusFactors67_{start}';lines=[phead]
        for i,arr in enumerate(fs[start:start+4],start):
            A=list(map(hex,arr)); B=[hex(pack([v]*546,182)) for v in arr]
            nm=f'factor{i}';facNames.append(nm)
            lines.append(f'def {nm} : Factor := ⟨fun i => {balanced(A)},fun i => {balanced(B)}⟩\n')
        lines.append('end CactusPackedData67\n');Path(mod+'.lean').write_text(''.join(lines));facImports.append(mod)
    Path('CactusPackedData67.lean').write_text('\n'.join('import '+x for x in ['CactusHoodData67']+planeImports+facImports)+'\nnamespace CactusPackedData67\nopen CactusClosure2 CactusKernel67 CactusPacked67 CactusData67\n'+opts+tabledef('tp','Planes',planeNames[:nT])+tabledef('wp','Planes',planeNames[nT:])+tabledef('factors','Factor',facNames)+'def fastCatalog : FastCatalog := ⟨catalog,penv,rfl,tp,wp,factors⟩\nend CactusPackedData67\n')
    Path('data-modules.txt').write_text('\n'.join(['CactusHoodData67']+planeImports+facImports)+'\n')
    print('packed data files',len(planeImports)+len(facImports)+2,'total bytes',sum(Path(x+'.lean').stat().st_size for x in planeImports+facImports+['CactusHoodData67']),flush=True)

    # Proof checks. Some groups are sharded at single source; cheap packed
    # composition can use batches of several source indices.
    checks=[('Good',182,'fun i => checkGoodRow catalog.D i',4),('Root',31,'rootCheck catalog',1),('Bridge',31,'bridgeCheck catalog',1),('Sum',31,'fun i => allN 4 (sumCheck catalog i)',1),('Close',221,'closeCheck catalog',1),('Hood',2**14,'hoodCheck penv',64),('Factor',17,'fun i => factorCheck (factors i)',1),('PackT',17,'fun i => packCheck penv (catalog.t i) (tp i)',1),('PackW',221,'fun i => packCheck penv (catalog.w i) (wp i)',1),('SparseT',17,'fun i => sparseFactorCheck catalog.D (catalog.t i) (factors i)',1),('FastTrans',31,'fastTransCheck fastCatalog',4),('FastPair',17,'fun i => allN 17 (fastPairCheck fastCatalog i)',4),('FastExtend',221,'fun i => allN 17 (fastExtendCheck fastCatalog i)',4)]
    head='import CactusPackedData67\nnamespace CactusFastProof67\nopen CactusClosure2 CactusKernel67 CactusPacked67 CactusData67 CactusPackedData67\n'+opts
    imports=[];aggregates=[]
    for name,n,expr,batch in checks:
        shards=[]
        for a in range(0,n,batch):
            k=min(batch,n-a); nm=f'{name}{a}'; mod=f'CactusFastCheck67{name}{a}'
            Path(mod+'.lean').write_text(head+f'theorem {nm} : RangeOK ({expr}) {a} {k} :=\n  checkedRange (by decide +kernel)\nend CactusFastProof67\n')
            imports.append(mod); shards.append((a,k,nm))
        def join(seq):
            if len(seq)==1:return seq[0][2]
            mid=len(seq)//2
            return f'(rangeJoin {join(seq[:mid])} {join(seq[mid:])})'
        aggregates.append(f'theorem {name}All : RangeOK ({expr}) 0 {n} := {join(shards)}\n')
    Path('CactusFastConcrete67.lean').write_text('\n'.join('import '+x for x in imports)+'\nnamespace CactusFastProof67\nopen CactusClosure2 CactusKernel67 CactusPacked67 CactusData67 CactusPackedData67\n'+opts+'\n'.join(aggregates)+'\ntheorem checked : FastChecks fastCatalog where\n  good := fun i h => GoodAll i (Nat.zero_le i) h\n  leaf := by decide +kernel\n  root := fun i h => RootAll i (Nat.zero_le i) h\n  bridge := fun i h => BridgeAll i (Nat.zero_le i) h\n  sum := fun i j hi hj => allN_sound (SumAll i (Nat.zero_le i) hi) hj\n  close := fun i h => CloseAll i (Nat.zero_le i) h\n  hood := fun i h => HoodAll i (Nat.zero_le i) h\n  factor := fun i h => FactorAll i (Nat.zero_le i) h\n  packT := fun i h => PackTAll i (Nat.zero_le i) h\n  packW := fun i h => PackWAll i (Nat.zero_le i) h\n  sparseT := fun i h => SparseTAll i (Nat.zero_le i) h\n  trans := fun i h => FastTransAll i (Nat.zero_le i) h\n  pair := fun i j hi hj => allN_sound (FastPairAll i (Nat.zero_le i) hi) hj\n  extend := fun i j hi hj => allN_sound (FastExtendAll i (Nat.zero_le i) hi) hj\n\ndef certificate : Certificate := fastCertificate fastCatalog checked\ntheorem all_cactus (d : Dec) (hd : Decoration d) (hs : 2 ≤ decSize d) :\n    ∃ L : DLabel d, valid L (rootCount L) := robust_cactus certificate d hd hs\n#print axioms certificate\n#print axioms all_cactus\nend CactusFastProof67\n')
    Path('fast-modules.txt').write_text('\n'.join(imports)+'\n')
    print('proof shards',len(imports),flush=True)


def replay(out, lean, jobs, timeout):
    env=dict(os.environ,LEAN_PATH=str(out))
    logs=out/'logs'; logs.mkdir(exist_ok=True)
    def check(mod):
        start=time.monotonic()
        with (logs/(mod+'.log')).open('w') as f:
            try:
                res=subprocess.run([lean,'-j1','-o',mod+'.olean',mod+'.lean'],
                    cwd=out,env=env,stdout=f,stderr=subprocess.STDOUT,timeout=timeout)
                ok=res.returncode==0
            except subprocess.TimeoutExpired:
                ok=False; f.write('\nTIMEOUT\n')
        print('PASS' if ok else 'FAIL',mod,round(time.monotonic()-start,3),flush=True)
        return ok
    def group(mods):
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
            result=list(pool.map(check,mods))
        if not all(result):raise SystemExit('Kernel replay failed; inspect '+str(logs))
    for mod in ['CactusClosure2','CactusKernel67','CactusPacked67','CactusData67']:
        if not check(mod):raise SystemExit('Kernel replay failed; inspect '+str(logs))
    group((out/'data-modules.txt').read_text().split())
    if not check('CactusPackedData67'):raise SystemExit('Data compilation failed')
    mods=(out/'fast-modules.txt').read_text().split()
    mods.sort(key=lambda m:(not ('PackW' in m or 'PackT' in m),m))
    group(mods)
    if not check('CactusFastConcrete67'):raise SystemExit('Final certificate failed')
    print((logs/'CactusFastConcrete67.log').read_text(),end='')
    print('KERNEL PASS: all generated shards and all_cactus',flush=True)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--out',required=True,type=Path)
    p.add_argument('--lean',default='lean')
    p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--timeout',type=int,default=600)
    p.add_argument('--generate-only',action='store_true')
    a=p.parse_args(); out=a.out.resolve()
    if out.exists() and any(out.iterdir()):raise SystemExit('Use a new/empty output directory')
    out.mkdir(parents=True,exist_ok=True)
    source=Path(__file__).resolve().parent
    for name in ['CactusClosure2.lean','CactusKernel67.lean','CactusPacked67.lean']:
        shutil.copyfile(source/name,out/name)
    lean=shutil.which(a.lean)
    if not a.generate_only and not lean:raise SystemExit('Lean executable not found')
    m=Model(); res,bad=m.discover()
    if res is None:raise SystemExit('Discovery did not close: '+str(bad))
    R,B,T,W=res; roots,blocks,cert=m.verify(R,B,T,W)
    sel=sparsify(m,roots,blocks,T,W,cert)
    old=Path.cwd()
    try:
        os.chdir(out); generate(m,roots,blocks,T,W,cert,sel)
    finally:os.chdir(old)
    if not a.generate_only:
        print(subprocess.check_output([lean,'--version'],text=True),end='')
        replay(out,lean,a.jobs,a.timeout)

if __name__=='__main__':main()
