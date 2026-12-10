#!/usr/bin/env python3
"""Reconstruct the exact checked C++ variants from six_joint_rank35.cpp."""
from pathlib import Path
import hashlib
import sys

src = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name('six_joint_rank35.cpp')
out = Path(sys.argv[2]) if len(sys.argv) > 2 else Path('/tmp/six_joint35')
out.mkdir(parents=True, exist_ok=True)
s = src.read_text()
def check(text, sha):
    assert hashlib.sha256(text.encode()).hexdigest() == sha

def emit(name, text, sha):
    check(text, sha)
    (out / (name + '.cpp')).write_text(text)

check(s, 'b484d20b2d75215d389a7556d92673f182e0ba5129a76d6b9a096ba631f8fd61')
emit('joint', s, 'b484d20b2d75215d389a7556d92673f182e0ba5129a76d6b9a096ba631f8fd61')
s=s.replace('int n,L,cap,baseM;','int n,L,cap,baseM,pivot;')
s=s.replace('cap=e[0]>=6?347:350;baseM=0;', 'pivot=0;if(e[0]>=6)pivot=int(min_element(e.begin(),e.end())-e.begin());cap=e[0]>=6?347:350;baseM=0;')
s=s.replace('if(x[0]>0){v.push_back(x);','if(x[pivot]>0){v.push_back(x);')
s=s.replace('for(int z=1;z<6;z++)zeros[i]+=reordered[i][z]==0;','for(int z=0;z<6;z++)if(z!=pivot)zeros[i]+=reordered[i][z]==0;')
s=s.replace('for(int z=1;z<6;z++)if(v[i][z]>0)m|=1<<z;', 'for(int z=0;z<6;z++)if(z!=pivot&&v[i][z]>0)m|=1<<z;')
s=s.replace('for(int z=1;z<6;z++)positive[z]+=(m>>z)&1;', 'for(int z=0;z<6;z++)if(z!=pivot)positive[z]+=(m>>z)&1;')
s=s.replace('for(int z=1;z<6;z++)if(target-positive[z]>budget[z])return false;', 'for(int z=0;z<6;z++)if(z!=pivot&&target-positive[z]>budget[z])return false;')
s=s.replace('accumulate(budget.begin()+1,budget.end(),0)', 'accumulate(budget.begin(),budget.end(),0)-budget[pivot]')
s=s.replace('least=min(least,v[i][0]);}rem[0]=e[0]; // selected h0 rows are positive','least=min(least,v[i][pivot]);}rem[pivot]=e[pivot]; // selected rows are pivot-positive')
s=s.replace('if(x[0]>least)return;','if(x[pivot]>least)return;')
s=s.replace('int total=accumulate(rem.begin()+1,rem.end(),0),','int total=accumulate(rem.begin(),rem.end(),0)-rem[pivot],')
s=s.replace('for(int z=1;z<6;z++)if(v[i][z]==0&&rem[z]==0)ok=false;', 'for(int z=0;z<6;z++)if(z!=pivot&&v[i][z]==0&&rem[z]==0)ok=false;')
s=s.replace('for(int z=1;z<6;z++)if(v[i][z]==0)rr[z]--;','for(int z=0;z<6;z++)if(z!=pivot&&v[i][z]==0)rr[z]--;')
s=s.replace('for(int z=2;z<6;z++)if(e[z]==e[z-1]&&v[i][z]<v[i][z-1])anchor=false;', 'for(int z=1,prev=-1;z<6;z++)if(z!=pivot){if(prev>=0&&e[z]==e[prev]&&v[i][z]<v[i][prev])anchor=false;prev=z;}')
s=s.replace('for(int z=1;z<6;z++)if(v[i][z]==0)r[z]--;if(*min_element(r.begin()+1,r.end())<0)', 'for(int z=0;z<6;z++)if(z!=pivot&&v[i][z]==0)r[z]--;if(*min_element(r.begin(),r.end())<0)')
s=s.replace('if(v[j][0]>v[i][0])clear(p,j);','if(v[j][pivot]>v[i][pivot])clear(p,j);')
s=s.replace('h[0]-1,r,move(op),mm','h[pivot]-1,r,move(op),mm')
s=s.replace('<<" n="<<s.n','<<" pivot="<<s.pivot<<" n="<<s.n')
emit('pivot', s, '33a1bb87e6490f5fbacc63183c8ff27f8ea2c865b75da3682b72a06c74356c07')
s=s.replace('uint64_t limit,nodes=0,leafs=0,optprune=0,rankprune=0;','uint64_t limit,nodes=0,leafs=0,optprune=0,rankprune=0,defprune=0;')
s=s.replace('bool ranks(const vector<H>&a,int M){int s=0;','int deficit(const vector<H>&a)const{int d=0;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)d+=9-ov(a[i],a[j]);return d;}\n int pathdef()const{int d=0;for(int i=0;i<(int)path.size();i++)for(int j=0;j<i;j++)d+=9-ov(v[path[i]],v[path[j]]);return d;}\n int incdef(const H&x)const{int d=0;for(int i:path)d+=9-ov(x,v[i]);return d;}\n bool ranks(const vector<H>&a,int M){int budget=2*(352-M-deficit(a));if(budget<0)return false;int s=0;')
s=s.replace('if(s>2*(352-M))return false;', 'if(s>budget)return false;')
s=s.replace('bool color(const Bits&p,vector<int>&vs,vector<int>&bound,int target,const H&budget){', 'bool color(const Bits&p,vector<int>&vs,vector<int>&bound,int target,const H&budget,int slack){')
s=s.replace('auto rem=p;int base=0,minima[6]={},positive[6]={};', 'auto rem=p;int base=0,minima[6]={},positive[6]={};vector<int> dmin;')
s=s.replace('int minz=5,m=0;for(int w=0;w<L;w++)', 'int minz=5,m=0,md=INF;for(int w=0;w<L;w++)')
s=s.replace('minz=min(minz,zeros[i]);for(int z=0;', 'minz=min(minz,zeros[i]);md=min(md,incdef(v[i]));for(int z=0;')
s=s.replace('minima[minz]++;for(int z=0;', 'minima[minz]++;dmin.push_back(md);for(int z=0;')
s=s.replace('if(base<target)return false;for(int z=0;', 'if(base<target)return false;sort(dmin.begin(),dmin.end());if(accumulate(dmin.begin(),dmin.begin()+target,0)>slack){defprune++;return false;}for(int z=0;')
s=s.replace('int total=accumulate(rem.begin(),rem.end(),0)-rem[pivot],nz[6]={},totaln=0;', 'int slack=352-M-pathdef();if(slack<0){defprune++;return false;}int total=accumulate(rem.begin(),rem.end(),0)-rem[pivot],nz[6]={},totaln=0;')
s=s.replace('for(int i:elems(p)){bool ok=true;', 'for(int i:elems(p)){bool ok=incdef(v[i])<=slack;')
s=s.replace('if(!color(p,vs,bound,target,rem))', 'if(!color(p,vs,bound,target,rem,slack))')
s=s.replace('<<" rank="<<s.rankprune', '<<" rank="<<s.rankprune<<" deficit="<<s.defprune')
emit('deficit', s, 'ff426ad2280be2cdb199ab817ad8e6af265695853c2bb867bdd3598d31b32f20')
s=s.replace('bool ranks_path(int M){vector<H>a;for(int i:path)a.push_back(v[i]);return ranks(a,M);}', '''int rankpath_cost(int M){int budget=2*(352-M-pathdef());if(budget<0)return INF;int total=0;for(int z=0;z<6;z++){vector<int>b;for(int i:path)b.push_back(v[i][z]);int d=rankmin(z,move(b));if(d>=INF)return INF;total+=d;if(total>budget)return INF;}return total;}
 int pivotcost(int target,const int*available){vector<int>a;for(int i:path)a.push_back(v[i][pivot]);for(int x=19;x>=1&&target;x--){int t=min(target,available[x]);for(int i=0;i<t;i++)a.push_back(x);target-=t;}if(target)return INF;sort(a.rbegin(),a.rend());int last=a.back(),ans=0;for(int r=0;r<13;r++){int u=min(upper[pivot][r],r<(int)a.size()?a[r]:last);int best=INF;for(int x=lower[pivot][r];x<=u;x++)best=min(best,pen[pivot][r][x]);if(best>=INF)return INF;ans+=best;}return ans;}
 bool ranks_path(int M){return rankpath_cost(M)<INF;}''')
s=s.replace('int total=accumulate(rem.begin(),rem.end(),0)-rem[pivot],nz[6]={},totaln=0;', 'int rpc=rankpath_cost(M);if(rpc>=INF){rankprune++;return false;}slack-=((rpc+1)/2);if(slack<0){defprune++;return false;}int total=accumulate(rem.begin(),rem.end(),0)-rem[pivot],nz[6]={},totaln=0,piv[20]={};')
s=s.replace('nz[zeros[i]]++;totaln++;}', 'nz[zeros[i]]++;piv[v[i][pivot]]++;totaln++;}')
s=s.replace('if(totaln<target)return false;int minzero=', 'if(totaln<target)return false;int pcost=pivotcost(target,piv);if(pcost>=INF||pcost>2*(352-M-pathdef())){rankprune++;return false;}int minzero=')
s=s.replace('if(path.size()>=2&&!ranks_path(M)){rankprune++;return false;}','')
emit('strong', s, '3be98b9a08bd07b1f91cf66fe1bfff0a8ece726dcb6de5285ee7faf983c2ea9e')
print('All four exact source SHA-256 checks passed.')
