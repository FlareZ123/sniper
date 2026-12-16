#include <bits/stdc++.h>
using namespace std;
constexpr int q=17, full=(1<<17)-1, exc=(1<<1)|(1<<16);
int mod(int x){x%=17;return x<0?x+17:x;}
int rot(int x,int a){return ((uint32_t(x)<<a)|(uint32_t(x)>>(17-a)))&full;}
int slope[5],shiftv[17][5],used[5],twice[5],ys[17],chosenmask;
uint64_t nodes=0,leaves=0,allleaves=0;array<int,3> zero_row;
void dfs(int unassigned){nodes++;if(!unassigned){leaves++;if(leaves<=8){cout<<"WIT mask "<<chosenmask<<" zero_row "<<zero_row[0]<<' '<<zero_row[1]<<' '<<zero_row[2]<<" f";for(int x=1;x<17;x++)cout<<' '<<ys[x];cout<<"\n";}return;}
 int best=-1,domain=0,nd=18;for(int m=unassigned;m;m&=m-1){int x=__builtin_ctz((unsigned)m),bad=0;for(int i=0;i<5;i++)bad|=rot((used[i]&~exc)|twice[i],shiftv[x][i]);int a=full^bad;int d=__builtin_popcount((unsigned)a);if(!d)return;if(d<nd){best=x;domain=a;nd=d;if(d==1)break;}}
 int x=best;for(int m=domain;m;m&=m-1){int y=__builtin_ctz((unsigned)m);ys[x]=y;int old[5],ot[5];for(int i=0;i<5;i++){old[i]=used[i];ot[i]=twice[i];int b=1<<mod(y-shiftv[x][i]);twice[i]|=used[i]&b;used[i]|=b;}dfs(unassigned^(1<<x));for(int i=0;i<5;i++){used[i]=old[i];twice[i]=ot[i];}}}
int main(int argc,char**argv){set<int> seen;int rep=0;for(int i=2;i<17;i++)for(int j=i+1;j<17;j++)for(int k=j+1;k<17;k++){int mask=3|(1<<i)|(1<<j)|(1<<k);if(seen.count(mask))continue;for(int a=1;a<17;a++)for(int b=0;b<17;b++){int v=0;for(int r=0;r<17;r++)if(mask>>r&1)v|=1<<mod(a*r+b);seen.insert(v);}int id=rep++;if(argc>1&&atoi(argv[1])!=id)continue;int z=0;for(int r=0;r<17;r++)if(mask>>r&1)slope[z++]=r;assert(z==5);for(int x=0;x<17;x++)for(int r=0;r<5;r++)shiftv[x][r]=mod(x*slope[r]);chosenmask=mask;nodes=leaves=0;for(int a=0;a<17;a++)if(!(exc>>a&1))for(int b=a+1;b<17;b++)if(!(exc>>b&1))for(int c=b+1;c<17;c++)if(!(exc>>c&1)){zero_row={a,b,c};for(int r=0;r<5;r++){used[r]=(1<<a)|(1<<b)|(1<<c);twice[r]=0;}dfs(full^1);}cout<<"REP "<<id<<" mask "<<mask<<" nodes "<<nodes<<" leaves "<<leaves<<"\n";allleaves+=leaves;}cout<<"TOTAL reps "<<rep<<" leaves "<<allleaves<<"\n";}
