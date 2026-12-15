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
int m,n,cap;bool trianglefree,fixedroot,requirepm;int fiberbound,matchingneed;bool requireoutside;Mask RM,ALL;array<Mask,64> lockedge;bool fullhp,sepcheck;long long hpescapes,cyclesfull,hpstates,sepdead,petdead;bool petcheck,repaircheck;long long repairdead;unordered_set<string> goodtypes,badtypes;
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
// Exact all-order pair-deletion path skeleton and repair test.
// Requires global m,n,RM,adj and uint64_t Mask from compressed census.
// Keep only literal edges incident to Q. All other path segments are
// arbitrary mandatory outside-only chains, contracted to edges.
// Every retained edge incident to Q is literal. In a cubic PDT graph
// square vertices and their external neighbors are endpoints, and each
// external neighbor of a pentagon is an endpoint. Reject a guaranteed
// violation of the assumption that Q is the COMPLETE endpoint set.
long long cycleforce=0;
array<Mask,64> literal;
bool cycle_check(int a,int cur,Mask used,int depth){
 if(depth>=4&&(literal[cur]&(Mask(1)<<a))){
  if(depth==4&&(used&~RM))return true;
  Mask z=used;
  while(z){int v=__builtin_ctzll(z);z&=z-1;
   if(literal[v]&~used&~RM)return true;
   // For an outside vertex whose two cycle neighbors are literal Q
   // neighbors and whose full Q-row has only those two, its third
   // neighbor is outside Q and outside this induced short cycle.
   if(v>=m&&__builtin_popcountll(literal[v])==2)return true;
  }
 }
 if(depth==5)return false;
 Mask z=literal[cur]&~used;
 while(z){int v=__builtin_ctzll(z);z&=z-1;
  if(v>a&&cycle_check(a,v,used|(Mask(1)<<v),depth+1))return true;
 }
 return false;
}
bool cycle_endpoint_violation(){
 for(int a=0;a<n;++a)literal[a]=a<m?adj[a]:adj[a]&RM;
 for(int a=0;a<n;++a)if(cycle_check(a,a,Mask(1)<<a,1))return true;
 return false;
}
struct Repair {
 int qn,bn,N; Mask Q,marked,active;
 array<Mask,64> K{},sel{},M{};
 array<int,64> ocap{},odeg{};
 vector<pair<int,int>> comps;
 long long skeletons=0,repairs=0,states=0;
 int dx=-1,dy=-1; bool stopped=false; bool ned=false;
 static int pc(Mask x){return __builtin_popcountll(x);}
 static int bit(Mask x){return __builtin_ctzll(x);}
 static Mask B(int x){return Mask(1)<<x;}
 Repair(){
  qn=m;bn=n-m;N=n;Q=RM;marked=(B(N)-1);
  for(int a=0;a<N;++a)K[a]=(a<qn?adj[a]:adj[a]&Q)&marked;
  for(int a=qn;a<N;++a)ocap[a]=3-pc(K[a]);
 }
 // Full repaired path must include every mandatory segment. At a vertex,
 // mandatory incident edges not used as the incoming edge must be the
 // outgoing edge (at most one). Start at any vertex outside Q.
 bool full(int cur,int prev,Mask used,Mask all){
  ++states;
  Mask incoming=prev<0?0:B(prev);
  Mask must=M[cur]&~incoming;
  if(used==all)return must==0;
  if(pc(must)>1)return false;
  Mask avail=(K[cur]|M[cur])&all&~used;
  if(must)avail&=must;
  while(avail){int v=bit(avail);avail&=avail-1;
   if(full(v,cur,used|B(v),all))return true;}
  return false;
 }
 bool repair(int dummies){
  Mask all=B(N+dummies)-1;
  for(int a=qn;a<N+dummies;++a)
   if(full(a,-1,B(a),all))return true;
  return false;
 }
 bool link(int a,int b){
  if(a<qn||b<qn||a==b||odeg[a]>=ocap[a]||odeg[b]>=ocap[b])return false;
  M[a]|=B(b);M[b]|=B(a);++odeg[a];++odeg[b];return true;
 }
 void unlink(int a,int b){M[a]&=~B(b);M[b]&=~B(a);--odeg[a];--odeg[b];}
 // Every complete order of the selected path components gives a
 // possible contracted deletion witness, including unmarked endpoints.
 // Return false as soon as one skeleton has no certified repair.
 bool orders(int last,Mask left,int dummies){
  if(!left){
   ++skeletons;
   if(!repair(dummies))return false;
   ++repairs;
   if(last>=qn && odeg[last]<ocap[last]){
    int a=N+dummies;ocap[a]=1;
    if(!link(last,a))abort();
    ++skeletons;bool ok=repair(dummies+1);if(ok)++repairs;
    unlink(last,a);if(!ok)return false;
   }
   return true;
  }
  Mask scan=left;
  while(scan){int j=bit(scan);scan&=scan-1;
   auto [a,b]=comps[j];
   for(int flip=0;flip<(a==b?1:2);++flip){
    if(flip)swap(a,b);
    if(!link(last,a))continue;
    bool ok=orders(b,left&~B(j),dummies);
    unlink(last,a);
    if(!ok)return false;
   }
  }
  return true;
 }
 bool complete(){
  comps.clear();
  Mask seen=0,scan=active;
  while(scan){
   int a=bit(scan);scan&=scan-1;
   if(seen&B(a))continue;
   Mask block=0,front=B(a);vector<int> ends;
   while(front){
    int u=bit(front);front&=front-1;
    if(block&B(u))continue;
    block|=B(u);front|=sel[u]&~block;
    if(pc(sel[u])<=1)ends.push_back(u);
   }
   seen|=block;
   if(ends.empty())return true; // cycle: impossible in a full path
   if(ends.size()==1){if(pc(block)!=1)abort();comps.emplace_back(ends[0],ends[0]);}
   else if(ends.size()==2)comps.emplace_back(ends[0],ends[1]);
   else abort();
  }
  Mask allc=B(comps.size())-1;
  for(int j=0;j<(int)comps.size();++j){
   auto [a,b]=comps[j];
   for(int flip=0;flip<(a==b?1:2);++flip){
    if(flip)swap(a,b);
    // No dummy before first component.
    if((!ned||a>=qn)&&!orders(b,allc&~B(j),0))return false;
    // A real unmarked endpoint can precede a B vertex.
    if(a>=qn&&ocap[a]>0){
     ocap[N]=1;if(!link(N,a))abort();
     bool ok=orders(b,allc&~B(j),1);
     unlink(N,a);if(!ok)return false;
    }
   }
  }
  return true;
 }
 bool assign(Mask todo,int ends){
  if(!todo){
   for(int a=qn;a<N;++a)if(active&B(a)){
    int d=pc(sel[a]);if(d>2||d+ocap[a]<1)return true;
   }
   return complete();
  }
  // Choose an unassigned Q vertex with least remaining choices.
  int a=-1,best=100;Mask opts=0,scan=todo;
  while(scan){
   int u=bit(scan);scan&=scan-1;
   Mask v=K[u]&active&~sel[u]&~(Q&~todo),z=v,f=0;
   while(z){int w=bit(z);z&=z-1;if(pc(sel[w])<2)f|=B(w);}
   int d=pc(sel[u]),cnt=pc(f);
   if(d+cnt<1 || d>2)return true;
   int score=cnt+3*(d==0);
   if(score<best){best=score;a=u;opts=f;}
  }
  int old=pc(sel[a]);Mask rest=todo&~B(a);
  for(int goal=1;goal<=2;++goal){
   if(goal<old||goal-old>pc(opts)||ends+(goal==1)>2)continue;
   int need=goal-old;
   if(need==0){if(!assign(rest,ends+(goal==1)))return false;}
   else if(need==1){
    Mask z=opts;while(z){int b=bit(z);z&=z-1;sel[a]|=B(b);sel[b]|=B(a);
     bool ok=assign(rest,ends+(goal==1));sel[a]&=~B(b);sel[b]&=~B(a);
     if(!ok)return false;}
   }else{
    Mask z=opts;while(z){int b=bit(z);z&=z-1;Mask w=z;while(w){
     int c=bit(w);w&=w-1;sel[a]|=B(b)|B(c);sel[b]|=B(a);sel[c]|=B(a);
     bool ok=assign(rest,ends+(goal==1));sel[a]&=~(B(b)|B(c));sel[b]&=~B(a);sel[c]&=~B(a);
     if(!ok)return false;}}
   }
  }
  return true;
 }
 bool deleted_pair(int a,int b){
  ned=b<0;dx=a;dy=b;active=marked&~(B(a)|(b>=0?B(b):0));sel.fill(0);M.fill(0);odeg.fill(0);
  skeletons=repairs=states=0;
  return assign(Q&active,0);
 }
 bool exclude(){
  // First try pairs with a common non-Q neighbor. Such pairs often
  // force a new endpoint at that neighbor in the deleted witness.
  vector<pair<int,int>> pairs;
  for(int a=0;a<qn;++a)for(int b=a+1;b<N;++b)
   if(!(K[a]&B(b)))pairs.emplace_back(a,b);
  stable_sort(pairs.begin(),pairs.end(),[&](auto x,auto y){
   return pc(K[x.first]&K[x.second]&~Q)>pc(K[y.first]&K[y.second]&~Q);});
  for(auto [a,b]:pairs){
   bool ok=deleted_pair(a,b);
   if(ok){cerr<<"REPAIR_EXCLUDE pair="<<a<<","<<b<<" skeletons="<<skeletons<<" repairs="<<repairs<<" states="<<states<<"\n";return true;}
  }
  // NED requires, after each single deletion, a Hamilton path whose
  // endpoint is outside the complete endpoint set Q. Orient from it.
  for(int a=0;a<N;++a){
   bool ok=deleted_pair(a,-1);
   if(ok){cerr<<"NED_EXCLUDE vertex="<<a<<" skeletons="<<skeletons<<" repairs="<<repairs<<" states="<<states<<"\n";return true;}
  }
  return false;
 }
};

string typekey(){
 vector<Mask> out;string s;
 for(int a=0;a<m;++a){Mask z=adj[a]&RM;for(int j=0;j<8;++j)s.push_back(char(z>>(8*j)));}
 for(int a=m;a<n;++a)out.push_back(adj[a]&RM);
 sort(out.begin(),out.end());
 for(Mask z:out)for(int j=0;j<8;++j)s.push_back(char(z>>(8*j)));
 return s;
}
bool repair_exclude(){
 string key=typekey();if(goodtypes.count(key))return true;if(badtypes.count(key))return false;
 Repair R;bool x=R.exclude();
 if(x)goodtypes.insert(key);else badtypes.insert(key);
 cerr<<"REPAIR_TYPE excluded="<<x<<" goodtypes="<<goodtypes.size()<<" badtypes="<<badtypes.size()<<"\n";
 return x;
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
 if(best<0){++leaves;if(r.reached!=RM){++incomplete;return;}if(sepcheck&&small_separator()){++sepdead;return;}if(fullhp&&outside_hp()){++hpescapes;return;}if(cycle_endpoint_violation()){++cycleforce;return;}if(petcheck&&two_pet_fragments()){++petdead;return;}if(repaircheck&&repair_exclude()){++repairdead;return;}++passes;if(n>m)++outsidepasses;if(passes<=10){cerr<<"PASS m="<<m<<" gaps=";for(int g:gap)cerr<<g;cerr<<" edges=";for(int x=0;x<m;++x)for(int y=x+1;y<n;++y)if((adj[x]&~base[x])&(Mask(1)<<y))cerr<<x<<"-"<<y<<",";cerr<<"\n";}return;}
 choices(best,rem[best],bestopt);
}
void go(){vector<int> rev=gap;reverse(rev.begin(),rev.end());if(!fixedroot&&gap>rev)return;P.clear();base.fill(0);lockedge.fill(0);n=m;P.push_back(0);for(int i=0;i<m-1;++i){if(gap[i]==2){lockedge[n]=Mask(1)<<(n+1);lockedge[n+1]=Mask(1)<<n;}for(int j=0;j<gap[i];++j)P.push_back(n++);P.push_back(i+1);}if(fixedroot){P.push_back(n++);P.push_back(n++);}if(n>=64)abort();if(requireoutside&&n==m)return;ALL=(Mask(1)<<n)-1;
 for(int i=0;i+1<n;++i){int u=P[i],v=P[i+1];base[u]|=Mask(1)<<v;base[v]|=Mask(1)<<u;}adj=base;
 int rc=0;for(int i=0;i<n;++i){rem[i]=3-__builtin_popcountll(base[i]);rd[i]=__builtin_popcountll(base[i]&RM);if(i<m){if(rd[i]>cap)return;rc+=min(rem[i],cap-rd[i]);}}if(fixedroot)rem[n-1]=0;if(n-m-(fixedroot?1:0)+rc<m+(fixedroot?1:2))return;
 ++patterns_count;auto old=nodes,oldpass=passes;dfs();if(passes>oldpass)cout<<"m="<<m<<" gaps=";if(passes>oldpass){for(int g:gap)cout<<g;cout<<" nodes="<<nodes-old<<" pass="<<passes-oldpass<<"\n";}}
void patterns(int i){if(i==m-1){go();return;}for(int g=0;g<=2;++g){if(g==0&&(cap==0||(cap==1&&i&&gap[i-1]==0)))continue;gap.push_back(g);patterns(i+1);gap.pop_back();}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):lo;trianglefree=argc>3&&atoi(argv[3]);fixedroot=argc>4&&atoi(argv[4]);requirepm=argc<6||atoi(argv[5]);fiberbound=argc>6?atoi(argv[6]):0;requireoutside=argc>7&&atoi(argv[7]);fullhp=argc>8&&atoi(argv[8]);sepcheck=argc>9&&atoi(argv[9]);petcheck=argc>10&&atoi(argv[10]);repaircheck=argc>11&&atoi(argv[11]);for(m=lo;m<=hi;++m){matchingneed=fiberbound?max(0,m-fiberbound):m/2;cap=fixedroot?3:min(3,m-(trianglefree?6:5));RM=(Mask(1)<<m)-1;nodes=escapes=cycles=dead=leaves=incomplete=passes=patterns_count=pmdead=outsidepasses=0;maxstates=0;hpescapes=cyclesfull=hpstates=sepdead=petdead=repairdead=cycleforce=0;goodtypes.clear();badtypes.clear();patterns(0);cout<<"TOTAL m="<<m<<" trianglefree="<<trianglefree<<" fixedroot="<<fixedroot<<" patterns="<<patterns_count<<" nodes="<<nodes<<" escapes="<<escapes<<" cycles="<<cycles<<" dead="<<dead<<" pmdead="<<pmdead<<" matchingneed="<<matchingneed<<" requirepm="<<requirepm<<" outsidepasses="<<outsidepasses<<" leaves="<<leaves<<" incomplete="<<incomplete<<" passes="<<passes<<" cycleforce="<<cycleforce<<" repairdead="<<repairdead<<" goodtypes="<<goodtypes.size()<<" badtypes="<<badtypes.size()<<" petdead="<<petdead<<" sepdead="<<sepdead<<" hpescapes="<<hpescapes<<" hpstates="<<hpstates<<" maxstates="<<maxstates<<endl;}}
