"""Acquire the public House of Graphs 50v cyclically-5-connected permutation-snark list.
Fail closed unless 88,916 distinct valid 50-vertex graph6 records are present."""
import gzip, hashlib, re, sys, urllib.request, urllib.parse
from pathlib import Path
BASE='https://houseofgraphs.org'
N=88916
def get(u):
    req=urllib.request.Request(u,headers={'User-Agent':'Mathematical-research catalogue replay'})
    with urllib.request.urlopen(req,timeout=60) as f:return f.read(50_000_000)
def valid(raw):
    if raw[:2]==b'\x1f\x8b':raw=gzip.decompress(raw)
    lines=raw.splitlines()
    if lines and lines[0].startswith(b'>>graph6<<'):
        lines[0]=lines[0][10:]
    lines=[x for x in lines if x]
    if len(lines)!=N or len(set(lines))!=N:return None
    if not all(len(x)==206 and x[0]==113 and all(63<=b<=126 for b in x) for x in lines):return None
    return b'\n'.join(lines)+b'\n'
paths=[]
for stem in ['Permutation_graphs.50.05.sn.cyc5.g6','50v_cyc5.g6','50v_cyc5_snarks.g6']:
    paths.extend('/data/snarks/permutation/'+stem+s for s in ['.gz',''])
try:
    page=get(BASE+'/meta-directory/snarks').decode()
    files=re.findall(r'<script[^>]+src=["\']([^"\']+)["\']',page)
    for f in files:
        js=get(urllib.parse.urljoin(BASE,f)).decode(errors='replace')
        if '88916' in js:
            for m in re.finditer('88916',js):
                print('Source table context:',js[max(0,m.start()-350):m.end()+350],flush=True)
        for p in re.findall(r'["\'](/data/[^"\']+?\.g6(?:\.gz)?)["\']',js):
            if '50' in p and ('cyc5' in p.lower() or 'permut' in p.lower()):paths.insert(0,p)
except Exception as e: print('Could not inspect frontend:',repr(e),flush=True)
for path in dict.fromkeys(paths):
    u=urllib.parse.urljoin(BASE,path)
    # Do not download the billion-record all-snarks catalogue.
    if 'cyc4' in path.lower() or 'all' in path.lower():continue
    print('Trying',u,flush=True)
    try:
        raw=get(u);data=valid(raw)
        if data is None:print('Not expected catalogue; bytes',len(raw),flush=True);continue
        sha=hashlib.sha256(data).hexdigest()
        Path('catalogue50.g6').write_bytes(data)
        Path('catalogue50-source.txt').write_text(f'URL {u}\nrows {N}\nsha256-normalized {sha}\nsha256-download {hashlib.sha256(raw).hexdigest()}\n')
        print(Path('catalogue50-source.txt').read_text(),flush=True)
        sys.exit(0)
    except Exception as e:print(repr(e),flush=True)
raise SystemExit('No validated catalogue; no theorem claimed.')
