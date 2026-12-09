#!/usr/bin/env python3
"""Exact explicit routing certificates; no search or third-party dependency.

Reconstruct both actual line graphs and every bag. The companion module checks
edge coverage, all occurrence subtrees, and the decomposition-tree axioms.
"""
import argparse
import importlib.util
from itertools import combinations
import json
from pathlib import Path

MODULE_PATH=Path(__file__).with_name('actual-subset-certificate-agent76.py')
SPEC=importlib.util.spec_from_file_location('agent76_actual_subset',MODULE_PATH)
CERT=importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(CERT)


def explicit_tree(q,root_groups):
    branches=[]
    for arm,roots in enumerate(root_groups):
        leaves=list(range(q*(arm+1),q*(arm+2)))
        t=[leaves[0],leaves[1]]
        for leaf in leaves[2:]:
            t=[t,leaf]
        for root in roots:
            t=[t,root]
        branches.append(t)
    # The last pair is the trivalent center; the outer root is a harmless
    # degree-two node inserted on the edge leading to the first branch.
    return [branches[0],[branches[1],branches[2]]]


def certify(tree,n,copies,model):
    edges=[]
    next_id=n
    leaves=[]
    def unpack(t):
        nonlocal next_id
        if isinstance(t,int):
            leaves.append(t)
            return t
        assert isinstance(t,list) and len(t)==2
        a,b=map(unpack,t)
        v=next_id
        next_id+=1
        edges.extend([(v,a),(v,b)])
        return v
    root=unpack(tree)
    assert sorted(leaves)==list(range(n)) and next_id==2*n-1
    adj=[[] for _ in range(next_id)]
    for u,v in edges:
        adj[u].append(v)
        adj[v].append(u)
    assert all(len(adj[i])==1 for i in range(n))
    assert all(len(adj[i]) in (2,3) for i in range(n,next_id))
    bags=[set() for _ in adj]
    for e,(u,v,*_) in enumerate(copies):
        predecessor={u:None}
        queue=[u]
        for w in queue:
            if w==v:
                break
            for z in adj[w]:
                if z not in predecessor:
                    predecessor[z]=w
                    queue.append(z)
        assert v in predecessor
        w=v
        while w is not None:
            bags[w].add(e)
            w=predecessor[w]
    lf_edges=[(i,j) for i,j in combinations(range(len(copies)),2)
              if set(copies[i][:2])&set(copies[j][:2])]
    lf_check=CERT.verify_tree_decomposition(len(copies),lf_edges,bags,edges)
    branches=model['line_minor_branchsets']
    # For each subdivided uv edge, use the zv edge on the entire original
    # route and add the uz edge only at the u-leaf. Every endpoint clique and
    # every subdivision adjacency is then represented; check all axioms below.
    g_bags=[{branches[e][-1] for e in bag} for bag in bags]
    for e,(u,v,*_) in enumerate(copies):
        if len(branches[e])==2:
            g_bags[u].add(branches[e][0])
    gedges=model['edges']
    lg_edges=[(i,j) for i,j in combinations(range(len(gedges)),2)
              if set(gedges[i])&set(gedges[j])]
    lg_check=CERT.verify_tree_decomposition(len(gedges),lg_edges,g_bags,edges)
    return {'nested_tree':tree,'root':root,'tree_edges':edges,
            'core_line_bags':[sorted(b) for b in bags],
            'core_route_loads':list(map(len,bags)),'core_line_check':lf_check,
            'simple_line_bags':[sorted(b) for b in g_bags],
            'simple_line_loads':list(map(len,g_bags)),'simple_line_check':lg_check}


def main(output):
    n,f20=CERT.build_core(5,1,2)
    g35=CERT.simple_model(5,f20)
    c20=certify(explicit_tree(5,[[0,1],[2,3],[4]]),n,f20,g35)
    assert c20['core_line_check']['width']==19
    assert c20['simple_line_check']['width']==19
    assert c20['simple_line_loads'][:5]==[9]*5
    n,f16=CERT.build_core(4,2,3)
    g88=CERT.simple_model(4,f16,True)
    c16=certify(explicit_tree(4,[[0,1],[2],[3]]),n,f16,g88)
    assert c16['core_line_check']['width']==23
    assert c16['simple_line_check']['width']==23
    result={'status':'PASS','method':'explicit arm caterpillars with grouped roots; exact graph checks',
            'attribution':'Agent76 author-level exact-value strengthening; independent review pending',
            'F20_G35':c20,'F16_G88':c16}
    with open(output,'w') as stream:
        json.dump(result,stream,indent=2,sort_keys=True)
        stream.write('\n')
    print(json.dumps({'status':'PASS','output':output,
                      'F20_line_width':19,'G35_line_width':19,
                      'F16_line_width':23,'G88_line_width':23,
                      'G35_line_edges_checked':c20['simple_line_check']['edges_covered'],
                      'G88_line_edges_checked':c16['simple_line_check']['edges_covered']}))


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--output',default='exact-routing-certificate-agent76.json')
    main(p.parse_args().output)
