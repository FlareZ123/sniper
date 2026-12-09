#!/usr/bin/env python3
"""One exact k=2 check of the analytic hub-margin switch-distance theorem."""
import itertools as it
import json

def construction(k):
    S=range(k)
    T=range(k,2*k)
    core=lambda i,j:2*k+i*k+j
    arcs=set()
    for i in range(k):
        for j in range(k):
            arcs.update(((i,k+j),(k+j,core(i,j)),(core(i,j),i)))
    return arcs,core

def switch(arcs,a,b,x,y):
    if a==x or b==y:return None
    old={(a,b),(x,y)}
    new={(a,y),(x,b)}
    if not old<=arcs or new&arcs or any(u==v for u,v in new):return None
    return (arcs-old)|new

def margins(arcs,n,subset):
    row=[0]*n
    col=[0]*n
    for a,b in arcs:
        if a in subset and b in subset:
            row[a]+=1
            col[b]+=1
    return tuple(row[i] for i in sorted(subset)),tuple(col[i] for i in sorted(subset))

def degrees(arcs,n):
    row=[0]*n;col=[0]*n
    for a,b in arcs:row[a]+=1;col[b]+=1
    return tuple(row),tuple(col)

def potential(arcs,k):
    sign=lambda v:1 if v<k else -1
    return sum(sign(a)-sign(b) for a,b in arcs if a<2*k and b<2*k)

def undirected_degrees(edges,n):
    d=[0]*n
    for a,b in edges:d[a]+=1;d[b]+=1
    return tuple(d)

def check():
    k=2;h=k//2;n=k*k+2*k
    arcs,core=construction(k)
    H=set(range(2*k));C=set(range(2*k,n))
    baseline=degrees(arcs,n)
    expected=(k,)*(2*k)+(1,)*(k*k)
    assert baseline==(expected,expected)
    assert margins(arcs,n,C)==((0,)*(k*k),(0,)*(k*k))
    all_edges=list(it.combinations(range(2*k),2))
    graphical={undirected_degrees([e for bit,e in enumerate(all_edges) if mask>>bit&1],2*k)
               for mask in range(1<<len(all_edges))}
    legal_neighbors=set()
    largest_potential_change=0
    for (a,b),(x,y) in it.combinations(sorted(arcs),2):
        out=switch(arcs,a,b,x,y)
        if out is None:continue
        legal_neighbors.add(frozenset(out))
        delta=abs(potential(out,k)-potential(arcs,k))
        largest_potential_change=max(largest_potential_change,delta)
        assert delta<=2
        r,c=margins(out,n,H)
        assert not(r in graphical and c in graphical)
    trace=[potential(arcs,k)]
    for i in range(h):
        out=switch(arcs,i,2*k-1,k+i,core(i,i))
        assert out is not None
        arcs=out
        assert degrees(arcs,n)==baseline
        trace.append(potential(arcs,k))
    for i in range(h):
        out=switch(arcs,k-1,k+i,core(i,i),i)
        assert out is not None
        arcs=out
        assert degrees(arcs,n)==baseline
        trace.append(potential(arcs,k))
    row_edges=set(it.combinations(range(k),2))|{(h+i,k+i) for i in range(h)}
    col_edges=set(it.combinations(range(k,2*k),2))|{(i,k+h+i) for i in range(h)}
    row,col=margins(arcs,n,H)
    assert row==undirected_degrees(row_edges,2*k)
    assert col==undirected_degrees(col_edges,2*k)
    assert margins(arcs,n,C)==((0,)*(k*k),(0,)*(k*k))
    assert trace==[8,6,4]
    return {'k':k,'vertices':n,'arcs':len(arcs),
            'legal_one_switch_neighbors':len(legal_neighbors),
            'one_switch_targets':0,'largest_absolute_potential_change':largest_potential_change,
            'potential_trace':trace,'final_H_row':row,'final_H_column':col,
            'global_degrees_preserved':True,'core_internal_margins_zero':True,
            'status':'all exact k=2 checks passed',
            'scope':'Finite illustration only; the all-even-k theorem has an analytic proof.'}

if __name__=='__main__':
    print(json.dumps(check(),indent=2,sort_keys=True))

