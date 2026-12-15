#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <unordered_set>
#include <cstdlib>
#include <string>
// Agent126: exact A48-compression search, restricted to a prescribed matching size
// in the reachable endpoint set. A48 source blob b5d85348715cbe8131a50cb236fa1bcfffcab66d.
using namespace std;
using Mask=uint64_t;
int m,n,cap;bool trianglefree,fixedroot,requirepm;int fiberbound,matchingneed;bool requireoutside;Mask RM,ALL;array<Mask,64> lockedge;bool fullhp,sepcheck;long long hpescapes,cyclesfull,hpstates,sepdead,petdead;bool petcheck;
vector<int> P,gap;
array<Mask,64> adj,base;
array<int,64> rem,rd;
long long nodes,escapes,cycles,dead,leaves,incomplete,passes,patterns_count,pmdead,outsidepasses;
int maxstates;
string encode(const vector<int>&p){string s;for(int a:p)s.push_back(char(a));return s;}
struct AResult{array<Mask,64> allowed;Mask reached;int fail;};
AResult analyze(){AResult res;res.allowed.fill(ALL);res.reached=0;res.fail=0;
 vector<vector<int>> todo{P};unordered_set<string> seen{encode(P)};
 for(size_t j=0;j<todo.size();++j){auto p=todo[j];int a=p.front(),b=p.back();if(a>=m||(fixedroot?b!=n-1:b>=m)){res.fail=1;return res;}
  res.reached|=(Mask(1)<<a)|(fixedroot?0:(Mask(1)<<b));if(adj[a]&(Mask(1)<<b)){res.fail=2;return res;}
  for(int side=0;side<(fixedroot?1:2);++side){if(side)reverse(p.begin(),p.end());int x=p[0];Mask allowed=Mask(1)<<p[1];
   for(int k=2;k<n-1;++k)if(p[k-1]<m)allowed|=Mask(1)<<p[k];
   res.allowed[x]&=allowed;
   if(adj[x]&~allowed){res.fail=1;return res;}
   for(int k=2;k<n-1;++k)if(adj[x]&(Mask(1)<<p[k])){auto t=p;reverse(t.begin(),t.begin()+k);if(!fixedroot&&t[0]>t.back())reverse(t.begin(),t.end());if(seen.insert(encode(t)).second)todo.push_back(t);}
  }
 }
 maxstates=max(maxstates,(int)seen.size());return res;
}
// A matching in the possible induced-Q graph is a necessary condition
// for any completion with a perfect matching on Q. Partial graph
// restrictions below are all monotone under completion.
bool pm(Mask left,int need,const array<Mask,64>&g){
 if(need<=0)return true;
 if(__builtin_popcountll(left)<2*need)return false;
 int a=-1,best=65;Mask cand=0,scan=left;
 while(scan){int x=__builtin_ctzll(scan);scan&=scan-1;Mask z=g[x]&left;
  int q=__builtin_popcountll(z);if(q<best){best=q;a=x;cand=z;if(!q)break;}}
 Mask rest=left&~(Mask(1)<<a);
 while(cand){int b=__builtin_ctzll(cand);cand&=cand-1;
  if(pm(rest&~(Mask(1)<<b),need-1,g))return true;}
 return __builtin_popcountll(rest)>=2*need && pm(rest,need,g);
}
bool possible_pm(const AResult&r){
 array<Mask,64> g{};
 for(int x=0;x<m;++x){g[x]=adj[x]&RM;
  if(rem[x]<=0||rd[x]>=cap)continue;
  Mask z=r.allowed[x]&RM&~adj[x]&~(Mask(1)<<x);
  while(z){int y=__builtin_ctzll(z);z&=z-1;
   if(rem[y]<=0||rd[y]>=cap||!(r.allowed[y]&(Mask(1)<<x)))continue;
   if(trianglefree&&(adj[x]&adj[y]))continue;
   g[x]|=Mask(1)<<y;
  }
 }
 return pm(RM,matchingneed,g);
}

// All paths found here lift: every contracted long-gap edge is compulsory.
// A true original nonendpoint cannot be an endpoint of any such path.
bool hpsearch(int first,int cur,int prev,Mask used,bool cycle){
 ++hpstates;
 if(used==ALL){
   if(lockedge[cur] && !(lockedge[cur] & (prev<0?0:Mask(1)<<prev)) &&
      !(cycle && (lockedge[cur]&(Mask(1)<<first))))return false;
   if(cycle)return (adj[cur]&(Mask(1)<<first))!=0 &&
       (!lockedge[first] || (lockedge[first]&(Mask(1)<<cur)) || (lockedge[first]&used));
   return true;
 }
 Mask avail=adj[cur]&~used;
 if(lockedge[cur] && !(lockedge[cur]&(prev<0?0:Mask(1)<<prev))) {
   // For path mode, use remaining locked edge now.
   // Cycle mode is not used: a cycle can be detected through its adjacent path endpoints.
   avail&=lockedge[cur];
 }
 while(avail){
   int v=__builtin_ctzll(avail);avail&=avail-1;
   if(hpsearch(first,v,cur,used|(Mask(1)<<v),cycle))return true;
 }
 return false;
}
bool outside_hp(){
 for(int a=m;a<n;++a)if(hpsearch(a,a,-1,Mask(1)<<a,false))return true;
 return false;
}

// Every Q incident edge is exact, even at a compressed long gap.
// Thus a small outside neighborhood of a subset of Q is a true separator,
// regardless of omitted edges or subdivisions among outside vertices.
bool small_separator(){
 for(Mask T=RM;T;T=(T-1)&RM){
   Mask W=0,scan=T;
   while(scan){int a=__builtin_ctzll(scan);scan&=scan-1;W|=adj[a];}
   W&=~T;
   if(__builtin_popcountll(W)<=2 && (ALL&~(T|W)))return true;
 }
 return false;
}

// Recognize a six-cycle of Q whose six external edges pair opposite
// vertices at three distinct non-Q tips. All Q edges are literal.
bool pet_fragment(Mask T,Mask &ports){
 if(__builtin_popcountll(T)!=6)return false;
 Mask scan=T;ports=0;
 while(scan){int a=__builtin_ctzll(scan);scan&=scan-1;
   if(__builtin_popcountll(adj[a]&T)!=2)return false;
   Mask other=adj[a]&~T;
   if(__builtin_popcountll(other)!=1 || (other&RM))return false;
   ports|=other;
 }
 if(__builtin_popcountll(ports)!=3)return false;
 Mask reached=0,front=T&-T;
 while(front){reached|=front;Mask z=front,nn=0;
   while(z){int a=__builtin_ctzll(z);z&=z-1;nn|=adj[a]&T;}
   front=nn&~reached;
 }
 if(reached!=T)return false;
 scan=ports;
 while(scan){int p=__builtin_ctzll(scan);scan&=scan-1;
   Mask nbr=adj[p]&T;
   if(__builtin_popcountll(nbr)!=2)return false;
   int a=__builtin_ctzll(nbr),b=__builtin_ctzll(nbr&(nbr-1));
   if((adj[a]&(Mask(1)<<b)) || (adj[a]&adj[b]&T))return false;
 }
 return true;
}
bool two_pet_fragments(){
 if(m!=12)return false;
 for(Mask T=RM;T;T=(T-1)&RM)if((T&1)&&__builtin_popcountll(T)==6){
   Mask p=0,q=0;
   if(pet_fragment(T,p)&&pet_fragment(RM^T,q)&&!(p&q))return true;
 }
 return false;
}
void dfs();
void choices(int r,int need,Mask options){if(!need){dfs();return;}while(__builtin_popcountll(options)>=need){int p=__builtin_ctzll(options);options&=options-1;
 if(rem[p]<=0)continue;if(p<m&&(rd[p]>=cap||rd[r]>=cap))continue;
 if(trianglefree&&((adj[r]&adj[p])&(p<m?~Mask(0):RM)))continue;
 adj[r]|=Mask(1)<<p;adj[p]|=Mask(1)<<r;--rem[r];--rem[p];if(p<m){++rd[r];++rd[p];}
 choices(r,need-1,options);
 if(p<m){--rd[r];--rd[p];}++rem[r];++rem[p];adj[r]&=~(Mask(1)<<p);adj[p]&=~(Mask(1)<<r);
 }}
void dfs(){++nodes;auto r=analyze();if(r.fail){if(r.fail==1)++escapes;else ++cycles;return;}
 if(requirepm&&!possible_pm(r)){++pmdead;return;}
 int best=-1,score=1000000;Mask bestopt=0;
 for(int x=0;x<m;++x)if(rem[x]){Mask options=r.allowed[x]&~adj[x]&~(Mask(1)<<x);Mask f=0;while(options){int y=__builtin_ctzll(options);options&=options-1;
  if(rem[y]<=0)continue;if(y<m&&(rd[x]>=cap||rd[y]>=cap||!(r.allowed[y]&(Mask(1)<<x))))continue;
  if(trianglefree&&((adj[x]&adj[y])&(y<m?~Mask(0):RM)))continue;
  f|=Mask(1)<<y;
 }int count=__builtin_popcountll(f);if(count<rem[x]){++dead;return;}int s=(rem[x]==1?count:count*(count-1)/2)+((r.reached&(Mask(1)<<x))?0:10000);if(s<score){score=s;best=x;bestopt=f;}}
 if(best<0){++leaves;if(r.reached!=RM){++incomplete;return;}if(sepcheck&&small_separator()){++sepdead;return;}if(fullhp&&outside_hp()){++hpescapes;return;}if(petcheck&&two_pet_fragments()){++petdead;return;}++passes;if(n>m)++outsidepasses;if(passes<=10){cerr<<"PASS m="<<m<<" gaps=";for(int g:gap)cerr<<g;cerr<<" edges=";for(int x=0;x<m;++x)for(int y=x+1;y<n;++y)if((adj[x]&~base[x])&(Mask(1)<<y))cerr<<x<<"-"<<y<<",";cerr<<"\n";}return;}
 choices(best,rem[best],bestopt);
}
void go(){vector<int> rev=gap;reverse(rev.begin(),rev.end());if(!fixedroot&&gap>rev)return;P.clear();base.fill(0);lockedge.fill(0);n=m;P.push_back(0);for(int i=0;i<m-1;++i){if(gap[i]==2){lockedge[n]=Mask(1)<<(n+1);lockedge[n+1]=Mask(1)<<n;}for(int j=0;j<gap[i];++j)P.push_back(n++);P.push_back(i+1);}if(fixedroot){P.push_back(n++);P.push_back(n++);}if(n>=64)abort();if(requireoutside&&n==m)return;ALL=(Mask(1)<<n)-1;
 for(int i=0;i+1<n;++i){int u=P[i],v=P[i+1];base[u]|=Mask(1)<<v;base[v]|=Mask(1)<<u;}adj=base;
 int rc=0;for(int i=0;i<n;++i){rem[i]=3-__builtin_popcountll(base[i]);rd[i]=__builtin_popcountll(base[i]&RM);if(i<m){if(rd[i]>cap)return;rc+=min(rem[i],cap-rd[i]);}}if(fixedroot)rem[n-1]=0;if(n-m-(fixedroot?1:0)+rc<m+(fixedroot?1:2))return;
 ++patterns_count;auto old=nodes,oldpass=passes;dfs();if(passes>oldpass)cout<<"m="<<m<<" gaps=";if(passes>oldpass){for(int g:gap)cout<<g;cout<<" nodes="<<nodes-old<<" pass="<<passes-oldpass<<"\n";}}
void patterns(int i){if(i==m-1){go();return;}for(int g=0;g<=2;++g){if(g==0&&(cap==0||(cap==1&&i&&gap[i-1]==0)))continue;gap.push_back(g);patterns(i+1);gap.pop_back();}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):lo;trianglefree=argc>3&&atoi(argv[3]);fixedroot=argc>4&&atoi(argv[4]);requirepm=argc<6||atoi(argv[5]);fiberbound=argc>6?atoi(argv[6]):0;requireoutside=argc>7&&atoi(argv[7]);fullhp=argc>8&&atoi(argv[8]);sepcheck=argc>9&&atoi(argv[9]);petcheck=argc>10&&atoi(argv[10]);for(m=lo;m<=hi;++m){matchingneed=fiberbound?max(0,m-fiberbound):m/2;cap=fixedroot?3:min(3,m-(trianglefree?6:5));RM=(Mask(1)<<m)-1;nodes=escapes=cycles=dead=leaves=incomplete=passes=patterns_count=pmdead=outsidepasses=0;maxstates=0;hpescapes=cyclesfull=hpstates=sepdead=petdead=0;patterns(0);cout<<"TOTAL m="<<m<<" trianglefree="<<trianglefree<<" fixedroot="<<fixedroot<<" patterns="<<patterns_count<<" nodes="<<nodes<<" escapes="<<escapes<<" cycles="<<cycles<<" dead="<<dead<<" pmdead="<<pmdead<<" matchingneed="<<matchingneed<<" requirepm="<<requirepm<<" outsidepasses="<<outsidepasses<<" leaves="<<leaves<<" incomplete="<<incomplete<<" passes="<<passes<<" petdead="<<petdead<<" sepdead="<<sepdead<<" hpescapes="<<hpescapes<<" hpstates="<<hpstates<<" maxstates="<<maxstates<<endl;}}
