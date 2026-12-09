// Exact joint-face optimization and near-optimal derivation count, M=27, n=2.
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <limits>
#include <chrono>
#include <cstdint>
using namespace std;
constexpr int M=27, n=2, L=3, Q=399, NEG=-100000, SL=4;
constexpr array<int,L> R={18,6,2}, A={6,2,1};
using State=array<int,L>;
struct Transition {short state, reward;};
array<State,Q> decode;
vector<Transition> tr[2][Q][Q];
int encode(State s){return (s[0]*7+s[1])*3+s[2];}
int mod(int a,int r){return (a%r+r)%r;}
void prepare(){
 for(int i=0;i<Q;i++)decode[i]={i/21,(i/3)%7,i%3};
 for(int forward=0;forward<2;forward++)for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){
  vector<pair<State,int>> v={{{0,0,0},0}};
  for(int j=0;j<L;j++){
   int r=R[j],a=decode[x][j],b=decode[y][j],delta=forward?mod(-M*(n-1),r):0;
   vector<pair<int,int>> choices;
   if(a==r){if(b==r)choices.push_back({r,0});else if(!forward && b==0)choices.push_back({r,A[j]});}
   else if(b==r){if(forward)choices.push_back({mod(a+delta,r),0});}
   else{choices.push_back({mod(a+b+delta,r),0});if(b==0)choices.push_back({mod(a+delta,r),A[j]});}
   vector<pair<State,int>> u;
   for(auto [s,w]:v)for(auto [c,d]:choices){s[j]=c;u.push_back({s,w+d});}
   v.swap(u);if(v.empty())break;
  }
  for(auto [s,w]:v)tr[forward][x][y].push_back({short(encode(s)),short(w)});
 }
}
using Profile=array<int,Q>;
struct DP{Profile partial[2], valid;};
DP dp[M][2][M];
Profile base(int w,int outgoing_parent){Profile p;p.fill(NEG);for(int mask=0;mask<8;mask++){State s;for(int j=0;j<L;j++)s[j]=(mask>>j&1)?R[j]:mod(w+M*(n-1)*(1-outgoing_parent),R[j]);p[encode(s)]=0;}return p;}
int cut_cost(int u,int forward){int c=0,s=forward?M-u:u;for(int j=0;j<L;j++)if(s%R[j]==0)c+=A[j];return c;}
void combine(Profile &dest,const Profile& p,const Profile& q,int forward,int cost){
 for(int x=0;x<Q;x++)if(p[x]>NEG)for(int y=0;y<Q;y++)if(q[y]>NEG){int w=p[x]+q[y]-cost;for(auto t:tr[forward][x][y])dest[t.state]=max(dest[t.state],w+t.reward);}
}
int root_reward(int i){int val=0;for(int j=0;j<L;j++){if(decode[i][j]==0)val+=A[j];else if(decode[i][j]!=R[j])return NEG;}return val;}
int close_root(const Profile& p){int best=NEG;for(int i=0;i<Q;i++)if(p[i]>NEG && root_reward(i)>NEG)best=max(best,p[i]+root_reward(i));return best;}
void maxdp(int leafcap){
 for(int w=1;w<M;w++)for(int h=0;h<M;h++)for(int op=0;op<2;op++){
  auto& d=dp[h][op][w];d.partial[0]=base(w,op);d.partial[1].fill(NEG);d.valid.fill(NEG);
  if(h==0 && op){d.partial[0].fill(NEG);continue;}
  Profile merged[2];merged[0].fill(NEG);merged[1].fill(NEG);
  for(int u=1;u<w;u++)for(int forward=0;forward<2;forward++){
   int ch=h+(forward?-1:1);if(ch<0||ch>=M)continue;
   for(int a=0;a<2;a++)combine(merged[a||forward],dp[h][op][w-u].partial[a],dp[ch][1-forward][u].valid,forward,cut_cost(u,forward));
  }
  for(int a=0;a<2;a++)for(int i=0;i<Q;i++)d.partial[a][i]=max(d.partial[a][i],merged[a][i]);
  if(h==0&&!op){d.valid=merged[0];if(w<=leafcap){auto b=base(w,op);for(int i=0;i<Q;i++)d.valid[i]=max(d.valid[i],b[i]);}}
  else for(int i=0;i<Q;i++)d.valid[i]=max(merged[1][i],op?merged[0][i]:NEG);
 }
}
using Counts=array<uint64_t,SL+1>;
using CountProfile=array<Counts,Q>;
struct CountDP{CountProfile partial[2],valid;};
CountDP cnt[M][2][M];
constexpr uint64_t INF=1000000000000000000ULL;
void add(uint64_t &a,uint64_t b,uint64_t c){__uint128_t x=(__uint128_t)b*c+a;a=(x>=INF?INF:uint64_t(x));}
void addcount(Counts &dest,int slack,const Counts&a,const Counts&b){if(slack<0||slack>SL)return;for(int i=0;i+slack<=SL;i++)if(a[i])for(int j=0;i+j+slack<=SL;j++)if(b[j])add(dest[i+j+slack],a[i],b[j]);}
void countdp(int leafcap){
 for(int w=1;w<M;w++)for(int h=0;h<M;h++)for(int op=0;op<2;op++){
  auto& d=dp[h][op][w];auto& cd=cnt[h][op][w];cd={};if(h==0&&op)continue;
  auto b=base(w,op);for(int i=0;i<Q;i++)if(b[i]==0){int s=d.partial[0][i];if(s>=0&&s<=SL)cd.partial[0][i][s]++;if(h==0&&w<=leafcap){s=d.valid[i];if(s>=0&&s<=SL)cd.valid[i][s]++;}}
  for(int u=1;u<w;u++)for(int f=0;f<2;f++){
   int ch=h+(f?-1:1);if(ch<0||ch>=M)continue;
   auto& b=dp[ch][1-f][u].valid;auto& bc=cnt[ch][1-f][u].valid;
   int cost=cut_cost(u,f);
   for(int a=0;a<2;a++){
    auto& p=dp[h][op][w-u].partial[a];auto& pc=cnt[h][op][w-u].partial[a];int flag=a||f;
    for(int x=0;x<Q;x++)if(p[x]>NEG)for(int y=0;y<Q;y++)if(b[y]>NEG){int val=p[x]+b[y]-cost;for(auto t:tr[f][x][y]){
      int v=val+t.reward,k=t.state;addcount(cd.partial[flag][k],d.partial[flag][k]-v,pc[x],bc[y]);
      if(h==0||op||flag)addcount(cd.valid[k],d.valid[k]-v,pc[x],bc[y]);
    }}
   }
  }
 }
}
// Canonical rooted weighted oriented trees. Each child integer encodes 2*id+forward.
#include <unordered_map>
#include <unordered_set>
#include <memory>
#include <string>
struct Node{int weight;vector<int> children;bool operator==(const Node&b)const{return weight==b.weight&&children==b.children;}};
struct NodeHash{size_t operator()(const Node&n)const{uint64_t h=n.weight+0x9e3779b97f4a7c15ULL;for(int x:n.children)h^=uint64_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
vector<Node> nodes;
unordered_map<Node,int,NodeHash> interned;
int intern(Node n){auto it=interned.find(n);if(it!=interned.end())return it->second;int id=nodes.size();nodes.push_back(n);interned.emplace(move(n),id);return id;}
int leaf(int w){return intern({w,{}});}
int append(int a,int b,int f){Node n=nodes[a];int v=2*b+f;n.children.insert(upper_bound(n.children.begin(),n.children.end(),v),v);return intern(move(n));}
struct Rev {short x,y,reward;};
vector<Rev> rev[2][Q];
void reverse_transitions(){for(int f=0;f<2;f++)for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)for(auto t:tr[f][x][y])rev[f][t.state].push_back({short(x),short(y),t.reward});}
// mode 0/1 = partial root with no/at least one forward child, mode 2 = valid subtree.
using Memo=unordered_map<uint64_t,unique_ptr<vector<int>>>;
Memo memo;
int leafcap=4;
uint64_t querykey(int w,int h,int op,int mode,int s,int slack){return (((((uint64_t(w)*M+h)*2+op)*3+mode)*Q+s)*(SL+1)+slack);}
const Profile& prof(int w,int h,int op,int mode){auto& d=dp[h][op][w];return mode==2?d.valid:d.partial[mode];}
const CountProfile& cprof(int w,int h,int op,int mode){auto& d=cnt[h][op][w];return mode==2?d.valid:d.partial[mode];}
const vector<int>& enumerate(int w,int h,int op,int mode,int s,int slack){
 assert(0<=slack&&slack<=SL&&cprof(w,h,op,mode)[s][slack]);
 uint64_t key=querykey(w,h,op,mode,s,slack);auto it=memo.find(key);if(it!=memo.end())return *it->second;
 int target=prof(w,h,op,mode)[s]-slack;vector<int> found;
 bool base_ok=(mode==0)||(mode==2&&h==0&&!op&&w<=leafcap);
 if(base_ok&&target==0&&base(w,op)[s]==0)found.push_back(leaf(w));
 for(int u=1;u<w;u++)for(int f=0;f<2;f++){
  int ch=h+(f?-1:1);if(ch<0||ch>=M)continue;int cost=cut_cost(u,f);
  auto& b=prof(u,ch,1-f,2);auto& bc=cprof(u,ch,1-f,2);
  for(int a=0;a<2;a++){
   int flag=a||f;
   if(mode<2&&mode!=flag)continue;
   if(mode==2&&!(h==0||op||flag))continue;
   auto& p=prof(w-u,h,op,a);auto& pc=cprof(w-u,h,op,a);
   for(auto r:rev[f][s]){
    int x=r.x,y=r.y;if(p[x]<=NEG||b[y]<=NEG)continue;
    int diff=p[x]+b[y]-cost+r.reward-target;
    if(diff<0||diff>SL)continue;
    for(int i=0;i<=diff;i++)if(pc[x][i]&&bc[y][diff-i]){
     const auto& left=enumerate(w-u,h,op,a,x,i);
     const auto& right=enumerate(u,ch,1-f,2,y,diff-i);
     for(int l:left)for(int r:right)found.push_back(append(l,r,f));
    }
   }
  }
 }
 sort(found.begin(),found.end());found.erase(unique(found.begin(),found.end()),found.end());
 assert(!found.empty());
 auto p=make_unique<vector<int>>(move(found));auto& ref=*p;memo.emplace(key,move(p));return ref;
}
using I=int64_t;
I powmod(I a,I e,I p){I b=1;for(;e;e>>=1,a=a*a%p)if(e&1)b=b*a%p;return b;}
constexpr int B=M*M;
struct Field{int p,x;array<int,2*B+1> power,invden;};
Field makefield(int p,int x){
 for(int k=2;I(k)*k<=p;k++)assert(p%k);assert(powmod(x,M,p)==2);
 Field f;f.p=p;f.x=x;int t=powmod(x,p-2,p);f.power[B]=1;
 for(int e=1;e<=B;e++){f.power[B+e]=I(f.power[B+e-1])*t%p;f.power[B-e]=I(f.power[B-e+1])*x%p;}
 for(int e=-B;e<=B;e++)if(e){int d=(p+1-f.power[B+e])%p;assert(d);f.invden[B+e]=powmod(d,p-2,p);assert(I(d)*f.invden[B+e]%p==1);}
 return f;
}
using Series=vector<pair<int,int>>;
struct Evaluator{
 Field f;unordered_map<int,Series> cache;
 explicit Evaluator(Field field):f(field){}
 Series multiply(const Series&a,const Series&b){
  // Sparse convolution; exponents correspond to connected selected subtrees.
  Series c;c.reserve(a.size()*b.size());for(auto [e,u]:a)for(auto [g,v]:b){assert(abs(e+g)<=B);c.push_back({e+g,int(I(u)*v%f.p)});}sort(c.begin(),c.end());
  Series d;for(auto [e,u]:c){if(d.empty()||d.back().first!=e)d.push_back({e,u});else d.back().second=(d.back().second+u)%f.p;}
  d.erase(remove_if(d.begin(),d.end(),[](auto p){return !p.second;}),d.end());return d;
 }
 Series integrand(int id,int op){const auto& a=nodes[id];int out=op;for(int c:a.children)out+=c%2;Series s={{a.weight+M*(1-out),1}};for(int c:a.children)s=multiply(s,branch(c/2,1-c%2));for(auto [e,u]:s)assert(e&&abs(e)<=B);return s;}
 const Series& branch(int id,int op){int key=2*id+op;auto it=cache.find(key);if(it!=cache.end())return it->second;
  Series a=integrand(id,op),b;int c0=0;for(auto [e,u]:a){int v=I(u)*f.invden[B+e]%f.p;if(op)b.push_back({e,v});else{c0=(c0+v)%f.p;b.push_back({e,int((f.p-I(v)*f.power[B+e]%f.p)%f.p)});}}
  if(!op&&c0)b.push_back({0,c0});sort(b.begin(),b.end());return cache.emplace(key,move(b)).first->second;
 }
 int evaluate(int id){int ans=0;for(auto [e,u]:integrand(id,0))ans=(ans+I(u)*f.invden[B+e])%f.p;return ans;}
};

// Independent literal ideal-chain evaluator for small trees, and fixed-tree
// single-modulus face DP for every reconstructed candidate.
struct Flat{vector<int>w;vector<pair<int,int>>edges;};
int flatten(int id,Flat& f){int a=f.w.size();f.w.push_back(nodes[id].weight);for(int c:nodes[id].children){int b=flatten(c/2,f);f.edges.push_back(c%2?make_pair(a,b):make_pair(b,a));}return a;}
int literal_H(int id,const Field& f){Flat g;flatten(id,g);int K=g.w.size(),full=(1<<K)-1;assert(K<=10);vector<int>E=g.w;for(int &e:E)e+=M;for(auto [a,b]:g.edges)E[a]-=M;vector<int>C(1<<K);int H=1;
 for(int mask=1;mask<full;mask++){bool ideal=true;for(auto [a,b]:g.edges)if((mask>>b&1)&&!(mask>>a&1)){ideal=false;break;}if(!ideal)continue;int e=0;for(int j=0;j<K;j++)if(mask>>j&1)e+=E[j];assert(e&&abs(e)<=B);int sum=1;for(int v=(mask-1)&mask;v;v=(v-1)&mask)sum=(sum+C[v])%f.p;C[mask]=I(sum)*f.power[B+e]%f.p*f.invden[B+e]%f.p;H=(H+C[mask])%f.p;}
 return H;
}
void diagnostic_evaluation(Evaluator& ev){uint64_t rng=40810427;auto rnd=[&](int n){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return int(rng%n);};for(int trial=0;trial<500;trial++){int k=1+rnd(9);vector<int>w(k,1),p(k),f(k),id(k);for(int i=k;i<M;i++)w[rnd(k)]++;for(int i=1;i<k;i++){p[i]=rnd(i);f[i]=rnd(2);}for(int i=k-1;i>=0;i--){id[i]=leaf(w[i]);for(int j=i+1;j<k;j++)if(p[j]==i)id[i]=append(id[i],id[j],f[j]);}int a=I(ev.evaluate(id[0]))*((ev.f.p+1-ev.f.power[B+2*M])%ev.f.p)%ev.f.p;assert(a==literal_H(id[0],ev.f));}cout<<"PASS 500 literal ideal-chain evaluator checks in field "<<ev.f.p<<endl;}
struct Single{vector<int> F;int Z,mass,cuts;};
Single fixed_face(int id,int op,int R){const auto& a=nodes[id];int out=op;for(int c:a.children)out+=c%2;Single s{vector<int>(R,NEG),0,a.weight,0};s.F[mod(a.weight+M*(1-out),R)]=0;
 for(int c:a.children){int forward=c%2;auto q=fixed_face(c/2,1-forward,R);s.mass+=q.mass;s.cuts+=q.cuts+((forward?M-q.mass:q.mass)%R==0);s.Z+=forward?q.Z:max(q.Z,q.F[0]+1);vector<int>F(R,NEG);for(int i=0;i<R;i++)if(s.F[i]>NEG){int close=max(q.F[0]+1,forward?q.Z:NEG);if(close>NEG)F[i]=max(F[i],s.F[i]+close);for(int j=0;j<R;j++)if(q.F[j]>NEG)F[(i+j)%R]=max(F[(i+j)%R],s.F[i]+q.F[j]);}s.F=move(F);}
 return s;
}
int fixed_excess(int id){int ans=0;for(int j=0;j<L;j++){auto s=fixed_face(id,0,R[j]);assert(s.mass==M);ans+=A[j]*(max(s.Z,s.F[0]+1)-1-s.cuts);}return ans;}
void check_graded(int id,int op,int h,bool root=false){const auto& a=nodes[id];int out=op;for(int c:a.children)out+=c%2;assert(h>=0);assert((h==0)==(out==0));if(!root&&a.children.empty())assert(!op&&a.weight<=leafcap);for(int c:a.children)check_graded(c/2,1-c%2,h+(c%2?-1:1));}
string show(int id){auto& a=nodes[id];string s=to_string(a.weight)+"(";for(int c:a.children)s+=(c%2?">":"<")+show(c/2)+",";return s+")";}
int main(int argc,char**argv){prepare();reverse_transitions();auto start=chrono::steady_clock::now();
 // Every possible leaf weight >=5 excludes by unrestricted max DP.
 maxdp(M);for(int u=1;u<=M-5;u++){Profile p;p.fill(NEG);combine(p,base(M-u,0),dp[1][1][u].valid,0,cut_cost(u,0));assert(close_root(p)<45);}
 maxdp(leafcap);countdp(leafcap);int select=argc>1?atoi(argv[1]):0;
 Evaluator e1(makefield(1999979,173476)),e2(makefield(2000003,193377));
 diagnostic_evaluation(e1);diagnostic_evaluation(e2);
 uint64_t total_deriv=0,total_trees=0,total_zeros=0;int checksum=0;
 for(int u=M-leafcap;u<M;u++){
  if(select&&M-u!=select)continue;
  auto p=base(M-u,0);auto& q=dp[1][1][u].valid;auto& c=cnt[1][1][u].valid;uint64_t num=0;int mx=NEG;unordered_set<int> roots;
  for(int x=0;x<Q;x++)if(p[x]>NEG)for(int y=0;y<Q;y++)if(q[y]>NEG)for(auto t:tr[0][x][y]){int rr=root_reward(t.state);if(rr<=NEG)continue;int v=p[x]+q[y]-cut_cost(u,0)+t.reward+rr;mx=max(mx,v);for(int s=0;s<=SL&&v-s>=45;s++)if(c[y][s]){add(num,c[y][s],1);const auto& ids=enumerate(u,1,1,2,y,s);int id=leaf(M-u);for(int b:ids)roots.insert(append(id,b,0));}}
  assert(mx<=45+SL);
  cout<<"root mass "<<M-u<<" max excess "<<mx-9<<" witness derivations "<<num<<" canonical rooted trees "<<roots.size()<<" memo queries "<<memo.size()<<" interned nodes "<<nodes.size()<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  uint64_t zeros=0;for(int id:roots){check_graded(id,0,0,true);assert(fixed_excess(id)>=36);int a=e1.evaluate(id);checksum=(checksum+a)%e1.f.p;if(!a){zeros++;int b=e2.evaluate(id);if(!b){cerr<<"DOUBLE ZERO "<<show(id)<<endl;return 1;}}}
  cout<<"root mass "<<M-u<<" field1 zeros "<<zeros<<" field2 zero 0, field1 cache "<<e1.cache.size()<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  total_deriv+=num;total_trees+=roots.size();total_zeros+=zeros;
 }
 cout<<"PASS graded M=27, witness derivations "<<total_deriv<<" rooted candidates "<<total_trees<<" field1 zeros "<<total_zeros<<" double zero 0 checksum "<<checksum<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
