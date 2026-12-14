#!/usr/bin/env python3
"""Literal terminal completion for the sole residual charged base at E=1.
Requires one unrepresented q=1 group for Q>=6. Exactly one pure five-link
must lower D from 2; 3-links and triangles would increase D. Four-links
are defect-neutral, at most two per pair by safe compression.
"""
from one_complete import *

def link(g,a,b,L):
    gg=g.copy();prev=a
    for _ in range(L-1):
        u=addv(gg);edge(gg,prev,u);prev=u
    if not add_edge_safe(gg,prev,b):return None
    return gg

def saturated(g):
    N=len(g);allv=(1<<N)-1
    for u in range(N):
        paths=pathmask(g,u,5)
        if paths != (allv & ~(g[u]|1<<u)):return False
    return True

def complete_terminal(line,stat):
    i,case,g,H,T,B,C,Q,mq,far,maxfar=json.loads(line);H={int(k):v for k,v in H.items()};T={int(k):v for k,v in T.items()}
    # Check literal structure, not merely case number or ledger counts.
    assert Q==5 and mq==6 and D(g,T)==2 and len(B)==1 and not C and maxfar==0
    assert len(g)==9 and len(mandatory(T))==1 and len(free_marks(T))==5
    assert sorted(T.values())==['A','A','A','F','F','S'] and g[B[0]].bit_count()==2
    for h in range(2):
        gg=g.copy();HH=H.copy();TT=T.copy();a=newmark(gg,HH,TT,h,'L');b=newmark(gg,HH,TT,h,'F');edge(gg,a,b)
        assert D(gg,TT)==2 and c6free(gg)
        # Add ears before building links. They contribute zero to D.
        base=add_ears(gg);F=free_marks(TT);M=mandatory(TT)
        # 5-link endpoints require external paths of lengths 2 and 3.
        # No omitted link of length >=4 can supply either.
        for u,v in combinations(F,2):
            if not path(base,u,v,2) or not path(base,u,v,3) or path(base,u,v,1):continue
            g5=link(base,u,v,5)
            if g5 is None:continue
            stat['five_options']+=1
            # Four-link endpoints require external 3-path, and no existing
            # 2-path (C6). A 4-path must be present in base or supplied by
            # the other parallel 4-link. It cannot traverse the 5-link.
            options=[]
            for x,y in combinations(F,2):
                if HH[x]==HH[y] or path(base,x,y,2) or not path(base,x,y,3):continue
                options.append((x,y,(0,1,2) if path(base,x,y,4) else (0,2)))
            def rec(j,g,chosen):
                if j==len(options):
                    stat['terminal']+=1
                    # Check required 4-path outside the 5-link, which cannot
                    # use a proper segment of the link. Literal saturation
                    # below subsumes this condition, so no additional prune.
                    # Principal exterior must be connected (ears excluded).
                    P=((1<<len(g))-1)&~3
                    for e in range(len(gg),len(base)):P&=~(1<<e)
                    if not is_connected(g,P):stat['disconnected']+=1;return
                    full=g.copy()
                    for a in M:
                        z=addv(full);edge(full,a,z)
                    assert 3*(sum(x.bit_count() for x in full)//2)-4*len(full)+3==1
                    if saturated(full):
                        print('COUNTEREXAMPLE',json.dumps({'h':h,'five':(u,v),'four':chosen,'edges':edges(full)}),flush=True);raise AssertionError('survivor')
                    stat['unsaturated']+=1;return
                x,y,counts=options[j]
                for count in counts:
                    gx=g
                    for _ in range(count):
                        gx=link(gx,x,y,4)
                        if gx is None:break
                    if gx is not None:rec(j+1,gx,chosen+[(x,y,count)])
            rec(0,g5,[])

def main():
    ap=argparse.ArgumentParser();ap.add_argument('inputs',nargs='+');args=ap.parse_args();stat=Counter();lines=[]
    for p in args.inputs:lines.extend(l for l in open(p) if l.strip())
    assert len(lines)==2
    for line in lines:complete_terminal(line,stat)
    print('TERMINAL',dict(stat),flush=True)
if __name__=='__main__':main()
