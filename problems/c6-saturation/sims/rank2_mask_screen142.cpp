// Necessary mark-mask bound for a literal full-rank spine.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
struct Screen{
 int n,f,target,cap,nmax; U F,E,all; vector<U> adj; int V; uint64_t nodes=0,passed=0,idx;
 void go(U M,U NM,U rem,U future){
  ++nodes;
  int a=pc(M); U forcedB=all&~(F|M|rem); U inevitable=forcedB&~(NM|future);
  if(a+pc(inevitable)+V>cap)return;
  if(!rem){
   U B=all&~(F|M); int b=pc(B),u=pc(B&~NM),z=pc(M&NM);
   if(a+u+V>cap || n+u+2*V>nmax)return;
   if(3+2*a-z-b-f+2*u+V>target)return;
   cout<<idx<<" "<<M<<"\n";++passed;return;
  }
  int x=first(rem);U bit=1ULL<<x;rem^=bit;U nf=0;for(U s=rem;s;s&=s-1)nf|=adj[first(s)];
  go(M,NM,rem,nf);
  if(a+V<cap)go(M|bit,NM|adj[x],rem,nf);
 }
 void run(){
  all=(1ULL<<n)-1;U near=0;for(U s=F;s;s&=s-1)near|=adj[first(s)];
  E=all&~(F|near);V=0;for(U s=F;s;s&=s-1)if(!(adj[first(s)]&~F))++V;
  U future=0;for(U s=E;s;s&=s-1)future|=adj[first(s)];
  go(0,0,E,future);
 }
};
int main(int argc,char**argv){
 assert(argc==3);int f=atoi(argv[1]),d=atoi(argv[2]);int n;U F;uint64_t idx=0,nodes=0,passed=0;
 while(cin>>n>>F){assert(n<63&&pc(F)==f);Screen s; s.n=n;s.f=f;s.target=d;s.cap=2*(d+1+f)-2;s.nmax=5*d+3+6*f;s.F=F;s.idx=idx;s.adj.resize(n);for(U &a:s.adj)cin>>a;s.run();nodes+=s.nodes;passed+=s.passed;++idx;}
 cerr<<"spines="<<idx<<" nodes="<<nodes<<" passed="<<passed<<"\n";
 if(d==0&&f==3)assert(idx==29891&&nodes==32394535&&passed==338003);
 if(d==0&&f==4)assert(idx==13292&&nodes==109029980&&passed==1418305);
}
