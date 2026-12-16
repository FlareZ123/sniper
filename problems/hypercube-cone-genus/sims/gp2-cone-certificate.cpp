// Exact all-n certificate for cone genus of GP(n,2).
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint32_t;
struct State {array<int,6> p; int m;};
Key pack(State s){Key k=Key(s.m)<<18;for(int i=0;i<6;i++)k|=Key(s.p[i])<<(3*i);return k;}
pair<State,int> compose(const State&a,const State&b){
  int dest[12],mark[12],seen=0,score=0;
  for(int i=0;i<6;i++){
    int x=a.p[i],y=b.p[i];dest[i]=(x<3?12+x:6+x-3);dest[i+6]=(y<3?3+y:12+y);
    mark[i]=(a.m>>i)&1;mark[i+6]=(b.m>>i)&1;
  }
  State c{{},0};
  for(int i=0;i<6;i++){
    int x=(i<3?i:i+6),bit=0;
    while(x<12){assert(!(seen>>x&1));seen|=1<<x;bit|=mark[x];x=dest[x];}
    c.p[i]=x-12;c.m|=bit<<i;
  }
  for(int i=0;i<12;i++)if(!(seen>>i&1)){
    int x=i,bit=0;do{assert(x<12&&!(seen>>x&1));seen|=1<<x;bit|=mark[x];x=dest[x];}while(x!=i);
    score+=bit?-1:1;
  }
  assert(seen==4095);return {c,score};
}
int closure(const State&s){int seen=0,total=0;for(int i=0;i<6;i++)if(!(seen>>i&1)){
  int x=i,bit=0;do{assert(!(seen>>x&1));seen|=1<<x;bit|=s.m>>x&1;x=(s.p[x]+3)%6;}while(x!=i);total+=bit?-1:1;
  }
  return total;
}
vector<State> local(){
 vector<State> out;
 for(int ou=1;ou<=2;ou++)for(int ov=1;ov<=2;ov++)for(int mu=0;mu<3;mu++)for(int mv=0;mv<3;mv++){
  State s{{},0};s.p[2]=4;s.p[4]=2;
  for(int i: {0,1,3,5}){
    int vertex=(i==1||i==5),slot=(i>=3),bit=0;
    for(int steps=0;;steps++){
      assert(steps<=1);bit|=slot==(vertex?mv:mu);int o=(slot+(vertex?ov:ou))%3;
      if(o==2){vertex^=1;slot=2;continue;}
      s.p[i]=vertex?(o==0?1:5):(o==0?0:3);s.m|=bit<<i;break;
    }
  }
  out.push_back(s);
 }
 return out;
}
struct Edge{int dst;int8_t w;uint8_t choice;};
int expected_genus(int n){
  if(n<=8)return 2;
  int q=n/10,r=n%10;return 2*q+(r<=1?1:r<=5?2:3);
}
int main(){
 auto opts=local();assert(opts.size()==36);
 State id{{3,4,5,0,1,2},0};vector<State> states{id};unordered_map<Key,int> ids{{pack(id),0}};
 vector<vector<Edge>> adj;
 for(size_t i=0;i<states.size();i++){
  State s=states[i];vector<Edge> v;for(int j=0;j<(int)opts.size();j++){
    auto [t,w]=compose(s,opts[j]);Key key=pack(t);auto [it,newp]=ids.emplace(key,states.size());if(newp)states.push_back(t);
    v.push_back({it->second,(int8_t)w,(uint8_t)j});
  } adj.push_back(move(v));
 }
 assert(states.size()==38793);cout<<"states "<<states.size()<<" transitions "<<36*states.size()<<"\n";
 const int INF=-1000000;int S=states.size();vector<int> d(S,INF),e(S),cl(S);d[0]=0;
 for(int i=0;i<S;i++)cl[i]=closure(states[i]);
 vector<vector<int>> history{d};
 vector<vector<pair<int,int>>> prev(1);
 for(int n=1;n<=82;n++){
  fill(e.begin(),e.end(),INF);vector<pair<int,int>> pre(S,{-1,-1});
  for(int i=0;i<S;i++)if(d[i]!=INF)for(auto x:adj[i]){int k=d[i]+x.w;if(k>e[x.dst]){e[x.dst]=k;pre[x.dst]={i,x.choice};}}
  d.swap(e);history.push_back(d);prev.push_back(move(pre));
  int best=INF,idx=-1;for(int i=0;i<S;i++)if(d[i]!=INF&&d[i]+cl[i]>best){best=d[i]+cl[i];idx=i;}
  if(n>=5){assert(best==n-2*expected_genus(n));cout<<n<<" score "<<best<<" genus "<<expected_genus(n);}
  if(36<=n&&n<=45){
   vector<int> path(n+1);path[n]=idx;
   for(int k=n;k>0;k--){path[k-1]=prev[k][path[k]].first;assert(path[k-1]>=0);}
   assert(path[0]==0);int loop=-1;
   for(int k=0;k+10<=n;k++)if(path[k]==path[k+10]&&history[k+10][path[k+10]]-history[k][path[k]]==6){loop=k;break;}
   assert(loop>=0);cout<<" pump_start "<<loop;
  }
  if(n>=5)cout<<"\n";
 }
 int common=0,mx=INF,mn=-INF;
 for(int i=0;i<S;i++){
  int a=history[22][i],b=history[82][i];
  if(b==INF)continue;
  assert(a!=INF&&b<=a+36);
  common++;mx=max(mx,b-a);mn=min(mn,b-a);
 }
 assert(common==37802&&mx==36&&mn==0);
 cout<<"D82 <= D22+36: "<<common<<" finite states, difference range "<<mn<<".."<<mx<<"\n";
 cout<<"PASS: finite interval, upper induction, all ten pump residues\n";
}
