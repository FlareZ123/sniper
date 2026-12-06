// Exact, standalone finite part of the near-central difference-cover theorem.
// g++ -O3 -std=c++17 difference_cover_agent9.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U = uint64_t;
int bin(int n,int k) {
  int a=1; for(int i=1;i<=k;i++) a=a*(n-i+1)/i; return a;
}
vector<vector<int>> parts(int n,int least=1) {
  if(!n) return {{}};
  vector<vector<int>> v;
  for(int i=least;i<=n;i++) for(auto p:parts(n-i,i)) {
    p.insert(p.begin(),i); v.push_back(p);
  }
  return v;
}
vector<vector<int>> types(int h) {
  vector<vector<int>> ans={{}}; int n=h;
  for(int p=2;p<=n;p++) {
    int a=0; while(n%p==0) {++a;n/=p;} if(!a)continue;
    vector<vector<int>> now;
    for(auto old:ans) for(auto ex:parts(a)) {
      auto q=old; for(int e:ex) {int z=1;while(e--)z*=p;q.push_back(z);}
      now.push_back(q);
    }
    ans.swap(now);
  }
  return ans;
}
struct Group {
  int h,add[44][44]{},neg[44]{}; U full;
  Group(int h,const vector<int>& typ):h(h),full((U(1)<<h)-1) {
    int prod=1; for(int q:typ)prod*=q;assert(prod==h);
    for(int i=0;i<h;i++)for(int j=0;j<h;j++) {
      int a=i,b=j,c=0,d=1;
      for(int q:typ){c+=((a%q+b%q)%q)*d;a/=q;b/=q;d*=q;}
      add[i][j]=c;if(c==0)neg[i]=j;
    }
  }
  U shift(U a,int b)const {
    U s=0;while(a){int i=__builtin_ctzll(a);a&=a-1;s|=U(1)<<add[i][b];}
    return s;
  }
};
struct Run {
  Group g;int t,h;vector<int> chosen;long long all=0,local=0,injective=0;
  set<int> masks;
  Run(int t,int h,const vector<int>& typ):g(h,typ),t(t),h(h){}
  bool pack(const vector<vector<U>>& v,int i,U used)const {
    if(i==(int)v.size())return true;
    for(U s:v[i])if(!(s&used)&&pack(v,i+1,used|s))return true;
    return false;
  }
  void finish() {
    ++all;array<U,8>S{};S[0]=1;
    // Check literal pair/triple injectivity first (all remaining layers by complements).
    for(int i=0;i<t;i++)for(int j=i+1;j<t;j++) {
      int z=g.add[chosen[i]][chosen[j]];U b=U(1)<<z;
      if(S[2]&b)return;S[2]|=b;
    }
    if(t>=6)for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)for(int k=j+1;k<t;k++){
      int z=g.add[g.add[chosen[i]][chosen[j]]][chosen[k]];U b=U(1)<<z;
      if(S[3]&b)return;S[3]|=b;
    }
    // For t=3 pair injectivity is automatic, but checking it is harmless.
    ++injective; U dif=1;
    for(int a:chosen)for(int b:chosen)dif|=U(1)<<g.add[a][g.neg[b]];
    if(dif!=g.full)return;++local;
    int total=0;for(int a:chosen){S[1]|=U(1)<<a;total=g.add[total][a];}
    for(int i=t/2+1;i<=t;i++){
      S[i]=0;U bits=S[t-i];while(bits){int j=__builtin_ctzll(bits);bits&=bits-1;S[i]|=U(1)<<g.add[total][g.neg[j]];}
    }
    for(int i=0;i<=t;i++)assert(__builtin_popcountll(S[i])==bin(t,i));
    vector<vector<U>> shifts(t+1);
    for(int i=1;i<t;i++){
      for(int x=0;x<h;x++)shifts[i].push_back(g.shift(S[i],x));
      sort(shifts[i].begin(),shifts[i].end());shifts[i].erase(unique(shifts[i].begin(),shifts[i].end()),shifts[i].end());
    }
    for(int mask=0;mask<(1<<t);mask++){
      int w=0;vector<int> inds;
      for(int i=1;i<=t;i++)if(mask&(1<<(i-1))){w+=bin(t,i);if(i<t)inds.push_back(i);}
      if(w>h||w+2<h||masks.count(mask))continue;
      sort(inds.begin(),inds.end(),[&](int a,int b){return bin(t,a)>bin(t,b);});
      vector<vector<U>> v;for(int i:inds)v.push_back(shifts[i]);
      // A common translation can normalize the first selected nonsingleton translate.
      // The at most one singleton C_t can use any point left over (w<=h).
      if(v.empty()||pack(v,1,v[0][0]))masks.insert(mask);
    }
  }
  void rec(int start){
    int k=chosen.size();if(k==t){finish();return;}
    for(int x=start;x<=h-(t-k);x++){chosen.push_back(x);rec(x+1);chosen.pop_back();}
  }
  void run(){chosen={0};rec(1);}
};
int main(){
  const map<pair<int,int>,set<int>> expected={
    {{3,3},{1,2,4}},{{3,4},{1,2,5,6}},{{3,5},{1,2,5,6}},{{3,6},{3,5,6}},{{3,7},{3,7}},
    {{4,6},{1,2,4,9,12}},{{4,7},{2,9,10,12}},{{4,8},{2,5,10}},{{4,9},{5,10,13}},
    {{4,10},{5,13}},{{4,11},{13}},{{4,12},{3,6,11,14}},
    {{5,11},{2,4,9,18,20,25}},{{5,12},{2,4,9,18,20,25}},{{5,13},{18,20,25}},
    {{5,16},{5,10,21,26}},{{5,18},{21,26}},{{6,21},{4,36}}};
  map<pair<int,int>,set<int>> result;map<int,set<int>> localOrders;
  long long all=0,local=0,injective=0;int groups=0;
  for(int t=3;t<=7;t++)for(int h=bin(t,t/2);h<=t*(t-1)+1;h++)for(auto typ:types(h)){
    Run r(t,h,typ);r.run();++groups;all+=r.all;local+=r.local;injective+=r.injective;
    if(r.local)localOrders[t].insert(h);
    if(!r.masks.empty())result[{t,h}].insert(r.masks.begin(),r.masks.end());
    cout<<t<<' '<<h<<' ';for(int x:typ)cout<<x<<',';cout<<" all "<<r.all<<" injective "<<r.injective<<" cover "<<r.local<<" masks";for(int k:r.masks)cout<<' '<<k;cout<<'\n';
  }
  assert(result==expected);assert(groups==70&&all==39315401&&injective==68468&&local==5296);
  assert(localOrders[6]==set<int>({21,27,28}));assert(localOrders[7].empty());assert(!localOrders[5].count(10));
  cout<<"PASS "<<groups<<" group types, "<<all<<" normalized subsets, "<<injective<<" injective, "<<local<<" covers\n";
}
