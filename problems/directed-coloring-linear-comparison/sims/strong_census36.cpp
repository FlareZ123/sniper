#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
// For each eliminated set S, compute shortest directed paths with internal
// vertices in S, independently of the elimination order. Then the minimax
// recurrence chooses the next eliminated vertex. Width excludes self.
int main(int argc,char**argv){
 if(argc!=2) return 2;
 ifstream in(argv[1]); int n,m; long long gs=0,ori=0,dec=0;
 int worst_num=0,worst_den=1;
 while(in>>n>>m){
  vector<pair<int,int>> ed(m);for(auto &[u,v]:ed)in>>u>>v;
  if(n>7||m>=25)return 3;
  int N=1<<n, full=N-1;
  array<int,8> plus{},two{};
  vector<array<unsigned char,49>> d(N);
  vector<array<unsigned char,8>> dp(N),dq(N);
  // Reversing all arcs preserves two-sided width, but not plus. Enumerate all.
  for(uint32_t o=0;o<(1u<<m);++o){
   ++ori;d[0].fill(15);
   for(int i=0;i<n;++i)d[0][i*n+i]=0;
   for(int i=0;i<m;++i){auto[u,v]=ed[i]; if((o>>i)&1)swap(u,v);d[0][u*n+v]=1;}
   for(int S=1;S<N-1;++S){int v=__builtin_ctz(S), P=S&(S-1),R=full^S;d[S]=d[P];
    // only distances between vertices outside S are queried later.
    for(int bits=R;bits;bits&=bits-1){int i=__builtin_ctz(bits);
     for(int b2=R;b2;b2&=b2-1){int j=__builtin_ctz(b2);d[S][i*n+j]=min<int>(d[P][i*n+j],d[P][i*n+v]+d[P][v*n+j]);}}
   }
   dp[full].fill(0);dq[full].fill(0);
   for(int S=full-1;S>=0;--S){int R=full^S;dp[S].fill(15);dq[S].fill(15);
    for(int bits=R;bits;bits&=bits-1){int v=__builtin_ctz(bits),ns=S|(1<<v);array<int,8>a{},b{};
     for(int b2=R^(1<<v);b2;b2&=b2-1){int u=__builtin_ctz(b2),l=d[S][v*n+u],z=min<int>(l,d[S][u*n+v]);if(l<n)++a[l];if(z<n)++b[z];}
     for(int k=1;k<n;++k){a[k]+=a[k-1];b[k]+=b[k-1];dp[S][k]=min<int>(dp[S][k],max<int>(a[k],dp[ns][k]));dq[S][k]=min<int>(dq[S][k],max<int>(b[k],dq[ns][k]));}
    }
   }
   for(int k=1;k<n;++k){plus[k]=max<int>(plus[k],dp[0][k]+1);two[k]=max<int>(two[k],dq[0][k]+1);}
  }
  ++gs;for(int k=1;k<n;++k){++dec;if(two[k]*worst_den>worst_num*plus[k]){worst_num=two[k];worst_den=plus[k];cerr<<"ratio "<<worst_num<<"/"<<worst_den<<" n="<<n<<" m="<<m<<" k="<<k<<" edges";for(auto[u,v]:ed)cerr<<" "<<u<<","<<v;cerr<<"\n";}
    if(two[k]>2*plus[k]){cout<<"COUNTEREXAMPLE "<<n<<" "<<m<<" "<<k<<" "<<two[k]<<" "<<plus[k]<<"\n";for(auto[u,v]:ed)cout<<u<<","<<v<<" ";cout<<"\n";}}
  if(gs%25==0)cerr<<"progress "<<gs<<" orientations "<<ori<<"\n";
 }
 cout<<"PASS graphs="<<gs<<" orientations="<<ori<<" decisions="<<dec<<" worst="<<worst_num<<"/"<<worst_den<<"\n";
}
