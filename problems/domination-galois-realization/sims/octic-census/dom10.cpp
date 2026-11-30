#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using W=__uint128_t;
struct Hash { size_t operator()(W x)const{return hash<U>()(U(x)^(U(x>>64)*0x9e3779b97f4a7c15ull));}};
int main(int argc,char**argv){int n=9;ifstream in(argv[1]);int start=atoi(argv[3]),end=atoi(argv[4]);ofstream out(argv[2]);U code;unordered_map<W,pair<U,int>,Hash> all;all.reserve(200000);int cnt=0,lim=1<<n,mask=lim-1;W one[12];for(int i=0;i<12;++i)one[i]=W(1)<<(10*i);
 while(in>>code){if(cnt++<start)continue;if(cnt>end)break;int N[10]={};for(int i=0;i<n;++i)N[i]=1<<i;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(code>>(j*(j-1)/2+i)&1)N[i]|=1<<j,N[j]|=1<<i;
 W A[1024]={},B[1024]={};int cover[1024]={};A[mask]=one[1];
 for(int S=1;S<lim;++S){int i=__builtin_ctz((unsigned)S);cover[S]=cover[S^(1<<i)]|N[i];int k=__builtin_popcount((unsigned)S);A[mask^cover[S]]+=one[k+1];if(cover[S]==mask)B[S]=one[k];}
 for(int i=1;i<lim;i<<=1)for(int j=0;j<lim;j+=2*i)for(int k=0;k<i;++k){A[j+i+k]+=A[j+k];B[j+i+k]+=B[j+k];}
 for(int b=0;b<lim;++b){W w=A[b]+B[mask]-B[mask^b];if(((w>>10)&1023)==0&&((w>>20)&1023)==0)continue;all.try_emplace(w,code,b);}
 }
 cerr<<"done "<<cnt<<" polynomials "<<all.size()<<"\n";for(auto &[w,p]:all){out<<p.first<<" "<<p.second;for(int i=0;i<=n+1;++i)out<<" "<<(U(w>>(10*i))&1023);out<<"\n";}
}
