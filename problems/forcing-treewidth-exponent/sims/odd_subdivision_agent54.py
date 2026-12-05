"""Independent exact regression for odd subdivisions and forcing rules."""
from spine_kernel_agent54 import Graph, graphs, bits, exact_solver, optimum, core_from_rows
from random import Random

def subdiv(g,u,v,length):
    h=g.copy(); h.adj[u]^=1<<v; h.adj[v]^=1<<u
    x=u
    for _ in range(length-1):
        y=h.add(h.shore[x]^1); h.edge(x,y); x=y
    h.edge(x,v); return h

def check(g, rules, lengths):
    n=len(g.adj); c=s=0
    for rule in rules:
        f=exact_solver(g,rule); k=optimum(g,rule)[0]
        for u in range(n):
            for v in bits(g.adj[u]):
                if v<=u: continue
                for length in lengths:
                    h=subdiv(g,u,v,length); t=exact_solver(h,rule)
                    assert optimum(h,rule)[0]==k,(g.adj,u,v,rule,length)
                    c+=1
                    for S in range(1<<n):
                        assert (f(S) is None)==(t(S) is None),(g.adj,S,u,v,rule,length)
                        s+=1
    return c,s

if __name__=='__main__':
    c=s=0
    for n in range(2,5):
        for g in graphs(n):
            x,y=check(g,['TD'],[3,5]); c+=x;s+=y
    print('TD all labelled n<=4:',c,'optima;',s,'fixed seed tests')
    c=s=0
    for z in range(1<<6):
        g=core_from_rows(z,2,3)
        x,y=check(g,['ZT','TD'],[3]); c+=x;s+=y
    print('2x3 bipartite exhaustive:',c,'optima;',s,'fixed seed tests')
    r=Random(54); c=s=0
    for _ in range(100):
        g=core_from_rows(r.randrange(512),3,3)
        x,y=check(g,['ZT','TD'],[3]); c+=x;s+=y
    print('3x3 bipartite random:',c,'optima;',s,'fixed seed tests')
    for adj,u,v,rule,want in [([16,8,56,6,5,4],2,5,'ZD',(1,2)),([56,56,8,7,3,3],0,3,'ZTD',(1,0))]:
        g=Graph();g.adj=adj;g.shore=[0]*3+[1]*3
        got=(optimum(g,rule)[0],optimum(subdiv(g,u,v,3),rule)[0]);assert got==want
        print('Noninvariance:',rule,adj,(u,v),got)
