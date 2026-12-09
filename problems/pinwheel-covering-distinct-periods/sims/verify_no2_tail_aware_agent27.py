#!/usr/bin/env python3
"""Replay the tail-aware no-period-2 finite bridge of Agent27.
Pinned Agent14 C++ verifier; all changes are finite-domain restrictions,
threshold constants, a sound early rotation, and removal of old count checks.
The final positive-certificate assertion and every word check are retained.
"""
from fractions import Fraction as Q
from pathlib import Path
from collections import Counter, deque
import hashlib, subprocess, sys, tempfile

PIN = "348681cdd41358307f61b1c26047acb743ca57e0"
T = Q(61, 50)
CASES = [
    (11, False, 5779, 23, 9, 0),
    (12, False, 15709, 33, 11, 0),
    (13, True, 43586, 152, 88, 0),
    (14, False, 121565, 445, 147, 0),
    (15, False, 332071, 993, 263, 0),
    (16, False, 904096, 2376, 454, 1),
]

def once(s, old, new):
    assert s.count(old) == 1, old
    return s.replace(old, new)

def source_for(src, m, cap_three):
    t = T - min(Q(1,10), Q(1,m-1))
    s = once(src, "NUM=115676,DEN=100000",
             f"NUM={t.numerator},DEN={t.denominator}")
    s = once(s, "if(d>=L&&foldable(a,false))",
             f"if(n>={m}){{pruned++;return;}}\n    if(d>=L&&foldable(a,false))")
    s = once(s, "for(int p=3;p<20;p++)", f"for(int p=3;p<{m};p++)")
    s = once(s, "for(int p=last;p<=20;p++)", f"for(int p=last;p<={m};p++)")
    if cap_three:
        old = "++a[p]; dfs(a,p,d+L/p,dp+L/(p-(p>10)),n+1); --a[p];"
        s = once(s, old, "if(p==3&&a[p]) continue; " + old)
    for old in ("assert(visited==49202701 && pruned==17620088 && residual.size()==125065);",
                "assert(next.size()==16663);", "assert(next.size()==1160);"):
        s = once(s, old, "")
    s = once(s, "assert(next.empty());cout",
             'for(const auto& b:next){print(b);cout<<endl;} assert(next.empty());cout')
    return s, t

def certify_old_weight_obstruction():
    # 3,4,4,6,11,19 is genuinely noncoverable, not just a failed heuristic.
    # Canonical timer graph forgets identities only within the equal-period pair.
    P = (3,4,4,6,11,19)
    start = (0,)*len(P)
    todo, adj = deque([start]), {start: None}
    while todo:
        s = todo.popleft()
        out = []
        for i,p in enumerate(P):
            if s[i]: continue
            t = [max(0,z-1) for z in s]
            t[i] = p-1
            t[1:3] = sorted(t[1:3])
            t = tuple(t)
            out.append(t)
            if t not in adj:
                adj[t] = None
                todo.append(t)
        adj[s] = out
    indeg = Counter(t for out in adj.values() for t in out)
    q = deque(s for s in adj if indeg[s] == 0)
    removed = 0
    while q:
        s = q.popleft()
        removed += 1
        for t in adj[s]:
            indeg[t] -= 1
            if indeg[t] == 0: q.append(t)
    assert len(adj) == removed == 1429
    assert sum(map(len,adj.values())) == 2052
    assert sum((Q(1,p-(p>10)) for p in P),Q()) == Q(52,45)
    print("PASS old-weight obstruction, 1429 states, 2052 edges, acyclic")

def main():
    source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name("verify_no_period_two_agent14.cpp")
    data = source.read_bytes()
    assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest() == PIN
    certify_old_weight_obstruction()
    with tempfile.TemporaryDirectory() as td:
        for m, cap3, nodes, residual, after_lane, after_cycle in CASES:
            s,t = source_for(data.decode(),m,cap3)
            cpp = Path(td)/"test.cpp"
            exe = Path(td)/"test"
            cpp.write_text(s)
            subprocess.run(["g++","-O3","-std=c++17",str(cpp),"-o",str(exe)],check=True)
            out = subprocess.run([str(exe)],capture_output=True,text=True,check=True)
            print("CAP",m,"threshold",t,"at-most-one-period-3",cap3)
            print(out.stdout,end="")
            assert f"ENUMERATION {nodes} " in out.stdout
            assert f"maximal residual {residual}\n" in out.stdout
            assert f"LANES accepted {residual-after_lane} residual {after_lane}\n" in out.stdout
            assert f"CYCLES accepted {after_lane-after_cycle} residual {after_cycle}\n" in out.stdout
            assert f"HYBRID accepted {after_cycle} residual 0\n" in out.stdout
            assert "PASS NO-PERIOD-TWO BOUNDED LEMMA" in out.stdout
    assert Q(28919,25000)+Q(1,16) < T
    print("PASS TAIL-AWARE FINITE BRIDGE")

if __name__ == "__main__":
    main()
