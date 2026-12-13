"""Exact A109 five-prime affine branch. Standard library only, no LP solver.

Run: python phase2310_affine109.py [--lean-dir DIR]
The optional switch writes the data and seven finite-check Lean modules.
"""
import argparse
import base64
import hashlib
from pathlib import Path
import struct
import zlib

N, M = 2310, 1155
PRIMES = (2, 3, 5, 7, 11)
RUNS = [(3,3,1),(7,7,1),(11,62,1),(64,65,1),(73,73,1),
        (76,79,1),(81,83,1),(85,87,1),(1064,1064,-1),(1067,1073,-1),
        (1075,1076,-1),(1081,1081,-1),(1085,1085,-1),(1089,1140,-1),
        (1142,1143,-1),(1151,1151,-1),(1154,1154,-1)]
DATA = Path(__file__).with_suffix('.b64').read_text(encoding='ascii')


def witnesses():
    # z0 is integral; z1 is 3 times the second endpoint. Store z1-3*z0.
    raw = zlib.decompress(base64.b64decode(DATA))
    assert hashlib.sha256(raw).hexdigest() == 'f854a3ff63f50e248b7923d019c112d18f8c33acc67710cae75314e930c79790'
    values = struct.unpack('<2310h', raw)
    z0 = values[:M]
    z1 = [3*x+y for x,y in zip(z0,values[M:])]
    k = [0]*M
    for a,b,v in RUNS:
        for j in range(a,b+1):
            assert k[j] == 0
            k[j] = v
    w = []
    for U,z in [(0,[3*x for x in z0]),(1,z1)]:
        W = [0]*N
        for j in range(M):
            s = 3*(M+2*j+N*k[j]+U)
            delta = (-1)**j*z[j]
            W[j],W[j+M] = s+delta,s-delta
        assert min(W) >= 3*(973+U) and max(W) <= 3*(2*N-973-U)
        w.append(W)
    cycles = 0
    for p in PRIMES:
        for i in range(N//p):
            t0,t1 = (sum(W[j] for j in range(i,N,N//p)) for W in w)
            rhs = 6*(p*i+M*(p-1))
            assert (t0-rhs) % (6*N) == 0
            assert t1 == t0+3*p
            cycles += 1
    assert cycles == 2927
    assert M+2*1064+N*k[1064] == 973
    print('EXACT affine endpoints, 4620 coordinates, 2927 same-lift pairs, tight pair 1064: PASS')
    return w


def lean_tree(w, lo, hi):
    # Balanced index tree keeps kernel reduction of every lookup small.
    if hi-lo <= 32:
        return '(#['+','.join(map(str,w[lo:hi]))+'] : Array Int)[j - '+str(lo)+']!'
    mid = lo+(hi-lo)//2
    return f'(if j < {mid} then {lean_tree(w,lo,mid)} else {lean_tree(w,mid,hi)})'


def generate_lean(directory, w):
    d = Path(directory)
    d.mkdir(parents=True,exist_ok=True)
    s = '''import Std
namespace BeattyPhase109
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def N : Nat := 2310
def M : Nat := 1155
def primes : List Nat := [2,3,5,7,11]
'''
    s += 'def runs : List (Nat × Nat × Int) := ['+','.join(f'({a},{b},{v})' for a,b,v in RUNS)+']\n'
    s += 'def k (j : Nat) : Int := (runs.find? (fun (a,b,_) => a ≤ j && j ≤ b)).map (fun (_,_,s) => s) |>.getD 0\n'
    for i,W in enumerate(w):
        s += f'\ndef w{i} (j : Nat) : Int :=\n  '+lean_tree(W,0,N)+'\n'
    s += '''
def w (u j : Nat) : Int := if u = 0 then w0 j else w1 j

def cyc (v : Nat → Int) (p i : Nat) : Int :=
  ((List.range p).map (fun h => v (i+h*(N/p)))).sum

def rhs (p i : Nat) : Int := 6*((p : Int)*(i : Int)+1155*((p : Int)-1))
def base (p i : Nat) : Int := cyc (w 0) p i - rhs p i

def boxOK (u : Nat) : Bool := (List.range N).all fun j =>
  decide (3*(973+(u : Int)) ≤ w u j ∧ w u j ≤ 3*(4620-973-(u : Int)))

def linesOK (p : Nat) : Bool := (List.range (N/p)).all fun i =>
  decide (base p i % 13860 = 0 ∧ cyc (w 1) p i = cyc (w 0) p i + 3*(p : Int))
end BeattyPhase109
'''
    (d/'PhaseData109.lean').write_text(s,encoding='utf-8')
    checks = [('box0','boxOK 0 = true'),('box1','boxOK 1 = true')]
    checks += [(f'lines{p}',f'linesOK {p} = true') for p in PRIMES]
    for name,stmt in checks:
        s = f'''import PhaseData109
namespace BeattyPhase109
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem {name} : {stmt} := by decide +kernel
#print axioms {name}
end BeattyPhase109
'''
        (d/(name+'.lean')).write_text(s,encoding='utf-8')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--lean-dir')
    args = parser.parse_args()
    w = witnesses()
    if args.lean_dir:
        generate_lean(args.lean_dir,w)
