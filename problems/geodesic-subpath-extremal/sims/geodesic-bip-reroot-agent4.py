#!/usr/bin/env python3
"""Pinned prior sources, exact fresh small-order seed, reroot/handshake extension."""
from pathlib import Path
import argparse, hashlib, subprocess, tempfile

here = Path(__file__).resolve().parent
pins = {
    'geodesic-bip-local-agent34.cpp': '31a1a75dc6d2bc58667aadae381cc1423bc11de2',
    'geodesic-twin-bisection-agent34.cpp': 'da6f3530da8c11b788de3285063a16db30fee627',
    'geodesic-bip-frontier-add-agent34.cpp': 'cc678b49263caa4690173db7520a469580cd69ec',
    'geodesic-bip-twin-prefix-agent4.cpp': '477a326ee95aef769b5421cfb74cd367724fd0fb',
    'geodesic-bip-column-sequential-agent4-output.txt': '4a95f459b17e307dda33d6411c5683a6c09b20cf',
    'geodesic-half-square-agent18-output.txt': '84425b25f2ed87a2819006687ad889e15f73a20d',
}
for name, pin in pins.items():
    data = (here / name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == pin, name

def patch(s, old, new):
    assert s.count(old) == 1, (old, s.count(old))
    return s.replace(old, new)

def extend(s):
    # Retain exact old search and all its conservative fallback behavior.
    s=patch(s,'nocut[1]=cutvertexub(q,p,PT,M)<K;}','nocut[1]=cutvertexub(q,p,PT,M)<K;initdegrees();}')
    s=patch(s,' struct MT {int mask,good;I f,q;};',' struct MT {int mask,good;I f,q;};\n'+(here/'geodesic-bip-reroot-agent4.inc').read_text())
    s=patch(s,'if(cap<=incumbent||J0+tail(Q,mq,L)+W*P<gap)return 0;',
        'if(cap<=incumbent||J0+tail(Q,mq,L)+W*P<gap||cap<mindegroot[h^(depth&1)][pc(H.adj[0])])return 0;\n  if(!otherroots(H,h,i,j,cap,d0,d1,feedback))return 0;')
    a,b=s.index(' I weightedroot('),s.index(' Pair jroots(')
    t=s[a:b]
    t=patch(t,'I cap=1+L1.full;','I cap=min(1+L1.full,olddeg[h][a]);if(cap<mindegroot[h][a])continue;')
    t=patch(t,'if(own==1){ans=max(ans,cap);continue;}','if(own==1){recorddegree(h,a,cap);ans=max(ans,cap);continue;}')
    t=patch(t,'if(hi<b)continue;auto rb=', 'if(hi<b)continue;auto allowed=sumsallowed(1-h,a,b);auto colok=[&](int d){return degupper(h,d,d+opp-a)>0;};auto rb=')
    t=patch(t,'if(joint(v.Q,v.hq,v.W)<gap)continue;I R=rb(S,low);if(R<=ans)continue;',
      'if(joint(v.Q,v.hq,v.W)<gap)continue;bool ok=true;for(int z:v.rowsizes)if(!degupper(1-h,z+1,z+1))ok=false;for(int z:v.colsizes)if(!colok(z))ok=false;if(!ok)continue;I R=rb(S,low);if(R<mindegroot[h][a])continue;recorddegree(h,a,R);if(R<=ans)continue;')
    t=patch(t,'if(R>ans&&b<=8)R=metricstart','if(R>ans)R=metricstart')
    t=patch(t,'if(S>hi||(cols&&!W))return;I R=rb(S,ds[0]);if(R<=ans||joint(Q,hq,W)<gap)return;',
      'if(S>hi||!allowed[S]||(cols&&!W))return;I R=rb(S,ds[0]);if(R<mindegroot[h][a]||joint(Q,hq,W)<gap)return;')
    t=patch(t,'lb.joint[(a-1)*S]})<gap)return;ans=max(ans,R);return;',
      'lb.joint[(a-1)*S]})<gap)return;recorddegree(h,a,R);ans=max(ans,R);return;')
    t=patch(t,'if(S+(b-k)*z>hi)break;int w=0;', 'if(S+(b-k)*z>hi)break;if(!colok(z))continue;int w=0;')
    t=patch(t,'else{for(int S=b;S<=hi;S++){int low=', 'else{for(int S=b;S<=hi;S++){if(!allowed[S])continue;int low=')
    t=patch(t,'I R=rb(S,low);if(!lb.common.empty())', 'I R=rb(S,low);if(R<mindegroot[h][a])continue;if(!lb.common.empty())')
    t=patch(t,'<gap)continue;}ans=max(ans,R);}}}}','<gap)continue;}recorddegree(h,a,R);ans=max(ans,R);}}}}')
    s=s[:a]+t+s[b:]
    s=patch(s,'Pair jroots(I d0,I d1,bool fb){auto [x,y]=roots(d0,d1,fb);return {min(x,weightedroot(0,d0,d1,fb)),min(y,weightedroot(1,d0,d1,fb))};}', '''Pair jroots(I d0,I d1,bool fb){auto [x,y]=roots(d0,d1,fb);degreechanged=false;for(int h=0;h<2;h++)newdeg[h].assign(olddeg[h].size(),0);x=min(x,weightedroot(0,d0,d1,fb));y=min(y,weightedroot(1,d0,d1,fb));if(fb){x=min(x,d0);y=min(y,d1);}for(int h=0;h<2;h++)for(int a=1;a<(int)olddeg[h].size();a++){I z=min({olddeg[h][a],newdeg[h][a],h?y:x});if(z<olddeg[h][a])degreechanged=true;olddeg[h][a]=z;}handshake();x=min(x,*max_element(olddeg[0].begin(),olddeg[0].end()));y=min(y,*max_element(olddeg[1].begin(),olddeg[1].end()));return {x,y};}''')
    s=patch(s,'while(p*x+q*y>=target){auto [u,v]=S.jroots(x,y,true);','int rounds=0;while(p*x+q*y>=target){if(++rounds>24)return false;auto [u,v]=S.jroots(x,y,true);')
    s=patch(s,'if(u==x&&v==y)return false;x=u;y=v;','if(u==x&&v==y&&!S.degreechanged)return false;x=u;y=v;')
    return s

parser=argparse.ArgumentParser()
parser.add_argument('first',type=int,nargs='?',default=29)
parser.add_argument('last',type=int,nargs='?',default=30)
parser.add_argument('--refine',action='store_true')
args=parser.parse_args()
assert 20<=args.first<=args.last<=30
base=(here/'geodesic-bip-local-agent34.cpp').read_text()
addon=(here/'geodesic-bip-frontier-add-agent34.cpp').read_text()
ours=extend((here/'geodesic-bip-twin-prefix-agent4.cpp').read_text())
seed=[]
for line in (here/'geodesic-bip-column-sequential-agent4-output.txt').read_text().splitlines():
    n,*rest=line.split(); n=int(n)
    if 15<=n<=19:
        seed.append(str(n)) # exact Director/A18 classifications, unique canonical split
    elif 20<=n<=30:
        seed.append(' '.join([str(n)]+[x[2:] for x in rest if x.startswith('p=')]))
assert [int(x.split()[0]) for x in seed]==list(range(15,31))
with tempfile.TemporaryDirectory() as td:
    cpp,exe=Path(td)/'reroot.cpp',Path(td)/'check'
    (Path(td)/'seed.txt').write_text('\n'.join(seed)+'\n')
    cpp.write_text(base[:base.rindex('int main()')]+addon+ours)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe),str(args.first),str(args.last),str(int(args.refine))],cwd=td,check=True)
