# Run after compiling edge20-small-cover-agent35.cpp. Requires NetworkX.
import collections, subprocess, sys
import networkx as nx
exe = sys.argv[1] if len(sys.argv)>1 else "./edge20"
D = collections.defaultdict(set)
for G in nx.graph_atlas_g():
    n = len(G)
    if n < 2 or not nx.is_connected(G): continue
    p = [0]*22
    alpha = 0
    for s in range(1<<n):
        if all(not ((s>>u&1) and (s>>v&1)) for u,v in G.edges):
            p[s.bit_count()] += 1
            alpha = max(alpha,s.bit_count())
    for k in range(1,min(5,n-1)+1):
        if n-alpha <= k:
            D[n,k,G.number_of_edges()].add(tuple(p))
cases = vectors = 0
for n in range(2,8):
    for k in range(1,min(5,n-1)+1):
        for m in range(n-1,n*(n-1)//2+1):
            p = subprocess.run([exe,str(n),str(k),str(m),"cover","dump"],capture_output=True,text=True)
            actual = {tuple(map(int,l.rstrip(",").split(","))) for l in p.stdout.splitlines()}
            assert actual == D[n,k,m], (n,k,m,len(actual),len(D[n,k,m]))
            assert p.returncode == 0, (n,k,m,p.stderr)
            cases += 1
            vectors += len(actual)
print("atlas cases",cases,"distinct vectors summed",vectors)
