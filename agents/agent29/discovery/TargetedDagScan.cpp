// Segmented exact prime-index lookup and order-graph scan for selected large source blocks.
#include <bits/stdc++.h>
using namespace std;
using u32=uint32_t; using u64=uint64_t;
u64 modpow2(u32 e,u32 p){u64 r=1,a=2;while(e){if(e&1)r=(r*a)%p;a=(a*a)%p;e>>=1;}return r;}
int main(){
 const u64 LIMIT=4294967295ULL; const int STEP=1<<20;
 vector<int>base;vector<bool>mark(65537,false);
 for(int i=2;i<=65536;i++)if(!mark[i]){base.push_back(i);if((long long)i*i<=65536)for(int j=i*i;j<=65536;j+=i)mark[j]=true;}
 vector<int>ns;for(int n=4001;n<=20162;n+=200)ns.push_back(n);if(ns.back()!=20162)ns.push_back(20162);
 struct Target{int n;u64 lo,hi;vector<u32>p;};vector<Target>T;
 for(int n:ns){u64 lo=(u64)n*(n-1)/2-1,hi=lo+n-1;T.push_back({n,lo,hi,{}});}
 u64 idx=0;size_t ti=0;
 for(u64 low=3;low<=LIMIT;){
  u64 high=std::min<u64>(LIMIT,low+2ULL*(STEP-1));if((high&1)==0)--high;
  size_t len=(high-low)/2+1;vector<uint8_t>ok(len,1);
  for(int q:base){if((u64)q*q>high)break;if(q==2)continue;
   u64 first=std::max<u64>((u64)q*q,((low+q-1)/q)*q);if((first&1)==0)first+=q;
   for(u64 x=first;x<=high;x+=2ULL*q)ok[(x-low)/2]=0;
  }
  for(size_t k=0;k<len;k++)if(ok[k]){
   u64 p=low+2ULL*k;++idx;
   while(ti<T.size()&&T[ti].hi<idx)++ti;
   if(ti<T.size()&&idx>=T[ti].lo&&idx<=T[ti].hi)T[ti].p.push_back((u32)p);
  }
  if(high>=LIMIT-1)break;low=high+2;
 }
 cerr<<"prime_index_last="<<idx<<" targets="<<T.size()<<"\n";
 u64 allrows=0,alllow=0,alledges=0,allpaths=0;bool anyCycle=false,anyPathFail=false;
 for(auto&t:T){
  int n=t.n;if((int)t.p.size()!=n){cout<<"INCOMPLETE n="<<n<<" got="<<t.p.size()<<"\n";return 2;}
  vector<u32>d(n);
  for(int i=0;i<n;i++){
   u32 p=t.p[i],x=p-1,D=x;
   for(int q:base){if((u64)q*q>x)break;if(x%q==0){while(x%q==0)x/=q;while(D%q==0&&modpow2(D/q,p)==1)D/=q;}}
   if(x>1){u32 q=x;while(D%q==0&&modpow2(D/q,p)==1)D/=q;}
   d[i]=D;
  }
  u32 W=t.p.back()-t.p.front();vector<vector<int>>adj(n);vector<int>indeg(n);
  int low=0,edges=0;
  for(int j=0;j<n;j++)if(d[j]<=W){low++;for(int i=0;i<n;i++)if(i!=j&&(t.p[i]-1)%d[j]==0){adj[i].push_back(j);indeg[j]++;edges++;}}
  u64 paths=0;u32 minDrop=UINT32_MAX;bool pathFail=false;
  for(int i=0;i<n;i++)for(int j:adj[i])for(int k:adj[j]){paths++;if(d[i]<=d[j])pathFail=true;else minDrop=min(minDrop,d[i]-d[j]);}
  vector<int>q;for(int i=0;i<n;i++)if(!indeg[i])q.push_back(i);int removed=0;
  while(!q.empty()){int v=q.back();q.pop_back();removed++;for(int w:adj[v])if(--indeg[w]==0)q.push_back(w);}
  bool cyc=removed!=n;allrows+=n;alllow+=low;alledges+=edges;allpaths+=paths;anyCycle|=cyc;anyPathFail|=pathFail;
  cout<<"BLOCK n="<<n<<" first="<<t.p.front()<<" last="<<t.p.back()<<" low="<<low<<" edges="<<edges
      <<" paths="<<paths<<" minDrop="<<(paths?minDrop:0)<<" acyclic="<<(!cyc)<<" descent="<<(!pathFail)<<"\n";
  if(cyc||pathFail){cout<<"ORDERS ";for(auto x:d)cout<<x<<",";cout<<"\n";}
 }
 cout<<"SUMMARY targets="<<T.size()<<" rows="<<allrows<<" low="<<alllow<<" edges="<<alledges
     <<" paths="<<allpaths<<" anyCycle="<<anyCycle<<" anyPathFail="<<anyPathFail<<"\n";
}
