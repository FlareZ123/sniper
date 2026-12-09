#define main mixed_main
#include "MixedCycle93.cpp"
#undef main
#include <tuple>
struct State{int done,p,a,b;};vector<State>S;int sid[2][13][7][7];using Relation=vector<char>;
void init(){for(int p=0;p<=MAX;p++)for(int a=0;a<4;a++)if(p!=a){ids[p][a]=B.size();B.push_back({p,a});}
 for(int done=0;done<2;done++)for(int p=0;p<=12;p++)for(int a=0;a<=(done?6:3);a++)for(int b=0;b<=(done?6:3);b++)if(p!=a&&p!=b&&(!done||a!=b)){sid[done][p][a][b]=S.size();S.push_back({done,p,a,b});}}
bool in(const Relation&U,int done,int p,int a,int b){assert(p>=0&&p<=12&&a>=0&&b>=0&&a<=(done?6:3)&&b<=(done?6:3)&&p!=a&&p!=b&&(!done||a!=b));return U[sid[done][p][a][b]];}
struct OptionalGame{
 int n; vector<pair<int,int>>edges,external;function<bool(const vector<int>&,Mask)> finish;unordered_map<uint64_t,bool> cache;Mask required,full;
 OptionalGame(int n,vector<pair<int,int>> e,vector<pair<int,int>> ext,Mask req,function<bool(const vector<int>&,Mask)> f):n(n),edges(e),external(ext),finish(f),required(req),full((1ull<<e.size())-1){assert(n*4+(int)e.size()<=64);}
 bool play(vector<int>&s,Mask m){
  for(auto[u,p]:external)if(s[u]==p)return false;
  for(unsigned i=0;i<edges.size();i++)if(m>>i&1){auto[u,v]=edges[i];if(s[u]==s[v])return false;}
  if((m&required)==required&&finish(s,m))return true;if(m==full)return false;
  uint64_t k=m;for(int x:s){assert(x>=0&&x<=15);k=(k<<4)|x;}auto it=cache.find(k);if(it!=cache.end())return it->second;
  bool ans=false;for(unsigned i=0;i<edges.size()&&!ans;i++)if(!(m>>i&1)){auto[u,v]=edges[i];Mask mm=m|1ull<<i;for(int t=3;t>=1;t--){s[u]+=t;bool left=play(s,mm);s[u]-=t;if(!left)continue;s[v]+=t;bool right=play(s,mm);s[v]-=t;if(right){ans=true;break;}}}
  cache.emplace(k,ans);return ans;
 }
 bool run(vector<int>s,Mask m=0){return play(s,m);}
};
bool endgame(const Table&W,State s,bool extra){
 vector<pair<int,int>> e={{0,1},{0,2},{0,3}};petal(e,1,4,5);int n=6;
 if(extra){e.push_back({2,6});petal(e,2,7,8);n=9;}
 OptionalGame g(n,e,{{0,s.p},{1,s.p}},(1ull<<e.size())-1,[&](auto&v,Mask){return goodPetal(v[1],v[4],v[5])&&(extra?member(W[id(v[0],v[3])],v[2],v[6])&&goodPetal(v[2],v[7],v[8]):member(W[id(v[0],v[3])],v[0],v[2]));});
 vector<int>v(n);v[0]=s.a;v[1]=s.b;return g.run(v,s.done);
}
Relation endrel(const Table&W,const Table&prev){Relation R;int extra=0;for(auto s:S){bool v=endgame(W,s,false);if(!v){v=endgame(prev,s,true);extra+=v;}R.push_back(v);}cout<<"end extra "<<extra<<endl;return R;}
bool spstep(const Relation&R,State s){
 vector<pair<int,int>>e={{0,1},{0,2},{0,3},{2,3}};petal(e,1,4,5); // next base bit 3 optional
 OptionalGame g(6,e,{{0,s.p},{1,s.p}},127-8,[&](auto&v,Mask m){return goodPetal(v[1],v[4],v[5])&&in(R,m>>3&1,v[0],v[2],v[3]);});
 return g.run({s.a,s.b,0,0,0,0},s.done);
}
Relation step(const Relation&R){Relation T;for(auto s:S)T.push_back(spstep(R,s));return T;}
bool start(const Relation&R,int p,int a){vector<pair<int,int>>e={{0,1},{0,2},{1,2}};OptionalGame g(3,e,{{0,p}},3,[&](auto&v,Mask m){return in(R,m>>2&1,v[0],v[1],v[2]);});return g.run({a,0,0});}
int main(int argc,char**argv){init();assert(S.size()==642);cout<<"states="<<S.size()<<endl;vector<Table>seq{base()};for(int j=1;j<=4;j++)seq.push_back(advance(seq.back()));assert(seq[2]==seq[4]);int j0=argc>1?atoi(argv[1]):1,j1=argc>1?j0:4;assert(j0>=1&&j1<=4);for(int j=j0;j<=j1;j++){
 vector<Relation>rs{endrel(seq[j],seq[j-1])};for(int k=0;k<30;k++){auto&R=rs.back();int count=0;for(auto v:R)count+=v;int fail=0;for(auto[p,a]:B)if(!start(R,p,a)){cout<<" fail "<<p<<","<<a;fail++;}cout<<" j="<<j<<" k="<<k<<" mass="<<count<<" fail="<<fail<<endl;assert(fail==0);
 auto next=step(R);int eq=-1;for(int i=0;i<(int)rs.size();i++)if(rs[i]==next){eq=i;break;}if(eq>=0){cout<<"period first="<<eq<<" last="<<k+1<<endl;assert(eq==2&&k+1==3);break;}assert(k<2);rs.push_back(move(next));}
 }return 0;}
