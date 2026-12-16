
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <deque>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
using K=uint64_t;
const int MAXV=54;
int m_even=2, fixedmask=0, oddaxes=12;
int pc(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
vector<int> bits(U x){vector<int> v;while(x){int a=low(x);v.push_back(a);x&=x-1;}return v;}
struct Graph{
 int n=0,w[4],stride[4],coord[MAXV][4];
 U all=0,even=0,odd=0,adj[MAXV]{},faces[8]{},fa=0,fb=0;
};
Graph graphs[16];
Graph& G(int type){return graphs[type];}
void init(){
 for(int type=0;type<16;type++){
  if((type&~oddaxes)||((type&fixedmask)!=fixedmask))continue;
  Graph&g=G(type);
  int n=1;for(int a=0;a<4;a++){g.stride[a]=n;g.w[a]=2+((type>>a)&1);n*=g.w[a];}
  g.n=n;g.all=(1ull<<n)-1;
  for(int v=0;v<n;v++){
   int parity=0;bool fa=true,fb=true;
   for(int a=0;a<4;a++){
    int c=v/g.stride[a]%g.w[a];g.coord[v][a]=c;parity^=c&1;
    if(c==0)g.faces[2*a]|=1ull<<v;
    else g.adj[v]|=1ull<<(v-g.stride[a]);
    if(c==g.w[a]-1)g.faces[2*a+1]|=1ull<<v;
    else g.adj[v]|=1ull<<(v+g.stride[a]);
    if(oddaxes&(1<<a)){if(c!=0)fa=false;if(c!=g.w[a]-1)fb=false;}
   }
   if(parity)g.odd|=1ull<<v;else g.even|=1ull<<v;
   if(fa&&type==fixedmask)g.fa|=1ull<<v;
   if(fb&&type==oddaxes)g.fb|=1ull<<v;
  }
 }
}
int reverseface(int t){return t^1;}
int mapvertex(int v,int t,int type,int newtype){
 if(v<0)return v;
 Graph&g=G(type);Graph&h=G(newtype);int u=0;
 for(int a=0;a<4;a++){
  int c=g.coord[v][a];if(a==t/2)c=(t%2)?0:h.w[a]-1;
  u+=c*h.stride[a];
 }
 return u;
}
U maproots(U u,int t,int type,int newtype){U v=0;while(u){int x=low(u);u&=u-1;v|=1ull<<mapvertex(x,t,type,newtype);}return v;}
struct Pairing {array<int,3> a{},b{};int k=0;};
void generate_pairs(const vector<int>& v,int used,Pairing p,vector<Pairing>& out){
 if(used==(1<<(int)v.size())-1){out.push_back(p);return;}
 int i=0;while(used&(1<<i))i++;
 for(int j=i+1;j<(int)v.size();j++)if(!(used&(1<<j))){
  Pairing q=p;q.a[q.k]=v[i];q.b[q.k]=v[j];q.k++;
  generate_pairs(v,used|(1<<i)|(1<<j),q,out);
 }
}
unordered_map<U,vector<Pairing>> pairings;
const vector<Pairing>& getpair(U t){
 auto [it,ins]=pairings.try_emplace(t);
 if(ins)generate_pairs(bits(t),0,Pairing{},it->second);
 return it->second;
}
struct Key{U m;K code;bool operator==(const Key&o)const{return m==o.m&&code==o.code;}};
struct KH{size_t operator()(const Key&k)const{return k.m^(k.code*0x9e3779b97f4a7c15ull);}};
unordered_map<Key,uint8_t,KH> memo[16];
uint64_t ncalls=0,nmiss=0,ntests=0,solver_nodes=0,caps=0;
K paircode(const Pairing&p){K c=p.k;for(int i=0;i<p.k;i++)c=(c<<12)|(p.a[i]<<6)|p.b[i];return c;}
struct S{
 U avail[MAXV]{};
 uint8_t need[MAXV]{},par[MAXV]{},term[MAXV]{};
 int rt(int v){while(par[v]!=v){par[v]=par[par[v]];v=par[v];}return v;}
 void exclude(int a,int b){avail[a]&=~(1ull<<b);avail[b]&=~(1ull<<a);}
 bool take(int a,int b){
  if(!need[a]||!need[b]||!(avail[a]&(1ull<<b)))return false;
  int x=rt(a),y=rt(b);if(x==y||(term[x]&&term[y]&&term[x]!=term[y]))return false;
  par[x]=y;term[y]|=term[x];exclude(a,b);need[a]--;need[b]--;return true;
 }
};
int maxnodes=3000;
bool solve(S st,U used,int&budget){
 if(--budget<0)return false;solver_nodes++;
 bool change=true;
 while(change){
  change=false;
  for(U z=used;z;z&=z-1){
   int v=low(z),n=pc(st.avail[v]),r=st.need[v];
   if(n<r)return false;
   if(!r&&n){for(U a=st.avail[v];a;a&=a-1)st.exclude(v,low(a));change=true;}
   else if(r&&n==r){while(st.avail[v])if(!st.take(v,low(st.avail[v])))return false;change=true;}
  }
 }
 int best=-1,score=100, bestn=0;
 for(U z=used;z;z&=z-1){
  int v=low(z),n=pc(st.avail[v]),r=st.need[v];
  if(!r)continue;
  int c=r==1?n:n*(n-1)/2;
  if(c<score||(c==score&&n<bestn)){best=v;score=c;bestn=n;}
 }
 if(best<0)return true;
 int r=st.need[best];vector<int> nbr=bits(st.avail[best]);
 sort(nbr.begin(),nbr.end(),[&](int a,int b){int x=pc(st.avail[a])-st.need[a],y=pc(st.avail[b])-st.need[b];return x!=y?x<y:a<b;});
 for(int i=0;i<(int)nbr.size();i++)for(int j=(r==1?i:i+1);j<(int)nbr.size();j++){
  if(budget<0)return false;
  S next=st;int a=nbr[i],b=nbr[j];
  if(!next.take(best,a))continue;
  if(r==2&&!next.take(best,b))continue;
  for(U z=next.avail[best];z;z&=z-1)next.exclude(best,low(z));
  if(solve(next,used,budget))return true;
  if(r==1)break;
 }
 return false;
}
// Grow one prescribed path at a time; successful leaves directly witness covers.
struct Grow{
 Graph&g;Pairing p;int&budget;
 U later[4]{};
 Grow(Graph&gg,const Pairing&pp,int&bb):g(gg),p(pp),budget(bb){
  for(int i=p.k-1;i>=0;i--)later[i]=later[i+1]|(1ull<<p.a[i])|(1ull<<p.b[i]);
 }
 bool start(U m,int i){
  if(i==p.k)return !m;
  if((m&later[i])!=later[i])return false;
  return rec(m^(1ull<<p.a[i]),p.a[i],i);
 }
 bool rec(U rem,int cur,int i){
  if(--budget<0)return false;solver_nodes++;
  int end=p.b[i];U cbit=1ull<<cur,ebit=1ull<<end;
  if(cur==end)return start(rem,i+1);
  U ts=later[i+1]|ebit;
  U allowed=g.adj[cur]&rem&~later[i+1],forced=0;
  if(!allowed)return false;
  for(U z=rem;z;z&=z-1){
   int v=low(z),need=(ts>>v&1)?1:2;
   U adj=g.adj[v]&(rem|cbit);int n=pc(adj);
   if(n<need)return false;
   if(n==need&&(adj&cbit)){
    if(!(allowed&(1ull<<v)))return false;
    forced|=1ull<<v;if(pc(forced)>1)return false;
   }
  }
  if(forced)allowed&=forced;
  // Every potential component must carry complete endpoint pairs and the right imbalance.
  // Use rem+cur, with current vertex standing for the active pair's starting endpoint.
  U left=rem|cbit;
  while(left){
   U comp=0,front=left&-left;
   while(front){
    comp|=front;U nx=0;
    for(U z=front;z;z&=z-1)nx|=g.adj[low(z)];
    front=nx&left&~comp;
   }
   left&=~comp;
   int req=0,nn=0;
   for(int j=i;j<p.k;j++){
    int a=(j==i?cur:p.a[j]),b=p.b[j];
    bool x=comp>>a&1,y=comp>>b&1;if(x!=y)return false;
    if(x){nn++;req+=((g.even>>a)&1)+((g.even>>b)&1)-1;}
   }
   if(!nn||pc(comp&g.even)-pc(comp&g.odd)!=req)return false;
  }
  if(i==p.k-1&&rem!=ebit)allowed&=~ebit;
  if(!allowed)return false;
  vector<int> ns=bits(allowed);
  sort(ns.begin(),ns.end(),[&](int a,int b){
   if(i+1<p.k){
    int da=0,db=0;for(int k=0;k<4;k++){da+=abs(g.coord[a][k]-g.coord[end][k]);db+=abs(g.coord[b][k]-g.coord[end][k]);}
    if(da!=db)return da<db;
   }
   int x=pc(g.adj[a]&rem),y=pc(g.adj[b]&rem);return x!=y?x<y:a<b;
  });
  for(int v:ns){if(budget<0)return false;if(rec(rem^(1ull<<v),v,i))return true;}
  return false;
 }
};
bool cover(U m,const Pairing&p,int type){
 ncalls++;Key key{m,paircode(p)};
 auto&mem=memo[type];auto it=mem.find(key);if(it!=mem.end())return it->second;
 nmiss++;
 Graph&g=G(type);S st;int req=0;
 for(int i=0;i<p.k;i++){int a=p.a[i],b=p.b[i];req+=((g.even>>a)&1)+((g.even>>b)&1)-1;}
 if(pc(m&g.even)-pc(m&g.odd)!=req){mem[key]=0;return false;}
 for(U z=m;z;z&=z-1){int v=low(z);st.avail[v]=g.adj[v]&m;st.need[v]=2;st.par[v]=v;}
 for(int i=0;i<p.k;i++){
  int a=p.a[i],b=p.b[i];
  st.need[a]=st.need[b]=1;st.term[a]=st.term[b]=1<<i;
 }
 int budget=maxnodes;Grow gr(g,p,budget);bool ok=gr.start(m,0);
 if(!ok&&budget<0){budget=maxnodes;ok=solve(st,m,budget);}
 if(!ok&&budget<0)caps++;
 if(mem.size()>4000000)mem.clear();mem[key]=ok;return ok;
}
bool coveromit(U m,U t,const Pairing&p,U om,int type){
 if(!om)return cover(m,p,type);
 for(U z=om&m&~t;z;z&=z-1)if(cover(m^(1ull<<low(z)),p,type))return true;
 return false;
}
struct St{
 U roots;int mark;
 bool operator<(St const&o)const{return roots!=o.roots?roots<o.roots:mark<o.mark;}
 bool operator==(St const&o)const{return roots==o.roots&&mark==o.mark;}
};
using States=vector<St>;
int mode=0; // 0 opposite endpoints, 1 both A with omit one B in FA tile.
int pval(int e){
 const int w0[]={-2,2,-1,1},w1[]={0,2,-1,-1};const int* w=mode?w1:w0;
 int p=0;for(int j=0;j<4;j++)if(e&(1<<j))p+=w[j];return p;
}
int nt(int e){return pc(e&12);}
int rcount(int e){int p=pval(e);return p?abs(p):2;}
int eventsgn(int j){if(j==0||j==2||(j==3&&mode))return 1;return -1;}
States spacecache[16][16][10][2];bool spaceready[16][16][10][2];
const States& state_space(int e,int f,int eps,int type){
 auto&out=spacecache[type][e][f][eps];
 if(spaceready[type][e][f][eps])return out;
 spaceready[type][e][f][eps]=true;
 if(f==9){out={{0,-1}};return out;}
 int p=pval(e),r=rcount(e);Graph&g=G(type);
 U avail=g.faces[f],A=avail&(eps?g.odd:g.even),B=avail&(eps?g.even:g.odd);
 auto aa=bits(A),bb=bits(B);
 if(p==0){for(int a:aa)for(int b:bb)out.push_back({(1ull<<a)|(1ull<<b),-1});}
 else{
  auto&v=p>0?aa:bb;
  if(r==1)for(int a:v)out.push_back({1ull<<a,-1});
  if(r==2)for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)out.push_back({(1ull<<v[i])|(1ull<<v[j]),-1});
  if(r==3)for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)for(int k=j+1;k<(int)v.size();k++){
   U mask=(1ull<<v[i])|(1ull<<v[j])|(1ull<<v[k]);out.push_back({mask,v[i]});out.push_back({mask,v[j]});out.push_back({mask,v[k]});
  }
 }
 sort(out.begin(),out.end());return out;
}
struct Config {int fm;U orig,removed,om;array<int,4> ev;};
vector<Config> config_cache[16][2][16];
vector<Config> configs(int sub,int eps,int type){
 vector<Config> out;array<int,4> v;v.fill(-1);
 auto rec=[&](auto&&self,int j,U used)->void{
  if(j==4){U t=0,f=0;for(int k=0;k<4;k++)if(v[k]>=0){if(k<2)f|=1ull<<v[k];else t|=1ull<<v[k];}
    U om=(mode&&(sub&1))?(eps?G(type).even:G(type).odd):0;
    out.push_back({sub,t,f,om,v});return;}
  if(!(sub&(1<<j))){self(self,j+1,used);return;}
  Graph&g=G(type);U eligible=(eventsgn(j)==1?(eps?g.odd:g.even):(eps?g.even:g.odd))&~used;
  if(j==0)eligible&=g.fa;if(j==1)eligible&=g.fb;
  for(int x:bits(eligible)){v[j]=x;self(self,j+1,used|(1ull<<x));v[j]=-1;}
 };
 rec(rec,0,0);return out;
}
int par[66];
int root(int a){while(par[a]!=a){par[a]=par[par[a]];a=par[a];}return a;}
bool unite(int a,int b){a=root(a);b=root(b);if(a==b)return false;par[a]=b;return true;}
// Determine whether a local pairing and a prefix state extend to the stated output.
// Dummy 64,65 represent already encountered original endpoints, in arbitrary order.
bool connect(const St& in,const St& out,int prevmask,U orig,const Pairing&p,bool final){
 for(int i=0;i<66;i++)par[i]=i;
 vector<int> ins=bits(in.roots);int n=nt(prevmask);int z=(int)ins.size();
 if(z==1){assert(n==1);unite(ins[0],64);}
 if(z==2){
  if(n==0)unite(ins[0],ins[1]);
  else if(n==2){unite(ins[0],64);unite(ins[1],65);}
  else abort();
 }
 if(z==3){assert(n==1&&in.mark>=0);unite(in.mark,64);int a=-1,b=-1;for(int v:ins)if(v!=in.mark){if(a==-1)a=v;else b=v;}unite(a,b);}
 if(z==0&&n!=0)abort();
 // Local actual terminals are attached to unused dummy endpoints.
 int j=n;for(int t:bits(orig))unite(t,64+j++);
 for(int i=0;i<p.k;i++)if(!unite(p.a[i],p.b[i]))return false; // cycle
 if(final){return j==2&&root(64)==root(65);}
 // No original pair may already be finished while more tiles remain.
 if(j==2&&root(64)==root(65))return false;
 vector<int> outs=bits(out.roots);
 if(outs.size()==1){return j==1&&root(outs[0])==root(64);}
 if(outs.size()==2){
  if(j==0)return root(outs[0])==root(outs[1]);
  if(j==2)return (root(outs[0])==root(64)&&root(outs[1])==root(65))||(root(outs[0])==root(65)&&root(outs[1])==root(64));
  return false;
 }
 if(outs.size()==3){
  if(j!=1||out.mark<0||root(out.mark)!=root(64))return false;
  int a=-1,b=-1;for(int v:outs)if(v!=out.mark){if(a==-1)a=v;else b=v;}return root(a)==root(b);
 }
 return false;
}
bool transition(const St& in,const St& out,int prevmask,const Config& c,bool final,int type){
 ntests++;
 if((in.roots&out.roots)||((in.roots|out.roots)&(c.orig|c.removed)))return false;
 U ts=in.roots|out.roots|c.orig;
 int k=pc(ts)/2;if(k==0||k>3||pc(ts)%2)return false;
 for(const Pairing& p:getpair(ts)){
   if(connect(in,out,prevmask,c.orig,p,final)&&coveromit(G(type).all^c.removed,ts,p,c.om,type))return true;
 }
 return false;
}
States step(const States& incoming,int prevmask,const Config& c,int outface,int eps,bool final,int type,int newtype){
 int newmask=prevmask|c.fm;
 const States& outgoing=state_space(newmask,outface,eps,type);States res;
 // For each possible output state, see whether at least one reachable input extends to it.
 for(const St&o:outgoing)for(const St&i:incoming)if(transition(i,o,prevmask,c,final,type)){
   res.push_back(final?o:St{maproots(o.roots,outface,type,newtype),mapvertex(o.mark,outface,type,newtype)});
   break;
 }
 sort(res.begin(),res.end());res.erase(unique(res.begin(),res.end()),res.end());return res;
}
bool subset(const States& a,const States& b){return includes(b.begin(),b.end(),a.begin(),a.end());}
struct Node{int e,f,eps,type;States R;int parent;Config c;int prevface;bool live=true;};
vector<Node> nodes;
vector<int> active[16][10][2][16];
deque<int> queue_;
uint64_t transitions=0, dominated=0;
string confstr(const Config&c){ostringstream s;s<<"events="<<c.fm<<" v=";for(int a:c.ev)s<<a<<",";return s.str();}
void print_trace(int parent,const Config& c,int f,int eps){
 vector<int> tr;while(parent>=0){tr.push_back(parent);parent=nodes[parent].parent;}reverse(tr.begin(),tr.end());
 for(int i:tr){const Node& n=nodes[i];cerr<<"node "<<i<<" mask="<<n.e<<" face="<<n.f<<" eps="<<n.eps<<" type="<<n.type<<" reachable="<<n.R.size()<<" "<<confstr(n.c)<<"\n";}
 cerr<<"failure outgoing face="<<f<<" eps="<<eps<<" "<<confstr(c)<<"\n";
}
void insert(Node n){
 auto &ids=active[n.e][n.f][n.eps][n.type];
 for(int i:ids)if(nodes[i].live&&subset(nodes[i].R,n.R)){dominated++;return;}
 for(int i:ids)if(nodes[i].live&&subset(n.R,nodes[i].R))nodes[i].live=false;
 int id=nodes.size();nodes.push_back(move(n));ids.push_back(id);queue_.push_back(id);
}
int main(int argc,char**argv){
 if(argc>1)mode=atoi(argv[1]);
 if(argc>2)m_even=atoi(argv[2]);
 oddaxes=15^((1<<m_even)-1);
 if(argc>3)fixedmask=atoi(argv[3]);
 if(argc>4)maxnodes=atoi(argv[4]);
 if(m_even<1||m_even>2||(fixedmask&~oddaxes))return 2;
 init();
 for(int t=0;t<16;t++)if(G(t).n)for(int eps=0;eps<2;eps++)for(int sub=0;sub<16;sub++)config_cache[t][eps][sub]=configs(sub,eps,t);
 Config empty{0,0,0,0,{-1,-1,-1,-1}};
 for(int eps=0;eps<2;eps++)insert(Node{0,9,eps,fixedmask,{{0,-1}},-1,empty,9,true});
 int processed=0;
 while(!queue_.empty()){
  int id=queue_.front();queue_.pop_front();if(!nodes[id].live)continue;
  Node n=nodes[id];
  int remain=15^n.e;
  for(int sub=remain;;sub=(sub-1)&remain){
    for(const Config &c:config_cache[n.type][n.eps][sub]){
      if(sub==remain&&(n.type&8)){
        transitions++;
        if(step(n.R,n.e,c,9,n.eps,true,n.type,n.type).empty()){
          cerr<<"FINAL FAILURE mode="<<mode<<" m="<<m_even<<" fixed="<<fixedmask<<" nodes="<<nodes.size()<<" tests="<<ntests<<" calls="<<ncalls<<" caps="<<caps<<"\\n";
          print_trace(id,c,9,n.eps);return 1;
        }
      }
      for(int f=0;f<=7;f++){
        if((n.f<8&&f==n.f)||(fixedmask&(1<<(f/2)))||f==6)continue;
        int a=f/2,b=1<<a;
        vector<int> nexttypes;
        if(!(oddaxes&b))nexttypes.push_back(n.type);
        else if(n.type&b){if(f%2==0)nexttypes.push_back(n.type^b);}
        else{
          nexttypes.push_back(n.type);
          if(f%2==1)nexttypes.push_back(n.type|b);
        }
        for(int next:nexttypes){
          // Crossing outermost odd coordinate into final slab requires FA already placed.
          if(f==7&&(next&8)&&!((n.e|sub)&1))continue;
          transitions++;
          States R=step(n.R,n.e,c,f,n.eps,false,n.type,next);
          if(R.empty()){
            cerr<<"PREFIX FAILURE mode="<<mode<<" m="<<m_even<<" fixed="<<fixedmask<<" nodes="<<nodes.size()<<" tests="<<ntests<<" calls="<<ncalls<<" caps="<<caps<<" next="<<next<<"\\n";
            print_trace(id,c,f,n.eps);return 1;
          }
          insert(Node{n.e|sub,reverseface(f),n.eps,next,move(R),id,c,f,true});
        }
      }
    }
    if(!sub)break;
  }
  processed++;
  if(processed%10==0)cerr<<"progress mode="<<mode<<" m="<<m_even<<" fixed="<<fixedmask<<" processed="<<processed<<" nodes="<<nodes.size()<<" queue="<<queue_.size()<<" transitions="<<transitions<<" solver_nodes="<<solver_nodes<<" caps="<<caps<<" tests="<<ntests<<"\\n";
 }
 int live=0;for(auto& n:nodes)if(n.live)live++;
 cout<<"PASS mode="<<mode<<" m="<<m_even<<" fixed="<<fixedmask<<" nodes="<<nodes.size()<<" live="<<live<<" processed="<<processed<<" transitions="<<transitions<<" dominated="<<dominated<<" tests="<<ntests<<" covercalls="<<ncalls<<" solver_nodes="<<solver_nodes<<" caps="<<caps<<"\\n";
}
