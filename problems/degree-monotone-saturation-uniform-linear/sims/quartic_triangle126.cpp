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
// Quartic regular diagonal triangle obstruction. Closed triangle vertices have their
// complete neighborhoods marked. Unknown outside path segments are
// contracted to mandatory edges; no unspecified graph edge is assumed.
struct Solver{
 int N=9,pattern,del=-1,start=-1,root=-1;
 const int C=3;
 Mask closed=(B(C)-1),all,active;
 array<Mask,32>K{},non{},sel{},M{};
 array<int,32>cap{},usedcap{};
 vector<pair<int,int>> comps;
 long long skeletons=0,repairs=0,states=0,assignments=0;
 void edge(int a,int b){K[a]|=B(b);K[b]|=B(a);}
 void absent(int a,int b){non[a]|=B(b);non[b]|=B(a);}
 Solver(int t):pattern(t){
  // 0,1,2 form a triangle; each has two distinct external neighbors.
  edge(0,1);edge(1,2);edge(2,0);
  for(int a=0;a<3;++a){edge(a,3+2*a);edge(a,4+2*a);}
  int k=0;
  for(int a=3;a<9;++a)for(int b=a+1;b<9;++b)
   if((a-3)/2!=(b-3)/2){if(t&(1<<k))edge(a,b);++k;}
  all=B(N)-1;
  for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)if(!(K[a]&B(b)))absent(a,b);
  for(int a=C;a<N;++a)cap[a]=4-pc(K[a]&closed);
  cap[9]=1; // optional contracted unmarked endpoint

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
 bool repair(){for(int p=0;p<N;++p)if(full(p,-1,B(p)))return true;return false;}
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
 bool orders(int last,Mask left){
  if(!left){
   if(last!=root)return true;
   ++skeletons;
   if(!repair())return false;
   ++repairs;return true;
  }
  if(last==root)return true;
  Mask scan=left;
  while(scan){int j=bit(scan);scan&=scan-1;auto [a,b]=comps[j];
   for(int f=0;f<(a==b?1:2);++f){
    if(f)swap(a,b);
    if(a==root&&a!=b)continue;
    if(b==root && (left&~B(j)))continue;
    if(!link(last,a))continue;
    bool ok=orders(b,left&~B(j));unlink(last,a);if(!ok)return false;
   }
  }return true;
 }
 bool complete(){
  ++assignments;comps.clear();Mask seen=0,scan=active;
  int initial=-1,tail=-1;
  while(scan){int a=bit(scan);scan&=scan-1;if(seen&B(a))continue;
   Mask block=0,front=B(a);vector<int>ends;
   while(front){int v=bit(front);front&=front-1;if(block&B(v))continue;
    block|=B(v);front|=sel[v]&~block;if(pc(sel[v])<=1)ends.push_back(v);}
   seen|=block;
   if(ends.empty())return true; // cycle
   if(ends.size()==1){if(pc(block)!=1)abort();ends.push_back(ends[0]);}
   if(ends.size()!=2)abort();
   if(block&B(start)){if(ends[0]!=start&&ends[1]!=start)return true;
    if(ends[1]==start)swap(ends[0],ends[1]);initial=comps.size();}
   if(block&B(root)){if(ends[0]!=root&&ends[1]!=root)return true;tail=comps.size();}
   comps.emplace_back(ends[0],ends[1]);
  }
  if(initial<0||tail<0)abort();
  if(initial==tail && comps.size()!=1)return true;
  return orders(comps[initial].second,(B(comps.size())-1)&~B(initial));
 }
 int goal(int a){return a==start||a==root?1:2;}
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
 bool witness(int x,int y,int s){
  N=s==9?10:9;all=B(N)-1;start=x;del=y;root=s;active=all&~B(y);sel.fill(0);M.fill(0);usedcap.fill(0);
  skeletons=repairs=states=assignments=0;
  return assign(closed&active);
 }
 bool check(){
  vector<pair<int,int>>pairs;
  for(int a=0;a<9;++a)for(int b=a+1;b<9;++b)if(non[a]&B(b))pairs.emplace_back(a,b);
  // Try the fully specified pairs first and then all literal nonedges.
  stable_sort(pairs.begin(),pairs.end(),[&](auto x,auto y){
   int a=x.first,b=x.second,c=y.first,d=y.second;
   return (a<C)+(b<C)>(c<C)+(d<C);});
  for(auto [a,b]:pairs){
   bool reciprocal=a>=3&&b>=3&&(a-3)/2==(b-3)/2;
   bool impossible[2]={true,true};long long ns=0,st=0,as=0;
   for(int f=0;f<2;++f){int x=f?b:a,y=f?a:b;
    for(int s=0;s<=9;++s)if(s!=x&&s!=y){
     bool ok=witness(x,y,s);ns+=skeletons;st+=states;as+=assignments;
     if(!ok){impossible[f]=false;break;}
    }
    if(reciprocal&&impossible[f])break;
    if(!reciprocal&&!impossible[f])break;
   }
   bool excluded=reciprocal?(impossible[0]||impossible[1]):(impossible[0]&&impossible[1]);
   if(excluded){cout<<"TYPE "<<pattern<<" EXCLUDED by pair "<<a<<","<<b<<" reciprocal="<<reciprocal<<" skeletons="<<ns<<" states="<<st<<" assignments="<<as<<endl;return true;}
  }
  cout<<"TYPE "<<pattern<<" SURVIVES "<<pairs.size()<<" literal nonedges"<<endl;
  return false;
 }
};

vector<pair<int,int>> cross_edges(){
 vector<pair<int,int>> es;
 for(int a=0;a<6;++a)for(int b=a+1;b<6;++b)if(a/2!=b/2)es.emplace_back(a,b);
 return es;
}
bool canonical(int t,const vector<pair<int,int>>&es){
 array<int,3>p{0,1,2};
 do{for(int flip=0;flip<8;++flip){
   int q=0;
   for(int k=0;k<12;++k)if(t&(1<<k)){
    auto [a,b]=es[k];
    a=2*p[a/2]+((a%2)^((flip>>(a/2))&1));
    b=2*p[b/2]+((b%2)^((flip>>(b/2))&1));
    if(a>b)swap(a,b);
    int j=find(es.begin(),es.end(),make_pair(a,b))-es.begin();
    if(j>=12)abort();q|=1<<j;
   }
   if(q<t)return false;
  }}while(next_permutation(p.begin(),p.end()));
 return true;
}
bool local_ok(int t,const vector<pair<int,int>>&es){
 array<Mask,6>adj{};
 for(int k=0;k<12;++k)if(t&(1<<k)){auto[a,b]=es[k];adj[a]|=B(b);adj[b]|=B(a);}
 for(int a=0;a<6;++a){
  if(pc(adj[a])>3)return false;
  int tris=0;Mask s=adj[a];while(s){int b=bit(s);s&=s-1;tris+=pc(s&adj[b]);}
  if(tris>1)return false;
 }
 return true;
}
int main(int argc,char**argv){
 int shard=argc>1?atoi(argv[1]):0,parts=argc>2?atoi(argv[2]):1;
 auto es=cross_edges();int types=0,dead=0;
 for(int t=0;t<4096;++t)if(local_ok(t,es)&&canonical(t,es)&&t%parts==shard){
  ++types;Solver s(t);if(s.check())++dead;
 }
 cout<<"TOTAL shard="<<shard<<" types="<<types<<" excluded="<<dead<<" survivors="<<types-dead<<endl;
}
