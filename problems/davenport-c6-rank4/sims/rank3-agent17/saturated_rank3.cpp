#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using Mask=__uint128_t;
int av[125][125],neg[125];Mask shifts[125][16][256];
int y[12]={17,17,23,23,55,55,80,80,68,68,93,93};
int add(int a,int b){int r=0,m=1;for(int j=0;j<3;j++){r+=(a%5+b%5)%5*m;m*=5;a/=5;b/=5;}return r;}
int mul(int a,int t){int r=0,m=1;for(int j=0;j<3;j++){r+=(a%5*t)%5*m;m*=5;a/=5;}return r;}
int count(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
Mask trans(Mask x,int a){Mask r=0;for(int j=0;j<16;j++){r|=shifts[a][j][(uint8_t)x];x>>=8;}return r;}
Mask forbidden;int target;array<int,9> A{};array<long long,10> visits{};long long total=0;
void dfs(int d,int lo,Mask S,int sum){visits[d]++;if(count(S)*(1<<(9-d))<94)return;if(d==9){if(sum==target){total++;cout<<"survivor ";for(int a:A)cout<<a<<' ';cout<<'\n';}return;}
if(d==8){int a=av[target][neg[sum]];if(a<lo||a==0)return;Mask D=trans(S,a);if((D&(forbidden|1))==0){A[d]=a;dfs(d+1,a,S|D,target);}return;}
for(int a=lo;a<125;a++){Mask D=trans(S,a);if(D&(forbidden|1))continue;A[d]=a;dfs(d+1,a,S|D,av[sum][a]);}}
int main(){for(int a=0;a<125;a++){neg[a]=mul(a,4);for(int b=0;b<125;b++)av[a][b]=add(a,b);}for(int a=0;a<125;a++)for(int j=0;j<16;j++)for(int x=1;x<256;x++){int bit=__builtin_ctz(x),p=j*8+bit;shifts[a][j][x]=shifts[a][j][x&(x-1)]|(p<125?Mask(1)<<av[a][p]:0);}
int sum=0;for(int a:y)sum=av[sum][a];target=neg[sum];for(int z=1;z<4095;z++){int g=0,s=0;for(int j=0;j<12;j++)if(z>>j&1){g^=j+4;s=av[s][y[j]];}if(!g)forbidden|=Mask(1)<<neg[s];}assert(count(forbidden)==24&&!(forbidden&1)&&!(forbidden&(Mask(1)<<target)));cout<<"forbidden "<<count(forbidden)<<" target "<<target<<endl;dfs(0,1,1,0);cout<<"visits ";for(auto x:visits)cout<<x<<' ';cout<<" total "<<total<<endl;}
