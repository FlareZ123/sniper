from pathlib import Path
import runpy

# Reuse the established n=15 row-space construction, then widen its
# exterior-algebra dimensions for k=7 (w=8) and k=6 (w=9).
runpy.run_path("make15high.py")
s = Path("symbol15high.cpp").read_text()
replacements = [
    ("KMAX=6,PBOUND=512,LMAX=20", "KMAX=7,PBOUND=1024,LMAX=35"),
    ("vector<int> masks[7];int idx[7][64];", "vector<int> masks[8];int idx[8][128];"),
    ("vector<pair<int,int>> maps[7][6];", "vector<pair<int,int>> maps[8][7];"),
    ("unordered_set<Key,Hash> seen[7];", "unordered_set<Key,Hash> seen[8];"),
    ("long long nodes[7],dups[7],collision[7],overweight[7],good[7],branches[7],linePrime",
     "long long nodes[8],dups[8],collision[8],overweight[8],good[8],branches[8],linePrime"),
    ("idx[j]+64,-1", "idx[j]+128,-1"),
    ("r<22", "r<18"),
    ("weight.size()<22", "weight.size()<18"),
    ("q<22", "q<18"),
    ("R=W<13?22:23", "R=21"),
    ("mmax=r==22?17:15", "mmax=r==21?19:21"),
    ("int bound=9*M;", "int bound=(m<=N+5?9:25)*M;"),
    ("assert(step%p);", "if(step%p==0)continue;"),
    ("assert(d<257);",
     'if(d>=257){cout<<"WIDELINE d="<<d<<" r="<<weight.size()<<" w="<<W<<" m="<<m<<" B=";for(int b:B)cout<<b<<\',\';cout<<\'\\n\'<<flush;return;}'),
]
for old, new in replacements:
    if old not in s:
        raise SystemExit("missing expected source fragment: " + old)
    s = s.replace(old, new)
Path("symbol15low.cpp").write_text(s)
