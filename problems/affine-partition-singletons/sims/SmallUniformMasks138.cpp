// g++ -O3 -std=c++17 SmallUniformMasks138.cpp -o masks && ./masks
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17;using P=pair<int,int>;
int mod(int x){x%=p;return x<0?x+p:x;}int inv[17];P V[18];
int det(P a,P b){return mod(a.first*b.second-a.second*b.first);}
int idx(P a){return a.first?mod(a.second*inv[a.first]):17;}
vector<int> bits(unsigned m){vector<int>S;for(int i=0;i<18;i++)if(m>>i&1)S.push_back(i);return S;}
unsigned norm(unsigned m,int a,int b,int c){unsigned out=0;int x=det(V[c],V[b]),y=det(V[a],V[c]);for(int i:bits(m))out|=1u<<idx({mod(det(V[i],V[b])*y),mod(det(V[a],V[i])*x)});return out;}
unsigned canon(unsigned m){auto S=bits(m);unsigned best=~0u;for(int a:S)for(int b:S)if(a!=b)for(int c:S)if(c!=a&&c!=b)best=min(best,norm(m,a,b,c));return best;}
int f[17],slopes[6],ns;unsigned used[6];int rowbit[17][17][6];long long nodes,leaves,nonline;
void emit(){++leaves;unsigned un=1u<<17;for(int a=0;a<17;a++){unsigned v=0;for(int x=0;x<17;x++)v|=1u<<mod(f[x]-a*x);if(__builtin_popcount(v)==17)un|=1u<<a;}
 if(__builtin_popcount(un)==17)return;++nonline;assert(__builtin_popcount(un)==8);}
void rec(unsigned rows){++nodes;if(!rows){emit();return;}int best=-1,bc=18;unsigned bm=0;
 for(int x=1;x<17;x++)if(rows>>x&1){unsigned ys=0;for(int y=1;y<17;y++){bool ok=1;for(int j=0;j<ns;j++)if(used[j]&rowbit[x][y][j]){ok=0;break;}if(ok)ys|=1u<<y;}int c=__builtin_popcount(ys);if(c<bc){bc=c;best=x;bm=ys;if(c<=1)break;}}
 if(!bm)return;rows^=1u<<best;while(bm){int y=__builtin_ctz(bm);bm&=bm-1;f[best]=y;for(int j=0;j<ns;j++)used[j]|=rowbit[best][y][j];rec(rows);for(int j=0;j<ns;j++)used[j]^=rowbit[best][y][j];}}
void graphs(int k){set<unsigned>reps;for(int i=2;i<17;i++)for(int j=i+1;j<17;j++){
 unsigned m=1u|2u|(1u<<17)|(1u<<i)|(1u<<j);if(k==5)reps.insert(canon(m));else for(int h=j+1;h<17;h++)reps.insert(canon(m|(1u<<h)));}
 assert(reps.size()==(k==5?4:10));long long total=0,nn=0,nd=0;
 for(unsigned r:reps){auto S=bits(r);unsigned m=norm(r,S[0],S[1],S[2]);ns=0;for(int a=0;a<17;a++)if(m>>a&1)slopes[ns++]=a;assert(ns==k-1&&(m&1));
  for(int x=0;x<17;x++)for(int y=0;y<17;y++)for(int j=0;j<ns;j++)rowbit[x][y][j]=1u<<mod(y-slopes[j]*x);
  nodes=leaves=nonline=0;f[0]=0;for(int j=0;j<ns;j++)used[j]=1;rec((1u<<17)-2);assert(leaves-nonline==18-k);total+=leaves;nn+=nonline;nd+=nodes;cout<<"k="<<k<<" mask="<<m<<" nodes="<<nodes<<" leaves="<<leaves<<" nonlinear="<<nonline<<'\n';}
 assert(total==290);assert(nn==(k==5?238:170));cout<<"k="<<k<<" total nodes="<<nd<<" leaves="<<total<<" nonlinear="<<nn<<'\n';}
int chi(int x){x=mod(x);if(!x)return 0;for(int i=1;i<17;i++)if(i*i%17==x)return 1;return -1;}
vector<int> poly(unsigned m){vector<int>a{1};for(int r:bits(m)){vector<int>b(a.size()+1);for(int i=0;i<(int)a.size();i++){b[i]=mod(b[i]+a[i]*V[r].second);b[i+1]=mod(b[i+1]-a[i]*V[r].first);}a=b;}return a;}
int fieldrank(vector<vector<int>>a){int r=0;for(int c=0;c<(int)a[0].size();c++){int j=r;while(j<(int)a.size()&&!a[j][c])j++;if(j==(int)a.size())continue;swap(a[r],a[j]);int z=inv[a[r][c]];for(auto&x:a[r])x=mod(x*z);for(int i=r+1;i<(int)a.size();i++){z=a[i][c];for(int j=c;j<(int)a[i].size();j++)a[i][j]=mod(a[i][j]-z*a[r][j]);}if(++r==(int)a.size())break;}return r;}
void masks(int k){map<unsigned,vector<vector<int>>>a;set<unsigned>us;for(int i=0;i<18;i++)for(int j=i+1;j<18;j++)for(int sign:{-1,1}){
 unsigned u=0;for(int d=0;d<18;d++)if(sign*chi(det(V[d],V[i]))*chi(det(V[d],V[j]))==-1)u|=1u<<d;assert(__builtin_popcount(u)==8);assert(us.insert(u).second);
 for(unsigned s=u;s;s=(s-1)&u)if(__builtin_popcount(s)==k)a[s].push_back(poly(u^s));}
 map<int,int>hist;for(auto&[m,ps]:a){assert(fieldrank(ps)==(int)ps.size());hist[ps.size()]++;}assert(a.size()==7344);if(k==5){assert(hist.size()==2&&hist[2]==4896&&hist[3]==2448);}else{assert(hist.size()==2&&hist[1]==6120&&hist[2]==1224);}cout<<"k="<<k<<" masks/ranks: ";for(auto [n,v]:hist)cout<<n<<":"<<v<<" ";cout<<'\n';}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int i=0;i<17;i++)V[i]={1,i};V[17]={0,1};graphs(5);graphs(6);masks(5);masks(6);}
