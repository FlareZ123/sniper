#include <array>
#include <cstdint>
#include <iostream>
#include <cstdlib>
using namespace std;
using U=__uint128_t;
int h,limit;uint64_t full;uint64_t counts[30]{};
uint64_t sum(uint64_t a,uint64_t b){uint64_t r=0;while(a){int i=__builtin_ctzll(a);a&=a-1;r|=b<<i;}return r&full;}
void dfs(int i,int j,uint64_t l,uint64_t r){
 if(j>limit)return;
 if(i==4*h-2){int e=__builtin_popcountll(sum(l,l))+__builtin_popcountll(sum(r,r))-2*__builtin_popcountll(sum(l,r));if(e>0){counts[j]++;if(h==7&&j==7){cout<<"pattern "<<e<<" L holes";for(int a=1;a<2*h;a++)if(!(l>>a&1))cout<<' '<<a;cout<<" R holes";for(int a=1;a<2*h;a++)if(!(r>>a&1))cout<<' '<<a;cout<<'\n';}}return;}
 dfs(i+1,j,l,r);if(j<limit){if(i<2*h-1)dfs(i+1,j+1,l^(1ull<<(i+1)),r);else dfs(i+1,j+1,l,r^(1ull<<(i-(2*h-1)+1)));}
}
int main(int argc,char**argv){h=atoi(argv[1]);limit=argc>2?atoi(argv[2]):h;full=(1ull<<(2*h))-1;dfs(0,0,full,full);cout<<"h "<<h<<" counts";for(int i=0;i<=limit;i++)cout<<' '<<counts[i];cout<<'\n';}
