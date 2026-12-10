#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using ll=long long;
int powm(int a,int e,int p){int z=1;while(e){if(e&1)z=(ll)z*a%p;a=(ll)a*a%p;e>>=1;}return z;}
int main(int argc,char**argv){int N=562518,P=argc>1?atoi(argv[1]):10000000;vector<int> spf(P+1),pos(N+1),neg(N+1);for(int i=2;i<=P;++i)if(!spf[i]){spf[i]=i;if((ll)i*i<=P)for(ll j=(ll)i*i;j<=P;j+=i)if(!spf[j])spf[j]=i;}
 int pn=0,nn=0,pc=0,nc=0;for(int p=5;p<=P;++p)if(spf[p]==p&&powm(73,(p-1)/2,p)==p-1){int d=p-1,n=d;while(n>1){int q=spf[n];while(n%q==0)n/=q;while(d%q==0&&powm(3,d/q,p)==1)d/=q;}bool pp=false,np=false;if(d<=N)for(int s=d;s<=N;s+=d)if(!pos[s])pos[s]=p,++pc,pp=true;if(d%2==0)for(int s=d/2;s<=N;s+=d)if(!neg[s])neg[s]=p,++nc,np=true;if(pp||np)cout<<p<<' '<<d<<' '<<pp<<' '<<np<<'\n';pn+=pp;nn+=np;}
 cerr<<"positive excluded "<<pc<<" negative "<<nc<<" new witnesses "<<pn<<' '<<nn<<'\n';
}
