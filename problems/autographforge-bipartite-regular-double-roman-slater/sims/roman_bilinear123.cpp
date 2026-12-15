// Standalone exact Roman (not double Roman) support check on B(d,q).
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using U=uint64_t;
int N,best,q,d; U full,adj[63]; uint64_t tested;
int mul(int a,int b){
    if(q!=4)return a*b%q;
    int z=0;for(int j=0;j<2;j++)if((b>>j)&1)z^=a<<j;
    if(z&4)z^=7;return z;
}
int add(int a,int b){return q==4?a^b:(a+b)%q;}
std::vector<std::vector<int>> points(){
    int total=1;for(int i=0;i<d;i++)total*=q;
    std::vector<std::vector<int>> P;
    for(int x=1;x<total;x++){
        int y=x;std::vector<int> a(d);for(int i=0;i<d;i++){a[i]=y%q;y/=q;}
        int j=0;while(!a[j])j++;if(a[j]==1)P.push_back(a);
    }
    return P;
}
int pairing(const std::vector<int>&a,const std::vector<int>&b){int z=0;for(int i=0;i<d;i++)z=add(z,mul(a[i],b[i]));return z;}
int romanExpected(){if(d==1)return 2;if(q!=2)return 4*d-4;if(d==2)return 4;if(d==3)return 7;return 4*d-6;}
void romanVisit(int start,int count,U S,U covered){
    ++tested;int w=2*count+__builtin_popcountll(full&~S&~covered);best=std::min(best,w);
    if(2*(count+1)>=best)return;
    for(int v=start;v<N;v++)romanVisit(v+1,count+1,S|(U(1)<<v),covered|adj[v]);
}
int main(){
    for(auto [di,qi]:std::vector<std::pair<int,int>>{{1,2},{2,2},{2,3},{2,4},{2,5},{3,2},{3,3},{3,4},{3,5},{4,2},{5,2}}){
        d=di;q=qi;auto P=points();int M=P.size();N=2*M;assert(N<=63);full=(U(1)<<N)-1;
        for(int i=0;i<N;i++)adj[i]=0;
        for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(pairing(P[i],P[j])){adj[i]|=U(1)<<(M+j);adj[M+j]|=U(1)<<i;}
        best=N;tested=0;romanVisit(0,0,0,0);assert(best==romanExpected());
        std::printf("ROMAN PASS d=%d q=%d n=%d weight=%d supports=%llu\n",d,q,N,best,(unsigned long long)tested);
    }
}
