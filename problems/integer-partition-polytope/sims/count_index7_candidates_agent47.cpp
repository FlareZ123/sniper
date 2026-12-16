#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <cstdlib>
using namespace std;
constexpr int W=256,D=7;
using Bits=bitset<W>;
int N=220; int hist[W]{}; uint64_t count=0;uint64_t nodes[D+1]{};
void dfs(Bits b,int d,int n,int last,int prod){++nodes[d];if(d==D){++count;++hist[n];return;}int rem=D-d-1;for(int w=last+1;n+(rem+1)*w+rem*(rem+1)/2<=N;w++){
 Bits b2=b;for(int m=1;n+m*w+rem*w+rem*(rem+1)/2<=N&&((uint64_t)prod*(m+1)<<rem)<=N+1;m++){Bits q=b<<(m*w);if((q&b2).any())break;b2|=q;dfs(b2,d+1,n+m*w,w,prod*(m+1));}
}}
int main(int argc,char**argv){N=atoi(argv[1]);dfs(Bits(1),0,0,0,1);cout<<"N "<<N<<" count "<<count<<" nodes ";for(auto x:nodes)cout<<x<<" ";cout<<"\n";for(int i=1;i<=N;i++)if(hist[i])cout<<i<<" "<<hist[i]<<"\n";}
