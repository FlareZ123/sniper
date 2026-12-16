#!/usr/bin/env python3
"""Exact BDF kernel and census for connected simple graphs of degrees 2 and 3.

Input JSON: {"n": number_of_vertices, "edges": [[u,v], ...]}, vertices 0,...,n-1.
Usage: python branching-kernel-agent36.py graph.json
       python branching-kernel-agent36.py - < graph.json
       python branching-kernel-agent36.py --self-test

For b>0 degree-three vertices, suppress maximal degree-two paths and replace
length L>=2 by 2+((L-2)%6), using 8 instead of 2 for a suppressed loop.
Length-one paths remain length one. The simple kernel has at most 11b vertices.
The exact census uses O(n+b*3^(5b/2)) arithmetic operations, with integer counts.
For b=0 the graph is a cycle and its census is immediate.
"""
import argparse
from collections import Counter, deque
from itertools import product
import json
import sys

TERNARY=(-1,0,1)


def adjacency(n, edges):
    if not isinstance(n, int) or n < 3:
        raise ValueError("Expected at least three vertices")
    adj=[set() for _ in range(n)]
    seen=set()
    for edge in edges:
        if len(edge)!=2:
            raise ValueError("Every edge must have two endpoints")
        u,v=edge
        if not isinstance(u,int) or not isinstance(v,int) or not (0<=u<n and 0<=v<n) or u==v:
            raise ValueError("Invalid endpoint or loop in the input simple graph")
        e=tuple(sorted((u,v)))
        if e in seen:
            raise ValueError("Repeated input edge")
        seen.add(e);adj[u].add(v);adj[v].add(u)
    if any(len(ns) not in (2,3) for ns in adj):
        raise ValueError("Every vertex must have degree two or three")
    reached={0};queue=deque([0])
    while queue:
        u=queue.popleft()
        for v in adj[u]-reached:
            reached.add(v);queue.append(v)
    if len(reached)!=n:
        raise ValueError("The graph must be connected")
    return adj


def is_bipartite(adj):
    colors={0:0};queue=deque([0])
    while queue:
        u=queue.popleft()
        for v in adj[u]:
            if v in colors:
                if colors[v]==colors[u]:
                    return False
            else:
                colors[v]=1-colors[u];queue.append(v)
    return True


def is_bdf(adj, f):
    return len(f)==len(adj) and all(x in TERNARY for x in f) and all(
        f[u]+sum(f[v] for v in ns)==0 for u,ns in enumerate(adj))


def suppressed_paths(adj):
    branches=[v for v,ns in enumerate(adj) if len(ns)==3]
    if not branches:
        return branches,[]
    visited=set();paths=[]
    for start in branches:
        for first in sorted(adj[start]):
            if tuple(sorted((start,first))) in visited:
                continue
            path=[start,first]
            visited.add(tuple(sorted((start,first))))
            previous,current=start,first
            while len(adj[current])==2:
                nxt=next(v for v in adj[current] if v!=previous)
                edge=tuple(sorted((current,nxt)))
                assert edge not in visited
                visited.add(edge);path.append(nxt)
                previous,current=current,nxt
            paths.append(path)
    assert len(visited)==sum(map(len,adj))//2
    assert 2*len(paths)==3*len(branches)
    internal=[v for path in paths for v in path[1:-1]]
    assert len(internal)==len(set(internal))
    assert set(internal)==set(range(len(adj)))-set(branches)
    return branches,paths


def kernelize(n, edges):
    adj=adjacency(n,edges)
    branches,paths=suppressed_paths(adj)
    b=len(branches)
    if b==0:
        length=3+((n-3)%6)
        return {"n":length,"edges":[[i,(i+1)%length] for i in range(length)],
                "branches":[],"original_paths":[],"kernel_paths":[],
                "cycle_original_order":n}
    index={v:i for i,v in enumerate(branches)}
    new_edges=set();new_paths=[];nv=b;loops=0
    for path in paths:
        u,v=index[path[0]],index[path[-1]]
        length=len(path)-1
        if length==1:
            reduced=1
        else:
            reduced=2+((length-2)%6)
            if u==v and reduced==2:
                reduced=8
        loops+=int(u==v)
        assert length%6==reduced%6
        if u==v:
            assert reduced>=3
        target=[u]+list(range(nv,nv+reduced-1))+[v]
        nv+=reduced-1
        for a,c in zip(target,target[1:]):
            edge=tuple(sorted((a,c)))
            assert a!=c and edge not in new_edges
            new_edges.add(edge)
        new_paths.append(target)
    assert loops<=b
    assert nv<=b+6*len(paths)+loops<=11*b
    new_adj=adjacency(nv,sorted(new_edges))
    assert is_bipartite(adj)==is_bipartite(new_adj)
    return {"n":nv,"edges":[list(e) for e in sorted(new_edges)],
            "branches":branches,"original_paths":paths,"kernel_paths":new_paths,
            "suppressed_loops":loops}


def path_options(a, end, length):
    """(first-neighbor, last-neighbor, internal-weight, first-internal-phase).
    For length one there is no phase and no -a-end ternarity restriction."""
    if length==1:
        return [(end,a,0,None)]
    options=[]
    for t in TERNARY:
        third=-a-t
        if third not in TERNARY:
            continue
        period=(a,t,third)
        if period[length%3]!=end:
            continue
        weight=(-a,0,t)[length%3]
        options.append((t,period[(length-1)%3],weight,t))
    return options


def bdf_histogram(n, edges):
    adj=adjacency(n,edges)
    branches,paths=suppressed_paths(adj)
    b=len(branches)
    if b==0:
        return Counter({0:7 if n%3==0 else 1})
    index={v:i for i,v in enumerate(branches)}
    records=[(index[p[0]],index[p[-1]],len(p)-1) for p in paths]
    result=Counter()
    for labels in product(TERNARY,repeat=b):
        options=[]
        for u,v,length in records:
            available=path_options(labels[u],labels[v],length)
            if not available:
                break
            options.append(available)
        else:
            for choice in product(*options):
                sums=list(labels)
                weight=sum(labels)
                for (u,v,_),(first,last,inside,_) in zip(records,choice):
                    sums[u]+=first
                    sums[v]+=last  # For a loop both contributions reach one branch.
                    weight+=inside
                if not any(sums):
                    result[weight]+=1
    assert result[0]>=1
    assert all(result[-w]==count for w,count in result.items())
    return result


def transport_labeling(f, source_branches, source_paths,
                       target_branches, target_paths, target_n):
    """Explicit count/weight-preserving bijection for the b>0 kernels.
    Use original paths as source to contract, or reverse the arguments to lift."""
    if not source_branches:
        raise ValueError("Cycle-only instances use their separate periodic description")
    if len(source_paths)!=len(target_paths):
        raise ValueError("Mismatched path systems")
    output=[None]*target_n
    def assign(v,value):
        assert value in TERNARY
        assert output[v] is None or output[v]==value
        output[v]=value
    for u,v in zip(source_branches,target_branches):
        assign(v,f[u])
    for source,target in zip(source_paths,target_paths):
        if len(source)==2:
            assert len(target)==2
            assign(target[0],f[source[0]]);assign(target[-1],f[source[-1]])
        else:
            a,t=f[source[0]],f[source[1]]
            period=(a,t,-a-t)
            assert all(x in TERNARY for x in period)
            for i,v in enumerate(target):
                assign(v,period[i%3])
    assert all(x is not None for x in output)
    assert sum(output)==sum(f)
    return output


def direct_ternary_census(n, edges, return_vectors=False):
    """Independent exhaustive small-graph check: no suppression or recurrence."""
    adj=adjacency(n,edges)
    result=Counter();vectors=[]
    for f in product(TERNARY,repeat=n):
        if all(f[u]+sum(f[v] for v in ns)==0 for u,ns in enumerate(adj)):
            result[sum(f)]+=1
            if return_vectors:
                vectors.append(f)
    return (result,vectors) if return_vectors else result


def add_path(edges, start, end, length, next_vertex):
    interior=list(range(next_vertex,next_vertex+length-1))
    path=[start]+interior+[end]
    for u,v in zip(path,path[1:]):
        edge=tuple(sorted((u,v)))
        assert u!=v and edge not in edges
        edges.add(edge)
    return next_vertex+length-1


def theta(lengths):
    edges=set();n=2
    for length in lengths:
        n=add_path(edges,0,1,length,n)
    return n,sorted(edges)


def dumbbell(left_cycle,right_cycle,bridge_length):
    edges=set();n=2
    n=add_path(edges,0,0,left_cycle,n)
    n=add_path(edges,1,1,right_cycle,n)
    n=add_path(edges,0,1,bridge_length,n)
    return n,sorted(edges)


def stretched_k4(length):
    edges={(u,v) for u in range(4) for v in range(u+1,4)}
    edges.remove((0,1))
    n=add_path(edges,0,1,length,4)
    return n,sorted(edges)


def test_one(name,n,edges,direct=True):
    actual=bdf_histogram(n,edges)
    if direct:
        expected=direct_ternary_census(n,edges)
        assert actual==expected,(name,actual,expected)
    kernel=kernelize(n,edges)
    kernel_hist=bdf_histogram(kernel["n"],kernel["edges"])
    assert kernel_hist==actual
    if kernel["branches"] and kernel["n"]<=11:
        brute,vectors=direct_ternary_census(kernel["n"],kernel["edges"],True)
        assert brute==actual
        original_adj=adjacency(n,edges)
        for f in vectors:
            expanded=transport_labeling(f,list(range(len(kernel["branches"]))),
                kernel["kernel_paths"],kernel["branches"],kernel["original_paths"],n)
            assert is_bdf(original_adj,expanded)
            contracted=transport_labeling(expanded,kernel["branches"],
                kernel["original_paths"],list(range(len(kernel["branches"]))),
                kernel["kernel_paths"],kernel["n"])
            assert tuple(contracted)==f
    return {"case":name,"original_n":n,"kernel_n":kernel["n"],
            "branches":len(kernel["branches"]),"histogram":dict(sorted(actual.items())),
            "independent_original_enumeration":direct}


def self_test():
    records=[]
    for n in range(3,10):
        records.append(test_one("cycle "+str(n),n,[(i,(i+1)%n) for i in range(n)]))
    for lengths in [(1,2,2),(2,2,2),(1,3,3),(2,3,4),(1,4,4)]:
        n,edges=theta(lengths)
        records.append(test_one("theta "+str(lengths),n,edges))
    for values in [(3,3,1),(4,4,2),(8,3,1)]:
        n,edges=dumbbell(*values)
        records.append(test_one("dumbbell "+str(values),n,edges))
    # A long loop of length 14 must reduce to length 8, never length 2.
    n,edges=dumbbell(14,3,1)
    k=kernelize(n,edges)
    assert 8 in [len(p)-1 for p in k["kernel_paths"]]
    records.append(test_one("loop length14 ->8",n,edges,False))
    # Parallel suppressed paths retain independent phases.
    n,edges=theta((3,9,15))
    records.append(test_one("long parallel paths",n,edges,False))
    # Essential length-one exception. K4 has 19 BDFs; stretching one edge
    # to length seven excludes the two assignments with equal nonzero ends.
    n,e=stretched_k4(1)
    assert bdf_histogram(n,e)==Counter({0:19})
    records.append(test_one("K4 direct edge",n,e))
    n,e=stretched_k4(7)
    assert bdf_histogram(n,e)==Counter({0:17})
    records.append(test_one("K4 length7 exception",n,e))
    n,e=stretched_k4(19)
    assert kernelize(n,e)["n"]==10
    records.append(test_one("K4 length19 ->7",n,e,False))
    # Positive-weight regression: the 22-vertex extremizer. The full histogram
    # was independently obtained by rational full-adjacency elimination.
    edges={(0,3)};labels=[-1]*6
    for u,v in [(0,4),(0,5),(3,1),(3,2),(1,4),(4,2),(2,5),(5,1)]:
        p=len(labels);q=p+1;labels.extend((1,0))
        for a,b in [(u,p),(p,q),(q,v)]:
            edges.add(tuple(sorted((a,b))))
    assert is_bdf(adjacency(22,sorted(edges)),labels) and sum(labels)==2
    assert bdf_histogram(22,sorted(edges))==Counter({-2:2,0:15,2:2})
    records.append(test_one("positive-weight 22-vertex extremizer",22,sorted(edges),False))
    assert path_options(1,1,1) and not path_options(1,1,7)
    for row in records:
        print(json.dumps(row),flush=True)
    print(json.dumps({"status":"PASS","cases":len(records),
                      "arithmetic":"exact integers",
                      "tests":"direct original ternary enumeration, loops, parallel paths, parity, explicit bijections, length-one exception"}))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input",nargs="?",help="JSON graph file, or - for stdin")
    parser.add_argument("--self-test",action="store_true")
    args=parser.parse_args()
    if args.self_test or args.input is None:
        self_test()
        return
    if args.input=="-":
        data=json.load(sys.stdin)
    else:
        with open(args.input,encoding="utf-8") as handle:
            data=json.load(handle)
    n,edges=data["n"],data["edges"]
    histogram=bdf_histogram(n,edges)
    kernel=kernelize(n,edges)
    print(json.dumps({"branch_count":len(kernel["branches"]),
        "histogram":dict(sorted(histogram.items())),"total_BDFs":sum(histogram.values()),
        "gamma_b":max(histogram),"kernel":kernel},indent=2))


if __name__=="__main__":
    main()
