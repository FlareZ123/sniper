"""Exact narrow MAK shell census, using existing exact moment and cubic kernels.
Usage: python shell_extend14.py [radius=144] [workers=4]
Output: shell direction counts, exact surviving coordinates, histogram checks.
No floating point cutoff, optimizer, or fourth cumulant used in exclusions.
"""
import collections, itertools as it, math, subprocess as sub, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import numpy as np
import sympy as sp
from mak_moments_agent14 import main as moment_data, null, features
from mak_macro_shells_agent14 import shells, h0_matrix

def main(radius=144, workers=4):
    p,N,Q,b,K,V,A=moment_data()
    _,pv,kf=null(Q);J=N*K
    Q1=J.T*sp.Matrix(A[4][np.ix_(p,p)]-A[3][np.ix_(p,p)])*J
    L,pv1,lf=null(Q1)
    Z=sp.Matrix.hstack(sp.eye(32)[:,list(pv)],K[:,list(pv1)],K*L)
    assert len(pv)==15 and len(pv1)==6 and L.cols==11
    assert all(t.q==1 for t in Z) and abs(Z.det())==1
    X=np.zeros((51,33),dtype=np.int64);X[p,:32]=np.array(N*Z,dtype=np.int64);X[50,32]=1
    b2=np.array(Z.T*b,dtype=np.int64).ravel();H=h0_matrix()
    W={n:np.array([features(w)[:50] for w in it.permutations(range(n))]) for n in (4,5,6)}
    W45=np.concatenate([W[4],W[5]]);Y=np.column_stack([W45@X[:50,:32],np.ones(144,dtype=np.int64),np.array([4]*24+[5]*120)])
    Y0=sp.Matrix(Y);ridx=Y0.T.rref()[1];assert len(ridx)==34
    Hmap=Y0[list(ridx),:].inv()*sp.Matrix((W45@H)[list(ridx),:]);assert all((6*t).q==1 for t in Hmap)
    Hmap=np.array(6*Hmap,dtype=np.int64);assert np.array_equal(Y@Hmap,6*W45@H);assert not np.any(Hmap[:15])
    # Deterministic constant and length have zero mixed cumulants.
    src=Path(__file__).parent
    with tempfile.TemporaryDirectory() as td0:
        td=Path(td0);exe=td/'cum3';binary=td/'cum3.bin'
        sub.run(['g++','-std=c++17','-O3',str(src/'mak_cumulant3_agent14.cpp'),'-o',str(exe)],check=True)
        sub.run([str(exe),str(binary)],check=True)
        raw=np.fromfile(binary,dtype=np.int64).reshape(8,51,51,51)
        D3=np.einsum('ijk,ia,jb,kc->abc',raw[7]-3*raw[6]+3*raw[5]-raw[4],X,X,X,optimize=True)
        assert max(abs(D3.ravel()))==7056
        assert not np.any(D3[15:32,:32,:32]);assert not np.any(D3[21:32,:32,32]);assert not np.any(D3[15:21,15:21,32]);assert not np.any(D3[21:32,32,32]);assert not np.any(D3[:15,15:19,32]);assert D3[32,32,32]==0
        D0=D3[:15,:15,:15];B0=D3[:15,:15,32];a=D3[:15,32,32];a6=D3[15:21,32,32];B6=D3[:15,15:21,32]
        _,G,sols=shells(Q,radius);tasks=[];dirs={}
        for q,ys in sorted(sols.items()):
            if not q or q%24:continue
            good=0
            for yy in ys:
                y=np.array(yy,dtype=np.int64)
                u3=int(3*a@y+3*y@B0@y+np.einsum('ijk,i,j,k->',D0,y,y,y,optimize=False));v3=3*a6+6*y@B6
                assert u3%24==0 and np.all(v3%24==0) and np.all(v3[:4]==-5184*np.array([1,1,1,0]))
                if u3%math.gcd(*map(int,v3)):continue
                if (u3//24)%math.gcd(216,*map(int,v3[4:]//24)):continue
                good+=1;v=(v3@Hmap[15:21]);assert np.all(v%6==0);v=v//6
                assert not np.any(v[:11]) and list(v[13:])==[3456,-1728,-1728,-1728,-1728,3456]
                off=[W[n]@X[:50,:15]@y for n in W]
                row=[f'{q} {int(b2[:15]@y)} {u3} {v[11]} {v[12]} '+' '.join(map(str,y))]+[' '.join(map(str,o)) for o in off]
                tasks.append((q,tuple(off[0]),row))
            dirs[q]=(len(ys),good);print('DIRECTIONS',q,*dirs[q],flush=True)
        exe=td/'shell';sub.run(['g++','-std=c++17','-O3',str(src/'mak_shell_extend14.cpp'),'-o',str(exe)],check=True)
        tasks.sort(key=lambda t:(t[0],t[1]));workers=max(1,workers)
        def run(j):
            part=tasks[j::workers];inp=td/f'in{j}';out=td/f'out{j}'
            inp.write_text(str(len(part))+'\n'+'\n'.join('\n'.join(t[2]) for t in part)+'\n')
            with inp.open() as f,out.open('w') as g:sub.run([str(exe)],stdin=f,stdout=g,check=True)
            return out.read_text().splitlines()
        with ThreadPoolExecutor(max_workers=workers) as pool:outputs=list(pool.map(run,range(workers)))
    counts=collections.defaultdict(lambda:np.zeros(5,dtype=np.int64));rows=[]
    for line in it.chain.from_iterable(outputs):
        if line.startswith('COUNTS '):
            _,q,*cs=line.split();counts[int(q)]+=np.array(cs,dtype=np.int64)
        if line.startswith('SOLUTION '):rows.append(tuple(map(int,line.split()[1:])))
    sigs=set();raws=[]
    for q,*u in sorted(rows):
        y=np.array(u[:15]);c=np.array(u[15:]);assert len(c)==19
        assert y@G@y==q
        raw=X[:50,:15]@y+H@c;sig=tuple(W45@raw);assert sig not in sigs;sigs.add(sig);raws.append(raw)
        print('SOLUTION',q,*u)
    for q,cs in sorted(counts.items()):print('TOTAL',q,*dirs[q],*cs)
    expected={24:(10,2,574332,574332,571509,4,0),48:(100,34,8617092,2466352,2452552,104,10),72:(452,124,30901532,10346584,10261672,82,18),96:(2518,614,133865272,27064396,26540507,145,2),120:(10014,2184,456457960,83794024,81312666,579,14),144:(30562,6656,1287254966,191940322,183444363,769,8)}
    for q,v in expected.items():
        if q<=radius:assert (*dirs[q],*counts[q])==v,(q,dirs[q],counts[q])
    R=np.array(raws,dtype=np.int64).T
    for n in range(4,9):
        if not len(rows):break
        Wn=np.array([features(w) for w in it.permutations(range(n))]);F=Wn[:,50,None]+Wn[:,:50]@R
        t=np.array([1])
        for i in range(1,n+1):t=np.convolve(t,np.ones(i,dtype=np.int64))
        assert np.min(F)>=0 and np.max(F)<len(t)
        assert all(np.array_equal(np.bincount(f,minlength=len(t)),t) for f in F.T)
        print('LITERAL HISTOGRAMS',n,len(rows),'PASS',flush=True)
    print('PASS exact finite census, NOT a sufficiency claim for unsolved shells')
if __name__=='__main__':main(*map(int,sys.argv[1:]))
