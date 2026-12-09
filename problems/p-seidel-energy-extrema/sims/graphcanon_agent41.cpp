// Exhaustive unlabeled simple graphs of order 1..8 by one-vertex augmentation.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
uint32_t canon(const array<int,8>& a,int n){
 array<int,8> p{},degree{}; for(int i=0;i<n;i++){p[i]=i;degree[i]=__builtin_popcount((unsigned)a[i]);}
 sort(p.begin(),p.begin()+n,[&](int i,int j){return degree[i]!=degree[j]?degree[i]<degree[j]:i<j;});
 vector<pair<int,int>> groups; for(int i=0;i<n;){int j=i+1;while(j<n&&degree[p[i]]==degree[p[j]])j++;groups.push_back({i,j});i=j;}
 uint32_t best=UINT32_MAX;
 auto dfs=[&](auto&& self,int g)->void{if(g==(int)groups.size()){uint32_t b=0;int t=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++,t++)b|=((a[p[i]]>>p[j])&1u)<<t;best=min(best,b);return;}
 auto [l,r]=groups[g];do{self(self,g+1);}while(next_permutation(p.begin()+l,p.begin()+r));};dfs(dfs,0);return best;
}
int main(){vector<uint32_t> gs{0};cout<<1<<" 0\n";for(int n=2;n<=8;n++){
 unordered_set<uint32_t> seen;for(uint32_t g:gs){array<int,8>a{};int t=0;for(int i=0;i<n-1;i++)for(int j=0;j<i;j++,t++)if((g>>t)&1){a[i]|=1<<j;a[j]|=1<<i;}
 for(int x=0;x<(1<<(n-1));x++){a[n-1]=x;for(int i=0;i<n-1;i++)a[i]=(a[i]&((1<<(n-1))-1))|((x>>i&1)<<(n-1));seen.insert(canon(a,n));}}
 gs.assign(seen.begin(),seen.end());sort(gs.begin(),gs.end());cerr<<n<<" "<<gs.size()<<"\n";for(auto b:gs)cout<<n<<" "<<b<<'\n';}}
