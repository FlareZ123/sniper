#!/usr/bin/env python3
"""Replay the affine group census and independently check a twisted witness."""
import itertools
import json
from pathlib import Path
import re
import subprocess
import tempfile
COUNTS = {
'2':(0,0,0),'3':(1,16,0),'4':(1,58,0),'2,2':(2,158,23),
'5':(3,294,6),'6':(1,696,35),'D3':(2,6498,330),'7':(5,5365,59),
'8':(3,25251,906),'4,2':(4,43932,3832),'2,2,2':(5,50202,6257),
'D4':(4,279357,11006),'Dic2':(4,220073,3460),'9':(5,106630,1939),
'3,3':(7,160886,4516),'10':(3,417840,8431),'D5':(4,5521144,128614),
'11':(9,2512125,19730),'12':(3,15146448,377680),'6,2':(5,20045167,895498),
'D6':(5,247204913,6064243),'A4':(4,192898072,1558203),'Dic3':(5,231278577,1598206)}
def require(ok,msg):
    if not ok: raise RuntimeError(msg)
def bits(mask):
    while mask:
        b=mask&-mask
        yield b.bit_length()-1
        mask^=b
def check_positive(path):
    D=json.loads(path.read_text())
    n=D['order'];m=n//3;N=D['adjacency_closed'];A,B,C=D['relations'];p=D['phi']
    require(n==39 and D['group']=='13' and p==[2*x%13 for x in range(13)] and (A,B,C)==(19,133,19),'positive control')
    require(len(N)==n and D['clique_parts']==[x//m for x in range(n)],'shape')
    full=(1<<n)-1
    require(all(0<=w<=full for w in N),'adjacency mask')
    for x,y in itertools.product(range(n),repeat=2):
        i,a=divmod(x,m);j,b=divmod(y,m)
        if i==j:yes=True
        else:
            if i>j:i,j,a,b=j,i,b,a
            yes=bool({(0,1):A,(0,2):B,(1,2):C}[i,j]>>((b-(p[a] if (i,j)==(1,2) else a))%m)&1)
        require(bool(N[x]>>y&1)==yes,'adjacency formula')
    reached=1
    while True:
        new=0
        for r in bits(reached):new|=N[r]
        if new==reached:break
        reached=new
    require(reached==full,'connected')
    P=list(itertools.combinations_with_replacement(range(n),2))
    masks=D['losing_robber_masks']
    require(len(masks)==len(P)==780,'placement count')
    K=dict(zip(P,masks));R={}
    for (a,b),k in K.items():
        require(0<k<=full and not k&(N[a]|N[b]),'safe nonempty')
        r=0
        for z in bits(k):r|=N[z]
        R[a,b]=r
    moves=0
    for (a,b),k in K.items():
        for x,y in itertools.product(bits(N[a]),bits(N[b])):
            require(not k&~R[min(x,y),max(x,y)],'kernel closure')
            moves+=1
    require(moves==281580,'move count')
    print('positive control PASS',len(K),moves)
def main():
    src=Path(__file__).with_name('affine_rotation_search_agent50.cpp')
    with tempfile.TemporaryDirectory() as tmp:
        td=Path(tmp);exe=td/'search'
        subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG',str(src),'-o',str(exe)],check=True)
        for group,expected in COUNTS.items():
            r=subprocess.run([str(exe),group,'-1','0','12',str(td/'unexpected.json')],capture_output=True,text=True,check=True)
            lines=[l for l in r.stdout.splitlines() if l.startswith('COMPLETE ')]
            require('ALL NONIDENTITY CLASSES COMPLETE group='+group in r.stdout,group+' completion')
            got=(len(lines),sum(int(re.search(r'\bunits=(\d+)',l)[1]) for l in lines),sum(int(re.search(r'\bgames=(\d+)',l)[1]) for l in lines))
            require(got==expected,(group,got,expected))
            require(not (td/'unexpected.json').exists(),group+' unexpected witness')
            print(group,*got,'PASS',flush=True)
        path=td/'positive.json'
        r=subprocess.run([str(exe),'13','-1','3','3',str(path)],capture_output=True,text=True)
        require(r.returncode==10 and 'FOUND class=1 A=19 B=133 C=19' in r.stdout,'positive execution')
        check_positive(path)
        print('ALL PASS:',tuple(sum(t[i] for t in COUNTS.values()) for i in range(3)))
if __name__=='__main__':main()
