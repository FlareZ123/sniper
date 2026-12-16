"""Exact scan of Holt-Royle catalogue; requires C++17 and network for public data."""
import argparse
import gzip
import hashlib
import pathlib
import subprocess
import tarfile
import tempfile
import time
import urllib.request

COUNTS = [0,1,2,2,4,3,8,4,14,9,22,8,74,14,56,48,286,36,380,60,1214,240,816,188,15506,464,4236,1434,25850,1182,46308,2192,677402,6768,132580,11150,1963202,14602,814216,48462,13104170,52488,9462226,99880,39134640,399420,34333800,364724]
SOURCE = pathlib.Path(__file__).with_name('vertex_transitive_cost57.cpp')

def download(n, output):
    urls = [f'https://zenodo.org/records/4010122/files/alltrans{n}.tar?download=1',
            f'https://zenodo.org/api/records/4010122/files/alltrans{n}.tar/content']
    for url in urls:
        try:
            request = urllib.request.Request(url, headers={'User-Agent':'Graph census reproducibility research (Holt-Royle 2020)'})
            h = hashlib.sha256()
            with urllib.request.urlopen(request, timeout=60) as r, output.open('wb') as f:
                while chunk := r.read(1 << 20):
                    h.update(chunk); f.write(chunk)
            print('ARCHIVE', n, h.hexdigest(), output.stat().st_size, flush=True)
            return
        except Exception as e:
            print('DOWNLOAD FAILED', url, repr(e), flush=True)
    raise RuntimeError(f'No archive for order {n}')

def scan(n, path, exe):
    start = time.monotonic()
    count = 0
    with tarfile.open(path, 'r:*') as archive:
        with subprocess.Popen([str(exe)], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=False) as p:
            assert p.stdin is not None and p.stdout is not None
            for member in archive:
                if not (member.isfile() and member.name.endswith('.gz')):
                    continue
                stream = archive.extractfile(member)
                assert stream is not None
                with gzip.GzipFile(fileobj=stream) as f:
                    for raw in f:
                        line = raw.strip()
                        if not line or line == b'>>graph6<<':
                            continue
                        assert line[0] == n+63
                        p.stdin.write(line+b'\n'); count += 1
            p.stdin.close()
            output = p.stdout.read().decode()
            assert p.wait() == 0
    print(output, end='', flush=True)
    assert count == COUNTS[n], (n,count,COUNTS[n])
    summary = output.splitlines()[-1].split()
    assert summary[:3] == ['ORDER',str(n),'TOTAL'] and int(summary[3]) == count
    assert sum(int(x.split(':')[1]) for x in summary[6:]) == int(summary[5])
    print('COMPLETE',n,count,round(time.monotonic()-start,2),flush=True)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('orders', nargs='+', type=int)
    parser.add_argument('--archive-dir',type=pathlib.Path)
    args=parser.parse_args()
    with tempfile.TemporaryDirectory() as td:
        td=pathlib.Path(td); exe=td/'vt'
        subprocess.run(['g++','-O3','-std=c++17',str(SOURCE),'-o',str(exe)],check=True)
        for n in args.orders:
            assert 10<=n<=47
            path=(args.archive_dir or td)/f'alltrans{n}.tar'
            if args.archive_dir is None: download(n,path)
            scan(n,path,exe)
            if args.archive_dir is None: path.unlink()
if __name__=='__main__':main()
