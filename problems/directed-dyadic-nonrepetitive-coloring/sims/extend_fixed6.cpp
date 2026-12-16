#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
constexpr int N=128,Q=6;
const string old="01201030401020103010201050103040201240120350301041301521501030501";
vector<int> in[N+1],out[N+1];int c[N+1],seen[(N+1)*(N+1)],mark=0;
bool edge[N+1][N+1];uint64_t visits[N+2];vector<pair<int,int>> q;
bool valid(int v,int col){
 for(int x:in[v])if(c[x]==col)return false;
 for(int x=0;x<v;x++)if(c[x]==col){
  int low=v+1;for(int y:out[x])if(y<=v)low=min(low,y);
  if(low>=v)continue;
  ++mark;q.clear();q.emplace_back(x,v);
  for(size_t h=0;h<q.size();h++){
   auto [a,b]=q[h];if(edge[x][b])return false;
   for(int aa:in[a])for(int bb:in[b])if(bb>=low&&c[aa]==c[bb]&&seen[aa*(N+1)+bb]!=mark){
    seen[aa*(N+1)+bb]=mark;q.emplace_back(aa,bb);
   }
  }
 }
 return true;
}
void dfs(int v){
 visits[v]++;if(v==N+1)return;
 if(v%2==0){int x=old[v/2]-'0';if(valid(v,x)){c[v]=x;dfs(v+1);}return;}
 for(int x=0;x<Q;x++)if(x!=old[(v+1)/2]-'0'&&valid(v,x)){c[v]=x;dfs(v+1);}
}
int main(){
 assert(old.size()==65);
 for(int s=1;s<=N;s*=2)for(int i=0;i+s<=N;i+=s){
  in[i+s].push_back(i);out[i].push_back(i+s);edge[i][i+s]=1;
 }
 dfs(0);uint64_t total=0;int last=0;
 for(int i=0;i<=N+1;i++){total+=visits[i];if(visits[i])last=i;}
 cout<<"visits="<<total<<" max="<<last<<" full="<<visits[N+1]<<"\n";
 assert(total==4368942&&last==76&&visits[N+1]==0);
}
