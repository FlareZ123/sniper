"""Independent Review A, exact A100 certificate replay.
Run from the dossier sims directory at the frozen source revision.
Requires Python 3 and a C++17 g++ compiler with UBSan.
"""
import concurrent.futures, hashlib, subprocess, gzip, tempfile
from pathlib import Path
from plrs_global_cutoff_agent100 import all_order,finite_filter
root=Path(__file__).resolve().parent
def gitblob(data):
    return hashlib.sha1(("blob %d\0"%len(data)).encode()+data).hexdigest()
raw=(root/"plrs_global_search100.cpp.gz").read_bytes()
assert gitblob(raw)=="e87ac8d1118ec6b7d565faa7a68b33748bab1632"
src=gzip.decompress(raw)
assert gitblob(src)=="321c91593b6b45014d92dabad13692961ed97aab"
assert hashlib.sha256(src).hexdigest()=="794fc7706b48ee7371e9c3cca1718322453ef2f1d76eddfdca65ea29ff4ebf89"
assert gitblob((root/"plrs_global_cutoff_agent100.py").read_bytes())=="f979f16ac785845df25bcc99da8653aec457db1e"
assert all_order()=={"weighted":209,"mass":179,"moment":32}
counts,jobs=finite_filter()
assert counts=={"basic":1182,"weighted_mass":313,"dual":5780,"survive":761}
jobs=sorted(jobs)
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/"search.cpp"; p.write_bytes(src)
    exe=Path(d)/"search"
    subprocess.run(["g++","-std=c++17","-O2","-fsanitize=undefined","-fno-sanitize-recover=all",str(p),"-o",str(exe)],check=True)
    def run(job):
        p=subprocess.run([str(exe),*map(str,job)],check=True,capture_output=True,text=True)
        assert not p.stderr,(job,p.stderr)
        row=tuple(map(int,p.stdout.strip().split(",")))
        assert row[:3]==job and row[3:6]==(1,0,7) and len(row)==17 and row[10]==0 and row[8]==row[9],row
        return row
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        rows=list(pool.map(run,jobs))
a="".join(",".join(map(str,row))+"\n" for row in rows).encode()
digest=hashlib.sha256(a).hexdigest()
print("SHA256",digest,"rows",len(rows),"totals",tuple(map(sum,zip(*(r[6:] for r in rows)))))
assert digest=="1186b5dce2180760ee5f7588f742be043e24cc142d6190fa62218f8103611958"
print("PASS")
