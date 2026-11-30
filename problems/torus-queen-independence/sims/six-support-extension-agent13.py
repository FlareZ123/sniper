"""Exhaustive p=7 six-singleton extension certificate (Python 3, NumPy, Numba, C++17).
Usage: python six-support-extension-agent13.py /new/work/directory [--jobs 4]
Reuses the existing exact moment matrices and five-support orbit generator.
"""
import argparse
import collections
import concurrent.futures
import hashlib
import importlib.util
import itertools as I
import pathlib
import subprocess

HERE = pathlib.Path(__file__).resolve().parent
P = 7

def geometry(path, directions):
    def canon(v):
        v = tuple(x % P for x in v)
        c = next((x for x in v if x), 0)
        return tuple(x * pow(c, -1, P) % P for x in v) if c else None
    def cross(a, b):
        return canon((a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]))
    def dot(a, b):
        return sum(x*y for x,y in zip(a,b)) % P
    D = [canon(v) for v in directions]
    V = sorted({canon(v) for v in I.product(range(P), repeat=3)} - {None})
    H = sorted({cross(a,b) for a,b in I.combinations(D,2)})
    assert len(D)==13 and len(V)==57 and len(H)==25
    hmask = [sum(1<<i for i,h in enumerate(H) if dot(h,v)==0) for v in V]
    dmask = [1<<D.index(v) if v in D else 0 for v in V]
    pair = [[H.index(cross(a,b)) if a!=b else -1 for b in D] for a in D]
    def arr(name, shape, rows):
        return 'int '+name+shape+'={'+','.join('{'+','.join(map(str,v))+'}' for v in rows)+'};\n'
    s=arr('P','[57][3]',V)+arr('D','[13][3]',D)+arr('H','[25][3]',H)+arr('pairH','[13][13]',pair)
    s+='uint32_t pmask[57]={'+','.join(map(str,hmask))+'};\n'
    s+='uint32_t dmask[57]={'+','.join(map(str,dmask))+'};\n'
    assert hashlib.sha256(s.encode()).hexdigest()=='f7e4d4e651c9d058e9a8a0108f5a570690e181925f61f76b0754fdfc4c6dd303'
    path.write_text(s)

EXPECTED = [
    (0,200000,16840881,1024377,0,801,0),
    (200000,400000,11296516,932829,0,0,0),
    (400000,600000,10006827,1058568,0,0,0),
    (600000,785537,7893664,800256,0,0,0),
]
REPEATED = [771970,4213077,9487785,12055165,10004922,5852576,2533562,841264,217842,47279,9475,2409,421,116,19,6]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('work', type=pathlib.Path)
    parser.add_argument('--jobs', type=int, default=4)
    args=parser.parse_args()
    assert 1 <= args.jobs <= 4
    work=args.work.resolve()
    work.mkdir(parents=True,exist_ok=False)
    spec=importlib.util.spec_from_file_location('moments', HERE/'global-moment-lift-agent13.py')
    moments=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(moments)
    geometry(work/'geometry.h', moments.D)
    moments.parity(7,work)
    orbit=work/'orbits'
    extension=work/'extension'
    subprocess.run(['g++','-std=c++17','-O3','-march=native',str(HERE/'coarse-support-orbits-agent13.cpp'),'-o',str(orbit)],check=True)
    subprocess.run(['g++','-std=c++17','-O3','-march=native','-I',str(work),str(HERE/'six-support-extension-agent13.cpp'),'-o',str(extension)],check=True)
    orb=work/'orbits7_5.txt'
    with orb.open('w') as f:
        subprocess.run([str(orbit),'7','5'],stdout=f,check=True)
    assert sum(1 for _ in orb.open())==785537
    def shard(i):
        start,end,*_=EXPECTED[i]
        out=work/f'shard{i}.out'
        with out.open('w') as o,(work/f'shard{i}.log').open('w') as e:
            subprocess.run([str(extension),str(work/'N7_1.bin'),str(work/'N7_2.bin'),str(orb),str(start),str(end)],stdout=o,stderr=e,check=True)
        return out
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        outputs=list(pool.map(shard,range(4)))
    repeated=collections.Counter()
    peeled=collections.Counter()
    for i,path in enumerate(outputs):
        done=None
        for line in path.read_text().splitlines():
            kind,*fields=line.split()
            nums=tuple(map(int,fields))
            if kind=='DONE':
                assert done is None
                done=nums
            elif kind=='REPEATED':
                repeated[nums[0]]+=nums[1]
            elif kind=='PEEL':
                peeled[nums[0]]+=nums[1]
            else:
                raise AssertionError(line)
        assert done==EXPECTED[i],(i,done)
        print('DONE',*done,flush=True)
    assert [repeated[i] for i in range(16)]==REPEATED
    assert sum(repeated.values())==46037888 and peeled=={3:801}
    print('PASS: all six-support extensions; 3816030 exact first-rank checks; 801 residual quadratic-rank checks; no defect')

if __name__=='__main__':
    main()
