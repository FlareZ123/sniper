// Exact non-rank charge-four/five enumeration for nonadjacent four-ear far components.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=__uint128_t;
U bit(int i){assert(0<=i&&i<128);return U(1)<<i;}
int first(U x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(x>>64));}
int pc(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int pc(int x){return __builtin_popcount((unsigned)x);}
struct G{
 vector<U> adj;U far=0,leaves=0;int n()const{return adj.size();}
 int add(){int v=n();assert(v<128);adj.push_back(0);return v;}
 bool path(int u,int v,int k,U seen)const{if(k==0)return u==v;if(u==v)return false;if(k==1)return bool(adj[u]&bit(v));for(U s=adj[u]&~seen&~bit(v);s;s&=s-1){int w=first(s);if(path(w,v,k-1,seen|bit(w)))return true;}return false;}
 bool path(int u,int v,int k)const{return path(u,v,k,bit(u));}
 void raw(int u,int v){assert(u!=v&&!(adj[u]&bit(v)));adj[u]|=bit(v);adj[v]|=bit(u);}
 bool edge(int u,int v){if(path(u,v,5))return false;raw(u,v);return true;}
 int leaf(int v,bool isfar){int w=add();raw(v,w);leaves|=bit(w);if(isfar)far|=bit(w);return w;}
 bool far_ok(U newfar)const{for(U s=newfar;s;s&=s-1){int u=first(s);for(U t=far&~bit(u);t;t&=t-1){int v=first(t);if((adj[u]&bit(v))==0&&!path(u,v,5))return false;}}return true;}
 bool link(int u,int v,int L){if(path(u,v,6-L))return false;int last=u;U newfar=0;for(int j=1;j<L;++j){int w=add();raw(last,w);last=w;if(j>=2&&j<=L-2)newfar|=bit(w);}raw(last,v);far|=newfar;return far_ok(newfar);}
};
struct Shape{int b,z,rho;vector<int> adj;};
struct Conn{int shape,q,k,rho,act,farleaf;vector<int> ports;};
struct Stats{uint64_t bases=0,basepass=0,candidates=0,active=0,extra=0,farprune=0,farstage=0;};
vector<Shape> shapes;Stats st;int Q=4;map<pair<int,int>,uint64_t> gaps;int maxgap=-100;uint64_t positive=0;
struct Search{
 int a,L,H,q0,act0,em;vector<int> ma;G root;vector<Conn> cs;vector<pair<int,int>> pairs;set<vector<int>> done;vector<int> chosen;
 bool base(){for(int i=0;i<a+5;++i)root.add();for(int i=0;i<a;++i)root.raw(i,a+bool(H>>i&1));root.raw(a,a+2);root.raw(a+2,a+3);root.raw(a+3,a+4);root.raw(a+4,a+1);for(int i=0;i<a;++i)for(int j=i+1;j<a;++j)if(ma[i]>>j&1)if(!root.edge(i,j))return false;for(int i=0;i<a;++i)if(L>>i&1)root.leaf(i,false);for(int u=0;u<a;++u)for(int v=u+1;v<a;++v)if(!(L>>u&1)&&!(L>>v&1))pairs.push_back({u,v});return true;}
 void make(int si,int i,int k,int uni,int act,vector<int>&p){auto&s=shapes[si];if(Q==5){int emin=max(k-i,max(0,2-s.b));if(2*(s.b-2)+2*emin+4*s.rho>2*Q-a)return;}if(i==s.b){if(pc(uni)<2)return;int eta=k-s.b,q=s.b-2+2*eta+2*s.rho;if(q<1||q>Q-q0||2*q-pc(act)>2*Q-a)return;
  vector<int>d(s.b+s.z);for(int j=0;j<(int)d.size();++j)d[j]=pc(s.adj[j])+(j<s.b?pc(p[j]):0);
  int eligible=0;for(int j=0;j<s.b;++j){if(d[j]<2)return;if((p[j]&L)&&d[j]<3)return;bool actb=false;for(int w=0;w<s.b;++w)if(s.adj[j]>>w&1)actb=true;for(int w=0;w<a;++w)if(p[j]>>w&1)if(ma[w])actb=true;if(!actb)return;bool ok=true;for(int w=0;w<(int)d.size();++w)if((s.adj[j]>>w&1)&&d[w]<3)ok=false;if(ok)eligible|=1<<j;}
  for(int fl=eligible;;fl=(fl-1)&eligible){Conn c{si,q,k,s.rho,act,fl,p};G g=root;if(append(g,c))cs.push_back(c);if(!fl)break;}return;}
  // At least one port at each B; use the remaining lower bound on eta to prune.
  for(int m=1;m<(1<<a);++m){int t=k+pc(m);int eta=t-i-1;if(s.b-2+2*eta+2*s.rho>Q-q0)continue;p.push_back(m);make(si,i+1,t,uni|m,act|(pc(m)>=2?m:0),p);p.pop_back();}}
 bool append(G&g,const Conn&c){auto&s=shapes[c.shape];int n=g.n();U ff=0;for(int i=0;i<s.b+s.z;++i){int v=g.add();if(i>=s.b)ff|=bit(v);}for(int i=0;i<s.b+s.z;++i)for(int j=i+1;j<s.b+s.z;++j)if(s.adj[i]>>j&1)if(!g.edge(n+i,n+j))return false;for(int i=0;i<s.b;++i)for(int j=0;j<a;++j)if(c.ports[i]>>j&1)if(!g.edge(n+i,j))return false;for(int i=0;i<s.b;++i)if(c.farleaf>>i&1)ff|=bit(g.leaf(n+i,true));g.far|=ff;if(!g.far_ok(ff)){++st.farprune;return false;}return true;}
 // Omitted neutral 3-links decrease f-r; neutral 4-links preserve it.
 // Each neutral 5-link raises f-r by one. Two parallel 5-links are impossible
 // by the pair of interiors at distance two from the same endpoint.
 // Enumerate every subset of eligible endpoint pairs carrying 5-links.
 void fivelinks(const G&g,int rankexpr,int start,int depth){int gap=pc(g.far)-rankexpr;++gaps[{depth,gap}];maxgap=max(maxgap,gap);if(gap>Q-2){++positive;if(positive<=10){cout<<"GAP_FAIL a="<<a<<" Q="<<Q<<" gap="<<gap<<" depth="<<depth<<" L="<<L<<" H="<<H<<" edges=";for(int u=0;u<g.n();++u)for(int v=u+1;v<g.n();++v)if(g.adj[u]&bit(v))cout<<u<<'-'<<v<<',';cout<<" far=";for(U s=g.far;s;s&=s-1)cout<<first(s)<<',';cout<<'\n'<<flush;}}for(int i=start;i<(int)pairs.size();++i){auto[u,v]=pairs[i];G h=g;if(h.link(u,v,5))fivelinks(h,rankexpr+1,i+1,depth+1);}}
 void farstage(const G&g,int rankexpr){++st.farstage;fivelinks(g,rankexpr,0,0);}
 void extra(const G&g,int q,int rankexpr,int start){++st.extra;if(q==Q){farstage(g,rankexpr);return;}for(int i=start;i<(int)cs.size();++i){auto&c=cs[i];if(q+c.q>Q)continue;G h=g;if(append(h,c))extra(h,q+c.q,rankexpr+c.k-1+c.rho,i);}}
 void active(const G&g,int q,int rankexpr,int act){++st.active;int miss=((1<<a)-1)&~act;if(pc(miss)>2*(Q-q))return;if(Q==5){int iso=0,nonleafNoniso=0;for(int j=0;j<a;++j){if(!ma[j])iso|=1<<j;else if(!(L>>j&1))nonleafNoniso|=1<<j;}int rem=Q-q;if(pc(miss)+pc(miss&L)>2*rem||pc(miss&iso)>rem||(!nonleafNoniso&&pc(miss)>rem))return;}if(!miss){auto key=chosen;sort(key.begin(),key.end());if(done.insert(key).second)extra(g,q,rankexpr,0);return;}int u=__builtin_ctz((unsigned)miss);for(int i=0;i<(int)cs.size();++i){auto&c=cs[i];if(!(c.act>>u&1)||q+c.q>Q)continue;G h=g;if(append(h,c)){chosen.push_back(i);active(h,q+c.q,rankexpr+c.k-1+c.rho,act|c.act);chosen.pop_back();}}}
 void run(){++st.bases;if(!base())return;++st.basepass;if(Q==5){int miss=((1<<a)-1)&~act0,iso=0,nonleafNoniso=0;for(int u=0;u<a;++u){if(!ma[u])iso|=1<<u;else if(!(L>>u&1))nonleafNoniso|=1<<u;}int rem=Q-q0;if(pc(miss)+pc(miss&L)>2*rem||pc(miss&iso)>rem||(!nonleafNoniso&&pc(miss)>rem))return;}for(int i=0;i<(int)shapes.size();++i){vector<int>p;make(i,0,0,0,0,p);}st.candidates+=cs.size();active(root,q0,em-a+1,act0);}
};
int main(int argc,char**argv){assert(argc==4||argc==6);Q=atoi(argv[1]);assert(Q==4||Q==5);ifstream in(argv[2]);int ns;in>>ns;assert(ns==(Q==4?74:451));for(int i=0;i<ns;++i){Shape s;in>>s.b>>s.z>>s.rho;s.adj.resize(s.b+s.z);for(int&x:s.adj)in>>x;shapes.push_back(s);}ifstream b(argv[3]);int nb;b>>nb;assert(nb==(Q==4?706:7284));int lo=argc==6?atoi(argv[4]):0,hi=argc==6?atoi(argv[5]):nb;assert(0<=lo&&lo<hi&&hi<=nb);for(int i=0;i<nb;++i){Search z;b>>z.a>>z.L>>z.H>>z.q0>>z.act0;z.ma.resize(z.a);z.em=0;for(int&x:z.ma){b>>x;z.em+=pc(x);}assert(z.em%2==0);z.em/=2;if(i<lo||i>=hi)continue;z.run();if(i%100==0)cerr<<"base="<<i<<" cand="<<st.candidates<<" active="<<st.active<<" extra="<<st.extra<<" farstage="<<st.farstage<<'\n';}
 for(auto [key,n]:gaps){cerr<<"GAP "<<key.first<<" "<<key.second<<" "<<n<<"\n";}cerr<<"MAXGAP "<<maxgap<<" VIOLATIONS "<<positive<<"\n";
 cerr<<"FINAL bases="<<st.bases<<" basepass="<<st.basepass<<" candidates="<<st.candidates<<" active="<<st.active<<" extra="<<st.extra<<" farprune="<<st.farprune<<" farstage="<<st.farstage<<'\n';
 if(Q==4&&lo==0&&hi==nb){assert(st.bases==706&&st.basepass==414&&st.candidates==43971&&st.active==50024&&st.extra==1105&&st.farstage==1086&&maxgap==2);}
 if(Q==5&&lo==0&&hi==nb){assert(st.bases==7284&&st.basepass==3141&&st.candidates==375224&&st.active==126453&&st.extra==41229&&st.farstage==40120&&maxgap==3);}
 assert(positive==0);
}
