"""Literal component parities for the proposed incompatible-oo radical form."""
def incompatible_component_parities(pi,mask):
    N=len(pi);starts=[2*i+((mask>>i)&1) for i in pi]
    A=[(2*i+1,2*((i+1)%N)) for i in range(N)]
    B=[(starts[i]^1,starts[(i+1)%N]) for i in range(N)]
    graph=[[] for _ in range(2*N)]
    for kind,edges in ((0,A),(1,B)):
        for i,(u,v) in enumerate(edges):
            graph[u].append((v,kind,i));graph[v].append((u,kind,i))
    comp={};parts=[]
    for start in range(2*N):
        if start in comp:continue
        idx=len(parts);verts=[];todo=[start]
        while todo:
            u=todo.pop()
            if u in comp:continue
            comp[u]=idx;verts.append(u)
            todo.extend(v for v,_,_ in graph[u])
        parts.append(verts)
    ca=comp[0];cb=comp[starts[0]]
    oa=(len(parts[ca])//2)%2;ob=(len(parts[cb])//2)%2
    o=sum((len(verts)//2)%2 for verts in parts)
    cat=('so' if oa else 'se') if ca==cb else ('oo' if oa and ob else ('ee' if not oa and not ob else 'eo'))
    assert not ((cat=='se' and o==0) or (cat=='oo' and o==2))
    bits=[]
    for idx,verts in enumerate(parts):
        if idx not in (ca,cb):
            if len(verts)%4==2:continue
            root=min(verts);initial=0;name='e'
        elif cat=='se':root=0;initial=1;name='k'
        elif cat in ('so','ee'):continue
        elif idx==ca:
            if not oa:continue
            root=0;initial=1;name='a'
        else:
            if not ob:continue
            root=starts[0];initial=0;name='b'
        labels={};todo=[(root,initial)]
        while todo:
            u,x=todo.pop()
            if u in labels:
                assert labels[u]==x,(pi,mask,idx,u,x,labels[u])
                continue
            labels[u]=x
            for v,kind,edgeid in graph[u]:
                flip=int(edgeid!=N-1) if kind==0 else int(edgeid==N-1)
                todo.append((v,x^flip))
        bit=sum(labels[u] for u in verts if (u//2)%2==0)%2
        if name=='k':bit^=labels[starts[0]]
        bits.append((name,bit,len(verts)//2))
    return tuple(bits),cat,o,len(parts)

def component_parities(pi,mask):
    bits,cat,o,l=incompatible_component_parities(pi,mask)
    assert cat=='oo' and o>=4
    return bits
