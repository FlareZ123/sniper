#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <chrono>
using namespace std;
struct Type{unsigned a,b;int n;};
struct Graph{
 int c,h,leaf;
 unsigned full,adj[8]{};
 array<Type,4> ty;
 void edge(int a,int b){adj[a]|=1u<<b;adj[b]|=1u<<a;}
 int pairs() const {int z=0;for(auto t:ty)z+=t.n;return z;}
};
struct Seeds{
 unsigned blue;
 int ct[4][4]{};
};
long long tested_graphs=0, tested_deletions=0, seed_tests=0, successful=0;
int pc(unsigned x){return __builtin_popcount(x);}
bool closure(const Graph&g,Seeds s){
 ++seed_tests;
 for(;;){
   unsigned w=g.full&~s.blue;
   bool changed=false;
   // All pair-internal forces possible now can be carried out.
   for(int i=0;i<4;i++){
      auto t=g.ty[i];
      if(!(t.a&w)&&s.ct[i][1]){s.ct[i][3]+=s.ct[i][1];s.ct[i][1]=0;changed=true;}
      if(!(t.b&w)&&s.ct[i][2]){s.ct[i][3]+=s.ct[i][2];s.ct[i][2]=0;changed=true;}
   }
   // A doubly blue pair vertex may force a core vertex.
   for(int i=0;i<4;i++)if(s.ct[i][3]){
      auto t=g.ty[i];
      for(unsigned a:{t.a,t.b}){
        unsigned ww=a&~s.blue&g.full;
        if(ww&&!(ww&(ww-1))){s.blue|=ww;changed=true;}
      }
   }
   // Apply one legal core force, if any.
   for(int v=0;v<g.c;v++)if(s.blue>>v&1){
      unsigned cw=g.adj[v]&g.full&~s.blue;
      int num=pc(cw),ti=-1,st=-1,bit=0;
      if(num>1)continue;
      for(int i=0;i<4&&num<=1;i++){
        auto t=g.ty[i];
        for(int k=0;k<4&&num<=1;k++)if(s.ct[i][k]){
           int a=(!(k&1)&&((t.a>>v)&1))?1:0;
           int b=(!(k&2)&&((t.b>>v)&1))?1:0;
           if(a+b){
               num+=s.ct[i][k]*(a+b);
               ti=i;st=k;bit=a?1:2;
           }
        }
      }
      if(num==1){
        if(cw)s.blue|=cw;
        else{assert(ti>=0&&s.ct[ti][st]==1);s.ct[ti][st]--;s.ct[ti][st|bit]++;}
        changed=true;
        break;
      }
   }
   if(!changed){
     if(s.blue!=g.full)return false;
     for(int i=0;i<4;i++)if(s.ct[i][3]!=g.ty[i].n)return false;
     return true;
   }
 }
}
bool enumerate_doubles(const Graph&g,Seeds&s,int idx,int left){
 if(idx==4)return left==0&&closure(g,s);
 auto t=g.ty[idx];int z=s.ct[idx][0],avail=t.n-z;
 for(int d=min(left,avail);d>=0;--d){
    s.ct[idx][3]=d;
    int single=avail-d;
    // Equal endpoint neighborhoods permit the unique one-seed orientation.
    int first=t.a==t.b?single:0;
    for(int a=single;a>=first;--a){
       s.ct[idx][1]=a;s.ct[idx][2]=single-a;
       if(enumerate_doubles(g,s,idx+1,left-d))return true;
    }
 }
 return false;
}
bool forcing(const Graph&g,int q){
 // Successful seed sets use <=1 unseeded pair, and only the asymmetric
 // type can be unseeded (only h distinguishes its two endpoints).
 for(int z=-1;z<4;z++){
   if(z>=0&&(g.ty[z].n==0||g.ty[z].a==g.ty[z].b))continue;
   Seeds s;
   if(z>=0)s.ct[z][0]=1;
   int budget=q+(z>=0);
   // Exact budget is sufficient by monotonicity in initial blue vertices.
   for(int pop=budget;pop>=0;--pop){
     for(unsigned b=g.full;;b=(b-1)&g.full){
       if(pc(b)==pop){
          s.blue=b;
          if(enumerate_doubles(g,s,0,budget-pop))return true;
       }
       if(!b)break;
     }
   }
 }
 return false;
}
Graph delcore(Graph g,int v){
 g.full&=~(1u<<v);
 for(int i=0;i<g.c;i++)g.adj[i]&=g.full;
 for(auto&t:g.ty){t.a&=g.full;t.b&=g.full;}
 return g;
}
Graph delpair(Graph g,int i,int endpoint){
 auto&t=g.ty[i];--t.n;
 // The remaining endpoint becomes a singleton core vertex.
 unsigned a=endpoint==0?t.b:t.a;int v=g.c++;
 g.full|=1u<<v;g.adj[v]=0;
 for(int j=0;j<v;j++)if(a>>j&1)g.edge(j,v);
 return g;
}
bool minimal(const Graph&g){
 int q=(g.c-3)/2;
 vector<int> order{g.leaf};
 for(int i=g.c-1;i>=0;i--)if(i!=g.leaf)order.push_back(i);
 for(int v:order){
   ++tested_deletions;
   if(forcing(delcore(g,v),q))return false;
 }
 for(int i=0;i<4;i++)if(g.ty[i].n){
   ++tested_deletions;
   if(forcing(delpair(g,i,0),q+1))return false;
   if(g.ty[i].a!=g.ty[i].b){
      ++tested_deletions;
      if(forcing(delpair(g,i,1),q+1))return false;
   }
 }
 return true;
}
Graph build(int family,int eps,int mask,array<int,4> ns){
 Graph g;
 unsigned common;
 if(family==0){
   g.c=5;g.h=3;g.leaf=4;g.edge(0,1);g.edge(0,2);common=1;
 }else{
   g.c=7;g.h=5;g.leaf=6;g.edge(0,2);
   if(eps)g.edge(0,1);
   for(int h:{0,1})for(int v:{3,4})g.edge(h,v);
   common=3;
 }
 g.full=(1u<<g.c)-1;
 g.edge(g.h,g.leaf);
 for(int v=0;v<g.h;v++)if(mask>>v&1)g.edge(g.h,v);
 unsigned h=1u<<g.h;
 g.ty={Type{common,common,ns[0]},Type{common,common|h,ns[1]},Type{common|h,common|h,ns[2]},Type{h,h,ns[3]}};
 return g;
}
int main(int argc,char**argv){
 if(argc<3)return 2;
 int family=atoi(argv[1]),eps=atoi(argv[2]),cap=argc>3?atoi(argv[3]):10;
 if(family<0||family>1||eps<0||eps>1||cap<0)return 2;
 int lo=argc>4?atoi(argv[4]):0,hi=argc>5?atoi(argv[5]):100;
 int hubs=family==0?3:5;
 for(int mask=0;mask<(1<<hubs);mask++){
   if(mask<lo||mask>=hi)continue;
   // Twin p,q may be exchanged.
   if(((mask>>(hubs-2))&1)<((mask>>(hubs-1))&1))continue;
   long long before=tested_graphs,start=seed_tests;
   for(int a=0;a<=min(cap,7);a++)for(int b=0;b<=min(cap,10);b++)for(int c=0;c<=min(cap,7);c++)for(int d=0;d<=min(cap,7);d++){
      if(family==1&&!eps&&a+b+c==0)continue;
      if(mask==0&&b+c==0)continue; // h does not meet the old connected component.
      Graph g=build(family,eps,mask,{a,b,c,d});++tested_graphs;
      bool expected=family==0&&a==0&&b==0&&d==0&&(mask&6)==6&&((mask&1)||c>=1);
      bool got=minimal(g);
      if(got!=expected){
        cerr<<"FAIL family="<<family<<" eps="<<eps<<" mask="<<mask<<" counts="<<a<<","<<b<<","<<c<<","<<d<<" got="<<got<<" expected="<<expected<<"\n";
        return 1;
      }
      if(got)++successful;
   }
   cerr<<"mask="<<mask<<" graphs="<<tested_graphs-before<<" seedtests="<<seed_tests-start<<" total="<<tested_graphs<<" good="<<successful<<"\n";
 }
 cout<<"PASS family="<<family<<" eps="<<eps<<" graphs="<<tested_graphs<<" deletions="<<tested_deletions<<" seeds="<<seed_tests<<" good="<<successful<<"\n";
}
