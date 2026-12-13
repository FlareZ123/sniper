#!/usr/bin/env python3
"""Independent set replay of the bi-good mixed-exchange obstruction."""
from dataclasses import dataclass
from pathlib import Path
from itertools import combinations
import sys

A,B,C,G,H,J,D,E,F,T,S,U,V=range(13)
NS=13
SHARED=frozenset(range(NS))
FZ=frozenset

def labels(mask):
    return FZ(i for i in range(mask.bit_length()) if (mask>>i)&1)

def pair_choices(row):
    # The certificate enumerates omitted labels in increasing order.
    return [row-{p} for p in sorted(row)]

def owner(rows,p):
    return next(row for row in rows if p in row)

@dataclass
class World:
    lines:list
    bases:set
    def copy(self): return World(list(self.lines),set(self.bases))
    def legal(self, row): return all(not row<=line for line,_ in self.lines)
    def add(self, line, forbid=FZ()):
        if len(line)<2: return False
        line,forbid=FZ(line),FZ(forbid)
        changed=True
        while changed:
            changed=False
            for i,(l,f) in enumerate(self.lines):
                if len(line&l)>=2:
                    line,forbid=line|l,forbid|f
                    del self.lines[i]
                    changed=True
                    break
        if line&forbid or any(b<=line for b in self.bases): return False
        self.lines.append((line,forbid))
        return True

def sync(x,y):
    changed=True
    while changed:
        changed=False
        for src,dst in [(x,y),(y,x)]:
            for b in src.bases:
                if b<=SHARED and b not in dst.bases:
                    if not dst.legal(b): return False
                    dst.bases.add(b); changed=True
            for line,forbid in src.lines:
                l,f=line&SHARED,forbid&SHARED
                if len(l)<2 or any(l<=ll and f<=ff for ll,ff in dst.lines): continue
                if not dst.add(l,f): return False
                changed=True
    return True

def pair_ok(w,rows,demands):
    for line,_ in w.lines:
        paired=set().union(*(row&line for row in rows if len(row&line)==2))
        if len(paired&demands)>1: return False
    return True

@dataclass
class Root:
    x:list
    y:list
    wx:World
    wy:World
    s_owner:frozenset


def admissible(r,wx,wy):
    # Forward tail cleanliness; all forward demand donors paired on their witnesses.
    if any({A,B}|(r.s_owner-{S})<=line for line,_ in wx.lines): return False
    if not pair_ok(wx,r.x,{D,E}) or not pair_ok(wx,r.x,{A,F,T}) or not pair_ok(wy,r.y,{A,B}): return False
    # Reverse good arc j->i: j is clean, matching; i is dirty, so c is eligible too.
    rg,rh,rc,rb,rj=(owner(r.y,p) for p in (G,H,C,B,J))
    if rg==rh or rg==r.y[1] or rh==r.y[1] or rc in (rb,r.y[0],r.y[1]): return False
    for z in (F,T):
        x,y=wx.copy(),wy.copy()
        if not y.add({A,z}|(rg-{G})|(rh-{H}),{G,H}): continue
        if not y.add(rj-{J},{J,z}): continue
        if not y.add({D,E,F,T}|(rc-{C}),{A,B,C,S}): continue
        if sync(x,y) and pair_ok(x,r.x,{D,E}) and pair_ok(x,r.x,{A,F,T}) and pair_ok(y,r.y,{A,B,C}) and pair_ok(y,r.y,{G,H}): return True
    return False


def partitions(seq):
    """Set partitions in canonical restricted-growth order, block size at most 3."""
    def rec(i,blocks):
        if i==len(seq):
            yield [FZ(b) for b in blocks]
            return
        p=seq[i]
        for j in range(len(blocks)):
            if len(blocks[j])<3:
                blocks[j].append(p)
                yield from rec(i+1,blocks)
                blocks[j].pop()
        blocks.append([p]);yield from rec(i+1,blocks);blocks.pop()
    yield from rec(0,[])


def root(kind,groups,which):
    nx=ny=NS
    def fillx(s):
        nonlocal nx
        row=FZ(s)|FZ(range(nx,nx+3-len(s)));nx+=3-len(s);return row
    def filly(s):
        nonlocal ny
        row=FZ(s)|FZ(range(ny,ny+3-len(s)));ny+=3-len(s);return row
    xi,xj=FZ({A,B,C}),FZ({G,H,J})
    xd=FZ({D,S,U}) if kind==0 else fillx({D})
    xe=fillx({E})
    xf=FZ({F,S,U}) if kind==1 else fillx({F})
    xt=fillx({T})
    own=(xd,xf,FZ({S,U,V}))[kind]
    xs=[xi,xj,xd,xe,xf,xt]+([own] if kind==2 else [])
    ys=[FZ({D,E,S}),FZ({A,F,T})]+[filly(g) for g in groups]
    wx,wy=World([],set(xs)),World([],set(ys))
    r=Root(xs,ys,wx,wy,own)
    h0={A,B}|(xd-{D})|(xe-{E})
    h1={B,C,G,H}|(xf-{F})|(xt-{T})
    if not wx.add(h0,{C,D,E}) or not wx.add(h1,{A,F,T,J}): return None
    if not wx.add({D,E,F,T},{A,B,S}) or not wx.add(own-{S},{B,S}): return None
    if not wy.add({D,E,F,T}|(owner(ys,B)-{B}),{A,B}): return None
    q=pair_choices(own)[which]
    u,v=sorted(q);yu,yv=owner(ys,u),owner(ys,v)
    if yu==yv or not wy.add((yu-{u})|(yv-{v}),q):return None
    if not sync(wx,wy) or not admissible(r,wx,wy): return None
    return r


@dataclass
class Stats:
    nodes:int=0
    branches:int=0
    leaves:int=0
    depth:int=0

class Replay:
    def __init__(self,path):self.f=Path(path).open();self.line=0;self.st=Stats()
    def read(self):
        self.line+=1
        return self.f.readline().split()
    def need(self,record):
        got=self.read()
        assert got==[str(x) for x in record],(self.line,record,got)
    def node(self,r,wx,wy,depth):
        self.st.nodes+=1;self.st.depth=max(self.st.depth,depth)
        p=self.read(); assert p[0]=='P',(self.line,p)
        goal,n=map(int,p[1:3]); assert goal in (0,1,2)
        assert 0<=n<= (6 if goal==2 else 3) and len(p)==3+5*n
        z=[list(r.x),list(r.y)];tests=[]
        for k in range(n):
            side,i,j,a,b=map(int,p[3+5*k:3+5*k+5]);assert side in (0,1) and 0<=i<j<len(z[side])
            x,y=z[side][i],z[side][j]
            assert a in x and b in y and a!=b
            x1,y1=(x-{a})|{b},(y-{b})|{a}
            assert len(x1)==len(y1)==3
            w=(wx,wy)[side];assert w.legal(x1) and w.legal(y1)
            z[side][i],z[side][j]=x1,y1
            tests.extend([(side,x1),(side,y1)])
        for i in ((0,1) if goal==2 else (goal,)):
            assert z[0][i]==z[1][i] and z[0][i]<=SHARED,(self.line,goal,z)
        any_branch=False
        for side,row in tests:
            w=(wx,wy)[side]
            if row in w.bases:continue
            x,y=wx.copy(),wy.copy()
            if (x,y)[side].add(row) and sync(x,y) and admissible(r,x,y):
                self.need(['B',side,sum(1<<p for p in row)])
                any_branch=True;self.st.branches+=1
                self.node(r,x,y,depth+1)
            assert w.legal(row);w.bases.add(row);assert sync(wx,wy)
        if not any_branch:self.st.leaves+=1
        self.need(['E'])
    def all(self,kind):
        marks=[B,C,G,H,J,U]+([V] if kind==2 else [])
        groups=list(partitions(marks));ix=excluded=0
        for gp,gs in enumerate(groups):
            for rp in range(3):
                r=root(kind,gs,rp)
                if r is None:excluded+=1;continue
                self.need(['R',ix,gp,0,rp]);ix+=1
                self.node(r,r.wx.copy(),r.wy.copy(),0)
                self.need(['Z',1])
        assert not self.read(),('trailing records',self.line)
        self.f.close()
        print(f'PASS type {kind}: groupings={len(groups)} roots={ix} excluded={excluded} nodes={self.st.nodes} branches={self.st.branches} leaves={self.st.leaves} depth={self.st.depth}')
        return len(groups),ix,excluded,self.st.nodes,self.st.branches,self.st.leaves,self.st.depth

if __name__=='__main__':
    expected=[(166,12,486,984,972,268,10),(166,12,486,1418,1406,424,11),(652,153,1803,17677,17524,5458,11)]
    for kind in range(3):
        path=f'bigood42-nobuf-{kind}-0-1000000.cert'
        assert Replay(path).all(kind)==expected[kind]
