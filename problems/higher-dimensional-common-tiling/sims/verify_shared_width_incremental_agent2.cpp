// Agent2: exact incrementally trimmed prefix automaton for overlapping dominoes.
// g++ -O3 -std=c++17 verify_shared_width_incremental_agent2.cpp -o check
// Args: W longitudinal-slope transverse-slope max-prefix-depth state-cap planar-cap
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t; using V=uint64_t;
struct Edge{int j; U m;};
struct Pair{U p,q;};
struct Graph{
 int W,c;U mask,low;vector<Pair> st;vector<vector<Edge>> ed;unordered_map<V,int> id;vector<int> dist;
 V key(U p,U q){return (V(p)<<32)|q;}
 int intern(U p,U q){V k=key(p,q);auto it=id.find(k);if(it!=id.end())return it->second;int i=st.size();id[k]=i;st.push_back({p,q});ed.emplace_back();return i;}
 Graph(int W,int c):W(W),c(c),mask((1u<<W)-1),low(mask>>c){}
 bool build(int cap){
  intern(0,0);
  for(int i=0;i<(int)st.size();i++){
   auto [p,q]=st[i];U req=p|q,allow=low|q;
   if(req&~allow)continue;
   vector<Edge> e;
   auto gen=[&](auto&&self,int y,U m)->void{
    if(y>=W){int j=intern(m^p,(m^q)<<c);e.push_back({j,m});return;}
    U bit=1u<<y;
    if(!(req&bit))self(self,y+1,m);
    if(y+1<W && (allow&(3u<<y))==(3u<<y))self(self,y+2,m|(3u<<y));
   };
   gen(gen,0,0);
   ed[i]=move(e);
   if((int)st.size()>cap){cerr<<"automaton cap "<<st.size()<<endl;return false;}
  }
  vector<vector<int>>rev(st.size());
  for(int i=0;i<(int)st.size();i++)for(auto e:ed[i])rev[e.j].push_back(i);
  dist.assign(st.size(),INT_MAX);dist[0]=0;queue<int>q;q.push(0);
  while(!q.empty()){int j=q.front();q.pop();for(int i:rev[j])if(dist[i]==INT_MAX){dist[i]=dist[j]+1;q.push(i);}}
  int good=0;long long ec=0;
  for(int i=0;i<(int)st.size();i++)if(dist[i]!=INT_MAX){
   good++;auto &e=ed[i];e.erase(remove_if(e.begin(),e.end(),[&](Edge x){return dist[x.j]==INT_MAX;}),e.end());ec+=e.size();
  }else ed[i].clear();
  cerr<<"automaton "<<st.size()<<" good "<<good<<" edges "<<ec<<endl;return true;
 }
};
struct PE{int j;U p,q;};
struct Prefix{vector<vector<PE>> ed,rev;vector<char> active;};
V key(int i,int j){return (V(uint32_t(i))<<32)|uint32_t(j);}
int hi(V k){return k>>32;}int lo(V k){return uint32_t(k);}
int main(int argc,char**argv){
 if(argc!=7)return 2;
 int W=atoi(argv[1]),a=atoi(argv[2]),b=atoi(argv[3]),maxK=atoi(argv[4]);int cap=atoi(argv[5]);int gcap=atoi(argv[6]);
 if(W<1||W>30||a<1||a>=W||b<1||b>=W||maxK<1)return 2;
 Graph g(W,a);if(!g.build(gcap)){cout<<"GRAPH_CAP\n";return 0;}
 vector<vector<Edge>>rev(g.st.size());
 for(int i=0;i<(int)g.ed.size();i++)for(auto e:g.ed[i])rev[e.j].push_back({i,e.m});
 U low=((1u<<W)-1)>>b;
 Prefix prev;prev.ed={{{0,0,0}}};prev.rev=prev.ed;prev.active={0};
 for(int K=1;K<=maxK;K++){
  unordered_set<V> reach;vector<V> todo;reach.insert(0);todo.push_back(0);
  long long ec=0;bool caphit=false;
  auto go=[&](V k,bool backward,auto&& emit)->void{
   const auto &edges=backward?prev.rev[hi(k)]:prev.ed[hi(k)];
   const auto &plan=backward?rev[lo(k)]:g.ed[lo(k)];
   for(auto e:edges){
    U req=e.p|e.q;
    for(auto f:plan){
     U m=f.m;if((m&req)!=req||((m^e.q)&~low))continue;
     emit(key(e.j,f.j),m^e.p,(m^e.q)<<b);
     if(caphit)return;
    }
   }
  };
  for(int j=0;j<(int)todo.size();j++){
   V k=todo[j];
   go(k,false,[&](V n,U,U){ec++;if(reach.count(n))return;if((int)todo.size()>=cap){caphit=true;return;}reach.insert(n);todo.push_back(n);});
   if(caphit){cout<<"CAP "<<W<<" "<<a<<" "<<b<<" "<<K<<" "<<todo.size()<<" "<<ec<<"\n";return 0;}
   if(j&&j%1000000==0)cerr<<"forward "<<K<<" "<<j<<" "<<todo.size()<<"\n";
  }
  long long nf=todo.size();cerr<<"forward done "<<K<<" "<<nf<<" "<<ec<<"\n";
  unordered_map<V,int> good;todo.clear();good[0]=0;todo.push_back(0);
  long long re=0;bool non=false;vector<char> active;
  for(int j=0;j<(int)todo.size();j++){
   V k=todo[j];bool act=K==1?lo(k)!=0:prev.active[hi(k)];active.push_back(act);non=non||act;
   go(k,true,[&](V n,U,U){if(!reach.count(n))return;re++;if(good.count(n))return;int i=todo.size();good[n]=i;todo.push_back(n);});
  }
  cout<<"K "<<K<<" "<<nf<<" "<<ec<<" "<<good.size()<<" "<<re<<" "<<non<<"\n"<<flush;
  if(!non){cout<<"EXCLUDED "<<W<<" "<<a<<" "<<b<<" "<<K<<"\n";return 0;}
  Prefix next;next.ed.resize(todo.size());next.rev.resize(todo.size());next.active=move(active);
  for(int i=0;i<(int)todo.size();i++){
   go(todo[i],false,[&](V n,U p,U q){
    auto it=good.find(n);if(it==good.end())return;
    int j=it->second;next.ed[i].push_back({j,p,q});next.rev[j].push_back({i,p,q});
   });
  }
  prev=move(next);
 }
 cout<<"ACCEPT_PREFIX "<<W<<" "<<a<<" "<<b<<" "<<maxK<<"\n";
}
