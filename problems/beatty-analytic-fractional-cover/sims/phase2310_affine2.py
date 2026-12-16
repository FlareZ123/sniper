#!/usr/bin/env python3
"""Exact A2 affine branch: check witnesses and dual, optionally emit Lean sources."""
import argparse, lzma, hashlib, struct
from pathlib import Path
N,M,D,A,B=2310,1155,26437,25775730,265
P=(2,3,5,7,11); Q=P[1:]; ROWS=[(p,i) for p in Q for i in range(M//p)]

def check():
 raw=lzma.decompress(Path(__file__).with_suffix('.xz').read_bytes())
 assert hashlib.sha256(raw).hexdigest()=='f74e2a9526e37b8161596c6472f1139178e306da4d908dea4e69a503d377ddc5'
 a=struct.unpack('<7816i',raw[:31264]);k=[v-1 for v in raw[31264:]]
 assert len(k)==M and all(v in (-1,0,1) for v in k)
 z=[list(a[:M]),[x+y for x,y in zip(a[:M],a[M:2*M])]];la=list(a[2*M:6*M]);mu=list(a[6*M:]);assert len(la)==4*M and len(mu)==len(ROWS) and min(la)>=0
 s=[M+2*j+N*k[j] for j in range(M)]; W=[];T=[]
 for U,v in enumerate(z):
  w=[0]*N
  for j in range(M):w[j],w[j+M]=D*(s[j]+U)+(-1)**j*v[j],D*(s[j]+U)-(-1)**j*v[j]
  C=A-B*U;assert min(w)>=C and max(w)<=2*D*N-C
  for p in P:
   for i in range(N//p):
    n=sum(w[i::N//p])-2*D*(p*i+M*(p-1))-p*D*U
    assert n%(2*D*N)==0
    if U:assert sum(w[i::N//p])==sum(W[0][i::N//p])+p*D
  ts=[sum(v[i::M//p]) for p,i in ROWS];assert all(t%D==0 for t in ts)
  if U:assert ts==T
  else:T=ts
  W.append(w)
 T=[t//D for t in T]
 r=[0]*M;bu=bc=rhs=0
 for j in range(M):
  a,b,c,d=la[4*j:4*j+4];r[j]=a-b+c-d;bu+=-a-b+c+d;bc+=a+b+c+d;rhs+=(a+b)*s[j]+(c+d)*(2*N-s[j])
 for (p,i),m,t in zip(ROWS,mu,T):
  rhs+=m*t
  for j in range(i,M,M//p):r[j]+=m
 assert r==[0]*M and (bu,bc,rhs)==(B,D,A)
 print('PASS: 4620 box coordinates; 2927 same-lift pairs; all 1155 dual coefficients and exact affine bound')
 return k,z,la,mu,W

def tree(a,lo,hi):
 if hi-lo<=32:return '(#['+','.join(map(str,a[lo:hi]))+'] : Array Int)[j - '+str(lo)+']!'
 m=(lo+hi)//2;return f'(if j < {m} then {tree(a,lo,m)} else {tree(a,m,hi)})'

def emit(path,data):
 k,z,la,mu,W=data;d=Path(path);d.mkdir(parents=True,exist_ok=True)
 s='''import Std
namespace BeattyPhase2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def N : Nat := 2310
def M : Nat := 1155
def D : Int := 26437
def A : Int := 25775730
def B : Int := 265
def primes : List Nat := [2,3,5,7,11]
def oddPrimes : List Nat := [3,5,7,11]
'''
 for name,a in [('k',k),('z0',z[0]),('z1',z[1]),('lam',la),('mu',mu)]:s+=f'def {name} (j : Nat) : Int :=\n  '+tree(a,0,len(a))+'\n'
 s+='''def s (j : Nat) : Int := 1155+2*(j:Int)+2310*k j
def signedZ (u j : Nat) : Int := (if j%2=0 then 1 else -1)*(if u=0 then z0 j else z1 j)
def w (u j : Nat) : Int :=
  if j < M then D*(s j+(u:Int))+signedZ u j
  else D*(s (j-M)+(u:Int))-signedZ u (j-M)
def cyc (v : Nat → Int) (p i : Nat) : Int :=
  ((List.range p).map (fun h => v (i+h*(N/p)))).sum
def rhs (p i : Nat) : Int := 2*D*((p:Int)*(i:Int)+1155*((p:Int)-1))
def base (p i : Nat) : Int := cyc (w 0) p i-rhs p i
def boxOK (u : Nat) : Bool := (List.range N).all fun j =>
  decide (A-B*(u:Int) ≤ w u j ∧ w u j ≤ 2*D*2310-A+B*(u:Int))
def linesOK (p : Nat) : Bool := (List.range (N/p)).all fun i =>
  decide (base p i % (2*D*2310) = 0 ∧ cyc (w 1) p i = cyc (w 0) p i+D*(p:Int))
def lineSum (z : Nat → Int) (p i : Nat) : Int :=
  ((List.range p).map (fun h => z (i+h*(M/p)))).sum
def weight (p i : Nat) : Int := mu ((if p=3 then 0 else if p=5 then 385 else if p=7 then 616 else 781)+i)
def rowOK (p : Nat) : Bool := (List.range (M/p)).all fun i =>
  decide (lineSum z0 p i % D = 0 ∧ lineSum z1 p i = lineSum z0 p i)
def coeffZ (j : Nat) : Int := lam (4*j)-lam (4*j+1)+lam (4*j+2)-lam (4*j+3)+
  (oddPrimes.map (fun p => weight p (j%(M/p)))).sum
def coeffU : Int := ((List.range M).map (fun j => -lam (4*j)-lam (4*j+1)+lam (4*j+2)+lam (4*j+3))).sum
def coeffC : Int := ((List.range (4*M)).map lam).sum
def weightedRhs : Int := ((List.range M).map (fun j =>
  (lam (4*j)+lam (4*j+1))*s j+(lam (4*j+2)+lam (4*j+3))*(4620-s j))).sum +
  (oddPrimes.map (fun p => ((List.range (M/p)).map (fun i => weight p i*(lineSum z0 p i / D))).sum)).sum
end BeattyPhase2
'''
 (d/'PhaseData2.lean').write_text(s)
 checks=[('box0','boxOK 0 = true'),('box1','boxOK 1 = true')]+[(f'lines{p}',f'linesOK {p} = true') for p in P]+[(f'rows{p}',f'rowOK {p} = true') for p in Q]+[('dualNonneg','(List.range (4*M)).all (fun j => decide (0 ≤ lam j)) = true'),('dualZ','(List.range M).all (fun j => decide (coeffZ j = 0)) = true'),('dualU','coeffU = B'),('dualC','coeffC = D'),('dualRhs','weightedRhs = A')]
 for name,stmt in checks:
  (d/(name+'.lean')).write_text(f'import PhaseData2\nnamespace BeattyPhase2\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\ntheorem {name} : {stmt} := by decide +kernel\n#print axioms {name}\nend BeattyPhase2\n')
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--lean-dir');a=p.parse_args();d=check()
 if a.lean_dir:emit(a.lean_dir,d)
