#!/usr/bin/env python3
"""Monotone lower-representative certificate for the exact cactus closure.
Each state is a pair (elementary relation, cyclic relation). Equal elementary
relations and inclusion of the cyclic relation give a simulation preorder.
"""
from cactus_palette_automaton_agent27 import E,C,pair
from collections import defaultdict,deque
import json

def leq(x,y):return all(a&~b==0 for a,b in zip(x,y))

class Anti:
    def __init__(self):self.d=defaultdict(set)
    def add(self,A):
        a,b=A
        if not any(a):return False
        S=self.d[a]
        if any(leq(c,b) for c in S):return False
        for c in list(S):
            if leq(b,c):S.remove(c)
        S.add(b);return True
    def __contains__(self,A):return A[1] in self.d.get(A[0],())
    def __iter__(self):return ((a,b) for a,S in self.d.items() for b in S)
    def __len__(self):return sum(map(len,self.d.values()))
    def covers(self,A):return not any(A[0]) or any(leq(b,A[1]) for b in self.d.get(A[0],()))

class Closure:
    def __init__(self):
        self.tab={k:Anti() for k in ('r','b','t','p1','p2')};self.Q=deque();self.n=0
        self.add('r',(E.id,C.id))
    def add(self,k,A):
        if self.tab[k].add(A):
            self.Q.append((k,A));self.n+=1
            if k=='r':assert not E.feasible(A[0]) or C.feasible(A[1]),('BAD',A)
    def run(self):
        T=self.tab
        while self.Q:
            k,A=self.Q.popleft()
            if A not in T[k]:continue
            if k=='r':
                self.add('b',pair('edge',A));self.add('t',pair('trans',A))
                for B in list(T['b']):self.add('r',pair('combine',A,B))
            elif k=='b':
                for R in list(T['r']):self.add('r',pair('combine',R,A))
            elif k=='t':
                self.add('p1',pair('start',A))
                for j in ('p1','p2'):
                    for P in list(T[j]):self.add('p2',pair('extend',P,A))
            else:
                if k=='p2':self.add('b',pair('close',A))
                for B in list(T['t']):self.add('p2',pair('extend',A,B))
        return self
    def verify(self):
        T=self.tab;checks=0
        assert T['r'].covers((E.id,C.id));checks+=1
        for R in T['r']:
            assert not E.feasible(R[0]) or C.feasible(R[1]);checks+=1
            assert T['b'].covers(pair('edge',R));checks+=1
            assert T['t'].covers(pair('trans',R));checks+=1
            for B in T['b']:assert T['r'].covers(pair('combine',R,B));checks+=1
        for B in T['t']:assert T['p1'].covers(pair('start',B));checks+=1
        for k in ('p1','p2'):
            for P in T[k]:
                if k=='p2':assert T['b'].covers(pair('close',P));checks+=1
                for B in T['t']:assert T['p2'].covers(pair('extend',P,B));checks+=1
        return checks
if __name__=='__main__':
    M=Closure().run();print('insertions',M.n,'sizes',{k:len(v) for k,v in M.tab.items()},'closure checks',M.verify())
    with open('cactus_palette_antichain_certificate.json','w') as f:json.dump({k:sorted(v) for k,v in M.tab.items()},f,separators=(',',':'))
