#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <climits>
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int ct(U x){return __builtin_ctzll(x);}
int main(){for(int n=4;n<=8;++n){int M=n/2, f=M*(n-M)-(n%2==0);for(int k=1;k<=2;++k){int e=f+k,N=n*(n-1)/2; if(e>N)continue;std::array<int,64> u{},v{};int b=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){u[b]=i;v[b++]=j;}U lim=1ULL<<N, mask=(1ULL<<e)-1;int best=INT_MAX,bestR0=INT_MAX,minR=INT_MAX;U count=0,numMin=0,numMinR0=0,first=0;while(mask<lim){++count;U x=mask;std::array<U,16>a{};std::array<int,16>d{};while(x){int h=ct(x);x&=x-1;a[u[h]]|=1ULL<<v[h];a[v[h]]|=1ULL<<u[h];}for(int i=0;i<n;++i)d[i]=pc(a[i]);int p=0,r=0;for(int i=0;i<n;++i){int L=0,H=0,E=0;U q=a[i];while(q){int j=ct(q);q&=q-1;L+=d[j]<d[i];H+=d[j]>d[i];E+=d[j]==d[i];}p+=L*H+E*(L+H)+E*(E-1)/2;r+=E;}r/=2;minR=std::min(minR,r);if(p<best){best=p;numMin=1;first=mask;}else if(p==best)++numMin;if(!r){if(p<bestR0){bestR0=p;numMinR0=1;}else if(p==bestR0)++numMinR0;}U low=mask&-mask,z=mask+low;mask=z|(((z^mask)/low)>>2);}printf("n=%d e=%d k=%d graphs=%llu P=%d count=%llu Rmin=%d P_R0=%d count_R0=%llu first=%llx\n",n,e,k,(unsigned long long)count,best,(unsigned long long)numMin,minR,bestR0,(unsigned long long)numMinR0,(unsigned long long)first);fflush(stdout);}}}
