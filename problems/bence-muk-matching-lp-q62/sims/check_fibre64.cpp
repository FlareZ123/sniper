// Exact full-rank double-star fibre census, A64.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
long long C[35][15];
int r,n; U limit;
long long rankmask(U a){long long z=0;int j=1;while(a){int p=__builtin_ctz(a);z+=C[p][j++];a&=a-1;}return z;}
bool allowed(U a){int p=0; for(int t=1;t<=n;t++){p+=(a>>(t-1))&1;if(3*p>t)return true;}return false;}
U partner(U s){U b=0;int k=0;for(int i=0;i<n;i++)if(!(s>>i&1)){k++;if(k%2==0&&k<=2*r)b|=U(1)<<i;}return b;}
bool doub_neigh(U e){int p=0;for(int t=3;t<=n;t++){p+=(e>>(t-1))&1;if(2*p>t-2)return false;}return true;}
U next(U x){U l=x&-x,y=x+l;return y|(((x^y)>>2)/l);}
int fibre(U e){if(!e||(e&7)||((e&(e<<1))!=0)||(e>>(n-1)))return 0;int m=1,prev=1;while(e){int p=__builtin_ctz(e);m*=p-prev-1;prev=p;e&=e-1;}m*=n-1-prev;return m;}
int main(int argc,char**argv){assert(argc==2);r=atoi(argv[1]);assert(r>=2&&r<=9);n=3*r+1;limit=1u<<n;C[0][0]=1;for(int i=1;i<=n;i++){C[i][0]=1;for(int j=1;j<=r;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}vector<int> f(C[n][r]); long long double_stars=0,dead=0;for(U s=(1u<<r)-1;s<limit;s=next(s)){if((s&3)==3){double_stars++;U e=partner(s);assert((e&3)==0);if(allowed(e)){f[rankmask(e)]++;}else dead++;}}long long a=0,nei=0,pos=0,zero=0,neg=0,mass=0,maxf=0;map<int,long long> hist;long long zeros_neigh=0; for(U e=(1u<<r)-1;e<limit;e=next(e)) if((e&3)==0&&allowed(e)){a++;bool h=doub_neigh(e);nei+=h;int m=f[rankmask(e)];assert(m==fibre(e));hist[m]++;mass+=m;maxf=max(maxf,(long long)m);if(!m){pos++;zeros_neigh+=h;}else if(m==1)zero++;else neg++;if(m){assert(h);assert(m>=r-1&&m<=(1<<(r-2)));}}assert(double_stars==C[n-2][r-2]);assert(dead*(r+1)==3*double_stars);assert(zero+neg==(r>=3?C[2*r-2][r-3]:0));assert(mass==double_stars-dead);assert(a==C[n][r]*r/(r+1)-(C[n][r]-C[n-2][r]));cout<<"r="<<r<<" outside="<<a<<" double_stars="<<double_stars<<" dead="<<dead<<" double_neigh="<<nei<<" pos="<<pos<<" zeros_neigh="<<zeros_neigh<<" coeff_zero="<<zero<<" coeff_neg="<<neg<<" mass="<<mass<<" maxf="<<maxf<<"\n";for(auto [k,v]:hist)cout<<k<<":"<<v<<" ";cout<<"\n";}
