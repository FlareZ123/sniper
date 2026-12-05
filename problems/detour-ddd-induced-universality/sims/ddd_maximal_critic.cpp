#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Arm {int center,port,opposite; vector<int> inner;};
void check(int m, int hmask) {
  int M=m+1, n=M;
  vector<int> L(M),p(M),q(M);
  for(int v=0;v<M;v++) L[v]=(v==m?1:2*v+1);
  for(int v=0;v<M;v++) {p[v]=n++;q[v]=n++;}
  vector<Arm> arms;
  vector<pair<int,int>> edges;
  auto edge=[&](int a,int b){edges.push_back({a,b});};
  vector<int> ports;for(int v=0;v<M;v++){ports.push_back(p[v]);ports.push_back(q[v]);}
  for(int j=0;j<(int)ports.size();j++)for(int k=0;k<j;k++)edge(ports[j],ports[k]);
  for(int v=0;v<M;v++)for(int side=0;side<2;side++){
    Arm a{v,side?q[v]:p[v],side?p[v]:q[v],{}};
    int prev=a.port;
    for(int k=0;k<L[v];k++){int x=n++;a.inner.push_back(x);edge(prev,x);prev=x;}
    edge(prev,v);arms.push_back(a);
  }
  int bit=0;for(int j=0;j<m;j++)for(int k=0;k<j;k++,bit++)if(hmask&(1<<bit))edge(j,k);
  for(int v=0;v<m;v++)edge(v,m);
  assert(n==2*m*m+3*m+5 && n<31);
  vector<Mask> adj(n);for(auto [a,b]:edges){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
  Mask all=(Mask(1)<<n)-1;
  vector<vector<int>> D(n,vector<int>(n));
  // Subset DP: endpoints[U] is the bitset of endpoints of simple paths
  // starting at s and visiting exactly U. This checks all simple paths.
  for(int s=0;s<n;s++){
    vector<Mask> endpoints(Mask(1)<<n);endpoints[Mask(1)<<s]=Mask(1)<<s;
    for(Mask U=0;U<=all;U++){
      Mask B=endpoints[U]; if(!B)continue;int len=__builtin_popcount(U)-1;
      while(B){int v=__builtin_ctz(B);B&=B-1;D[s][v]=max(D[s][v],len);
        Mask Q=adj[v]&~U;while(Q){Mask z=Q&(-Q);Q-=z;endpoints[U|z]|=z;}
      }
    }
  }
  auto F=[&](int a,int b){return n-1-D[a][b];};
  for(int a:ports)for(int v=0;v<M;v++)assert(F(a,v)==L[v]);
  for(int i=0;i<m;i++)assert(F(m,i)==1+L[i]);
  for(auto a:arms)for(int r=0;r<(int)a.inner.size();r++){
    int v=a.center,w=a.inner[r],z=L[v]-1-r;
    assert(F(w,v)==z);assert(F(w,a.port)==r);assert(F(w,a.opposite)==z+1);
    for(int i=0;i<M;i++)if(i!=v)assert(F(w,i)==L[i]+min(r,z+1));
  }
  Mask S=(Mask(1)<<m)-1;
  for(int w=m;w<n;w++)for(int i=0;i<m;i++)for(int j=0;j<i;j++)assert(D[w][i]!=D[w][j]);
  // Closure: any outside witness to an equal-distance pair must enter.
  // Iterate to the least closed superset of S plus each possible new vertex.
  for(int t=m;t<n;t++){
    Mask A=S|(Mask(1)<<t);
    for(;;){Mask B=A;for(int w=0;w<n;w++)if(!(A&(Mask(1)<<w))){
      Mask seen=0;for(int i=0;i<n;i++)if(A&(Mask(1)<<i)){
        Mask z=Mask(1)<<D[w][i];if(seen&z){B|=Mask(1)<<w;break;}seen|=z;
      }
    }if(B==A)break;A=B;}
    assert(A==all);
  }
  cout<<"PASS m="<<m<<" Hmask="<<hmask<<" n="<<n<<" exact all-pairs detours and "<<n-m<<" extension closures\n";
}
int main(){check(1,0);check(2,0);check(2,1);}
