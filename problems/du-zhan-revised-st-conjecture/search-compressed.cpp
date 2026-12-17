#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
using Bits=vector<U>;
int pc(U x){return __builtin_popcountll(x);} int ct(U x){return __builtin_ctzll(x);}
struct Search{
 int m,N,W,shard,shards; U full; vector<U> ne; vector<Bits> inc,bad; vector<int> selected,answer; uint64_t nodes=0,prunes=0,pathnodes=0; int maxcovered=0; bool minimalEdges; chrono::steady_clock::time_point start;
 Search(int m,bool minE,int shard=0,int shards=1):m(m),shard(shard),shards(shards),minimalEdges(minE){
  assert(m>=3&&m<=25);full=(1ull<<m)-1;
  for(U x=0;x<=full;x++)if(pc(x)>=3 && !(x&(x<<1)))ne.push_back(x);
  N=ne.size();W=(N+63)/64;inc.assign(m,Bits(W));bad.assign(N,Bits(W));
  vector<vector<int>> pair(m*m);
  for(int i=0;i<N;i++){
   U a=ne[i];while(a){int v=ct(a);a&=a-1;inc[v][i/64]|=1ull<<(i%64);U b=a;while(b){int w=ct(b);b&=b-1;pair[v*m+w].push_back(i);}}
  }
  for(int a=0;a<m;a++)for(int b=a+2;b<m;b++)for(int i=1;i<=2;i++)for(int j=1;j<=3-i;j++){
   int c=a+i,d=b+j;if(c>=b||d>=m)continue;
   Bits A(W),B(W);for(int k:pair[a*m+b])A[k/64]|=1ull<<(k%64);for(int k:pair[c*m+d])B[k/64]|=1ull<<(k%64);
   for(int k:pair[a*m+b])for(int w=0;w<W;w++)bad[k][w]|=B[w];
   for(int k:pair[c*m+d])for(int w=0;w<W;w++)bad[k][w]|=A[w];
  }
  // In an incidence-minimal counterexample every vertex of T with degree>3
  // has only private neighbors. Otherwise its redundant incidence can be deleted.
  if(minimalEdges){for(int i=0;i<N;i++)if(pc(ne[i])>3){U z=ne[i];Bits ov(W);while(z){int v=ct(z);z&=z-1;for(int w=0;w<W;w++)ov[w]|=inc[v][w];}for(int w=0;w<W;w++){bad[i][w]|=ov[w];U b=ov[w];while(b){int k=w*64+ct(b);b&=b-1;bad[k][i/64]|=1ull<<(i%64);}}}}
 }
 bool longer(){
  int t=selected.size(); U incT[25]={0}, nT[25]={0};
  for(int i=0;i<t;i++){U z=ne[selected[i]];nT[i]=z;while(z){int v=ct(z);z&=z-1;incT[v]|=1ull<<i;}}
  auto dfs=[&](auto&&self,int v,U seen,U used,int len)->bool{
   ++pathnodes;
   if(v==m-1)return len>m;
   if(v+1<m && !(seen>>(v+1)&1) && self(self,v+1,seen|(1ull<<(v+1)),used,len+1))return true;
   if(v>0 && !(seen>>(v-1)&1) && self(self,v-1,seen|(1ull<<(v-1)),used,len+1))return true;
   U tcan=incT[v]&~used;
   while(tcan){int i=ct(tcan);tcan&=tcan-1;U can=nT[i]&~seen;while(can){int w=ct(can);can&=can-1;if(self(self,w,seen|(1ull<<w),used|(1ull<<i),len+2))return true;}}
   return false;
  };
  return dfs(dfs,0,1,0,1);
 }
 bool dfs(U covered,Bits avail){
  ++nodes;maxcovered=max(maxcovered,pc(covered));
  if(selected.size()>=3 && longer()){++prunes;return false;}
  if(covered==full){answer=selected;return true;}
  int best=-1,bestcnt=N+1;U un=full^covered;
  while(un){int v=ct(un);un&=un-1;int c=0;for(int w=0;w<W;w++)c+=pc(avail[w]&inc[v][w]);if(c==0)return false;if(c<bestcnt){bestcnt=c;best=v;}}
  int branch=0; bool root=selected.empty();
  for(int w=0;w<W;w++){
   U opt=avail[w]&inc[best][w];
   while(opt){int bit=ct(opt),i=w*64+bit;U b=1ull<<bit;opt&=opt-1;avail[w]&=~b;
    if(root && branch++%shards!=shard)continue;
    Bits next(W);for(int j=0;j<W;j++)next[j]=avail[j]&~bad[i][j];selected.push_back(i);if(dfs(covered|ne[i],move(next)))return true;selected.pop_back();
   }
  }
  return false;
 }
 void run(){start=chrono::steady_clock::now();Bits av(W,~0ull);if(W && N%64)av.back()=(1ull<<(N%64))-1;bool yes=dfs(0,move(av));double secs=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<m<<" shard "<<shard<<"/"<<shards<<" neighborhoods "<<N<<" nodes "<<nodes<<" augprunes "<<prunes<<" pathnodes "<<pathnodes<<" maxcovered "<<maxcovered<<" seconds "<<secs<<" result "<<yes<<"\n";if(yes){for(int i:answer){cout<<"{";for(int v=0;v<m;v++)if(ne[i]>>v&1)cout<<v+1<<",";cout<<"} ";}cout<<"\n";}cout.flush();}
};
int main(int argc,char**argv){if(argc<2)return 2;int m=stoi(argv[1]);int shard=argc>2?stoi(argv[2]):0,shards=argc>3?stoi(argv[3]):1;assert(0<=shard&&shard<shards);Search s(m,true,shard,shards);s.run();}
