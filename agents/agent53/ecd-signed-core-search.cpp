#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t;
int n,m; vector<pair<int,int>> E; vector<vector<pair<int,int>>> adj; vector<U> cycles; vector<vector<U>> ec; unordered_set<U> no; U odd; long long calls;
void dfs(int start,int v,int seen,U used){
 for(auto [w,i]:adj[v]){
  if(used&(1ULL<<i))continue;
  if(w==start){if(used)cycles.push_back(used|(1ULL<<i));}
  else if(w>start&&!(seen&(1<<w)))dfs(start,w,seen|(1<<w),used|(1ULL<<i));
 }
}
bool conn(int cut){int a=0;if(a==cut)a++;int seen=1<<a;vector<int> q{a};for(unsigned i=0;i<q.size();i++)for(auto [v,j]:adj[q[i]])if(v!=cut&&!(seen>>v&1)){seen|=1<<v;q.push_back(v);}return (int)q.size()==n-(cut>=0);}
bool solve(U rem){
 calls++;if(!rem)return true;if(no.count(rem))return false;
 int best=-1,minsz=INT32_MAX;for(U r=rem;r;r&=r-1){int i=countr_zero(r),sz=0;for(U c:ec[i])if((c&rem)==c)sz++;if(!sz){no.insert(rem);return false;}if(sz<minsz){minsz=sz;best=i;if(sz==1)break;}}
 for(U c:ec[best])if((c&rem)==c && solve(rem^c))return true;
 no.insert(rem);return false;
}
int main(int argc,char** argv){int d=argc>1?atoi(argv[1]):6;int maxn=argc>2?atoi(argv[2]):10;int tries=argc>3?atoi(argv[3]):10000;mt19937_64 rng(53);auto start=chrono::steady_clock::now();
 for(n=3;n<=maxn;n++){m=d*n/2;if(m>=64)break;if(d==8&&m%2)continue;int good=0;long long triesign=0,maxcall=0;
 for(int it=0;it<tries;it++){
  vector<int> p;for(int u=0;u<n;u++)for(int j=0;j<d;j++)p.push_back(u);shuffle(p.begin(),p.end(),rng);E.clear();adj.assign(n,{});bool ok=true;
  for(int i=0;i<m;i++){int u=p[2*i],v=p[2*i+1];if(u==v){ok=false;break;}if(u>v)swap(u,v);E.push_back({u,v});}
  if(!ok)continue;sort(E.begin(),E.end());for(int i=0;i<m;i++){auto [u,v]=E[i];adj[u].push_back({v,i});adj[v].push_back({u,i});}
  if(!conn(-1))continue;for(int j=0;j<n;j++)if(!conn(j)){ok=false;break;}if(!ok)continue;good++;
  cycles.clear();for(int j=0;j<n;j++)dfs(j,j,1<<j,0);sort(cycles.begin(),cycles.end());cycles.erase(unique(cycles.begin(),cycles.end()),cycles.end());
  for(int s=0;s<(d==6?16:1);s++){
   odd=d==6?(rng()&((1ULL<<m)-1)):((1ULL<<m)-1);if(popcount(odd)%2)odd^=1;ec.assign(m,{});for(U c:cycles)if(!(popcount(c&odd)%2))for(U r=c;r;r&=r-1)ec[countr_zero(r)].push_back(c);
   for(auto &l:ec)sort(l.begin(),l.end(),[](U a,U b){return popcount(a)<popcount(b);});
   no.clear();calls=0;triesign++;
   if(!solve((1ULL<<m)-1)){
    cout<<"FOUND d="<<d<<" n="<<n<<" odd="<<odd<<" cycles="<<cycles.size()<<" calls="<<calls<<"\n";for(int j=0;j<m;j++)cout<<E[j].first<<" "<<E[j].second<<" "<<(odd>>j&1)<<"\n";return 0;}
   maxcall=max(maxcall,calls);
  }
 }
 cerr<<"none d="<<d<<" n="<<n<<" good="<<good<<" signs="<<triesign<<" maxcalls="<<maxcall<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
}
