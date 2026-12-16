#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int MAX=49,P=3;
struct Clause {array<int,P-1> pairs{}; int len=0;};
vector<int> in[MAX],groups[MAX]; vector<Clause>C[MAX][MAX];
int M,Q,cap,col[MAX]; bool eq[MAX*MAX];
uint64_t nodes[MAX+1],paths_count=0,visits=0;
void paths(int end,vector<int>&r){
 int l=r.size();
 if(l%2==0){int k=l/2;Clause c;c.len=k-1;
  for(int j=1;j<k;j++)c.pairs[j-1]=r[j]*MAX+r[j+k];
  C[end][r[k]].push_back(c);paths_count++;}
 if(l<2*cap)for(int u:in[r.back()]){r.push_back(u);paths(end,r);r.pop_back();}
}
void dfs(int v,int d){
 nodes[v]++;visits++;if(v==M)return;
 int bad=0;
 for(int u:groups[v]){
  int bit=1<<col[u];if(bad&bit)continue;
  for(auto &c:C[v][u]){
   bool match=true;for(int j=0;j<c.len;j++)if(!eq[c.pairs[j]]){match=false;break;}
   if(match){bad|=bit;break;}
  }
  if(bad==(1<<Q)-1)return;
 }
 for(int x=0;x<min(d+1,Q);x++)if(!(bad>>x&1)){
  col[v]=x;for(int j=0;j<v;j++)eq[v*MAX+j]=x==col[j];
  dfs(v+1,max(d,x+1));
 }
}
void run(int m,int q,int p,uint64_t pathcount,uint64_t visitcount,uint64_t lastcount){
 M=m;Q=q;cap=p;paths_count=visits=0;fill(nodes,nodes+MAX+1,0);
 for(int i=0;i<MAX;i++){in[i].clear();groups[i].clear();for(int j=0;j<MAX;j++)C[i][j].clear();}
 for(int s=1;s<M;s*=2)for(int u=0;u+s<M;u+=s)in[u+s].push_back(u);
 for(int v=0;v<M;v++){
  vector<int>r{v};paths(v,r);
  for(int u=0;u<v;u++)if(!C[v][u].empty())groups[v].push_back(u);
  for(int u:groups[v]){auto&a=C[v][u];stable_sort(a.begin(),a.end(),[](auto&x,auto&y){return x.len<y.len;});}
  sort(groups[v].begin(),groups[v].end(),[&](int a,int b){auto&x=C[v][a];auto&y=C[v][b];return make_pair(x.front().len,x.size())<make_pair(y.front().len,y.size());});
 }
 dfs(0,0);
 assert(paths_count==pathcount&&visits==visitcount&&nodes[M-1]==lastcount&&nodes[M]==0);
 cout<<"M="<<M<<" q="<<Q<<" p="<<cap<<" paths="<<paths_count<<" visits="<<visits<<" max="<<M-1<<" PASS\n";
 for(int v=0;v<=M;v++)cout<<v<<":"<<nodes[v]<<" ";cout<<"\n";
}
int main(){run(18,4,2,142,410,16);run(49,5,3,3365,35275541,1235);}