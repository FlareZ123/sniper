import rayleigh46 as R
from itertools import product,combinations
from pathlib import Path

def enc(v): return sum(x<<(2*i) for i,x in enumerate(v))
points=[(1,c) for c in range(4)]+[(0,1)]
def det(v,i,j,k,l,a,z):
    t=[0]*4
    for ij in range(4):
        for k0,l0 in product(range(2),repeat=2):
            mask=((ij&1)<<i)|((ij>>1)<<j)|(k0<<k)|(l0<<l)
            t[ij]^=R.M[v[mask]][R.M[a[k0]][z[l0]]]
    return R.M[t[0]][t[3]]^R.M[t[1]][t[2]]
def get_witness(v):
    for i,j in combinations(range(4),2):
        k,l=[r for r in range(4) if r not in (i,j)]
        for k,l in [(k,l),(l,k)]:
            for z in points:
                if all(det(v,i,j,k,l,a,z) for a in points):return (0,i,j,k,l,enc(z))
    for i,j in combinations(range(4),2):
        if R.delta(v,i,j) not in R.factorable:
            k,l=[r for r in range(4) if r not in (i,j)]
            return (1,i,j,k,l,0)
    raise ValueError('unexcluded')

# Need monomial order consistent with bprod index x-major (x exponent first),
# so leading monomials use order [0,2,1,3], descending [3,1,2,0].
def divide_nonfactorable(delta,a):
    a0=next(i for i in [3,1,2,0] if a[i]); ax=a0&1;ay=a0>>1
    p=list(delta)
    for j in [3,1,2,0]:
        bx=j&1;by=j>>1;c=R.M[R.I[a[a0]]][p[3*(ax+bx)+(ay+by)]]
        for i,x in enumerate(a):p[3*((i&1)+bx)+(i>>1)+by]^=R.M[x][c]
    return any(p)

def lit(xs):return '['+', '.join(map(str,xs))+']'
def witlit(w):return '⟨'+', '.join(map(str,w))+'⟩'

preamble=r'''import Std

/-! Independent finite coefficient certificate for the quaternary four-pencil witness.
F4 is encoded by two bits (1,w), w^2=w+1. The proof of determinant
factorization and its relation to q-matroid rank is in the accompanying manuscript.
The checks below use ordinary kernel decide, not native_decide. -/
namespace Rayleigh46
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def add (a b : Nat) : Nat := a ^^^ b

def gmul (a b : Nat) : Nat :=
  if a == 0 || b == 0 then 0 else
  if a == 1 then b else if b == 1 then a else
  if a == b then (if a == 2 then 3 else 2) else 1

def inv (a : Nat) : Nat := if a == 2 then 3 else if a == 3 then 2 else a

def digit (a j : Nat) : Nat := (a >>> (2*j)) &&& 3

def sc (a c n : Nat) : Nat :=
  let y := ((a &&& 2863311530) >>> 1) ||| (((a &&& 1431655765) <<< 1) ^^^ (a &&& 2863311530))
  (if c == 0 then 0 else if c == 1 then a else if c == 2 then y else y ^^^ a) &&& ((1 <<< (2*n))-1)

def pmul (a b n : Nat) : Nat := (List.range n).foldl (fun x i =>
  add x (sc a (digit b i) n <<< (2*i))) 0

def kmul (a b : Nat) : Nat := ((List.range 11).foldl (fun (z,w) i =>
  let y := w <<< 2
  (add z (sc w (digit b i) 11), add (y &&& 4194303) (sc 6 (digit y 11) 2))) (0,a)).1

def kpow (a : Nat) (n : Nat) : Nat := (List.range n).foldl (fun x _ => kmul x a) 1

def frob (a : Nat) : Nat := kmul (kmul a a) (kmul a a)

def finiteCols : List Nat := (List.range 16).map (fun i => (List.range 4).foldl (fun x j =>
  kmul x (if (i >>> j) &&& 1 == 0 then 1 else [35321,3219825,3695524,3174675][j]!)) 1)

def rationalCols : List Nat := (List.range 16).map (fun i => (List.range 4).foldl (fun x j =>
  pmul x (if (i >>> j) &&& 1 == 0 then [1,1,92,2196][j]! else [4,16,195,2613][j]!) 12) 1)

def eval (cols : List Nat) (v n : Nat) : Nat := (List.range 16).foldl (fun x i => add x (sc cols[i]! (digit v i) n)) 0

def proj (basis : List Nat) : List Nat := (List.range basis.length).flatMap (fun j =>
  (List.range (4^(basis.length-j-1))).map (fun t => (List.range (basis.length-j-1)).foldl
    (fun x k => add x (sc basis[j+k+1]! (digit t (basis.length-j-2-k)) 16)) basis[j]!))

structure Wit where
  kind : Nat
  i : Nat
  j : Nat
  k : Nat
  l : Nat
  z : Nat
  deriving Repr

def points : List Nat := [1,5,9,13,4]

def contraction (v : Nat) (w : Wit) (a : Nat) (p : Nat) : Nat :=
  (List.range 4).foldl (fun s t =>
    let u := ((p &&& 1) <<< w.i) ||| ((p >>> 1) <<< w.j) ||| ((t &&& 1) <<< w.k) ||| ((t >>> 1) <<< w.l)
    add s (gmul (digit v u) (gmul (digit a (t &&& 1)) (digit w.z (t >>> 1))))) 0

def det2 (a b c d : Nat) : Nat := add (gmul a d) (gmul b c)

def fiber (v : Nat) (w : Wit) : Bool := points.all (fun a =>
  det2 (contraction v w a 0) (contraction v w a 1) (contraction v w a 2) (contraction v w a 3) != 0)

def bp (a b : Nat) : Nat := (List.range 4).foldl (fun z i => (List.range 4).foldl (fun z j =>
  add z (gmul (digit a i) (digit b j) <<< (2*(3*((i &&& 1)+(j &&& 1))+(i >>> 1)+(j >>> 1))))) z) 0

def form (v : Nat) (w : Wit) (p : Nat) : Nat := (List.range 4).foldl (fun z t =>
  let u := ((p &&& 1) <<< w.i) ||| ((p >>> 1) <<< w.j) ||| ((t &&& 1) <<< w.k) ||| ((t >>> 1) <<< w.l)
  z ||| (digit v u <<< (2*t))) 0

def delta (v : Nat) (w : Wit) : Nat := add (bp (form v w 0) (form v w 3)) (bp (form v w 1) (form v w 2))

-- Divide a biquadratic by a nonzero bilinear form. Descending order is
-- lexicographic in the first, then second exponent, hence 3,1,2,0.
def order : List Nat := [3,1,2,0]

def remainder (d a : Nat) : Nat :=
  let a0 := (order.find? (fun i => digit a i != 0)).getD 0
  order.foldl (fun p j =>
    let idx := 3*((a0 &&& 1)+(j &&& 1))+(a0 >>> 1)+(j >>> 1)
    let c := gmul (inv (digit a a0)) (digit p idx)
    add p (bp a (c <<< (2*j)))) d

def forms : List Nat := proj [1,4,16,64]

def noFactor (d : Nat) : Bool := d != 0 && forms.all (fun a => remainder d a != 0)

def check (v : Nat) (w : Wit) : Bool := if w.kind == 0 then fiber v w else noFactor (delta v w)

def goodWitness (w : Wit) : Bool :=
  w.i < 4 && w.j < 4 && w.k < 4 && w.l < 4 &&
  w.i != w.j && w.i != w.k && w.i != w.l && w.j != w.k && w.j != w.l && w.k != w.l &&
  (if w.kind == 0 then points.contains w.z else w.kind == 1)

theorem irreducible_arithmetic : ((List.range 11).foldl (fun x _ => frob x) 4 == 4) &&
  ((List.range 4).all fun c => add (add (kpow c 11) c) 2 != 0) = true := by decide

-- Check that the finite ratios really arise by specializing the rational pairs
-- at alpha, and that alpha has the indicated monic degree-eleven polynomial.
def atAlpha (p : Nat) : Nat := (List.range 12).foldl (fun z i =>
  add (kmul z 35321) (digit p (11-i))) 0

theorem specialization_arithmetic :
  ((List.range 4).all fun i =>
    let d := atAlpha [1,1,92,2196][i]!
    d != 0 && kmul d [35321,3219825,3695524,3174675][i]! == atAlpha [4,16,195,2613][i]!) &&
  (atAlpha 5533841 == 0) = true := by decide

'''
# Compute elimination pivot columns and independent coordinate rows.
def rref(cols,rows):
    mat=[[(c>>(2*i))&3 for c in cols] for i in range(rows)]
    trans=[[int(i==j) for j in range(rows)] for i in range(rows)]
    piv=[];r=0
    for j in range(16):
        p=next((k for k in range(r,rows) if mat[k][j]),None)
        if p is None:continue
        mat[r],mat[p]=mat[p],mat[r];trans[r],trans[p]=trans[p],trans[r]
        k=R.I[mat[r][j]];mat[r]=[R.M[k][a] for a in mat[r]];trans[r]=[R.M[k][a] for a in trans[r]]
        for i in range(rows):
            if i==r:continue
            c=mat[i][j];mat[i]=[x^R.M[c][y] for x,y in zip(mat[i],mat[r])];trans[i]=[x^R.M[c][y] for x,y in zip(trans[i],trans[r])]
        piv.append(j);r+=1
        if r==rows:break
    return piv,trans[:r]

def make_case(name,cols,rows,basecols):
    rank,b=R.rank_kernel(cols,rows);piv,trans=rref(cols,rows)
    vs=list(R.proj(b));wits=[get_witness(v) for v in vs]
    for v,w in zip(vs,wits):
        if w[0]==1:
            d=R.delta(v,w[1],w[2]);assert all(divide_nonfactorable(d,a) for a in R.forms)
    # proj enumerates normalized first nonzero basis coefficient and rest tail lex order.
    wlines=[]
    for i in range(0,len(wits),12):wlines.append('  '+', '.join(witlit(w) for w in wits[i:i+12]))
    out=f'''def {name}Basis : List Nat := {lit([enc(x) for x in b])}
def {name}Pivots : List Nat := {lit(piv)}
def {name}Left : List Nat := {lit([enc(x) for x in trans])}
def {name}Wits : List Wit := [\n'''+',\n'.join(wlines)+']\n'
    out+=f'''def {name}ColsLiteral : List Nat := {lit(cols)}

theorem {name}ColsExact : {basecols} = {lit(cols)} := by decide

theorem {name}BasisZero : ({name}Basis.all fun v => eval {name}ColsLiteral v {rows} == 0) = true := by decide

def {name}Dot (x y : Nat) : Nat := (List.range {rows}).foldl (fun a i => add a (gmul (digit x i) (digit y i))) 0

theorem {name}LeftInverse : ((List.range {rows}).all fun i => (List.range {rows}).all fun j =>
  {name}Dot {name}Left[i]! {name}ColsLiteral[{name}Pivots[j]!]! == (if i == j then 1 else 0)) = true := by decide

theorem {name}FreeCoordinates : ((List.range {len(b)}).all fun i => (List.range {len(b)}).all fun j =>
  digit {name}Basis[i]! {lit([j for j in range(16) if j not in piv])}[j]! == (if i == j then 1 else 0)) = true := by decide

theorem {name}ProjectiveCount : (proj {name}Basis).length = {len(vs)} := by decide

theorem {name}WitCount : {name}Wits.length = {len(vs)} := by decide

theorem {name}WitShape : {name}Wits.all goodWitness = true := by decide
'''
    # Chunk by index, use list of literal encoded vectors and witness indices. Check projection enumeration equality per chunk.
    for i in range(0,len(vs),12):
        k=i//12;n=min(12,len(vs)-i)
        out+=f'''\ntheorem {name}Chunk{k} : ((List.zip ((proj {name}Basis).drop {i} |>.take {n}) ({name}Wits.drop {i} |>.take {n})).all (fun (v,w) => check v w)) = true := by decide\n'''
    out+=f'''\n#print axioms {name}LeftInverse
#print axioms {name}Chunk0
#print axioms {name}Chunk{(len(vs)-1)//12}
'''
    return out

fin=R.columns([(1,x) for x in (35321,3219825,3695524,3174675)],11,6)
rat=R.columns([(1,4),(1,16),(92,195),(2196,2613)],0)
out=preamble+make_case('finite',fin,11,'finiteCols')+make_case('rational',rat,12,'rationalCols')+'\n#print axioms irreducible_arithmetic\nend Rayleigh46\n'
Path(__file__).with_name('Rayleigh46.lean').write_text(out)

# Optional independent chunks for limited-memory/time local runtimes.
import re
f=out.index('def finiteBasis');r=out.index('def rationalBasis')
for n,section in [('Finite',out[f:r]),('Rational',out[r:])]:
    ds=section[:section.index('theorem '+n.lower()+'Chunk0')]
    thms=re.findall(r'^theorem .*Chunk.*$',section,re.M)
    for i in range(0,len(thms),6):
        chunk=thms[i:i+6]
        base=ds if i==0 else ds[:ds.index('theorem '+n.lower()+'ColsExact')]
        Path(__file__).with_name(f'{n}{i//6}.lean').write_text(
            preamble+base+'\n'.join(chunk)+'\n'+'\n'.join('#print axioms '+t.split()[1] for t in chunk)+'\nend Rayleigh46\n')
