"""Replay all exact certificates for the below-two PLRS completeness proof."""
import argparse
import concurrent.futures
import csv
import gzip
import hashlib
from pathlib import Path
import subprocess
import tempfile
from plrs_global_cutoff_agent100 import all_order, finite_filter

HERE=Path(__file__).resolve().parent
SOURCE=HERE/'plrs_global_search100.cpp.gz'
LEDGER=HERE.parent/'im-results'/'plrs_global_search100.csv.gz'
SOURCE_SHA='794fc7706b48ee7371e9c3cca1718322453ef2f1d76eddfdca65ea29ff4ebf89'
LEDGER_SHA='1186b5dce2180760ee5f7588f742be043e24cc142d6190fa62218f8103611958'

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--jobs',type=int,default=4)
    parser.add_argument('--sanitize',action='store_true')
    args=parser.parse_args()
    assert args.jobs>=1
    source=gzip.decompress(SOURCE.read_bytes())
    ledger=gzip.decompress(LEDGER.read_bytes())
    assert hashlib.sha256(source).hexdigest()==SOURCE_SHA
    assert hashlib.sha256(ledger).hexdigest()==LEDGER_SHA
    assert all_order()=={'weighted':209,'mass':179,'moment':32}
    count,jobs=finite_filter()
    assert count=={'basic':1182,'weighted_mass':313,'dual':5780,'survive':761}
    jobs=sorted(jobs)
    assert len(set(jobs))==len(jobs)==761
    with tempfile.TemporaryDirectory() as tmp:
        d=Path(tmp);cpp=d/'search.cpp';exe=d/'search'
        cpp.write_bytes(source)
        flags=['-O2','-fsanitize=undefined','-fno-sanitize-recover=all'] if args.sanitize else ['-O3']
        subprocess.run(['g++','-std=c++17',*flags,str(cpp),'-o',str(exe)],check=True)
        def run(job):
            p=subprocess.run([str(exe),*map(str,job)],check=True,capture_output=True,text=True)
            assert not p.stderr,(job,p.stderr)
            row=tuple(map(int,p.stdout.strip().split(',')))
            assert len(row)==17 and row[:3]==job and row[3:6]==(1,0,7)
            assert row[10]==0 and row[8]==row[9]
            return row
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            rows=list(pool.map(run,jobs))
    assert [r[:3] for r in rows]==jobs
    actual=''.join(','.join(map(str,row))+'\n' for row in rows).encode()
    assert actual==ledger
    totals=tuple(map(sum,zip(*(r[6:] for r in rows))))
    assert totals==(26623437,2,2,2,0,90,0,511,14478331,1843157,0)
    print('PASS',len(rows),'exact parameter rows',totals,'sha256',LEDGER_SHA,'sanitize',args.sanitize)

if __name__=='__main__':main()
