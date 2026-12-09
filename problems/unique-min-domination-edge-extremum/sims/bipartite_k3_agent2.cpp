#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t;
long long tested=0, unique3=0, tight=0;
void test(int p,int q1,int q2,int s,int g,U mask){
 int L=1+q1+q2+s,R=2+p,n=L+R;
 vector<U> N(n);for(int i=0;i<n;++i)N[i]=1ULL<<i;
 auto edge=[&](int i,int j){N[i]|=1ULL<<j;N[j]|=1ULL<<i;};
 for(int i=0;i<p;++i)edge(0,L+2+i);
 for(int j=0;j<q1+q2+s;++j){if(j<q1||j>=q1+q2)edge(1+j,L);if(j>=q1)edge(1+j,L+1);}
 if(g&1)edge(0,L);if(g&2)edge(0,L+1);
 for(int i=0;i<p;++i)for(int j=0;j<q1+q2+s;++j)if((mask>>(i*(q1+q2+s)+j))&1)edge(1+j,L+2+i);
 ++tested;U full=(1ULL<<n)-1;
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int k=j+1;k<n;++k){if(i==0&&j==L&&k==L+1)continue;if((N[i]|N[j]|N[k])==full)return;}
 ++unique3;int u=p-2,v=q1+q2+s-4;int B0=10+5*u+4*v+u*v;
 int e=0;for(int i=0;i<n;++i)e+=__builtin_popcountll(N[i])-1;e/=2;
 assert(e<=B0-2*min(u,v));tight+=e==B0-2*min(u,v);
}
int main(){for(int p=2;p<=4;++p)for(int q1=2;q1<=3;++q1)for(int q2=2;q2<=3;++q2)for(int s=0;q1+q2+s<=5;++s){int E=p*(q1+q2+s);for(int g=0;g<4;++g)for(U m=0;m<(1ULL<<E);++m)test(p,q1,q2,s,g,m);}
 cout<<"exhaustive configurations="<<tested<<", unique="<<unique3<<", tight="<<tight<<"\n";
 mt19937_64 rng(20261202);for(int it=0;it<250000;++it){int p=2+rng()%5,q1=2+rng()%4,q2=2+rng()%4,s=rng()%5;while(p*(q1+q2+s)>63){if(p>2)--p;else --s;}int g=rng()%4;U m=rng();if(it%2==0)m|=rng();test(p,q1,q2,s,g,m);}
 cout<<"total configurations="<<tested<<", unique="<<unique3<<", tight="<<tight<<"\n";
}
