#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int M=129,P=5;
struct Clause {array<int,P-1> pairs{};int len=0;};
vector<int> in[M],groups[M];vector<Clause> C[M][M];
int Q[3],col[M];bool eq[M*M];uint64_t nodes[M+1],paths_count=0;
void paths(int end,vector<int>&r){int l=r.size();if(l%2==0){int k=l/2;bool base=true;for(int j=0;j<k;j++)if((r[j]-r[j+k])%3!=0){base=false;break;}if(base){Clause c;c.len=k-1;for(int j=1;j<k;j++)c.pairs[j-1]=r[j]*M+r[j+k];C[end][r[k]].push_back(c);paths_count++;}}if(l<2*P)for(int u:in[r.back()]){r.push_back(u);paths(end,r);r.pop_back();}}
void dfs(int v,array<int,3>d){nodes[v]++;if(v==M)return;int bad=0,b=v%3;for(int u:groups[v]){int bit=1<<col[u];if(bad&bit)continue;for(auto &c:C[v][u]){bool match=true;for(int j=0;j<c.len;j++)if(!eq[c.pairs[j]]){match=false;break;}if(match){bad|=bit;break;}}if(bad==(1<<Q[b])-1)return;}
for(int x=0;x<min(d[b]+1,Q[b]);x++)if(!(bad>>x&1)){col[v]=x;for(int j=0;j<v;j++)eq[v*M+j]=x==col[j];auto e=d;e[b]=max(e[b],x+1);dfs(v+1,e);}}
int main(){for(int s=1;s<M;s*=2)for(int u=0;u+s<M;u+=s)in[u+s].push_back(u);for(int v=0;v<M;v++){vector<int>r{v};paths(v,r);for(int u=0;u<v;u++)if(!C[v][u].empty())groups[v].push_back(u);for(int u:groups[v]){auto&a=C[v][u];stable_sort(a.begin(),a.end(),[](auto&x,auto&y){return x.len<y.len;});}sort(groups[v].begin(),groups[v].end(),[&](int a,int b){auto&x=C[v][a];auto&y=C[v][b];return make_pair(x.front().len,x.size())<make_pair(y.front().len,y.size());});}
assert(paths_count==19488);uint64_t total=0;for(int a=1;a<=5;a++)for(int b=1;b<=6-a;b++){int c=7-a-b;Q[0]=a;Q[1]=b;Q[2]=c;fill(nodes,nodes+M+1,0);dfs(0,{0,0,0});uint64_t sum=0;int last=0;for(int v=0;v<=M;v++){sum+=nodes[v];if(nodes[v])last=v;}assert(nodes[M]==0);total+=sum;cout<<a<<b<<c<<" "<<sum<<" "<<last<<"\n";}
cout<<"paths="<<paths_count<<" total="<<total<<"\n";assert(total==39228454);
}
