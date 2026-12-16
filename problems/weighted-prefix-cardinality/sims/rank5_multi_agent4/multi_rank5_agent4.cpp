// Exact incremental SP and cost formula adapted from Agent26 rank5_t1_agent26.cpp.
// Outputs all reversal representatives of one-b bases with sparse rank one,
// and compressed, individually admissible high-block core/residue groups.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>
using namespace std; using W=int;
int len(W w){return 31-__builtin_clz((unsigned)w);}
int bc(W w){return __builtin_popcount((unsigned)w)-1;}
int ac(W w){return len(w)-bc(w);}
W word(int a,int c){W w=1;for(int i=0;i<a;++i)w<<=1;w=w*2+1;for(int i=0;i<c;++i)w<<=1;return w;}
W trim(W w){int l=len(w);while((w&1)&&l){w>>=1;--l;}while(l&&((w>>(l-1))&1)){w^=1<<l;--l;}return w;}
W reversew(W w){W v=1;for(int i=0;i<len(w);++i)v=2*v+((w>>i)&1);return v;}
int lead(W w){int l=len(w),n=0;for(int i=l-1;i>=0&&((w>>i)&1);--i)++n;return n;}
int tail(W w){int n=0;while(w>1&&(w&1)){++n;w>>=1;}return n;}
W cmp(W x,W y){int a=len(x),b=len(y);if(a>b){swap(a,b);swap(x,y);}int k=b-a;if((y>>k)!=x)return 0;return (1<<k)|(y&((1<<k)-1));}
struct SP {
 array<unsigned,65536> mark{};unsigned epoch=0;vector<W> q;
 bool push(W x){if(x==1)return false;if(x&&mark[x]!=epoch){assert(x>0&&x<(int)mark.size());mark[x]=epoch;q.push_back(x);}return true;}
 bool add(const vector<W>& C,const vector<W>& R,W w,vector<W>* res=nullptr){++epoch;if(!epoch){mark.fill(0);++epoch;}q.clear();for(W r:R)assert(push(r));
  for(W v:C)if(!push(cmp(v,w)))return false;
  for(W r:R)if(!push(cmp(r,w)))return false;
  for(size_t p=R.size();p<q.size();++p){W r=q[p];if(!push(cmp(r,w)))return false;for(W v:C)if(!push(cmp(r,v)))return false;}
  if(res)*res=q;return true;
 }
} sp;
vector<W> low,high,base;int m,S;long long nbase=0;
W cat(W u,W v){int n=len(v);return (u<<n)|(v^(1<<n));}
// Count all normalized lists of already fixed words, bounded by the core.
// This includes internal marker factors, but no exterior marker factor.
void occupy(W w,int a,map<W,int>& occ,const vector<W>& pos){
 W c=trim(w);if(bc(c)>S)return;++occ[c];assert(occ[c]<=m);
 for(W v:pos)if(a+ac(v)<=5){W u=w;
    for(int k=0;k*m<=S;++k){W x=cat(u,v);if(bc(trim(x))>S)break;occupy(x,a+ac(v),occ,pos);u=cat(u,(1<<(m+1))-1);}
 }
}
void emit(const vector<W>& R){
 vector<W> V=base,U;for(W v:V)U.push_back(reversew(v));sort(V.begin(),V.end());sort(U.begin(),U.end());if(U<V)return;++nbase;
 // A slot is a core and two exterior residues; every such slot can be used once.
 // For m=0, literal exteriors are used; only the total slot capacities apply.
 int mod=m?m:100;map<W,map<pair<int,int>,int>> cores;
 int rank1mask=0;int q1=0;vector<W> pos;for(W w:base){q1+=(ac(w)==1);if(ac(w)>0)pos.push_back(w);}
 map<W,int> occ;if(m)for(W w:pos)occupy(w,ac(w),occ,pos);
 for(W w:high)if(sp.add(base,R,w)){
    if(ac(w)==1){rank1mask|=1<<bc(w);continue;}
    cores[trim(w)][{lead(w)%mod,tail(w)%mod}]|=1<<bc(w);
 }
 // Compress cores with the same rank and multiset of slot options.
 // If m=0 the cores need not be kept together; every literal slot is independent.
 map<tuple<int,int,vector<int>>,int> classes;
 for(auto& [core,slots]:cores){
   if(m==0){for(auto [phase,mask]:slots)++classes[{ac(core),1,{mask}}];}
   else{int cap=m-occ[core];if(cap<=0)continue;vector<int> masks;for(auto [phase,mask]:slots)masks.push_back(mask);sort(masks.begin(),masks.end());++classes[{ac(core),cap,masks}];}
 }
 for(W w:V)cout<<w<<' ';cout<<"0 "<<rank1mask<<' '<<q1;
 for(auto& [key,count]:classes){auto& [a,cap,masks]=key;cout<<' '<<a<<':'<<cap<<':'<<count;for(int mask:masks)cout<<':'<<mask;}cout<<'\n';
}
void dfs(int i,const vector<W>& R,int q1){emit(R);for(int k=i;k<(int)low.size();++k){int a=ac(low[k]);if(a==1&&q1)continue;vector<W> T;if(sp.add(base,R,low[k],&T)){base.push_back(low[k]);dfs(k+1,T,q1+(a==1));base.pop_back();}}}
int main(int argc,char**argv){assert(argc==3);m=atoi(argv[1]);S=atoi(argv[2]);assert(0<=m&&m<=8&&m!=1&&2<=S&&S<=8);for(int a=1;a<=5;++a)for(int i=0;i<=a;++i)low.push_back(word(i,a-i));
 for(int n=3;n<=5+S;++n)for(W w=1<<n;w<1<<(n+1);++w)if(ac(w)>=1&&ac(w)<=5&&bc(w)>=2&&bc(w)<=S)high.push_back(w);
 if(m)base={(1<<(m+1))-1};dfs(0,{},0);cerr<<"m="<<m<<" bases="<<nbase<<" high="<<high.size()<<"\n";
}
