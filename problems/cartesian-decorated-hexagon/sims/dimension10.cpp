// Exact certificate for decorated C6 in every 2-coloring of K5^10.
// C++17, no solver dependencies. Categories: M3,M4,M5,m3,m4.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <algorithm>
using namespace std;
using U=uint32_t;
constexpr int W[5][5]={{1,0,0,0,2},{0,2,1,1,0},{0,1,3,1,0},{0,1,1,1,1},{2,0,0,1,3}};
array<int,5> rows{};
array<U,10> lines{},maj{};
array<U,25> adj{};
array<array<U,25>,25> wit{};
array<int,6> cyc{};
long long tested=0,bad10=0,bad11=0,certified=0,vertices=0;
int p(U a){return __builtin_popcount(a);}
int first(U a){return __builtin_ctz(a);}
bool match(int depth,U used){
 if(depth==6)return true;
 U a=wit[cyc[depth]][cyc[(depth+1)%6]]&~used;
 for(;a;a&=a-1)if(match(depth+1,used|(1U<<first(a))))return true;
 return false;
}
bool search(int depth,U used){
 if(depth==6){if(cyc[1]>cyc[5]||!(adj[cyc[5]]&(1U<<cyc[0])))return false;return match(0,used);}
 U a=adj[cyc[depth-1]]&~used&~((1U<<(cyc[0]+1))-1);
 for(;a;a&=a-1){cyc[depth]=first(a);if(search(depth+1,used|(1U<<cyc[depth])))return true;}
 return false;
}
bool decorated(){
 adj.fill(0);
 for(U m:maj)for(U a=m;a;a&=a-1){int x=first(a);adj[x]|=m^(1U<<x);for(U b=m^(1U<<x);b;b&=b-1){int y=first(b);wit[x][y]=m^((1U<<x)|(1U<<y));}}
 for(int x=0;x<25;++x){cyc[0]=x;if(search(1,1U<<x))return true;}return false;
}
void plane(){
 ++tested;U red=0;for(int i=0;i<5;i++)red|=U(rows[i])<<(5*i);
 int k4=0,k5=0,score=0;U mr=0,mc=0;
 for(int j=0;j<10;j++){U a=red&lines[j];if(p(a)<3)a=lines[j]^a;maj[j]=a;k4+=p(a)==4;k5+=p(a)==5;(j<5?mr:mc)|=a;}
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  U bit=1U<<(5*i+j);int a=p(maj[i])-3,b=p(maj[5+j])-3;
  if(!(maj[i]&bit))a+=3;
  if(!(maj[5+j]&bit))b+=3;
  score+=W[a][b];
 }
 U dm=mr&mc;int m=p(dm);array<U,10> charged{};
 // A pair (a,b), a<b, occupies bit 5*a+b of its own line's mask.
 for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)for(int c=0;c<5;c++)for(int d=c+1;d<5;d++){
  U rect=(1U<<(5*a+c))|(1U<<(5*a+d))|(1U<<(5*b+c))|(1U<<(5*b+d));if((rect&dm)!=rect)continue;
  charged[a]|=1U<<(5*c+d);charged[b]|=1U<<(5*c+d);charged[5+c]|=1U<<(5*a+b);charged[5+d]|=1U<<(5*a+b);
 }
 int E[3]={};for(int i=0;i<10;i++)E[p(maj[i])-3]+=p(charged[i]);
 bool f10=score-3*E[0]-2*E[1]>1;
 bool f11=125*m-70*(E[0]+E[1]+E[2])-54*k4-101*k5>845;
 bad10+=f10;bad11+=f11;
 if(f10||f11){if(!decorated()){cerr<<"Uncertified plane:";for(int r:rows)cerr<<' '<<r;cerr<<'\n';exit(1);}++certified;}
}
void rec(int i,int lower){if(i==5){plane();return;}for(int x=lower;x<32;x++){rows[i]=x;rec(i+1,x);}}
int minimum=100000;
void vertex(array<int,5>& b,int i,int left){
 if(i<4){for(int x=0;x<=left;x++){b[i]=x;vertex(b,i+1,left-x);}return;}
 b[4]=left;vertices++;int t=0;
 for(int a=0;a<5;a++){t+=W[a][a]*b[a]*(b[a]-1)/2;for(int c=a+1;c<5;c++)t+=W[a][c]*b[a]*b[c];}
 minimum=min(minimum,t-3*b[0]-b[1]-8*b[4]);
}
int main(){
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){lines[i]|=1U<<(5*i+j);lines[5+j]|=1U<<(5*i+j);}
 rec(0,0);array<int,5> b{};vertex(b,0,10);
 cout<<"planes="<<tested<<" violations10="<<bad10<<" violations11="<<bad11<<" union certified="<<certified<<"\nvertex profiles="<<vertices<<" minimum="<<minimum<<'\n';
 return tested!=376992||vertices!=1001||minimum<2;
}
