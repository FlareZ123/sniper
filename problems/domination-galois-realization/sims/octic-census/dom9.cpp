#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int main(int argc,char**argv){int n=9;ifstream in(argv[1]);ofstream out(argv[2]);U code;map<array<int,11>,U> unique;int cn=0;while(in>>code){int N[10]={};for(int i=0;i<n;++i)N[i]=1<<i;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(code>>(j*(j-1)/2+i)&1)N[i]|=1<<j,N[j]|=1<<i;
 int C=1;for(;;){int D=C;for(int i=0;i<n;++i)if(C>>i&1)D|=N[i];if(C==D)break;C=D;}if(C!=(1<<n)-1)continue;++cn;
 int cover[1024]={};array<int,11> p={};for(int S=1;S<=C;++S){int i=__builtin_ctz((unsigned)S);cover[S]=cover[S^(1<<i)]|N[i];if(cover[S]==C)++p[__builtin_popcount((unsigned)S)];}
 unique.try_emplace(p,code);
 }
 cerr<<n<<" connected "<<cn<<" polynomials "<<unique.size()<<"\n";for(auto &[p,w]:unique){out<<w<<" 0";for(int i=0;i<=n;++i)out<<" "<<p[i];out<<"\n";}}
