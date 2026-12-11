"""Replay the ten-center admissible span certificate (standard C++17 and Python 3)."""
import pathlib
import subprocess
import tempfile
import re
HERE = pathlib.Path(__file__).resolve().parent
RANGES = [(0,100000),(100000,400000),(400000,700000),(700000,1000000),(1000000,1249973)]
EXPECTED = [(92248,69628,15107046,768,342,8261,6895,2216787,5),
            (293878,259039,47562596,3064,1638,20815,18983,6168461,6),
            (288390,266016,47680071,1973,582,7470,6587,2111967,5),
            (292198,277553,56020969,1729,326,4795,4195,1341672,6),
            (245021,236869,42683408,836,103,1170,894,295123,6)]
KEYS = ['conn4','cut4','roots','contractFilter','minroots','pairs','tested','rows','maxcoef']
def main():
    with tempfile.TemporaryDirectory() as d:
        wd = pathlib.Path(d)
        for src,exe in [('check_k5_canon_agent93.cpp','canon'),('check_k5_lift_order10_agent93.cpp','lift')]:
            subprocess.run(['g++','-O3','-std=c++17',str(HERE/src),'-o',str(wd/exe)],check=True)
        subprocess.run([str(wd/'canon'),'10','5'],cwd=wd,check=True)
        assert (wd/'maxdeg5_n10.bin').stat().st_size == 1249973*8
        for (lo,hi),expected in zip(RANGES,EXPECTED):
            out = subprocess.check_output([str(wd/'lift'),str(lo),str(hi)],cwd=wd,text=True)
            print(out,end='',flush=True)
            vals = {k:int(v) for k,v in re.findall(r'(\w+)=(\d+)(?:\s|$)',out)}
            assert vals['parents']==hi-lo and vals['bad']==vals['doubleReserve']==0
            assert tuple(vals[k] for k in KEYS)==expected
            assert vals['unique']==vals['tested'] and vals['duplicates']+vals['unique']==vals['pairs']
        print('PASS ten-center integral admissible span certificate',flush=True)
if __name__=='__main__':
    main()
