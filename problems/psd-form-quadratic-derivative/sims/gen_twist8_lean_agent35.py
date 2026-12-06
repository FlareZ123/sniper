import sys,math,contextlib
from verify_twist8_agent35 import *
def lean(v):
 if isinstance(v,(list,tuple)):return '['+', '.join(map(lean,v))+']'
 return str(v) if v>=0 else f'({v})'
def datum(v,atoms):
 q=[F(1),*v];den=math.lcm(*(x.denominator for x in q),*(w.denominator for w,a in atoms))
 return list(map(lambda x:int(x*den),q)),[(int(w*den),0 if a[0]=='i' else 1,a[1],a[2],a[3]) for w,a in atoms]
s='''import Lean
namespace SignedCycle8Agent35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def dot (a b : List Int) : Int := ((a.zip b).map fun (x,y) => x*y).sum

def eval (e : List Nat) (y : List Int) : Int := ((e.zip y).map fun (k,z) => z^k).prod

def parity (e : List Nat) : Nat := ((e.zip (List.range 8)).map fun (k,i) => (k % 2)*2^i).sum

def evalAvg (e : List Nat) (y : List Int) (w : Nat) (r : Int) : Int :=
  let p := parity e
  if p == 0 then ((e.zip y).map fun (k,z) => z^(k/2)).prod
  else if p == w then r * ((e.zip y).map fun (k,z) => z^(k/2)).prod else 0

abbrev Atom := Int × Nat × List Int × Nat × Int

def evalAtom (e : List Nat) (a : Atom) : Int :=
  let (weight,kind,y,w,r) := a
  weight * (if kind == 0 then eval e y else evalAvg e y w r)

def signedShift (a : List Nat × Int) : List Nat × Int :=
  (a.1.drop 1 ++ a.1.take 1, a.2 * (-1 : Int)^(a.1.headD 0))

def orbit (e : List Nat) : List (List Nat × Int) :=
  ((List.range 8).map fun i => (List.range i).foldl (fun a _ => signedShift a) (e,1)).eraseDups

def reps : List (List Nat) :=
  '''+lean([list(o[0][0]) for o in basis(6)])+'''

def mat : List (List Int) :=
  '''+lean([[lap(o)[r[0][0]]*len(r) for r in basis(4)] for o in basis(6)])+'''

def check (q : List Int) (atoms : List Atom) : Bool :=
  let vals := reps.map fun e => (atoms.map fun a => ((orbit e).map fun (u,s) => s * evalAtom u a).sum).sum
  vals == mat.map (fun row => dot row q)

'''
with contextlib.redirect_stdout(sys.stderr):ds=list(quadratures())
start,stop=(0,len(ds))
if '--range' in sys.argv:
 j=sys.argv.index('--range');start,stop=map(int,sys.argv[j+1:j+3])
assert 0<=start<stop<=len(ds)
for i in range(start,stop):
 v,atoms=ds[i];q,rows=datum(v,atoms)
 s+=f'theorem vertex_{i} : check {lean(q)} ['+', '.join(f'({w}, {k}, {lean(y)}, {m}, {lean(r)})' for w,k,y,m,r in rows)+'] = true := by '+('decide' if '--kernel' in sys.argv else 'native_decide')+'\n'
s+='\n'+'\n'.join(f'#print axioms vertex_{i}' for i in range(start,stop))+'\nend SignedCycle8Agent35\n'
print(s,end='')
