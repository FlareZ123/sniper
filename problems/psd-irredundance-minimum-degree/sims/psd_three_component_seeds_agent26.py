"""Generate the three input sets for the exact C++ diagnostic.
Usage (Python 3 + NetworkX 3.6.1):
  python psd_three_component_seeds_agent26.py > seeds.txt
  python psd_three_component_seeds_agent26.py glued > glued.txt
  python psd_three_component_seeds_agent26.py inflated > inflated.txt
  g++ -O3 -std=c++17 psd_three_component_recovery_agent26.cpp -o check
  ./check 2603112 5000 < seeds.txt
  ./check 2603112 0 < glued.txt
  ./check 2603112 0 < inflated.txt
The trials are finite diagnostics, not a census beyond the atlas seeds.
"""
import sys
import networkx as nx

EXAMPLES = [
    [290,49,216,180,398,203,36,60,17],
    [1328,1328,664,180,143,203,544,60,1027,68,259],
    [544,2408,376,1110,2156,151,542,1056,6,65,136,18],
]

def emit(i, a):
    print(i, len(a), *a)

def edge(a,i,j):
    a[i] |= 1<<j
    a[j] |= 1<<i

def main():
    mode = sys.argv[1] if len(sys.argv)>1 else "standard"
    if mode == "standard":
        for i,G in enumerate(nx.graph_atlas_g()):
            if G.number_of_nodes()>=3 and nx.is_biconnected(G):
                emit(i,[sum(1<<j for j in G.neighbors(k)) for k in range(len(G))])
        for i,a in enumerate(EXAMPLES,2000):
            emit(i,a)
    elif mode in ("glued","inflated"):
        for v in range(11):
            a = EXAMPLES[1][:]+[0,0]
            for i,j in [(v,11),(v,12),(11,12)]:
                edge(a,i,j)
            if mode=="inflated":
                nb=a[v]|(1<<v)
                a.append(nb)
                for i in range(13):
                    if nb>>i&1:
                        a[i]|=1<<13
            emit((3000 if mode=="glued" else 4000)+v,a)
    else:
        raise ValueError(mode)

if __name__=="__main__":
    main()
