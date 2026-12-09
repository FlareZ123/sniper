#!/usr/bin/env python3
"""Build and replay exact marked-vertex PW2 minimal-fort certificate."""
from collections import Counter,deque
from itertools import product
from pathlib import Path
import importlib.util
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("pw2base",HERE/"pathwidth-two-agent49.py")
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
OPS=base.PW2

def build():
    tabs=[[[base.local(s,op,b)for s in range(32)]for b in (0,1)]for op in OPS]
    states=[];idmap={};q=deque()
    def reg(s):
        if s not in idmap:idmap[s]=len(states);states.append(s);q.append(s)
        return idmap[s]
    init=[[reg(s)for s in base.initial(e)]for e in (0,1)]
    trans=[]
    while q:
        s=q.popleft();row=[]
        for tab in tabs:
            targets=[base.advance(s,tab,b)for b in (0,1)]
            row.append(tuple(reg(t)if t is not None else -1 for t in targets))
        trans.append(row)
    acc=[base.accepting(s)for s in states]
    good={i for i,x in enumerate(acc)if x}
    while True:
        ng=good|{i for i,row in enumerate(trans)if any(t in good for ts in row for t in ts)}
        if ng==good:break
        good=ng
    cls=[int(a)if i in good else -1 for i,a in enumerate(acc)]
    while True:
        ids={};ncls=[]
        for i,row in enumerate(trans):
            if i not in good:ncls.append(-1);continue
            sig=(cls[i],tuple(tuple(cls[t]if t>=0 and cls[t]>=0 else -1 for t in ts)for ts in row))
            ncls.append(ids.setdefault(sig,len(ids)))
        if len(set(ncls))==len(set(cls)):break
        cls=ncls
    K=len(ids);ma=[False]*K;mt=[None]*K
    for i,c in enumerate(ncls):
        if c<0:continue
        row=[tuple(ncls[t]if t>=0 and ncls[t]>=0 else -1 for t in ts)for ts in trans[i]]
        if mt[c] is not None:assert mt[c]==row and ma[c]==acc[i]
        ma[c]=acc[i];mt[c]=row
    raw_init=[[ncls[i]for i in ids0]for ids0 in init]
    perm=[None]*K
    for i,c in enumerate(ncls):
        if c<0:continue
        k=ncls[idmap[base.swap_state(states[i])]]
        assert perm[c] is None or perm[c]==k
        perm[c]=k
    assert all(perm[perm[i]]==i for i in range(K))
    opperm=[OPS.index((1-r if r<2 else 2,e1,e0))for r,e0,e1 in OPS]
    for i in range(K):
        assert ma[perm[i]]==ma[i]
        for op,ts in enumerate(mt[i]):
            assert tuple(perm[t]if t>=0 else -1 for t in ts)==mt[perm[i]][opperm[op]]
    stats=(len(states),len(good),K,sum(ma))
    assert stats==(5471,435,125,44)
    return raw_init,mt,tuple(map(int,ma)),perm

class MarkCert:
    def __init__(self):
        self.raw,self.T,self.a,self.perm=build()
        self.K=len(self.a);self.A=[i for i,x in enumerate(self.a)if x]
        self.init=[[],[]]
        for raw in self.raw:
            v=[0]*self.K
            for t in raw:
                if t>=0:v[t]+=1
            self.init[0].append(tuple(v))
            for j in (0,1):
                q=[0]*self.K
                for t,bits in zip(raw,product((0,1),repeat=2)):
                    if t>=0:q[t]+=3-bits[j]
                self.init[1].append(tuple(q))
    def step(self,v,op,mark=False):
        r=[0]*self.K
        for i,c in enumerate(v):
            if c:
                for b,j in enumerate(self.T[i][op]):
                    if j>=0:r[j]+=c*((3-b)if mark else 1)
        return tuple(r)
    def back(self,v,op,mark=False):
        return tuple(sum(v[j]*((3-b)if mark else 1)for b,j in enumerate(self.T[i][op])if j>=0)for i in range(self.K))
    def output(self,v):return sum(v[i]for i in self.A)
    def closure(self,initial):
        mins=set();q=deque();generated=0
        def insert(t):
            nonlocal mins,generated
            generated+=1
            if any(base.le(s,t)for s in mins):return
            mins={s for s in mins if not base.le(t,s)}
            mins.add(t);q.append(t)
        for t in initial:insert(t)
        while q:
            b=q.popleft()
            if b not in mins:continue
            for op in range(len(OPS)):insert(self.back(b,op))
            assert generated<100000
        B=tuple(sorted(mins))
        for b in B:
            for op in range(len(OPS)):
                assert any(base.le(d,self.back(b,op))for d in B)
        return B,generated
    def backward(self):
        B1,g1=self.closure([self.a])
        seeds=[self.back(b,op,True)for b in B1 for op in range(len(OPS))]
        B0,g0=self.closure(seeds)
        assert any(base.le(b,self.a)for b in B1)
        for v in seeds:assert any(base.le(b,v)for b in B0)
        self.B=[B0,B1]
        stats=[(len(B0),g0,max(map(max,B0))),(len(B1),g1,max(map(max,B1)))]
        assert stats==[(1014,14916,22),(213,2617,6)]
        return stats
    def brute(self,limit=5):
        def edge(a,u,v):
            a[u]|=1<<v;a[v]|=1<<u
        def mf(a):
            out=[]
            for F in range(1,1<<len(a)):
                if any(F&g==g for g in out):continue
                if all(F>>i&1 or (a[i]&F).bit_count()!=1 for i in range(len(a))):out.append(F)
            return out
        descriptions=marks=0
        def rec(v,qs,a,active):
            nonlocal descriptions,marks
            fs=mf(a);descriptions+=1
            assert self.output(v)==len(fs)
            for i,q in enumerate(qs):
                assert self.output(q)==3*len(fs)-sum(F>>i&1 for F in fs)
                marks+=1
            if len(a)==limit:return
            for op,(r,e0,e1)in enumerate(OPS):
                w=len(a);b=a+[0]
                if e0:edge(b,active[0],w)
                if e1:edge(b,active[1],w)
                na=list(active)
                if r<2:na[r]=w
                rec(self.step(v,op),[self.step(q,op)for q in qs]+[self.step(v,op,True)],b,tuple(na))
        for e,v in enumerate(self.init[0]):
            a=[0,0]
            if e:edge(a,0,1)
            rec(v,self.init[1][2*e:2*e+2],a,(0,1))
        assert mf([12,44,3,3,32,18])==[12,19]
        assert (descriptions,marks)==(3770,18508)
        return descriptions,marks
    def export(self,path):
        with open(path,"w")as f:
            def line(xs):f.write(" ".join(map(str,xs))+"\n")
            line([self.K,len(OPS)])
            line(self.perm);line(self.a)
            for i in range(self.K):line([t for ts in self.T[i]for t in ts])
            for p in (0,1):
                line([len(self.B[p])])
                for b in self.B[p]:line(b)
                line([len(self.init[p])])
                for v in self.init[p]:line(v)

def main():
    c=MarkCert()
    print("ordered automaton 5471/435/125/44")
    print("backward certificates",c.backward())
    print("direct marked comparisons",c.brute(),flush=True)
    with tempfile.TemporaryDirectory()as d:
        path=Path(d)/"input.txt";exe=Path(d)/"verify"
        c.export(path)
        subprocess.run(["g++","-O3","-std=c++17",str(HERE/"pathwidth-two-marked-agent49.cpp"),"-o",str(exe)],check=True)
        subprocess.run([str(exe),str(path),"18"],check=True)
if __name__=="__main__":main()
