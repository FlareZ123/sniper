#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cstdlib>
#include <utility>
#include <string>
using namespace std;
using Mask=uint64_t;
Mask B(int a){return Mask(1)<<a;}int pc(Mask x){return __builtin_popcountll(x);}int bit(Mask x){return __builtin_ctzll(x);}
// Mixed single-overlap branch. Closed vertices c,u,v,p,q have their
// complete neighborhoods marked. Unknown outside path segments are
// contracted to mandatory edges; no unspecified graph edge is assumed.
struct Solver{
 int N=9,pattern,del=-1,start=-1,root=-1;
 const int C=5;
 Mask closed=(B(C)-1),all,active;
 array<Mask,32>K{},non{},sel{},M{};
 array<int,32>cap{},usedcap{};
 vector<pair<int,int>> comps,paths;
 array<int,32> goals{};
 long long skeletons=0,repairs=0,states=0,assignments=0;
 void edge(int a,int b){K[a]|=B(b);K[b]|=B(a);}
 void absent(int a,int b){non[a]|=B(b);non[b]|=B(a);}
 Solver(int t):pattern(t){
  // 0=c,1=u,2=v,3=p,4=q; R=5,6, S=7,8.
  edge(0,1);edge(0,2);edge(1,2);edge(1,5);edge(1,6);edge(2,7);edge(2,8);
  if(t>=3)edge(5,7);
  if(t==1||t==2||t==4||t==6)edge(3,5);
  if(t==5||t==7)edge(3,6);
  if(t==2||t==6)edge(4,7);
  if(t==7)edge(4,8);
  for(int p:{3,4})while(pc(K[p])<3)edge(p,N++);
  all=B(N)-1;
  for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)
   if((a<C||b<C)&&!(K[a]&B(b)))absent(a,b);
  for(int a=5;a<=8;++a)for(int b=a+1;b<=8;++b)
   if(!(K[a]&B(b)))absent(a,b);
  for(int p:{3,4}){Mask s=K[p];while(s){int a=bit(s);s&=s-1;Mask z=s;while(z){int b=bit(z);z&=z-1;absent(a,b);}}}
  for(int a=C;a<N;++a)cap[a]=4-pc(K[a]&closed);
 }
 // Any repaired path must traverse all mandatory outside segments.
 bool full(int cur,int prev,Mask visited){
  ++states;
  Mask incoming=prev<0?0:B(prev),must=M[cur]&~incoming;
  if(visited==all)return must==0;
  if(pc(must)>1)return false;
  Mask opt=(K[cur]|M[cur])&all&~visited;
  if(must)opt&=must;
  while(opt){int v=bit(opt);opt&=opt-1;if(full(v,cur,visited|B(v)))return true;}
  return false;
 }
 bool repair(){for(int p:{0,3,4})if(full(p,-1,B(p)))return true;return false;}
 bool link(int a,int b){
  if(a<C||b<C||a==b||usedcap[a]>=cap[a]||usedcap[b]>=cap[b])return false;
  M[a]|=B(b);M[b]|=B(a);++usedcap[a];++usedcap[b];
  // Every known outside edge not represented by a skeleton segment
  // still consumes an original adjacency slot (including to del).
  for(int v:{a,b})if(usedcap[v]+pc(K[v]&~closed&~M[v])>cap[v]){
   M[a]&=~B(b);M[b]&=~B(a);--usedcap[a];--usedcap[b];return false;
  }
  return true;
 }
 void unlink(int a,int b){M[a]&=~B(b);M[b]&=~B(a);--usedcap[a];--usedcap[b];}
 // The witness is a prescribed one- or two-path spanning cover.
 // All designated endpoints are marked. The path components selected
 // by exact closed incidences may be joined only at outside vertices.
 bool finish(){++skeletons;if(!repair())return false;++repairs;return true;}
 bool chain(int h,Mask left){
  if(h==(int)paths.size())return left?true:finish();
  auto [s,t]=paths[h];
  Mask scan=left;
  while(scan){int j=bit(scan);scan&=scan-1;auto [a,b]=comps[j];
   if(b==s)swap(a,b);
   if(a!=s)continue;
   if(s==t&&a!=b)return true;
   // A component cannot have an endpoint belonging to a different
   // prescribed path. All prescribed endpoints have selected degree
   // at most one, so checking component ends is sufficient.
   if(b!=t&&goal(b)<2)return true;
   return walk(h,b,left&~B(j));
  }
  return true;
 }
 bool walk(int h,int last,Mask left){
  int t=paths[h].second;
  if(last==t)return chain(h+1,left);
  if(!left)return true;
  Mask scan=left;
  while(scan){int j=bit(scan);scan&=scan-1;auto [a,b]=comps[j];
   for(int f=0;f<(a==b?1:2);++f){
    if(f)swap(a,b);
    // t may be a singleton, to be joined by its sole incoming edge.
    if(goal(a)<2 && !(a==b&&a==t))continue;
    if(goal(b)<2&&b!=t)continue;
    if(!link(last,a))continue;
    bool ok=walk(h,b,left&~B(j));unlink(last,a);if(!ok)return false;
   }
  }return true;
 }
 bool complete(){
  ++assignments;comps.clear();Mask seen=0,scan=active;
  while(scan){int a=bit(scan);scan&=scan-1;if(seen&B(a))continue;
   Mask block=0,front=B(a);vector<int>ends;
   while(front){int v=bit(front);front&=front-1;if(block&B(v))continue;
    block|=B(v);front|=sel[v]&~block;if(pc(sel[v])<=1)ends.push_back(v);}
   seen|=block;
   if(ends.empty())return true;
   if(ends.size()==1){if(pc(block)!=1)abort();ends.push_back(ends[0]);}
   if(ends.size()!=2)abort();
   comps.emplace_back(ends[0],ends[1]);
  }
  return chain(0,B(comps.size())-1);
 }
 int goal(int a){return goals[a];}
 bool assign(Mask todo){
  if(!todo){
   for(int a=C;a<N;++a)if(active&B(a)){
    int d=pc(sel[a]);if(d>goal(a)||d+cap[a]<goal(a))return true;
   }
   return complete();
  }
  int a=-1,best=100;Mask opts=0,scan=todo;
  while(scan){int u=bit(scan);scan&=scan-1;Mask z=K[u]&active&~sel[u]&~(closed&~todo),f=0;
   while(z){int v=bit(z);z&=z-1;if(pc(sel[v])<goal(v))f|=B(v);}
   int d=pc(sel[u]),need=goal(u)-d;
   if(need<0||pc(f)<need)return true;
   int score=need==0?0:need==1?pc(f):pc(f)*(pc(f)-1)/2;
   if(score<best){best=score;a=u;opts=f;}
  }
  int need=goal(a)-pc(sel[a]);Mask rest=todo&~B(a);
  if(need==0)return assign(rest);
  if(need==1){
   Mask z=opts;while(z){int b=bit(z);z&=z-1;sel[a]|=B(b);sel[b]|=B(a);
    bool ok=assign(rest);sel[a]&=~B(b);sel[b]&=~B(a);if(!ok)return false;}
  }else if(need==2){
   Mask z=opts;while(z){int b=bit(z);z&=z-1;Mask w=z;while(w){
    int c=bit(w);w&=w-1;sel[a]|=B(b)|B(c);sel[b]|=B(a);sel[c]|=B(a);
    bool ok=assign(rest);sel[a]&=~(B(b)|B(c));sel[b]&=~B(a);sel[c]&=~B(a);if(!ok)return false;}}
  }else abort();
  return true;
 }
 // Enumerate all path skeletons for a fixed deleted set and
 // fixed ordered endpoint pair(s). Return true iff every witness
 // repairs (or there is no witness).
 bool cover(Mask deleted,vector<pair<int,int>> ps){
  paths=ps;active=all&~deleted;goals.fill(2);
  Mask used=0;
  for(auto [a,b]:paths){
   if(!(active&B(a))||!(active&B(b))||(used&(B(a)|B(b))))return true;
   used|=B(a)|B(b);goals[a]=goals[b]=a==b?0:1;
  }
  sel.fill(0);M.fill(0);usedcap.fill(0);
  skeletons=repairs=states=assignments=0;
  return assign(closed&active);
 }
 bool witness(int x,int y,int s){return cover(B(y),{{x,s}});}
 bool check(){
  // (D) four necessary paths in the six-cubic exterior K.
  for(int p:{3,4})for(int g:{5,7}){
   int q=7-p;bool excluded=true;
   for(int z:{g,g+1})if(!cover(B(0)|B(1)|B(2)|B(p),{{q,z}})){excluded=false;break;}
   if(excluded){cout<<"TYPE "<<pattern<<" EXCLUDED D "<<p<<","<<g<<endl;return true;}
  }
  // (M1)/(M2) every mixed insertion to each marked nonattached vertex.
  for(int p:{3,4})for(int x=0;x<N;++x)if(x!=0&&x!=p){
   int q=7-p;bool excluded=true;
   for(int s:{0,q})for(int t:{0,p})if(s!=t&&s!=x&&t!=x)
    if(!cover(B(x),{{s,t}}))excluded=false;
   if(excluded)for(int s:{0,q})for(int a:{0,p}){
    int b=a==0?p:0;
    if(!cover(0,{{s,a},{b,x}}))excluded=false;
   }
   if(excluded){cout<<"TYPE "<<pattern<<" EXCLUDED M "<<p<<","<<x<<endl;return true;}
  }
  // (U) every literal upper nonedge.
  vector<pair<int,int>> pairs;
  for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)if(non[a]&B(b))pairs.emplace_back(a,b);
  stable_sort(pairs.begin(),pairs.end(),[&](auto x,auto y){
   int a=x.first,b=x.second,c=y.first,d=y.second;
   return (a<C)+(b<C)>(c<C)+(d<C);});
  for(auto [a,b]:pairs){
   bool excluded=true;long long ns=0,st=0,as=0;
   // Same-group pairs of exterior triangle neighbors have reciprocal
   // witnesses: the first edge is forced into their common support.
   bool reciprocal=(a==5&&b==6)||(a==7&&b==8);
   bool imp[2]={true,true};
   for(int f=0;f<2;++f){int x=f?b:a,y=f?a:b;
    for(int s:{0,3,4})if(s!=x&&s!=y){
     bool ok=witness(x,y,s);ns+=skeletons;st+=states;as+=assignments;
     if(!ok){imp[f]=false;break;}
    }
    if(reciprocal&&imp[f])break;
    if(!reciprocal&&!imp[f])break;
   }
   excluded=reciprocal?(imp[0]||imp[1]):(imp[0]&&imp[1]);
   if(excluded){cout<<"TYPE "<<pattern<<" EXCLUDED U "<<a<<","<<b<<" reciprocal="<<reciprocal<<" skeletons="<<ns<<" states="<<st<<" assignments="<<as<<endl;return true;}
  }
  cout<<"TYPE "<<pattern<<" SURVIVES D M U and "<<pairs.size()<<" literal nonedges"<<endl;
  return false;
 }
};
int main(int argc,char**argv){int t=argc>1?atoi(argv[1]):0;if(t<0||t>7)return 1;Solver s(t);cout<<"MARKED "<<s.N<<" pattern="<<t<<endl;s.check();}
