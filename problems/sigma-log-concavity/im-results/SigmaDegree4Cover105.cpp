// Exact active-spoke/cross-edge patterns and conditional-cover dot lower bounds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <vector>
using namespace std;using i128=__int128_t;
int p,D,tab[216][216];
int pc(unsigned a){return __builtin_popcount(a);}
int cap[6],nx[6],b[6],S,X,jC,baseN,extN;
int choose[4][4]={{1,0,0,0},{1,1,0,0},{1,2,1,0},{1,3,3,1}};
vector<int> covers; i128 sums[25][25]; uint64_t multiplicity[25][25];
int code(int U,int offset){int c=0;for(int i=offset;i<offset+3;i++)c=6*c+((S>>i&1)?((U>>i&1)?b[i]+nx[i]:4):5);return c;}
void rec(int i,int a,int mult){
 if(i==6){int L=0;for(int U:covers)L=max(L,tab[code(U,0)][code(U,3)]);assert(L<=D/p);i128 x=D-p*L,y=(p-1)*D; i128 z=6*x*y*y-3*x*x*y+2*x*x*x;
 int n=baseN+extN,k=pc(S)+pc(X)+a;sums[n][k]+=z*mult;multiplicity[n][k]+=mult;return;}
 if(!(S>>i&1)){rec(i+1,a,mult);return;}
 for(b[i]=0;b[i]<=cap[i];b[i]++)rec(i+1,a+b[i],mult*choose[cap[i]][b[i]]);
}
int canon(int C){int best=C;array<int,3>a={0,1,2},b={0,1,2};do{do{for(int t=0;t<2;t++){int c=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(C>>(3*i+j)&1)c|=1<<(t?3*b[j]+a[i]:3*a[i]+b[j]);best=min(best,c);}}while(next_permutation(b.begin(),b.end()));}while(next_permutation(a.begin(),a.end()));return best;}
void print128(i128 z){if(z>=10)print128(z/10);putchar('0'+int(z%10));}
int main(){cin>>p>>D;for(auto &a:tab)for(int &x:a)cin>>x;assert(cin);
 for(int C=0;C<512;C++)if(C==canon(C)){
  for(auto &a:sums)fill(a,a+25,0);for(auto &a:multiplicity)fill(a,a+25,0);jC=pc(C);baseN=6+jC;
  for(int i=0;i<3;i++){cap[i]=3-pc(C>>(3*i)&7);cap[i+3]=3-pc(C&(73<<i));}
  for(X=C;;X=(X-1)&C){
   int adj[6]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(X>>(3*i+j)&1){adj[i]|=1<<(j+3);adj[j+3]|=1<<i;}
   for(int i=0;i<6;i++)nx[i]=pc(adj[i]);
   for(S=0;S<64;S++){
    covers.clear();extN=0;for(int i=0;i<6;i++)if(S>>i&1)extN+=cap[i];
    for(int U=S;;U=(U-1)&S){bool ok=true;int forbidden=0;for(int i=0;i<6;i++)if(U>>i&1){if(adj[i]&U){ok=false;break;}forbidden|=adj[i];}
     if(ok&&((U|forbidden)&S)==S)covers.push_back(U);if(!U)break;}
    assert(!covers.empty());rec(0,0,1);
   }
   if(!X)break;
  }
  printf("C %d %d\n",C,jC);for(int n=0;n<25;n++)for(int k=0;k<=n;k++)if(multiplicity[n][k]){printf("%d %d %llu ",n,k,(unsigned long long)multiplicity[n][k]);print128(sums[n][k]);putchar('\n');}fflush(stdout);
 }
}
