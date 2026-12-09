#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
struct Census {
  int n,t,full,ei[12][12]{},x[12]{};
  vector<pair<int,int>> edges;
  vector<vector<int>> whites;
  unsigned long long patterns=0,candidates=0,survivors=0;
  void add_edge(int a,int b,int* adj){adj[a]^=1<<b;adj[b]^=1<<a;}
  bool closes(const int* adj,int W,int keep) const {
    while(W){
      int B=keep^W,forced=0;
      while(B){
        int v=__builtin_ctz((unsigned)B); B&=B-1;
        int w=adj[v]&W;
        if(w && !(w&(w-1))){forced=w;break;}
      }
      if(!forced)return false;
      W^=forced;
    }
    return true;
  }
  bool minimal(const int* adj) const {
    for(int d=0;d<n;d++){
      int keep=full^(1<<d);
      for(int w:whites[d])if(closes(adj,w,keep))return false;
    }
    return true;
  }
  void enumerate(){
    patterns++;
    U req=0,ban=0;
    for(int i=0;i<t;i++){
      req|=U(1)<<ei[x[i]][i];
      for(int j=i+1;j<t;j++)ban|=U(1)<<ei[x[i]][j];
    }
    if(req&ban)exit(2);
    vector<int> free;int adj[12]{};
    for(int k=0;k<(int)edges.size();k++){
      if(req>>k&1)add_edge(edges[k].first,edges[k].second,adj);
      else if(!(ban>>k&1))free.push_back(k);
    }
    U lim=U(1)<<free.size(),mask=req;
    for(U z=0;z<lim;z++){
      if(z){int bit=free[__builtin_ctzll(z)];auto [a,b]=edges[bit];mask^=U(1)<<bit;add_edge(a,b,adj);}
      candidates++;
      if(minimal(adj)){survivors++;cout<<n<<" "<<mask<<"\n";}
    }
  }
  void gen(int i,int next,int used){
    if(i==t){if(next==n)enumerate();return;}
    if(next<n){x[i]=next;gen(i+1,next+1,used);}
    for(int j=0;j<i;j++)if(!(used>>j&1)){x[i]=j;gen(i+1,next,used|(1<<j));}
  }
  void run(int nn,int tt){
    n=nn;t=tt;full=(1<<n)-1;
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ei[i][j]=ei[j][i]=edges.size();edges.push_back({i,j});}
    whites.resize(n);
    for(int W=0;W<=full;W++)if(__builtin_popcount((unsigned)W)==t)
      for(int d=0;d<n;d++)if(!(W>>d&1))whites[d].push_back(W);
    gen(0,t,0);
    cerr<<"n="<<n<<" t="<<t<<" patterns="<<patterns<<" candidates="<<candidates<<" survivors="<<survivors<<"\n";
  }
};
int main(int argc,char** argv){
  int t=argc>1?atoi(argv[1]):5,n=argc>2?atoi(argv[2]):2*t-1;
  if(t<1||n<t+1||n>2*t||n>11)return 2;
  Census c;c.run(n,t);
}
