// Unit-wing local Laurent classification for r=9,10,11 concurrent rich lines.
#include <array>
#include <vector>
#include <iostream>
#include <map>
#include <cassert>
#include <cstdlib>
using namespace std;
constexpr int p=17;int pw[17][50],co[10],r,first,last;long long nodes=0,leaves=0;map<int,long long> hist;
int eval(int x,int K){int y=0;for(int i=K;i>=1;i--)y=(y*x+co[i])%p;return y*x%p;}
void check(int K){leaves++;int y[17];for(int t=1;t<p;t++)y[t]=eval(t,K);
 for(int j=2;j<=16-r;j++)for(int a=0;a+j<=16-r;a++){int s=0;for(int t=1;t<p;t++)s=(s+pw[t][(16-(r-1+a)%16)%16]*pw[y[t]][j])%p;if(s)return;}
 hist[K]++;cout<<K;for(int i=1;i<=K;i++)cout<<' '<<co[i];cout<<'\n';
}
void rec(int K,int i){nodes++;if(i==0){check(K);return;}int e=K+i;if(e>=first&&e<=last){int s=0;for(int a=i+1;a<=K;a++){int b=e-a;if(b>i&&b<=K)s=(s+co[a]*co[b])%p;}co[i]=(17-9*s%17)%17;rec(K,i-1);}else for(co[i]=0;co[i]<17;co[i]++)rec(K,i-1);co[i]=0;}
int main(int argc,char**argv){assert(argc==2);r=atoi(argv[1]);assert(9<=r&&r<=11);first=r-1;last=13;
 for(int t=0;t<p;t++){pw[t][0]=1;for(int i=1;i<50;i++)pw[t][i]=pw[t][i-1]*t%p;}for(int K=1;K<=r-2;K++){if(2*K>=first&&2*K<=last)continue;co[K]=1;rec(K,K-1);co[K]=0;}cerr<<"r "<<r<<" nodes "<<nodes<<" leaves "<<leaves<<" hist";for(auto [k,v]:hist)cerr<<' '<<k<<':'<<v;cerr<<endl;}
