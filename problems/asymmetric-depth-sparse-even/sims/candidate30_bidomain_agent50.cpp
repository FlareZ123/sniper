// Independent exact bidomain verifier of rank >=17 nonidentity partial isomorphisms.
// Build: g++ -std=c++17 -O3 candidate30_bidomain_agent50.cpp -o verify_bi
// Run: ./verify_bi
#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;
struct BD{U L,R;};
struct Solver{
 int n,k;U all;vector<U>A;uint64_t nodes=0;
 vector<pair<int,int>> path,witness;
 uint64_t seednodes[30][30]{};
 static int pc(U x){return __builtin_popcountll(x);}
 static int first(U x){return __builtin_ctzll(x);}
 static U bit(int i){return U(1)<<i;}
 Solver(vector<U> a,int target):n(a.size()),k(target),all((U(1)<<n)-1),A(move(a)){}
 bool dfs(vector<BD>&bs,U opt,int d){
  ++nodes;
  int need=k-d,ub=pc(opt),fix=pc(opt),best=-1,score=INT_MAX;
  for(int i=0;i<(int)bs.size();i++){
   auto [l,r]=bs[i];int nl=pc(l),nr=pc(r);
   ub+=min(nl,nr);fix+=pc(l&r);
   int s=max(nl,nr)*64+min(nl,nr);
   if(s<score){score=s;best=i;}
  }
  // Existing compatible diagonal matches form an induced identity map.
  if(fix>=need){
   witness=path;U f=opt;
   for(auto x:bs)f|=x.L&x.R;
   while(f&&witness.size()<(size_t)k){
    int u=first(f);f&=f-1;witness.emplace_back(u,u);
   }
   return true;
  }
  if(ub<need||best<0)return false;
  auto sel=bs[best];
  int u=-1,bestScore=INT_MIN;
  for(U x=sel.L;x;x&=x-1){
   int i=first(x),s=0;
   for(auto [l,r]:bs){int a=pc(l&A[i]),b=pc(l)-a;s+=min(a,b);}
   if(s>bestScore){u=i;bestScore=s;}
  }
  vector<pair<int,int>> order;
  for(U x=sel.R;x;x&=x-1){
   int v=first(x),b=pc(opt&~(A[u]^A[v]));
   for(auto [l,r]:bs){
    l&=~bit(u);r&=~bit(v);
    b+=min(pc(l&A[u]),pc(r&A[v]))+min(pc(l&~A[u]),pc(r&~A[v]));
   }
   if(b>=need-1)order.push_back({b*2+(u==v),v});
  }
  sort(order.rbegin(),order.rend());
  for(auto [b,v]:order){
   vector<BD>nb;nb.reserve(bs.size()*2);
   for(auto [l,r]:bs){
    l&=~bit(u);r&=~bit(v);
    U l1=l&A[u],r1=r&A[v],l0=l&~A[u],r0=r&~A[v];
    if(l1&&r1)nb.push_back({l1,r1});
    if(l0&&r0)nb.push_back({l0,r0});
   }
   path.emplace_back(u,v);
   if(dfs(nb,opt&~(A[u]^A[v]),d+1))return true;
   path.pop_back();
  }
  vector<BD>nb=bs;nb[best].L&=~bit(u);
  if(!nb[best].L)nb.erase(nb.begin()+best);
  return dfs(nb,opt,d);
 }
 bool check(){
  // Minimal moved endpoint is a source after inversion if necessary.
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
   U lower=bit(a)-1,l=all&~(lower|bit(a)),r=(all&~lower)&~bit(b);
   U opt=lower&~(A[a]^A[b]);vector<BD>bs;
   U l1=l&A[a],r1=r&A[b],l0=l&~A[a],r0=r&~A[b];
   if(l1&&r1)bs.push_back({l1,r1});
   if(l0&&r0)bs.push_back({l0,r0});
   path={{a,b}};auto start=nodes;
   if(dfs(bs,opt,1))return true;
   seednodes[a][b]=nodes-start;
  }
  return false;
 }
};
int main(){
 vector<U>A={452667404,624634096,144051825,323986801,730825422,961953230,842845246,952148018,674051624,694406420,618324844,422244967,1066289440,161074603,865189440,502034136,834036507,902372927,498176380,782417243,803562599,1012763459,1060275881,1008727189,240646714,693653593,33461250,603765685,552065257,452679666};
 for(int u=0;u<30;u++){
  if((A[u]>>30)||(A[u]>>u&1))return 2;
  for(int v=u+1;v<30;v++){
   if((A[u]>>v&1)!=(A[v]>>u&1))return 2;
   if(__builtin_popcountll((A[u]^A[v])&~((U(1)<<u)|(U(1)<<v)))!=14)return 2;
  }
 }
 Solver so(A,17);
 if(so.check()){
  cerr<<"BAD";for(auto [u,v]:so.witness)cerr<<" "<<u<<":"<<v;cerr<<endl;
  return 1;
 }
 for(int a=0;a<30;a++){
  uint64_t nodes=0;for(int b=a+1;b<30;b++)nodes+=so.seednodes[a][b];
  cout<<a<<":"<<nodes<<" ";
 }
 cout<<"\nSAFE nodes="<<so.nodes<<endl;
}
