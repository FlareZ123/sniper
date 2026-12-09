// Exact canonical enumeration of stroll-nonrepetitive colorings of P3 x Pn.
// Compile: g++ -O3 -std=c++17 exact-stroll-three-agent24.cpp -o stroll3
#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
const int MAX=128,M=MAX*MAX;
int N,K=5,W=3,best,C[MAX],par[M],siz[M],deg[MAX],adj[MAX][4];
U L[M],R[M],A[M],nb[MAX],bits[MAX],bycol[5];
long long tried=0,unions=0,nodes[MAX+1],leaves=0;
struct Change{int x,y;U l,r,a;}; vector<Change> journal;
int root(int x){while(par[x]!=x)x=par[x];return x;}
bool join(int x,int y){
 x=root(x);y=root(y);if(x==y)return true;
 if((A[x]&R[y])||(A[y]&R[x]))return false;
 if(siz[x]<siz[y])swap(x,y);
 journal.push_back({x,y,L[x],R[x],A[x]});
 par[y]=x;siz[x]+=siz[y];L[x]|=L[y];R[x]|=R[y];A[x]|=A[y];unions++;return true;
}
void rollback(size_t t){while(journal.size()>t){auto z=journal.back();journal.pop_back();par[z.y]=z.y;siz[z.x]-=siz[z.y];L[z.x]=z.l;R[z.x]=z.r;A[z.x]=z.a;}}
inline int ctz(U x){uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(x>>64));}
inline void init(int a,int b){int z=a*MAX+b;par[z]=z;siz[z]=1;L[z]=bits[a];R[z]=bits[b];A[z]=nb[a];}
bool add(int v){
 U u=bycol[C[v]];while(u){int x=ctz(u);u&=u-1;init(v,x);init(x,v);}
 // In a proper coloring new pair states never have simultaneous edges to one another.
 // Enumerate all new edges and their transposes. bycol contains precisely old vertices.
 for(int i=0;i<deg[v];i++){
  int x=adj[v][i];if(x>=v)continue;
  U ys=bycol[C[x]]&~bits[x];
  while(ys){int y=ctz(ys);ys&=ys-1;U us=nb[y]&bycol[C[v]];
   while(us){int u=ctz(us);us&=us-1;
    if(!join(v*MAX+u,x*MAX+y)||!join(u*MAX+v,y*MAX+x))return false;
   }
  }
 }
 return true;
}
void print(int v){cerr<<"reach "<<v<<" tried "<<tried<<" unions "<<unions<<" colors ";for(int i=0;i<v;i++)cerr<<C[i];cerr<<"\n";}
bool search(int v,int used){
 nodes[v]++;if(v>best){best=v;if(v%W==0||v==N)print(v);}
 if(v==N){leaves++;return true;}
 int mask=0;for(int i=0;i<deg[v];i++){int x=adj[v][i];if(x<v)mask|=1<<C[x];}
 for(int a=0;a<min(K,used+1);a++)if(!(mask>>a&1)){
  C[v]=a;tried++;size_t t=journal.size();
  if(add(v)){bycol[a]|=bits[v];if(search(v+1,max(used,a+1)))return true;bycol[a]^=bits[v];}
  rollback(t);
 }
 return false;
}
void edge(int x,int y){adj[x][deg[x]++]=y;nb[x]|=(U)1<<y;}
int main(int argc,char**argv){
 N=atoi(argv[1]);assert(N>0&&N<=MAX);if(argc>2)K=atoi(argv[2]);assert(K>0&&K<=5);
 for(int v=0;v<N;v++){bits[v]=(U)1<<v;if(v%W)edge(v,v-1);if(v%W<W-1&&v+1<N)edge(v,v+1);if(v>=W)edge(v,v-W);if(v+W<N)edge(v,v+W);}
 bool ok=search(0,0);
 cout<<"ok="<<ok<<" best="<<best<<" tried="<<tried<<" unions="<<unions<<" leaves="<<leaves<<"\n";
 for(int i=0;i<=N;i++)cout<<i<<":"<<nodes[i]<<" ";cout<<"\n";
 if(N==120&&K==5){assert(!ok&&best==119&&tried==7304746&&unions==107769410&&nodes[117]==450&&nodes[118]==750&&nodes[119]==630&&nodes[120]==0);}
}
