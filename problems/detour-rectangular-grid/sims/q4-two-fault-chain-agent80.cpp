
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
using U=uint16_t;
using K=uint64_t;
const U ALL=65535;
U evenmask=0, oddmask=0, adj[16], hp[65536][16];
int pc(int x){return __builtin_popcount((unsigned)x);}
int low(int x){return __builtin_ctz((unsigned)x);}
int sign(int x,int eps){return ((pc(x)+eps)&1)?-1:1;}
int firstbit(int x){return x&-x;}
vector<int> bits(U x){vector<int> v;while(x){int a=low(x);v.push_back(a);x^=1u<<a;}return v;}
U face(int t){if(t>=8)return ALL;U m=0;for(int a=0;a<16;a++)if(((a>>(t/2))&1)==t%2)m|=1u<<a;return m;}
int reverseface(int t){return t<8?t^1:t;}
U maproots(U u,int t){if(t>=8)return u;U v=0;for(int a:bits(u))v|=1u<<(a^(1<<(t/2)));return v;}
int mapvertex(int a,int t){return (a>=0&&t<8)?a^(1<<(t/2)):a;}
void init(){
 for(int a=0;a<16;a++){if(pc(a)%2)oddmask|=1u<<a;else evenmask|=1u<<a;for(int d=0;d<4;d++)adj[a]|=1u<<(a^(1<<d));}
 for(int m=1;m<=65535;m++)for(int x=m;x;x&=x-1){int a=low(x);int rest=m^(1<<a);if(!rest){hp[m][a]=1u<<a;continue;}
  U val=0;for(int y=adj[a]&rest;y;y&=y-1)val|=hp[rest][low(y)];hp[m][a]=val;
 }
}
struct Pairing {array<int,3> a{},b{};int k=0;};
void generate_pairs(const vector<int>& v,int used,Pairing p,vector<Pairing>& out){
 if(used==(1<<(int)v.size())-1){out.push_back(p);return;}
 int i=0;while(used&(1<<i))i++;
 for(int j=i+1;j<(int)v.size();j++)if(!(used&(1<<j))){
  Pairing q=p;q.a[q.k]=v[i];q.b[q.k]=v[j];q.k++;
  generate_pairs(v,used|(1<<i)|(1<<j),q,out);
 }
}
vector<Pairing> pairings[65536]; bool donepair[65536];
const vector<Pairing>& getpair(U t){
 if(!donepair[t]){donepair[t]=true;generate_pairs(bits(t),0,Pairing{},pairings[t]);}return pairings[t];
}
unordered_map<K,uint8_t> memo;
uint64_t ncalls=0,nmiss=0, ntests=0;
K paircode(const Pairing&p){K c=p.k;for(int i=0;i<p.k;i++)c=(c<<8)|(p.a[i]<<4)|p.b[i];return c;}
bool cover(U m,const Pairing& p){
 ncalls++;
 if(p.k==1)return hp[m][p.a[0]]&(1u<<p.b[0]);
 K key=((K)m<<27)|paircode(p);
 auto it=memo.find(key);if(it!=memo.end())return it->second;
 nmiss++;
 U terminals=0;for(int j=0;j<p.k;j++)terminals|=(1u<<p.a[j])|(1u<<p.b[j]);
 if((m&terminals)!=terminals){memo[key]=0;return false;}
 U internal=m^terminals, ends=(1u<<p.a[0])|(1u<<p.b[0]);
 Pairing rest;rest.k=p.k-1;for(int j=1;j<p.k;j++){rest.a[j-1]=p.a[j];rest.b[j-1]=p.b[j];}
 // Try smallest submask first, enumerating every submask exactly once.
 int s=0;do{
   U z=ends|s;
   if((hp[z][p.a[0]]&(1u<<p.b[0])) && cover(m^z,rest)){memo[key]=1;return true;}
   s=(s-internal)&internal;
 }while(s);
 memo[key]=0;return false;
}
bool coveromit(U m, U t,const Pairing&p,U om){
 if(!om)return cover(m,p);
 for(int z=om&m&~t;z;z&=z-1)if(cover(m^(1u<<low(z)),p))return true;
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
States state_space(int e,int f,int eps,bool incoming){
 if(f==9)return {{0,-1}};
 int p=pval(e)*(incoming?-1:1),r=rcount(e);U avail=face(f);
 States out;
 for(int s=avail;s;s=(s-1)&avail){
   if(pc(s)!=r)continue;
   int bal=pc(s&(eps?oddmask:evenmask))-pc(s&(eps?evenmask:oddmask));
   if(bal!=p)continue;
   if(r==3){for(int a:bits(s))out.push_back({(U)s,a});}
   else out.push_back({(U)s,-1});
 }
 sort(out.begin(),out.end());return out;
}
struct Config {int fm;U orig,removed,om;array<int,4> ev;};
vector<Config> config_cache[2][16];
vector<Config> configs(int sub,int eps){
 vector<Config> out;array<int,4> v;v.fill(-1);
 auto rec=[&](auto&&self,int j,U used)->void{
  if(j==4){U t=0,f=0;for(int k=0;k<4;k++)if(v[k]>=0){if(k<2)f|=1u<<v[k];else t|=1u<<v[k];}
    U om=(mode&&(sub&1))?(eps?evenmask:oddmask):0;
    out.push_back({sub,t,f,om,v});return;}
  if(!(sub&(1<<j))){self(self,j+1,used);return;}
  U eligible=(eventsgn(j)==1?(eps?oddmask:evenmask):(eps?evenmask:oddmask))&~used;
  for(int x:bits(eligible)){v[j]=x;self(self,j+1,used|(1u<<x));v[j]=-1;}
 };
 rec(rec,0,0);return out;
}
int par[18];
int root(int a){while(par[a]!=a){par[a]=par[par[a]];a=par[a];}return a;}
bool unite(int a,int b){a=root(a);b=root(b);if(a==b)return false;par[a]=b;return true;}
// Determine whether a local pairing and a prefix state extend to the stated output.
// Dummy 16,17 represent already encountered original endpoints, in arbitrary order.
bool connect(const St& in,const St& out,int prevmask,U orig,const Pairing&p,bool final){
 for(int i=0;i<18;i++)par[i]=i;
 vector<int> ins=bits(in.roots);int n=nt(prevmask);int z=(int)ins.size();
 if(z==1){assert(n==1);unite(ins[0],16);}
 if(z==2){
  if(n==0)unite(ins[0],ins[1]);
  else if(n==2){unite(ins[0],16);unite(ins[1],17);}
  else abort();
 }
 if(z==3){assert(n==1&&in.mark>=0);unite(in.mark,16);int a=-1,b=-1;for(int v:ins)if(v!=in.mark){if(a==-1)a=v;else b=v;}unite(a,b);}
 if(z==0&&n!=0)abort();
 // Local actual terminals are attached to unused dummy endpoints.
 int j=n;for(int t:bits(orig))unite(t,16+j++);
 for(int i=0;i<p.k;i++)if(!unite(p.a[i],p.b[i]))return false; // cycle
 if(final){return j==2&&root(16)==root(17);}
 // No original pair may already be finished while more tiles remain.
 if(j==2&&root(16)==root(17))return false;
 vector<int> outs=bits(out.roots);
 if(outs.size()==1){return j==1&&root(outs[0])==root(16);}
 if(outs.size()==2){
  if(j==0)return root(outs[0])==root(outs[1]);
  if(j==2)return (root(outs[0])==root(16)&&root(outs[1])==root(17))||(root(outs[0])==root(17)&&root(outs[1])==root(16));
  return false;
 }
 if(outs.size()==3){
  if(j!=1||out.mark<0||root(out.mark)!=root(16))return false;
  int a=-1,b=-1;for(int v:outs)if(v!=out.mark){if(a==-1)a=v;else b=v;}return root(a)==root(b);
 }
 return false;
}
bool transition(const St& in,const St& out,int prevmask,const Config& c,bool final){
 ntests++;
 if((in.roots&out.roots)||((in.roots|out.roots)&(c.orig|c.removed)))return false;
 U ts=in.roots|out.roots|c.orig;
 int k=pc(ts)/2;if(k==0||k>3||pc(ts)%2)return false;
 for(const Pairing& p:getpair(ts)){
   if(connect(in,out,prevmask,c.orig,p,final)&&coveromit(ALL^c.removed,ts,p,c.om))return true;
 }
 return false;
}
States step(const States& incoming,int prevmask,const Config& c,int outface,int eps,bool final){
 int newmask=prevmask|c.fm;
 States outgoing=state_space(newmask,outface,eps,false),res;
 // For each possible output state, see whether at least one reachable input extends to it.
 for(const St&o:outgoing)for(const St&i:incoming)if(transition(i,o,prevmask,c,final)){
   res.push_back(final?o:St{maproots(o.roots,outface),mapvertex(o.mark,outface)});
   break;
 }
 sort(res.begin(),res.end());res.erase(unique(res.begin(),res.end()),res.end());return res;
}
bool subset(const States& a,const States& b){return includes(b.begin(),b.end(),a.begin(),a.end());}
struct Node{int e,f,eps;States R;int parent;Config c;int prevface;bool live=true;};
vector<Node> nodes;
vector<int> active[16][10][2];
deque<int> queue_;
uint64_t transitions=0, dominated=0;
string confstr(const Config&c){ostringstream s;s<<"events="<<c.fm<<" v=";for(int a:c.ev)s<<a<<",";return s.str();}
void print_trace(int parent,const Config& c,int f,int eps){
 vector<int> tr;while(parent>=0){tr.push_back(parent);parent=nodes[parent].parent;}reverse(tr.begin(),tr.end());
 for(int i:tr){const Node& n=nodes[i];cerr<<"node "<<i<<" mask="<<n.e<<" face="<<n.f<<" eps="<<n.eps<<" reachable="<<n.R.size()<<" "<<confstr(n.c)<<"\n";}
 cerr<<"failure outgoing face="<<f<<" eps="<<eps<<" "<<confstr(c)<<"\n";
}
void insert(Node n){
 auto &ids=active[n.e][n.f][n.eps];
 for(int i:ids)if(nodes[i].live&&subset(nodes[i].R,n.R)){dominated++;return;}
 for(int i:ids)if(nodes[i].live&&subset(n.R,nodes[i].R))nodes[i].live=false;
 int id=nodes.size();nodes.push_back(move(n));ids.push_back(id);queue_.push_back(id);
}
int main(int argc,char**argv){
 if(argc>1)mode=atoi(argv[1]);
 init();
 for(int eps=0;eps<2;eps++)for(int s=0;s<16;s++)if((s&3)!=3)config_cache[eps][s]=configs(s,eps);
 Config empty{0,0,0,0,{-1,-1,-1,-1}};
 for(int eps=0;eps<2;eps++)insert(Node{0,9,eps,{{0,-1}},-1,empty,9,true});
 int processed=0;
 while(!queue_.empty()){
  int id=queue_.front();queue_.pop_front();if(!nodes[id].live)continue;
  Node n=nodes[id];
  int remain=15^n.e;
  // All nonfinal local possibilities, and every valid last tile containing all remaining events.
  for(int sub=remain;;sub=(sub-1)&remain){
    if((sub&3)!=3){
      for(const Config &c:config_cache[n.eps][sub]){
        if(sub==remain){
          transitions++;
          if(step(n.R,n.e,c,9,n.eps,true).empty()){
            cerr<<"FINAL FAILURE mode="<<mode<<" nodes="<<nodes.size()<<" tests="<<ntests<<" calls="<<ncalls<<"\n";
            print_trace(id,c,9,n.eps);return 1;
          }
        }
        // Every possible next interface except the same neighboring face.
        for(int f=0;f<=8;f++){
          if(n.f<8&&f==n.f)continue;
          transitions++;
          States R=step(n.R,n.e,c,f,n.eps,false);
          if(R.empty()){
            cerr<<"PREFIX FAILURE mode="<<mode<<" nodes="<<nodes.size()<<" tests="<<ntests<<" calls="<<ncalls<<"\n";
            print_trace(id,c,f,n.eps);return 1;
          }
          insert(Node{n.e|sub,reverseface(f),n.eps^(f==8),move(R),id,c,f,true});
        }
      }
    }
    if(!sub)break;
  }
  processed++;
  if(processed%10==0)cerr<<"progress mode="<<mode<<" processed="<<processed<<" nodes="<<nodes.size()<<" queue="<<queue_.size()<<" transitions="<<transitions<<" memo="<<memo.size()<<" tests="<<ntests<<"\n";
 }
 int live=0;for(auto& n:nodes)if(n.live)live++;
 cout<<"PASS mode="<<mode<<" nodes="<<nodes.size()<<" live="<<live<<" processed="<<processed<<" transitions="<<transitions<<" dominated="<<dominated<<" tests="<<ntests<<" covercalls="<<ncalls<<" memo="<<memo.size()<<"\n";
}
