#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):9;int T=argc>2?atoi(argv[2]):3;
for(int n=0;n<=N;++n){int all=(1<<n)-1;vector<vector<uint64_t>> hist(n+1,vector<uint64_t>(T+1));vector<int> p(n),nb(n),un(1<<n);iota(p.begin(),p.end(),1);vector<vector<int>> subs(n+1);for(int s=0;s<=all;++s)subs[__builtin_popcount((unsigned)s)].push_back(s);
 do{for(int i=0;i<n;++i)nb[i]=1<<i;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(p[i]>p[j]){nb[i]|=1<<j;nb[j]|=1<<i;}
 bool found=false;for(int d=0;d<=n&&!found;++d){int cnt=0;for(int s:subs[d]){if(s){int b=s&-s;un[s]=un[s^b]|nb[__builtin_ctz((unsigned)b)];}else un[s]=0;if(un[s]==all)++cnt;}if(cnt){hist[d][min(T,cnt)]++;found=true;}}assert(found);
 }while(next_permutation(p.begin(),p.end()));
 cout<<n;for(int d=0;d<=n;++d)for(int t=1;t<=T;++t)if(hist[d][t])cout<<" "<<d<<","<<t<<":"<<hist[d][t];cout<<endl;}
}
