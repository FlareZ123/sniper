#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;

int tau(const vector<vector<int>>& c) {
  int n=c.size(); vector<uint8_t> dp(1<<n,255); dp[0]=0;
  for(int S=1;S<(1<<n);++S) for(int v=0;v<n;++v) if(S>>v&1) {
    int T=S^(1<<v),freq[16]={},best=0;
    for(int w=0;w<n;++w) if(T>>w&1) best=max(best,++freq[c[v][w]]);
    dp[S]=min<int>(dp[S],dp[T]+__builtin_popcount(unsigned(T))-best);
  }
  return dp.back();
}
bool good(const vector<vector<int>>& c) {
  int n=c.size();
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int k=j+1;k<n;++k)
    if(c[i][j]!=c[i][k]&&c[i][j]!=c[j][k]&&c[i][k]!=c[j][k])return false;
  return true;
}
bool descend(vector<vector<int>>& c,int& value) {
  int n=c.size();int colors=0;for(auto&r:c)for(int x:r)colors=max(colors,x+1);
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j) {
    int old=c[i][j];
    for(int b=0;b<colors;++b)if(b!=old){
      bool safe=true;for(int w=0;w<n;++w)if(w!=i&&w!=j&&c[i][w]!=c[j][w]&&b!=c[i][w]&&b!=c[j][w]){safe=false;break;}
      if(!safe)continue;c[i][j]=c[j][i]=b;
      int next=tau(c);
      if(next<value){if(next!=value-1){cerr<<"bad one-edge DP bound\n";exit(4);}value=next;return true;}
      c[i][j]=c[j][i]=old;
    }
  }
  return false;
}
vector<vector<int>> blowup(int k,int mask,const vector<int>& sizes,const vector<int>& internals) {
  int n=accumulate(sizes.begin(),sizes.end(),0),off=0;
  vector<vector<int>>c(n,vector<int>(n,-1));vector<vector<int>>parts(k);
  for(int i=0;i<k;++i)for(int j=0;j<sizes[i];++j)parts[i].push_back(off++);
  for(int i=0;i<k;++i)for(int u:parts[i])for(int v:parts[i])if(u!=v)c[u][v]=internals[i];
  int e=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j,++e)
    for(int u:parts[i])for(int v:parts[j])c[u][v]=c[v][u]=(mask>>e)&1;
  return c;
}
int main(){
  auto start=chrono::steady_clock::now();uint64_t cases=0,steps=0;int maximum=0;
  auto check=[&](vector<vector<int>>c){
    if(!good(c)){cerr<<"invalid input\n";exit(3);}int value=tau(c);maximum=max(maximum,value);cases++;
    while(value){if(!descend(c,value)){
      cout<<"COUNTEREXAMPLE n "<<c.size()<<" tau "<<value<<" cases "<<cases<<" steps "<<steps<<'\n';
      for(auto&r:c){for(int x:r)cout<<x<<' ';cout<<'\n';}exit(0);
    }steps++;}
  };
  for(int mask=0;mask<64;++mask)for(int internals=0;internals<81;++internals){
    int x=internals;vector<int>cs(4);for(int&i:cs){i=x%3;x/=3;}check(blowup(4,mask,{2,2,2,2},cs));
  }
  cout<<"completed_four_pair_blowups "<<cases<<" steps "<<steps<<'\n'<<flush;
  for(int mask=0;mask<1024;++mask){check(blowup(5,mask,{2,2,2,2,2},{2,2,2,2,2}));}
  cout<<"completed_five_pair_blowups "<<cases<<" steps "<<steps<<'\n'<<flush;
  mt19937 rng(4603160);
  for(int n:{7,8,9,10})for(int palette:{3,4,6})for(int t=0;t<100;++t){
    vector<vector<int>>c(n,vector<int>(n,-1));
    function<void(vector<int>)> fill=[&](vector<int>vs){
      if(vs.size()<2)return;shuffle(vs.begin(),vs.end(),rng);int k=2+rng()%min<int>(4,vs.size()-1);
      vector<vector<int>>parts(k);for(int i=0;i<k;++i)parts[i].push_back(vs[i]);
      for(int i=k;i<int(vs.size());++i)parts[rng()%k].push_back(vs[i]);
      int a=rng()%palette,b=rng()%palette;while(b==a)b=rng()%palette;
      for(int i=0;i<k;++i)for(int j=i+1;j<k;++j){int x=rng()%2?a:b;for(int u:parts[i])for(int v:parts[j])c[u][v]=c[v][u]=x;}
      for(auto p:parts)fill(p);
    };
    vector<int>vs(n);iota(vs.begin(),vs.end(),0);fill(vs);check(c);
  }
  cout<<"PASS cases "<<cases<<" monotone_steps "<<steps<<" maximum_tau "<<maximum<<" seconds "
      <<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';
}
