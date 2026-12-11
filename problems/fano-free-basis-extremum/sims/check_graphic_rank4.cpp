#include <array>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;
using I=long long;
using W=array<int,10>;
const int E[10][2]={{0,1},{0,2},{0,3},{0,4},{1,2},{1,3},{1,4},{2,3},{2,4},{3,4}};
I det3(I a,I b,I c,I d,I e,I f,I g,I h,I i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
I trees(const W&w,int a){I L[4][4]={};for(int i=0;i<10;i++){int x=E[i][0],y=E[i][1],v=a+w[i];if(x<4)L[x][x]+=v;if(y<4)L[y][y]+=v;if(x<4&&y<4)L[x][y]=L[y][x]=-v;}return L[0][0]*det3(L[1][1],L[1][2],L[1][3],L[2][1],L[2][2],L[2][3],L[3][1],L[3][2],L[3][3])-L[0][1]*det3(L[1][0],L[1][2],L[1][3],L[2][0],L[2][2],L[2][3],L[3][0],L[3][2],L[3][3])+L[0][2]*det3(L[1][0],L[1][1],L[1][3],L[2][0],L[2][1],L[2][3],L[3][0],L[3][1],L[3][3])-L[0][3]*det3(L[1][0],L[1][1],L[1][2],L[2][0],L[2][1],L[2][2],L[3][0],L[3][1],L[3][2]);}
const I C[10][5]={{125,0,0,0,0},{125,50,0,0,0},{125,100,20,0,0},{125,150,55,6,0},{125,200,105,20,1},{125,250,175,50,5},{125,300,255,92,12},{125,350,355,154,24},{125,400,470,240,45},{125,450,600,350,75}};
I poly(int b,I a){I z=0;for(auto c:C[b])z=z*a+c;return z;}
I leaf_count=0,eligible=0;int b;W u;
void leaf(int sq){++leaf_count;int d[5]={};for(int i=0;i<10;i++){d[E[i][0]]+=u[i];d[E[i][1]]+=u[i];}int t=2*sq-b*b;for(int z:d)t+=z*z;if(t>36)return;assert(t>=0);++eligible;
 int a0=max(b<4?1:0,-*min_element(u.begin(),u.end()));
 I D0=poly(b,a0)-trees(u,a0),D1=poly(b,a0+1)-trees(u,a0+1),D2=poly(b,a0+2)-trees(u,a0+2);
 I twiceq=D2-2*D1+D0;assert(twiceq%2==0);I q=twiceq/2,l=D1-D0-q;
 assert(poly(b,a0+3)-trees(u,a0+3)==9*q+3*l+D0);
 assert(q>=0&&l>=0&&D0>=0);
}
void rec(int i,int rem,int sq,int cap){if(i==9){if(sq+rem*rem<=cap){u[i]=rem;leaf(sq+rem*rem);}return;}int left=9-i;for(int x=-6;x<=6;x++){int ns=sq+x*x;if(ns>cap)continue;int nr=rem-x;if(nr*nr>left*(cap-ns))continue;u[i]=x;rec(i+1,nr,ns,cap);}}
int main(){
 const I counts[10]={589633,457690,532225,370210,394300,400092,394300,370210,532225,457690};
 const I pass[10]={81793,76850,80890,76070,81255,77232,81255,76070,80890,76850};
 for(b=0;b<10;b++){
 bool witness=false;for(int m=0;m<1024;m++)if(__builtin_popcount((unsigned)m)==b){W w;for(int i=0;i<10;i++)w[i]=(m>>i)&1;bool eq=true;for(int a=0;a<5;a++)if(trees(w,a)!=poly(b,a)){eq=false;break;}if(eq){witness=true;break;}}assert(witness);
 leaf_count=eligible=0;rec(0,b,0,18+b*b/10);assert(leaf_count==counts[b]&&eligible==pass[b]);cout<<b<<" enumerated="<<leaf_count<<" Tpass="<<eligible<<" all coefficient comparisons passed\n"<<flush;
 }}
