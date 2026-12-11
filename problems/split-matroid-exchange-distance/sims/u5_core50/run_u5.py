#!/usr/bin/env python3
"""Reproduce the exact U=5 conditional core exclusion (Python 3 + C++17)."""
from collections import Counter
from pathlib import Path
import json, subprocess, tempfile
from profile5_new import census
from packing_u5 import check_graph

root = Path(__file__).resolve().parent
expected = {
    (5,'11111'):(760,7890), (5,'2111'):(206,2564), (5,'221'):(144,256),
    (7,'11111'):(341,74264), (7,'2111'):(190,107460), (7,'221'):(64,0),
    (9,'11111'):(79,0),
}
counts,_ = census(5)
assert counts == {3:72,5:383,7:193,9:19}
assert max(counts)==9
S = Counter()
models = 0
with tempfile.TemporaryDirectory() as td:
    exe = str(Path(td)/'enum')
    subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra',str(root/'enum_u5_fast.cpp'),'-o',exe],check=True)
    for n in (3,5,7,9):
        for pat in ('11111','2111','221','311','32'):
            if len(pat)>n:
                continue
            r=subprocess.run([exe,str(n),pat],check=True,text=True,capture_output=True)
            gs=[json.loads(line) for line in r.stdout.splitlines() if line.startswith('{')]
            print(r.stderr.splitlines()[-1],flush=True)
            st=Counter()
            for g in gs:
                s,w=check_graph(g,n)
                st.update(s)
                assert w is None, (g,w)
            assert (len(gs),st['cut_matchings'])==expected.get((n,pat),(0,0)),(n,pat,len(gs),st)
            print('LITERAL',n,pat,len(gs),dict(st),flush=True)
            models+=len(gs)
            S.update(st)
assert models==1784 and S['cut_matchings']==192434
assert S['row_options_empty']==189242 and S['packing_incompatible']==3192
assert S['required_domain_empty']==826 and S['packing_survivors']==0
print('PASS',models,dict(S))
