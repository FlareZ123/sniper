"""Apply after extracting three81_edgeless_sources.tar.gz and, for marked-zero, after applying its original source delta.

Cyclic connectors may have b=k=1 (one port). Singleton B with k=1
remains rejected by the core-degree >=2 check. Update oracle ledger.
"""
from pathlib import Path
p=Path("local.cpp")
s=p.read_text()
old="for(k=max(b,2);k<=8;k++)"
new="for(k=b;k<=8;k++)"
assert s.count(old)==1
p.write_text(s.replace(old,new))
q=Path("oracle.py")
t=q.read_text()
if "==771" in t:
 q.write_text(t.replace("==771","==863"))
else:
 assert "==2" in t
