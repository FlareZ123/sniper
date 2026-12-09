"""All one-vertex extensions of the forced (4,4,5) core configurations."""
from collections import Counter
import json,time
from check_core_small import core_graphs,adj_graph,dominating_pairs
from check_core12_plus2 import two_turn,mask_choices,verify_two_turn_certificate

def run():
    counts=Counter(); corecounts=Counter(); examples=[];start=time.monotonic()
    groups=[list(range(4)),list(range(4,8)),list(range(8,13))]
    for kind,A,B,C in core_graphs(5,corecounts):
        base=adj_graph(A,B,C,5);counts['cores']+=1
        for p,own in enumerate(groups):
            external=[v for v in range(13) if v not in own]
            for mask in mask_choices(external):
                counts['extensions']+=1
                adj=base[:]+[1<<13]
                for v in range(13):
                    if v in own or mask>>v&1:adj[13]|=1<<v;adj[v]|=1<<13
                if dominating_pairs(adj):counts['dominating_pair']+=1;continue
                cert=two_turn(adj)
                if cert:
                    verify_two_turn_certificate(adj,cert)
                    counts['two_turn']+=1;continue
                raise ValueError(('no two-turn certificate',A,B,C,p,mask,adj))
    return {'counts':dict(counts),'core_counts':dict(corecounts),'examples':examples,'seconds':time.monotonic()-start}

if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
