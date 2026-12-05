#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <vector>
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
using namespace std;
using U=uint32_t;using L=uint64_t;
int bit(U a){return __builtin_ctz(a);}int pop(U a){return __builtin_popcount(a);}
struct P{U s,e,a;bool operator<(const P&q)const{return tie(s,e,a)<tie(q.s,q.e,q.a);} };
struct Rep{int root;vector<pair<int,int>> contacts;};
struct Solver{
 int n,m,N,theta;bool separator;U full;vector<pair<int,int>>es;vector<U>g,em,mis,good;vector<int>cv;vector<vector<int>>D;vector<L>w;vector<U>adj,adj1,edgec,s0;set<P>ps,ss;map<P,vector<Rep>> reps;L jointbad=0,realizations=0,zeros=0;map<U,set<U>> zero_pairs;int root=-1;U dir=0;
 L num=0,bad=0,ngroups=0,npats=0,nself=0,nmasks=0;int maxg=0,maxd=0;bool printed=false;
 Solver(int n_,vector<pair<int,int>>E,bool sep=false):n(n_),m(E.size()),theta((n+1)/2),separator(sep),full((1u<<n)-1),es(E),g(n),em(m),good(1u<<n),cv(1u<<n,-1){
  for(int j=0;j<m;j++){auto[a,b]=es[j];g[a]|=1u<<b;g[b]|=1u<<a;em[j]=(1u<<a)|(1u<<b);}
  int A=0;for(U s=0;s<=full;s++){bool ind=true;for(U t=s;t;t&=t-1)if(g[bit(t)]&s){ind=false;break;}if(!ind)continue;int z=pop(s);if(z>A){A=z;mis.clear();}if(z==A)mis.push_back(s);}
  assert(A==(n+7)/4);for(U s=0;s<=full;s++){good[s]=1;for(U a:mis)if(!(s&a)){good[s]=0;break;}}
  cv[0]=0;for(U s=1;s<=full;s++){int a=bit(s);U r=s^(1u<<a);int z=1+cv[r];for(U t=g[a]&r;t;t&=t-1)z=min(z,1+cv[r^(1u<<bit(t))]);cv[s]=z;}
  assert(cv[full]==theta);if(!separator)for(int i=0;i<n;i++)assert(cv[full^(1u<<i)]==theta-1);
 }
 void dist(){D.assign(N,vector<int>(N,100));for(int s=0;s<N;s++){auto &d=D[s];vector<int>q={s};d[s]=0;for(int j=0;j<(int)q.size();j++){int a=q[j];for(L t=w[a];t;t&=t-1){int b=__builtin_ctzll(t);if(d[b]>d[a]+1)d[b]=d[a]+1,q.push_back(b);}}}}
 bool girth(){for(int a=0;a<N;a++)for(L t=w[a];t;t&=t-1){int b=__builtin_ctzll(t);if(b<=a)continue;L seen=1ull<<a,front=seen;for(int d=1;d<=6;d++){L nxt=0;for(L u=front;u;u&=u-1){int x=__builtin_ctzll(u);L nb=w[x];if(x==a)nb&=~(1ull<<b);if(x==b)nb&=~(1ull<<a);nxt|=nb;}nxt&=~seen;if(nxt&(1ull<<b))return false;seen|=nxt;front=nxt;if(!front)break;}}return true;}
 void patternrec(const vector<pair<int,int>>&opt,int k,vector<pair<int,int>>&cur,U S,U E,U A,bool isout){
  if(good[S]){P p{S,E,A};ps.insert(p);reps[p].push_back({root,cur});if(isout&&!A)ss.insert(p);}
  for(int i=k;i<(int)opt.size();i++){auto[v,l]=opt[i];bool ok=true;for(auto[x,t]:cur)if(D[v][x]+l+t<8){ok=false;break;}if(!ok)continue;cur.push_back(opt[i]);if(l==1)patternrec(opt,i+1,cur,S|adj1[v],E|edgec[v],A|(v<n?(1u<<v):0),isout);else patternrec(opt,i+1,cur,S|(1u<<v),E,A,isout);cur.pop_back();}
 }
 vector<U> choices(P p){vector<U>c;for(U t=p.e;t;t&=t-1)c.push_back(em[bit(t)]);for(U t=p.s;t;t&=t-1)c.push_back(1u<<bit(t));return c;}
 // Distinct pattern S masks make each chosen assignment automatically disjoint.
 // For general robustness test disjointness explicitly.
 bool absrec(const vector<vector<U>>&c,int k,U used){if(k==(int)c.size())return k+cv[full&~used]<=theta;
  if(k+cv[full&~used]<=theta && k==(int)c.size())return true;
  for(U v:c[k])if(!(used&v)&&absrec(c,k+1,used|v))return true;return false;}
 bool absorb(const vector<P>&grp){vector<vector<U>>c;for(P p:grp)c.push_back(choices(p));return absrec(c,0,0);}
 // Exact joint star realization of a failing tuple. Only necessary
 // edges of the actual graph are included, hence girth/planarity filtering is safe.
 using Graph=vector<vector<int>>;
 int gd(const Graph&G,int a,int b,int lim=6){if(a==b)return 0;vector<int>d(G.size(),100),q={a};d[a]=0;for(int j=0;j<(int)q.size();j++){int v=q[j];if(d[v]>=lim)continue;for(int x:G[v])if(d[x]>d[v]+1){d[x]=d[v]+1;if(x==b)return d[x];q.push_back(x);}}return 100;}
 bool addpath(Graph&G,int a,int b,int l){if(a==b)return false;if(l==1&&find(G[a].begin(),G[a].end(),b)!=G[a].end())return true; // reuse only the same required edge
  if(gd(G,a,b,7-l)<8-l)return false;
  if(l==2){int x=G.size();G.emplace_back();G[a].push_back(x);G[x].push_back(a);a=x;}
  G[a].push_back(b);G[b].push_back(a);return true;}
 bool planar(const Graph&G){using BG=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;BG g(G.size());for(int a=0;a<(int)G.size();a++)for(int b:G[a])if(a<b)boost::add_edge(a,b,g);return boost::boyer_myrvold_planarity_test(g);}
 P actual(const Graph&G,int z){U S=0,E=0,A=0;for(int j=0;j<n;j++){int d=gd(G,z,j,2);if(d<=2)S|=1u<<j;if(d==1)A|=1u<<j;}for(int v=0;v<N;v++)if(gd(G,z,v,1)<=1)E|=edgec[v];return {S,E,A};}
 bool eq(P a,P b){return a.s==b.s&&a.e==b.e&&a.a==b.a;}
 // The global nine-mark obstruction uses every joint realization,
 // not merely one witness of each failed tuple. Stars are external to W.
 void profile(const Graph&G,const vector<int>&zs,bool self){if(n!=9)return;realizations++;assert(m>=(separator?9:10));set<int>star(zs.begin(),zs.end());star.insert(N);for(int z:zs)assert(z>=N);
  int ne=0,l1=0,l2=0,l2a=0;U Y=0;for(auto&nb:G)ne+=nb.size();ne=ne/2-(2*m-pop(dir));int phi=4*((int)G.size()-N)-3*ne;
  for(int z:star){bool hasY=false;for(int y:G[z])if(y<N){l1++;if(y<n){Y|=1u<<y;hasY=true;}}
   for(int x:G[z])if(x>=N&&!star.count(x))for(int y:G[x])if(y<n){l2++;l2a+=hasY;}}
  assert(phi==4+(int)zs.size()-3*l1-2*l2);
  if(separator){if(m==9)assert(2*phi+l2a<=-3);else assert(pop(dir)>=1&&2*phi+l2a<=-2);return;}
  if(phi==0){zeros++;assert(self&&zs.size()==2&&l1==2&&l2==0&&pop(Y)==2);for(int z:zs){int a=0;for(int y:G[z])a+=y<n;assert(a==1);}for(U t=Y;t;t&=t-1){int y=bit(t);assert(pop(g[y])>=2);bool found=false;for(int j=0;j<m;j++)if((dir>>j&1)&&(em[j]>>y&1))found=true;assert(found);}zero_pairs[dir].insert(Y);}
  else assert(2*phi+l2a<=-3);
 }
 void final_profiles(){if(n!=9)return;for(auto&[d,ps]:zero_pairs){assert(ps.size()<=2);if(ps.size()==2)assert(pop(d)>=4);}}
 bool joint(const vector<P>&gr,P p,bool self){Graph G(N+1);for(int a=0;a<N;a++)for(L t=w[a];t;t&=t-1)G[a].push_back(__builtin_ctzll(t));int c=N;vector<int> zs;
  function<bool(const Graph&,int)>go=[&](const Graph&F,int k){if(k==(int)gr.size()){
    // Check final exact neighbor patterns, because other star paths can create new contacts.
    for(int j=0;j<k;j++)if(!eq(actual(F,zs[j]),gr[j]))return false;
    if(!self){if(!planar(F))return false;profile(F,zs,false);return true;}
    bool any=false;for(const Rep&r:reps[p]){if(r.root>=0)continue;Graph H=F;bool ok=true;
      for(auto[v,l]:r.contacts){if(l==1){if(!addpath(H,c,v,1)){ok=false;break;}}
        else{bool reused=false;for(int z:zs)if(z>=N&&find(H[z].begin(),H[z].end(),v)!=H[z].end()){reused=true;break;}if(!reused&&!addpath(H,c,v,2)){ok=false;break;}}}
      if(!ok||!eq(actual(H,c),p))continue;
      for(int j=0;j<k;j++)if(!eq(actual(H,zs[j]),gr[j])){ok=false;break;}
      if(ok&&planar(H)){profile(H,zs,true);any=true;if(n!=9)return true;}
    }return any;
   }
   bool any=false;for(const Rep&r:reps[gr[k]]){Graph H=F;int z=r.root;if(z<0){z=H.size();H.emplace_back();}else if(find(zs.begin(),zs.end(),z)!=zs.end())continue;
    if(!addpath(H,c,z,1))continue;bool ok=true;for(auto[v,l]:r.contacts)if(!addpath(H,z,v,l)){ok=false;break;}if(!ok)continue;
    zs.push_back(z);bool pass=go(H,k+1);zs.pop_back();any|=pass;if(pass&&n!=9)return true;
   }return any;
  };return go(G,0);
 }
 void failure(const string&kind,const vector<P>&gr,P p={0,0,0}){bad++;if(!joint(gr,p,kind!="neighbors"))return;jointbad++;if(!printed){printed=true;cerr<<"JOINTFAIL "<<kind<<" direct "<<dir<<" group";for(P q:gr)cerr<<" ("<<q.s<<","<<q.e<<","<<q.a<<")";cerr<<" self ("<<p.s<<","<<p.e<<","<<p.a<<")\n";}}
 // Cache absorption possibilities for each prefix by used mask.  For ordinary group,
 // all options cover at most 2 marks and in a theta-cover at most one singleton.
 // Given j selected centers, discard partial assignments with >1 singleton.
 vector<U> extend(const vector<U>&masks,const vector<U>&c,int j){vector<U>out;for(U used:masks)for(U v:c)if(!(used&v)&&pop(used|v)>=2*j-(n%2))out.push_back(used|v);sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;}
 bool can(const vector<U>&masks,int j){for(U s:masks)if(j+cv[full&~s]<=theta)return true;return false;}
 void groups(const vector<P>&p,const vector<vector<U>>&pc,const vector<P>&self,const vector<vector<U>>&sc,int start,U S,vector<P>&gr,const vector<U>&used){
  ngroups++;maxg=max(maxg,(int)gr.size());int j=gr.size();if(!can(used,j))failure("neighbors",gr);
  for(int z=0;z<(int)self.size();z++){
   P s=self[z];if(!(s.s&S)){bool ok=false;for(U u:used){for(U v:sc[z])if(!(u&v)&&j+1+cv[full&~(u|v)]<=theta){ok=true;break;}if(ok)break;}if(!ok)failure("self_disjoint",gr,s);}
   else{bool poss=true;for(P q:gr)if((s.s&q.s)&~q.a){poss=false;break;}if(!poss)continue;bool ok=false;
    for(int k=0;k<j;k++){P q=gr[k];if(!(s.s&q.s&q.a))continue;P repl{q.a,0,q.a};for(int l=0;l<m;l++)if((em[l]&q.a)==em[l])repl.e|=1u<<l;gr[k]=repl;if(absorb(gr))ok=true;gr[k]=q;if(ok)break;}if(!ok)failure("self_overlap",gr,s);
   }
  }
  for(int i=start;i<(int)p.size();i++)if(!(p[i].s&S)){gr.push_back(p[i]);auto nxt=extend(used,pc[i],j+1);groups(p,pc,self,sc,i+1,S|p[i].s,gr,nxt);gr.pop_back();}
 }
 void realize(U direct){dir=direct;N=n;w.assign(n+m,0);edgec.assign(n+m,0);for(int j=0;j<m;j++){auto[a,b]=es[j];if(direct&(1u<<j)){w[a]|=1ull<<b;w[b]|=1ull<<a;edgec[a]|=1u<<j;edgec[b]|=1u<<j;}else{int v=N++;w[a]|=1ull<<v;w[b]|=1ull<<v;w[v]|=(1ull<<a)|(1ull<<b);edgec[v]|=1u<<j;}}assert(N<64);w.resize(N);edgec.resize(N);if(!girth())return;nmasks++;dist();adj.resize(N);adj1.resize(N);s0.assign(N,0);for(int i=0;i<N;i++){adj[i]=w[i]&full;adj1[i]=adj[i]|(i<n?(1u<<i):0);for(int j=0;j<n;j++)if(D[i][j]<=2)s0[i]|=1u<<j;}
  ps.clear();ss.clear();reps.clear();root=-1;vector<pair<int,int>>opt,cur;for(int v=0;v<N;v++)opt.emplace_back(v,1);for(int v=0;v<n;v++)opt.emplace_back(v,2);patternrec(opt,0,cur,0,0,0,true);
  for(int z=n;z<N;z++){root=z;opt.clear();for(int v=n;v<N;v++)if(D[z][v]>=7)opt.emplace_back(v,1);for(int v=0;v<n;v++)if(D[z][v]>=6)opt.emplace_back(v,2);U E=edgec[z];for(L t=w[z];t;t&=t-1)E|=edgec[__builtin_ctzll(t)];patternrec(opt,0,cur,s0[z],E,adj[z],false);}
  npats+=ps.size();nself+=ss.size();vector<P>p(ps.begin(),ps.end()),s(ss.begin(),ss.end()),gr;vector<vector<U>>pc,sc;for(P q:p)pc.push_back(choices(q));for(P q:s)sc.push_back(choices(q));groups(p,pc,s,sc,0,0,gr,{0});
 }
 void maskrec(int k,U used,U d){if(k==m){realize(d);return;}maskrec(k+1,used,d);if(!(used&em[k]))maskrec(k+1,used|em[k],d|(1u<<k));}
};
int main(int argc,char**argv){int n=13;if(argc>1)n=stoi(argv[1]);int lo=0,hi=100000;if(argc>2)lo=stoi(argv[2]);if(argc>3)hi=stoi(argv[3]);int ix,k;L masks=0,pats=0,self=0,groups=0,bad=0,jointbad=0,realizations=0,zeros=0;auto start=chrono::steady_clock::now();while(cin>>ix>>k){vector<pair<int,int>>es(k);for(auto&[a,b]:es)cin>>a>>b;if(ix<lo||ix>=hi)continue;Solver s(n,es,argc>4&&string(argv[4])=="separator");s.maskrec(0,0,0);s.final_profiles();realizations+=s.realizations;zeros+=s.zeros;masks+=s.nmasks;pats+=s.npats;self+=s.nself;groups+=s.ngroups;bad+=s.bad;jointbad+=s.jointbad;cout<<"H "<<ix<<" masks "<<s.nmasks<<" pats "<<s.npats<<" self "<<s.nself<<" groups "<<s.ngroups<<" bad "<<s.bad<<" joint "<<s.jointbad<<" maxg "<<s.maxg<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}cout<<"TOTAL masks "<<masks<<" pats "<<pats<<" self "<<self<<" groups "<<groups<<" bad "<<bad<<" joint "<<jointbad<<" realizations "<<realizations<<" zero "<<zeros<<endl;}
