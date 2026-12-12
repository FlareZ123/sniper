#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;using ll=long long;using I=__int128_t;
const int N=12,M=1000000,MAXP=400;
int p,cs[MAXP][MAXP],dct[MAXP],bs[N],mn[N];
long long total[400],passes[400],npair[400],nspan[400],ngap[400],nspec1[400],nspec2[400];
ll ap[MAXP];
vector<int> feasible[400][40];
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
bool np(int p,int D,int t){int s=0;for(int i=0;i<t;i++){s+=min(p,1+i/10*(D-1));if(s>(i+1)*(i+1))return false;}return true;}
void prep(int p){for(int m=1;m<p;m++){ll z=ll(m)*M;for(int d=1;d<m;d++)z+=2ll*(m-d)*cs[p][d];assert(z>=0);ap[m]=z;}for(int D=25;D<=39;D+=2)for(int m=12;m<=25&&m+24<=p&&2*m<=p-8;m++){int c=p-m-8,s=min(c,m+8);if(np(p,D,m)&&np(p,D,s))feasible[p][D].push_back(m);}}
ll rootceil(ll x){assert(x>=0);ll y=sqrt((long double)x);while(y*y<x)++y;while(y&&((y-1)*(y-1)>=x))--y;return y;}
// Greedy allocation of Fourier energy over conjugate mode pairs. Energies
// scaled by M; lambda values scaled by M. The returned bound is M^2 times
// the unscaled weighted energy bound.
I weighted(const vector<ll>& z,int t){ll e=ll(t)*(p-t)*M,cap=2*ap[t];I ans=0;for(ll w:z){ll v=min(e,cap);ans+=I(w)*v;e-=v;if(!e)return ans;}assert(false);return 0;}
bool gapfilter(int m,int d){int G=p-m;for(int g=1;g<d;g++){int sum=0;for(int b:mn){bool seen[MAXP]={};int u=0;for(int x:mn){int v=x-b;if(v>=1&&v<=g&&!seen[v])seen[v]=1,++u;v+=g+1;if(v>=1&&v<=g&&!seen[v])seen[v]=1,++u;}sum+=u;}if(ll(G)*sum<=240ll*g)return true;}return false;}
int main(int argc,char**argv){assert(argc>=3);ifstream f("cos.txt");int q;while(f>>q){for(int j=0;j<q;j++)f>>cs[q][j];}ofstream out(argv[1]);for(int i=2;i<argc;i++){ifstream in(argv[i]);int D,r,d,oldp=0;while(in>>p>>D>>r>>d){assert(p<MAXP&&prime(p));if(p!=oldp){prep(p);oldp=p;}for(int& x:bs)in>>x;for(int& x:mn)in>>x;total[p]++;if(D<25||D>39||D>37&&p>=47)continue;assert(d==mn[N-1]);vector<int> v;for(int m:feasible[p][D]){npair[p]++;if(p>m*(d-10)+20||p>m*d)continue;nspan[p]++;if(!gapfilter(m,d))continue;ngap[p]++;v.push_back(m);}if(v.empty())continue;
 fill(dct,dct+p,0);for(int i=0;i<N;i++)for(int j=0;j<i;j++){int z=abs(bs[i]-bs[j]);dct[min(z,p-z)]++;}vector<ll> lam,lam2;ll L=0;for(int k=1;k<=p/2;k++){ll z=N*M;for(int j=1;j<=p/2;j++)if(dct[j])z+=2ll*dct[j]*cs[p][k*j%p];assert(z>=0);lam2.push_back(z);lam.push_back(rootceil(z*M));L=max(L,z);}sort(lam.rbegin(),lam.rend());sort(lam2.rbegin(),lam2.rend());for(int m:v){int X=m+8;ll delta=N*(ll(m-1)*p-ll(m)*X);if(delta>0&&I(delta)*delta*M>I(L)*m*X*(p-m)*(p-X))continue;nspec1[p]++;if(delta>0){I target=I(delta)*delta*M*M;if(target>weighted(lam2,m)*X*(p-X)||target>weighted(lam2,X)*m*(p-m))continue;if(target*M*M>weighted(lam,m)*weighted(lam,X))continue;}nspec2[p]++;passes[p]++;out<<p<<' '<<D<<' '<<m<<' '<<d;for(int x:bs)out<<' '<<x;for(int x:mn)out<<' '<<x;out<<'\n';}}
 cerr<<"done "<<argv[i]<<'\n';}
 for(int p=37;p<MAXP;p++)if(total[p])cerr<<p<<" shapes "<<total[p]<<" np "<<npair[p]<<" span "<<nspan[p]<<" gap "<<ngap[p]<<" spec1 "<<nspec1[p]<<" spec2 "<<nspec2[p]<<'\n';
}
