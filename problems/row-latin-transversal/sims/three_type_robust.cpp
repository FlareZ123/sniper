// Exact three-prefix-type extension census; compile g++ -O3 -std=c++17.
// Usage: ./three_type_robust max_n min_n [random_samples_per_profile].
// Full census if samples omitted or zero; n<=11.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using Mask=__uint128_t;
int n,c,b;
int conv(int x,int y){int z=0;while(y){int j=__builtin_ctz((unsigned)y);z|=x<<j;y&=y-1;}return z;}
int compat(const vector<int>& lengths,int X,int Y){
 int start=0,size=0;vector<pair<int,int>> comps;
 for(int L:lengths){vector<int> holes;
  for(int x=start;x<start+L;x++){if(X&(1<<x))holes.push_back(2*(x-start)+1);if(Y&(1<<x))holes.push_back(2*(x-start));}
  start+=L;
  if(holes.empty()){comps.emplace_back(L,1|(1<<L));size+=L;continue;}
  sort(holes.begin(),holes.end());holes.push_back(holes[0]+2*L);
  for(size_t i=0;i+1<holes.size();i++){int p=holes[i]+1,len=holes[i+1]-p,m=len/2;if(!m)continue;int mask=(len%2)?((1<<(m+1))-1):(1<<((p%2)?m:0));comps.emplace_back(m,mask);size+=m;}
 }
 int target=n-c-2;
 if(size<target)return 0;
 if(size==target){int z=1;for(auto p:comps)z=conv(z,p.second);return z;}
 assert(size==target+1);
 int z=0;for(size_t i=0;i<comps.size();i++){int m=1;for(size_t j=0;j<comps.size();j++)m=conv(m,i==j?(1<<comps[j].first)-1:comps[j].second);z|=m;}return z;
}
int aug(int i,const array<int,12>& g,array<int,12>& mt,int& seen){int t=g[i]&~seen;while(t){int j=__builtin_ctz((unsigned)t);t&=t-1;if(seen&(1<<j))continue;seen|=1<<j;if(mt[j]<0||aug(mt[j],g,mt,seen)){mt[j]=i;return 1;}}return 0;}
int badMatch(Mask good){array<int,12>g,mt;mt.fill(-1);int all=(1<<n)-1;for(int i=0;i<n;i++){g[i]=all^(int)((good>>(n*i))&all);}int v=0;for(int i=0;i<n;i++){int seen=0;v+=aug(i,g,mt,seen);}return v;}
int globalBest,maxBadRows,maxBadCols;vector<int>bestL,bestQ,maxRowL,maxRowQ;uint64_t totalProfiles,totalQs,totalQuotas;
uint64_t random_limit=0;mt19937_64 rng(20261202);
void profile(const vector<int>& L){
 totalProfiles++;
 int W=1<<n;vector<int> subs,holes,ids(W,-1),hids(W,-1);for(int S=0;S<W;S++){int pc=__builtin_popcount((unsigned)S);if(pc==c){ids[S]=(int)subs.size();subs.push_back(S);}if(pc==c+1){hids[S]=(int)holes.size();holes.push_back(S);}}
 int h=holes.size(),m=subs.size();vector<int> residual(h*h);for(int i=0;i<h;i++)for(int j=0;j<h;j++)residual[i*h+j]=compat(L,holes[i],holes[j]);
 vector<Mask> good(m*m,0);
 for(int i=0;i<m;i++)for(int j=0;j<m;j++)for(int x=0;x<n;x++)if(!(subs[i]&(1<<x)))for(int y=0;y<n;y++)if(!(subs[j]&(1<<y))){int mask=residual[hids[subs[i]|(1<<x)]*h+hids[subs[j]|(1<<y)]];if(mask&(1<<b))good[i*m+j]|=(Mask)1<<(n*x+y);}
 vector<int> Q(n);iota(Q.begin(),Q.end(),0);int local=n;vector<int>localQ;int all=(1<<n)-1;Mask full=(((Mask)1<<(n*n))-1);uint64_t count=0;
 do{
  totalQs++;totalQuotas++;count++;
  Mask g=0;
  for(int i=0;i<m;i++){
   int t=subs[i],im=0;while(t){int k=__builtin_ctz((unsigned)t);t&=t-1;im|=1<<Q[k];}
   g|=good[i*m+ids[im]];if(g==full)break;
  }
  if(g!=full){int br=0,bc=0,mc=0;for(int i=0;i<n;i++){int bad=all^(int)((g>>(n*i))&all);br+=(bad!=0);mc|=bad;}bc=__builtin_popcount((unsigned)mc);if(br>maxBadRows){maxBadRows=br;maxRowL=L;maxRowQ=Q;}maxBadCols=max(maxBadCols,bc);int v=n-badMatch(g);if(v<local){local=v;localQ=Q;}if(v<globalBest){globalBest=v;bestL=L;bestQ=Q;}if(v<=0){cerr<<"COUNTEREXAMPLE n="<<n<<" c="<<c<<" b="<<b<<" L=";for(int k:L)cerr<<k<<",";cerr<<" Q=";for(int k:Q)cerr<<k<<",";cerr<<endl;exit(2);}}
  if(random_limit){if(count>=random_limit)break;shuffle(Q.begin(),Q.end(),rng);}
 }while(random_limit||next_permutation(Q.begin(),Q.end()));
 cout<<"profile";for(int l:L)cout<<" "<<l;cout<<" min="<<local<<" Q=";for(int k:localQ)cout<<k<<",";cout<<endl;
}
void parts(int left,int maxL,vector<int>& L){if(!left){profile(L);return;}for(int l=min(left,maxL);l>=1;l--){L.push_back(l);parts(left-l,l,L);L.pop_back();}}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):9;int minn=argc>2?atoi(argv[2]):5;if(argc>3)random_limit=strtoull(argv[3],nullptr,10);for(n=minn;n<=maxn;n++){assert(n<=11);for(c=1;c<=(n-2)/3;c++)for(b=c;b<=(n-2-c)/2;b++){globalBest=n;maxBadRows=maxBadCols=0;totalProfiles=totalQs=totalQuotas=0;bestL.clear();bestQ.clear();maxRowL.clear();maxRowQ.clear();vector<int>L;parts(n,n,L);cout<<"SUMMARY n="<<n<<" a="<<n-2-b-c<<" b="<<b<<" c="<<c<<" min="<<globalBest<<" profiles="<<totalProfiles<<" Qcases="<<totalQs<<" lengths=";for(int l:bestL)cout<<l<<",";cout<<" Q=";for(int k:bestQ)cout<<k<<",";cout<<" maxBadRows="<<maxBadRows<<" maxBadCols="<<maxBadCols<<" badRowL=";for(int l:maxRowL)cout<<l<<",";cout<<" badRowQ=";for(int q:maxRowQ)cout<<q<<",";cout<<endl;}}}
