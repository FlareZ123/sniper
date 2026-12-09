"""Verify the manuscript's literal n=7 table, which differs from the bundle."""
import json
import re
from collections import defaultdict
from fractions import Fraction
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Assertions must be enabled')
root = Path(__file__).resolve().parent
source = root if (root/'quintic_graph_search_agent60.py').is_file() else root.parent
sys.path.insert(0, str(source))
import quintic_graph_search_agent60 as q
D = 72484601807725632
if D != 2**6 * 3**6 * 7**8 * 29 * 9293:
    raise ValueError('Denominator factorization')
text = (source/'terminal-quintic-square-graph-certificates-agent60.md').read_text()
rows = re.findall(r'^\|\s*(\d+)\s*\|\s*(\d+)\s*\|\s*([^|]+)\|\s*$',text,re.M)
if [int(i) for i,a,edges in rows] != list(range(1,16)):
    raise ValueError('Literal table row coverage')
actual = defaultdict(Fraction)
for i,a,edges in rows:
    triples=[]
    for token in edges.strip().split(','):
        match = re.fullmatch(r'\s*([1-7])([1-7])([²³]?)\s*',token)
        if match is None:
            raise ValueError(token)
        u,v,m = match.groups()
        triples.append((int(u)-1,int(v)-1,{'':1,'²':2,'³':3}[m]))
    size = 1+max(max(u,v) for u,v,m in triples)
    adj = [[0]*size for _ in range(size)]
    for u,v,m in triples:
        adj[u][v] += m
        adj[v][u] += m
    flat = tuple(adj[u][v] for u in range(size) for v in range(u+1,size))
    if sum(flat) != 10 or max(map(sum,adj)) > 4:
        raise ValueError(('Invalid table graph',i))
    for lam,c in q.graph_coefficients((size,flat),include_ones=True).items():
        actual[lam] += Fraction(int(a),D)*c
expected = q.target_coefficients(n=7,include_ones=True)
coordinates = set(actual)|set(expected)
if any(actual.get(lam,0) != expected.get(lam,0) for lam in coordinates):
    raise ValueError('Literal table identity fails')
print(json.dumps({'verdict':'PASS','literal_manuscript_table_rows':15,
                  'full_coordinates':len(coordinates),'denominator':D,
                  'distinct_from_compact_n7_certificate':True},indent=2))
