"""Exhaustive q=8 extension of the D=4 bridge-component certificate."""
from __future__ import annotations
import argparse, json, time
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from itertools import islice
from pathlib import Path
import networkx as nx
from networkx.algorithms.graph_hashing import weisfeiler_lehman_graph_hash
import numpy as np
import nb_min_four_components34 as cert


def generate_graphs():
    parents=[g for g in nx.graph_atlas_g() if g.number_of_nodes()==7]
    if len(parents)!=1044: raise RuntimeError(f"expected 1044 parents, got {len(parents)}")
    buckets=defaultdict(list); candidates=0
    for parent in parents:
        for mask in range(1<<7):
            if mask.bit_count()<2: continue
            g=parent.copy(); g.add_node(7)
            for v in range(7):
                if mask>>v&1: g.add_edge(v,7)
            if min(dict(g.degree()).values())<2 or not nx.is_connected(g) or any(nx.bridges(g)): continue
            candidates+=1
            h=weisfeiler_lehman_graph_hash(g,iterations=8,digest_size=16)
            if not any(nx.is_isomorphic(g,old) for old in buckets[h]): buckets[h].append(g)
    graphs=[g for group in buckets.values() for g in group]
    if len(graphs)!=7403 or candidates!=78693:
        raise RuntimeError(f"unexpected census: {len(graphs)} classes from {candidates} augmentations")
    return graphs,candidates


def load_graphs(path):
    if path.exists():
        lines=[x.strip() for x in path.read_text().splitlines() if x.strip()]
        if len(lines)!=7403 or len(set(lines))!=7403: raise RuntimeError("bad graph6 cache")
        graphs=[nx.from_graph6_bytes(x.encode("ascii")) for x in lines]
        candidates=None
    else:
        graphs,candidates=generate_graphs()
        lines=[nx.to_graph6_bytes(g,header=False).decode("ascii").strip() for g in graphs]
        path.write_text("\n".join(lines)+"\n")
    for g in graphs:
        if g.number_of_nodes()!=8 or min(dict(g.degree()).values())<2 or not nx.is_connected(g) or any(nx.bridges(g)):
            raise RuntimeError("invalid graph6 topology")
    return graphs,candidates,sha256(path.read_bytes()).hexdigest()


def verify_range(graphs,start,end,batch):
    out={"start":start,"end":end,"graphs":end-start,"allocations":0,"nonroot":0,"cap_equality":0,"root":0,
         "min_nonroot":None,"min_root":None,"cutoffs":{}}
    t0=time.time()
    for ix in range(start,end):
        g=graphs[ix]; A0=[[int(g.has_edge(u,v)) for v in range(8)] for u in range(8)]
        K,k0=cert.cutoff(A0); out["cutoffs"][str(K)]=out["cutoffs"].get(str(K),0)+1
        A=np.asarray(A0,dtype=np.int64); b0=np.maximum(0,cert.D-A.sum(1))
        for total in range(k0,K):
            comp=cert.compositions(total-k0,8)
            while True:
                bs=np.asarray(list(islice(comp,batch)),dtype=np.int64)
                if len(bs)==0: break
                bs+=b0; out["allocations"]+=len(bs)
                nr,eq,rt,sn,sr=cert.verify_batch(A,bs)
                out["nonroot"]+=nr; out["cap_equality"]+=eq; out["root"]+=rt
                out["min_nonroot"]=sn if out["min_nonroot"] is None else min(out["min_nonroot"],sn)
                out["min_root"]=sr if out["min_root"] is None else min(out["min_root"],sr)
    out["seconds"]=round(time.time()-t0,2)
    if out["min_nonroot"] is not None: out["min_nonroot_normalized"]=str(Fraction(out["min_nonroot"],cert.DEN*cert.S))
    if out["min_root"] is not None: out["min_root_normalized"]=str(Fraction(out["min_root"],cert.DEN*cert.S))
    return out


def main():
    p=argparse.ArgumentParser()
    p.add_argument("--graphs-file",type=Path,default=Path("/tmp/min-four-components-q8.g6"))
    p.add_argument("--start",type=int,default=0); p.add_argument("--end",type=int,default=None)
    p.add_argument("--batch",type=int,default=2048); p.add_argument("--generate-only",action="store_true")
    p.add_argument("--output",type=Path,default=None); a=p.parse_args()
    graphs,candidates,digest=load_graphs(a.graphs_file); end=len(graphs) if a.end is None else a.end
    if not 0<=a.start<=end<=len(graphs): raise ValueError("invalid graph range")
    if a.generate_only:
        print(json.dumps({"graphs":len(graphs),"augmentations":candidates,"graph6_sha256":digest},sort_keys=True)); return
    out=verify_range(graphs,a.start,end,a.batch)
    out.update({"graph6_sha256":digest,"networkx_version":nx.__version__,"numpy_version":np.__version__})
    if a.start==0 and end==len(graphs):
        expected={"graphs":7403,"allocations":4651860,"nonroot":19511943,"cap_equality":0,"root":37214880,
                  "min_nonroot":165556052164,"min_root":339703356456}
        for k,v in expected.items():
            if out[k]!=v: raise AssertionError(f"full q=8 mismatch {k}: {out[k]} != {v}")
    payload=json.dumps(out,sort_keys=True,indent=2)
    if a.output: a.output.write_text(payload+"\n")
    print(payload)


if __name__=="__main__": main()
