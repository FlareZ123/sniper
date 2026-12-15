#!/usr/bin/env python3
"""Generate the maximal-cut variant from the pinned layered source.
The original default replay remains byte-identical.
"""
from pathlib import Path
import hashlib
p=Path("transactional_layered_agent138.cpp")
b=p.read_bytes()
assert hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()=="fe0162c062891ea758be9f73dedfe520863cb7e3"
s=b.decode()
s=s.replace("vector<int>cutWeight(gs);","vector<char>frozen(gs);vector<int>cutWeight(gs);")
s=s.replace("assert(!f.bfs());for(int i=0;i<gs;i++)cutWeight[i]+=f.level[i]>=0;f.labels();","assert(!f.bfs());f.labels();for(int i=0;i<gs;i++){frozen[i]=f.dist[i]<0;cutWeight[i]+=frozen[i];}")
s=s.replace("(f.level[x]>=0)+(f.level[y]>=0)","frozen[x]+frozen[y]")
s=s.replace("if(k>=0&&f.level[k]<0)pcharge=0","if(k>=0&&!frozen[k])pcharge=0")
s=s.replace("(f.level[it.b]>=0)+(f.level[it.c]>=0)","frozen[it.b]+frozen[it.c]")
s=s.replace("LAYERROUND","MAXCUTROUND").replace("VERIFIED LAYERED","VERIFIED MAXCUT")
s=s.replace("layerbest","maxbest").replace("layercut","maxcut")
b=s.encode()
assert hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()=="33bd691747664339a8d0ea1b65a6f6696ba95c6c"
Path("transactional_maxcut_agent138.cpp").write_bytes(b)
