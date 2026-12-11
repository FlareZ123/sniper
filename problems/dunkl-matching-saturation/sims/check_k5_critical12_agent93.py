"""Replay all critical twelve-vertex graph certificates, using only C++17 and Python 3."""
import heapq
import pathlib
import re
import struct
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
PARENT_RANGES = [(0,10000),(10000,55000),(55000,100000),(100000,150000),(150000,197867)]
PARENT_COUNTS = [(4260242,2139090,1032314),(15415712,10837274,3064715),
                 (14621133,10455756,3415187),(15061315,11928718,3500753),
                 (10838790,9557035,2773957)]
CRIT_RANGES = [(0,100000),(100000,1100000),(1100000,2100000),(2100000,3100000),(3100000,3902344)]
CRIT_COUNTS = [1564,1732,1733,1655,727]
RANK_RANGES = [(0,100),(100,500),(500,900),(900,1300),(1300,1735)]
RANK_COUNTS = [(100,0,151659,6),(400,0,604748,7),(400,1,648806,7),
               (400,0,603475,6),(435,0,683468,9)]
def values(line):
    return {k:int(v) for k,v in re.findall(r'(\w+)=(\d+)(?:\s|$)',line)}
def words(p,width):
    raw = p.read_bytes()
    assert len(raw)%width==0
    if width==8:
        yield from (x[0] for x in struct.iter_unpack('<Q',raw))
    else:
        yield from (a+(b<<64) for a,b in struct.iter_unpack('<QQ',raw))
def merge(files,out,width):
    prev = None
    n = 0
    with out.open('wb') as f:
        for x in heapq.merge(*(words(p,width) for p in files)):
            if x!=prev:
                f.write(x.to_bytes(width,'little'))
                prev=x
                n+=1
    return n
def main():
    assert sys.byteorder=='little'
    with tempfile.TemporaryDirectory() as d:
        wd=pathlib.Path(d)
        canon=(HERE/'check_k5_canon_agent93.cpp').read_text()
        assert 'maxdeg<=5' in canon
        (wd/'canon6.cpp').write_text(canon.replace('maxdeg<=5','maxdeg<=6'))
        sources=[(wd/'canon6.cpp','canon6'),
                 (HERE/'check_k5_critical12_parents_agent93.cpp','parents'),
                 (HERE/'check_k5_critical12_agent93.cpp','critical'),
                 (HERE/'check_k5_rank12_agent93.cpp','rank')]
        for src,exe in sources:
            subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(wd/exe)],check=True)
        def run(exe,*args):
            out=subprocess.check_output([str(wd/exe),*(str(x) for x in args)],cwd=wd,text=True)
            print(out,end='',flush=True)
            return out
        run('canon6',9,6)
        assert (wd/'maxdeg6_n9.bin').stat().st_size==197867*8
        files=[]
        for i,((lo,hi),expected) in enumerate(zip(PARENT_RANGES,PARENT_COUNTS)):
            p=wd/f'parent{i}.bin'; files.append(p)
            v=values(run('parents',lo,hi,p))
            assert tuple(v[k] for k in ('calls','eligible','distinct'))==expected
        assert merge(files,wd/'p12_parents.bin',8)==3902344
        files=[]; totals={5:[0,0,0,0],6:[0,0,0,0]}
        for i,((lo,hi),expected) in enumerate(zip(CRIT_RANGES,CRIT_COUNTS)):
            p=wd/f'critical{i}.bin'; files.append(p)
            lines=run('critical',lo,hi,p).splitlines()
            assert values(lines[0])['types']==expected
            for line in lines[1:]:
                v=values(line); cap=v['cap']
                for j,k in enumerate(('parents','rootChoices','validRootPairs','criticalLabeled')):
                    totals[cap][j]+=v[k]
        assert totals=={5:[37625,15215,0,0],6:[3800439,178209385,119781971,51565]}
        assert merge(files,wd/'crit12_all.bin',16)==1735
        for (lo,hi),expected in zip(RANK_RANGES,RANK_COUNTS):
            out=run('rank',lo,hi)
            v=values(next(s for s in out.splitlines() if s.startswith('range=')))
            assert tuple(v[k] for k in ('types','bad','rows','maxcoef'))==expected
            assert v['nonunit']==v['otherBad']==0 and v['rookBad']==v['bad']
            if v['bad']:
                assert 'BAD hi=0 lo=4233660846613161952 rank=294 units=294 rook=1' in out
        print('PASS complete contraction-critical order-twelve census',flush=True)
if __name__=='__main__':
    main()
