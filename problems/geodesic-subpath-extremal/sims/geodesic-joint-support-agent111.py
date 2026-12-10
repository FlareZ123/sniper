#!/usr/bin/env python3
"""Experimental combined support-clique / all-layer joint frontier, exact arithmetic."""
import argparse, hashlib, subprocess, tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
pins={
 'geodesic-bip-local-agent34.cpp':'31a1a75dc6d2bc58667aadae381cc1423bc11de2',
 'geodesic-twin-bisection-agent34.cpp':'da6f3530da8c11b788de3285063a16db30fee627',
 'geodesic-bip-frontier-add-agent34.cpp':'cc678b49263caa4690173db7520a469580cd69ec',
 'geodesic-bip-support-fourth-agent4.cpp':'9e1ffd12c5f3fc1bcbd9ff92e452bd5a9d10fad7',
 'geodesic-bip-support-fourth-agent4-output.txt':'8c085cad0d5650be5f911e284897de9687f3a903',
}
for name,pin in pins.items():
 data=(here/name).read_bytes()
 assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==pin,name
base=(here/'geodesic-bip-local-agent34.cpp').read_text()
addon=(here/'geodesic-bip-frontier-add-agent34.cpp').read_text()
src=(here/'geodesic-bip-support-fourth-agent4.cpp').read_text()
ext=(here/'geodesic-joint-support-agent111.inc').read_text()
code,methods=ext.split('// INSERT METHODS\n')
def replace(old,new):
 global src
 assert src.count(old)==1,old
 src=src.replace(old,new)
replace('struct SplitJ:SplitF {','\n'+code+'\nstruct SplitJ:SplitF {'+methods)
replace('Pair jroots(I d0,I d1,bool fb){auto [x,y]=roots(d0,d1,fb);','Pair jroots(I d0,I d1,bool fb){auto [x,y]=roots(d0,d1,fb);buildenv(d0,d1,fb);')
replace('I R=rb(S,low);if(R<=ans)continue; if(min(a,b)<=8)R=thirdcap', 'I R=rb(S,low);R=jointcap(id(i+(h?0:b),j+(h?b:0),h,b),S,low,v.Q,v.hq,v.W,p2,1+a,1+a+c2(a),R,gap);if(R<=ans)continue; if(min(a,b)<=8)R=thirdcap')
replace('I R=rb(S,low);if(!lb.common.empty())', 'I R=rb(S,low);R=jointcap(id(i+(h?0:b),j+(h?b:0),h,b),S,low,Q,a,W,p2,1+a,1+a+c2(a),R,gap);if(R<=ans)continue;if(!lb.common.empty())')
replace('I R=min(cap,preR+tail(S,mf,L3));if(R<=ans)return;', 'I R=min(cap,preR+tail(S,mf,L3));R=jointcap(id(i,j,1-h,c),S,mf,Q,mq,W,PT.P[y][x],preR,preJ,R,gap);if(R<=ans)return;')
replace('ans=max(ans,root);}\n };','root=jointclique(id(i+(h?0:d),j+(h?d:0),h,d),us,{},d,false,false,P,P,R1,J1,root,gap);ans=max(ans,root);}\n };')
replace('if(root>ans&&a<=8&&combcap','if(root>ans)root=jointclique(id(i+(h?c:0),j+(h?0:c),1-h,c),ts,g,c,need,y+x-c>0,P,Pminus,preR,preJ,root,gap);if(root>ans&&a<=8&&combcap')
# Run just the requested split, not every already certified order.
src=src[:src.rindex('int main()')]+r'''
int main(int argc,char**argv){
 assert(argc==3);int p=atoi(argv[1]),q=atoi(argv[2]),n=p+q;
 assert(p>=2&&q>=2&&n>=15&&n<=33);
 Tables T(47);PTable PT(T,47);Small SM(8);Local LOC(PT);ArmTable AT(47);auto M=seedmat(T,PT,47);
 I K=score(canon(n));cout<<"Trial "<<p<<"+"<<q<<" K="<<str(K)<<"\n"<<flush;
 bool pass=testj(p,q,T,PT,M,SM,LOC,AT,K,true,true);
 cout<<(pass?"PASS":"OPEN")<<"\n"<<flush;return pass?0:1;
}
'''
ap=argparse.ArgumentParser();ap.add_argument('--p',type=int,default=16);ap.add_argument('--q',type=int,default=17);args=ap.parse_args()
seed='\n'.join(' '.join([line.split()[0]]+[x[2:] for x in line.split() if x.startswith('p=')]) for line in (here/'geodesic-bip-support-fourth-agent4-output.txt').read_text().splitlines())+'\n'
with tempfile.TemporaryDirectory() as td:
 cpp,exe=Path(td)/'support.cpp',Path(td)/'check'
 (Path(td)/'seed.txt').write_text(seed)
 cpp.write_text(base[:base.rindex('int main()')]+addon+src)
 subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
 subprocess.run([str(exe),str(args.p),str(args.q)],cwd=td,check=True)
