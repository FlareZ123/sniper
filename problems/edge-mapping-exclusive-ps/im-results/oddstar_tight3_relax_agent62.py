#!/usr/bin/env python3
"""Necessary local SAT model for tight k=3 D=0 residual paired cycles.
Vertices 0..n-1 residual at hub n. Each leaf saturated or deficit-one.
Known host edges and image hits are existential; unmodeled external vertices
and slots are relaxed. If a valid configuration exists, it satisfies the CNF.
"""
from itertools import combinations
import sys
from pathlib import Path

class CNF:
    def __init__(self):self.names={};self.cl=[]
    def v(self,*key):
        if key not in self.names:self.names[key]=len(self.names)+1
        return self.names[key]
    def add(self,*a):
        a=set(a)
        if any(-x in a for x in a):return
        self.cl.append(tuple(sorted(a,key=lambda x:(abs(x),x))))
    def imp(self,guards,*cl):self.add(*(-x for x in guards),*cl)
    def atmost(self,xs,k,guard=(),key=()):
        # Sequential threshold DP: S(i,j) is true if prefix has >=j true.
        if k<0:self.imp(guard);return
        if len(xs)<=k:return
        if k==0:
            for x in xs:self.imp(guard,-x)
            return
        prev={}
        for i,x in enumerate(xs):
            cur={}
            for j in range(1,min(k+1,i+1)+1):
                y=self.v('cnt',*key,i,j);cur[j]=y
                if j==1:self.imp(guard+ (x,),y)
                if j in prev:self.imp(guard+(prev[j],),y)
                if j>1 and j-1 in prev:self.imp(guard+(x,prev[j-1]),y)
            prev=cur
        self.imp(guard,-prev[k+1])
    def iffand(self,y,xs):
        for x in xs:self.add(-y,x)
        self.add(y,*(-x for x in xs))
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {len(self.names)} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def make(lens, maxunsat=None, tight=True, sat_charge=True, degree=True):
    n=sum(lens);h=n;V=range(n+1);L=range(n);C=CNF();p={};s={};start=0
    for l in lens:
        for i in range(l):p[start+i]=start+(i-1)%l;s[start+i]=start+(i+1)%l
        start+=l
    t={i:s[s[i]] for i in L}
    U=lambda i:C.v('unsat',i)
    N=lambda i,j:C.v('edge',*sorted((i,j)))
    F=lambda i,j,w:C.v('hit',*sorted((i,j)),w)
    R=lambda i,j:C.v('res',i,j)
    G=lambda i,j,k:C.v('group',i,*sorted((j,k)))
    Z=lambda i,j:C.v('second',i,j)
    A=lambda i,k,j:C.v('charged',i,k,j)
    S=lambda i,k,j:C.v('cross',i,k,j)
    B=lambda i,j:C.v('unit',i,j)
    for i in L:
        C.add(N(h,i));C.add(-R(i,h));C.add(F(h,i,t[i]))
        # z_i may be outside the known residual set (encoded by j=h, a sentinel).
        allowed=[j for j in L if j not in {i,p[i],s[i],t[i],p[p[i]]}]+[h]
        C.add(*(Z(i,j) for j in allowed))
        C.atmost([Z(i,j) for j in allowed],1,key=('z',i))
        for j in L:
            if j==i:continue
            if j!=t[i]:
                if j in allowed:C.add(-F(h,i,j),Z(i,j));C.add(F(h,i,j),-Z(i,j))
                else:C.add(-F(h,i,j))
        # Exact known vertices in H_i(v).
        for j in L:
            if j==i:continue
            if j in {p[i],s[i],t[i]}:C.add(G(i,h,j))
            elif j in allowed:C.add(-G(i,h,j),Z(i,j));C.add(G(i,h,j),-Z(i,j))
            else:C.add(-G(i,h,j))
        # Prescribed image known endpoints. Outside sentinel contributes none.
        def fix(a,b,known,guard=()):
            C.imp(guard,N(a,b))
            for w in V:
                if w not in (a,b):C.imp(guard,F(a,b,w) if w in known else -F(a,b,w))
        fix(i,s[i],{h,t[i]})
        for j in allowed:
            fix(i,t[i],{p[i]}|({j} if j!=h else set()),(Z(i,j),))
            if j!=h:fix(i,j,{p[i],s[i]},(Z(i,j),))
        # No reciprocal arcs between full-cycle good leaves.
    for i,j in combinations(L,2):C.add(-F(h,i,j),-F(h,j,i))
    # Alpha(R_h)<=n/4: every independent 4-set would have at most 4 cross slots.
    for Q in combinations(L,n//4+1):
        C.add(*(F(h,i,j) for i in Q for j in Q if i!=j))
    # Every active source edge has at most two known image endpoints.
    for i,j in combinations(V,2):
        xs=[F(i,j,w) for w in V if w not in (i,j)]
        C.atmost(xs,2,key=('image',i,j))
        for x in xs:C.add(-x,N(i,j))
    for i in L:
        O=[j for j in V if j!=i]
        for j in O:
            C.add(-R(i,j),N(i,j));C.add(-R(i,j),U(i))
        if degree:C.atmost([R(i,j) for j in O],4,key=('q',i))
        for j,k in combinations(O,2):
            g=G(i,j,k);a=F(i,j,k);b=F(i,k,j)
            C.add(-g,N(i,j));C.add(-g,N(i,k));C.add(-g,-R(i,j));C.add(-g,-R(i,k))
            C.add(-g,a,b);C.add(-g,-a,-b)
            C.add(-a,R(i,j),g);C.add(-b,R(i,k),g)
            if degree:C.add(-R(i,j),-R(i,k),a,b)
        for j,k,l in combinations(O,3):
            a,b,c=G(i,j,k),G(i,j,l),G(i,k,l)
            C.add(-a,-b,c);C.add(-a,-c,b);C.add(-b,-c,a)
        for j in O:C.atmost([G(i,j,k) for k in O if k!=j],4,key=('groupsize',i,j))
        # Residual-source cross or missed known slots use at most two slots at k=1.
        cross=[]
        for k in O:
            for j in O:
                if j==k:continue
                x=S(i,k,j);C.iffand(x,[R(i,k),F(i,k,j),-R(i,j)]);cross.append(x)
        if degree:C.atmost(cross,2,key=('crosscount',i))
    if maxunsat is not None:C.atmost([U(i) for i in L],maxunsat,key=('maxunsat',))
    if tight:
        for j in L:
            terms=[F(h,i,j) for i in L if i!=j and t[i]!=j] # extras only
            for i in L:
                if i==j:continue
                qs=[]
                for k in V:
                    if k in (i,j):continue
                    # Charge if residual-source hit; at saturated target require source
                    # is in K5 at opposite center. Hub is always good at leaves, but
                    # residual at hub, so a residual-source edge to hub cannot arise
                    # (R(i,h)=false). Omit those zero terms.
                    if k==h:continue
                    a=A(i,k,j);r=R(i,k);f=F(i,k,j);w=R(k,i)
                    C.add(-a,r);C.add(-a,f);C.add(-a,U(j),-w)
                    C.add(a,-r,-f,-U(j));C.add(a,-r,-f,w)
                    qs.append(a)
                b=B(i,j);C.add(-R(i,j),*qs,b)
                terms+=qs+[b]
            # Base indegree one from step-two cycle already charged.
            C.atmost(terms,1,(U(j),),key=('D',j))
            if sat_charge:C.atmost(terms,3,(-U(j),),key=('c',j))
    return C

if __name__=='__main__':
    lens=tuple(map(int,sys.argv[1].split(',')))
    cap=int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2]!='none' else None
    path=sys.argv[3] if len(sys.argv)>3 else '/tmp/oddstar.cnf'
    C=make(lens,cap)
    C.write(path)
    print('lens',lens,'cap',cap,'variables',len(C.names),'clauses',len(C.cl),'path',path)
    if len(sys.argv)>4 and sys.argv[4]=='names':Path(path+'.names').write_text('\n'.join(f'{v} {k!r}' for k,v in C.names.items()))
