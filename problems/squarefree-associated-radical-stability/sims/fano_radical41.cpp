#include <bits/stdc++.h>
using namespace std;
// g++ -O3 -std=c++17 fano_radical41.cpp -o check; ./check 10
int main(int argc,char**argv){
 int maxs=argc>1?atoi(argv[1]):10;
 vector<vector<int>> L;
 for(int a=1;a<=7;a++)for(int b=a+1;b<=7;b++){int c=a^b;if(c>b)L.push_back({a-1,b-1,c-1});}
 assert(L.size()==7);
 for(int s=1;s<=maxs;s++){
  int q=s+1;array<size_t,8> pw;pw[0]=1;for(int i=1;i<=7;i++)pw[i]=pw[i-1]*q;
  vector<array<int,7>> cov;array<int,7> c{};
  function<void(int,int)> rec=[&](int j,int r){
   if(j==6){for(int v:L[j])c[v]+=r;cov.push_back(c);for(int v:L[j])c[v]-=r;return;}
   for(int k=0;k<=r;k++){rec(j+1,r-k);for(int v:L[j])c[v]++;}
   for(int v:L[j])c[v]-=r+1;
  };rec(0,s);
  vector<vector<int>> ts;
  for(int m=0;m<128;m++)if(__builtin_popcount(m)==5||__builtin_popcount(m)==6){
   vector<int> t;for(int i=0;i<7;i++)if(m>>i&1)t.push_back(i);ts.push_back(t);
  }
  vector<vector<unsigned char>> dp(ts.size());
  for(int j=0;j<(int)ts.size();j++){
   auto&t=ts[j];int n=t.size();auto&d=dp[j];d.resize(pw[n]);
   for(auto&c:cov){size_t h=0;for(int i=0;i<n;i++)h+=c[t[i]]*pw[i];d[h]=1;}
   for(int i=0;i<n;i++)for(size_t base=0;base<d.size();base+=pw[i+1])
    for(int x=q-2;x>=0;x--)for(size_t r=0;r<pw[i];r++)
     d[base+x*pw[i]+r]|=d[base+(x+1)*pw[i]+r];
  }
  set<array<int,7>> expected,actual;
  for(int u=1;2*u<=s;u+=2)for(auto&line:L){
   array<int,7>b;b.fill(u);for(int i:line)b[i]=s-u;expected.insert(b);
  }
  array<int,7>b{};vector<int> order(ts.size());iota(order.begin(),order.end(),0);
  sort(order.begin(),order.end(),[&](int i,int j){return ts[i].size()>ts[j].size();});
  function<void(int)> search=[&](int i){
   if(i==7){
    for(int j:order){auto&t=ts[j];size_t h=0;for(int k=0;k<(int)t.size();k++)h+=b[t[k]]*pw[k];if(dp[j][h]!=(t.size()==5))return;}
    actual.insert(b);return;
   }
   for(int x=1;x<=s;x++){b[i]=x;search(i+1);}
  };search(0);
  assert(actual==expected);
  cout<<"s="<<s<<" count="<<actual.size()<<" schedules="<<cov.size()<<endl;
 }
}
