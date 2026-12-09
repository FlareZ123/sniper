#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int M=41,Q=5,P=5;
struct Clause { array<uint16_t,P-1> pairs{}; int len=0; };
vector<int> in[M]; vector<Clause> C[M][M]; vector<int> groups[M];
int col[M]; bool equalcol[M*M]; uint64_t visits[M+1]; uint64_t total_paths=0;
void paths(int end,vector<int>&r){int l=r.size();if(l%2==0){int k=l/2;Clause c; c.len=k-1;for(int j=1;j<k;j++)c.pairs[j-1]=r[j]*M+r[j+k];C[end][r[k]].push_back(c);total_paths++;}if(l<2*P)for(int u:in[r.back()]){r.push_back(u);paths(end,r);r.pop_back();}}
void search(int v,int d){visits[v]++;if(v==M)return;int bad=0;for(int u:groups[v]){int bit=1<<col[u];if(bad&bit)continue;for(const auto &c:C[v][u]){bool match=true;for(int j=0;j<c.len;j++)if(!equalcol[c.pairs[j]]){match=false;break;}if(match){bad|=bit;break;}}if(bad==31)return;}for(int x=0;x<min(d+1,Q);x++)if(!(bad>>x&1)){col[v]=x;for(int j=0;j<v;j++)equalcol[v*M+j]=(x==col[j]);search(v+1,max(d,x+1));}}
int main(){for(int s=1;s<=64;s*=2)for(int u=0;u+s<M;u+=s)in[u+s].push_back(u);for(int v=0;v<M;v++){vector<int> r{v};paths(v,r);for(int u=0;u<v;u++)if(!C[v][u].empty())groups[v].push_back(u);
 for(int u:groups[v]){auto &a=C[v][u];stable_sort(a.begin(),a.end(),[](auto&x,auto&y){return x.len<y.len;});}sort(groups[v].begin(),groups[v].end(),[&](int a,int b){auto &x=C[v][a];auto &y=C[v][b];return make_pair(x.front().len,x.size())<make_pair(y.front().len,y.size());});}
 search(0,0);cout<<"paths="<<total_paths<<"\n";uint64_t n=0;for(int v=0;v<=M;v++){n+=visits[v];cout<<v<<":"<<visits[v]<<" ";}cout<<"\nTOTAL="<<n<<"\n";assert(total_paths==44193);assert(visits[M]==0);assert(n==8510855);}
