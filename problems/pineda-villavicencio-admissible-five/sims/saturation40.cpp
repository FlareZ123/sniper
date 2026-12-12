// Exhaustive sign-pattern overapproximation for three positive Gale triples.
// C++17; no floating point, randomness, or external inputs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Vec=array<int,3>;
int sign(int x){return (x>0)-(x<0);}
int det(Vec a,Vec b,Vec c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}
int rainbow(int i,int j,int k){return 9*i+3*(j-3)+(k-6);}
int count(Mask m){return __builtin_popcount(m);}
struct Test{array<int,4> ix;Mask clears;};
int main(){
 int ix[9][9][9]={};vector<Vec> triples;vector<int> rm;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<9;k++){
  ix[i][j][k]=triples.size();triples.push_back({i,j,k});
  if(i/3!=j/3&&j/3!=k/3)rm.push_back((1<<i)|(1<<j)|(1<<k));
 }
 assert(rm.size()==27);
 vector<Test> tests;vector<Mask> lines;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<9;k++)for(int l=k+1;l<9;l++){
  int s=(1<<i)|(1<<j)|(1<<k)|(1<<l);Test t={{ix[j][k][l],ix[i][k][l],ix[i][j][l],ix[i][j][k]},0};
  for(int m=0;m<27;m++)if(!(rm[m]&s))t.clears|=1u<<m;
  tests.push_back(t);
 }
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)if(i/3!=j/3){
  Mask z=0;int s=(1<<i)|(1<<j);
  for(int m=0;m<27;m++)if((rm[m]&s)==s)z|=1u<<m;
  lines.push_back(z);
 }
 int total=0,best=27;map<pair<int,int>,int> hist;
 for(int n0=0;n0<=3;n0++)for(int n1=0;n1<=3;n1++)for(int n2=0;n2<=3;n2++){
  int neg[3]={n0,n1,n2},v[3][3];
  for(int g=0;g<3;g++)for(int j=0;j<3;j++)v[g][j]=j-neg[g]+(j>=neg[g]);
  Mask automatic=0;vector<vector<Mask>> blocks;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)if(v[0][i]*v[1][j]*v[2][k]<0)automatic|=1u<<(9*i+3*j+k);
  for(int s=0;s<8;s++)if(count(s)%2==0){
   vector<int> p[3];
   for(int g=0;g<3;g++){
    for(int j=0;j<3;j++)if((v[g][j]<0)==bool(s&(1<<g)))p[g].push_back(j);
    sort(p[g].begin(),p[g].end(),[&](int a,int b){return abs(v[g][a])<abs(v[g][b]);});
   }
   int a=p[0].size(),b=p[1].size(),c=p[2].size();if(!a||!b||!c)continue;
   vector<int> heights(a*b);vector<Mask> ideals;
   function<void(int,Mask)> rec=[&](int q,Mask m){
    if(q==a*b){ideals.push_back(m);return;}
    int i=q/b,j=q%b,M=c;if(i)M=min(M,heights[q-b]);if(j)M=min(M,heights[q-1]);
    for(int h=0;h<=M;h++){
     heights[q]=h;rec(q+1,m);
     if(h<M)m|=1u<<(9*p[0][i]+3*p[1][j]+p[2][h]);
    }
   };rec(0,0);blocks.push_back(ideals);
  }
  vector<Mask> possible{automatic};
  for(auto &block:blocks){vector<Mask> next;for(Mask m:possible)for(Mask q:block)next.push_back(m|q);possible.swap(next);}
  for(int sg=0;sg<8;sg++){
   Vec G[9];int f[9];
   for(int g=0;g<3;g++)for(int j=0;j<3;j++){
    int i=3*g+j,z=((sg>>g&1)?1:-1)*(j==1?-1:1),t=v[g][j];f[i]=z;
    G[i]=g==0?Vec{0,-z*t,z}:g==1?Vec{z,0,-z*t}:Vec{-z*t,z,0};
   }
   int base[84],ridx[84];
   for(int q=0;q<84;q++){
    auto [i,j,k]=triples[q];bool r=i/3!=j/3&&j/3!=k/3;
    base[q]=r?f[i]*f[j]*f[k]:sign(det(G[i],G[j],G[k]));
    ridx[q]=r?rainbow(i,j,k):-1;
   }
   for(Mask m:possible){
    int d[84];for(int q=0;q<84;q++)d[q]=base[q]*(ridx[q]>=0&&!(m&(1u<<ridx[q]))?-1:1);
    Mask bad=(1u<<27)-1;int vertices=3;
    for(auto &t:tests){int a=d[t.ix[0]],b=d[t.ix[1]],c=d[t.ix[2]],e=d[t.ix[3]];if(a&&a==-b&&a==c&&a==-e){bad&=~t.clears;vertices++;}}
    int h2=0,h3=0;for(Mask z:lines){int k=count(bad&z);h2+=(k==2);h3+=(k==3);}
    assert(h2>=3);assert(vertices==24-h3&&count(bad)==7+h3&&h3<=3);
    total++;best=min(best,h2);hist[{vertices,h2}]++;
   }
  }
 }
 assert(total==110016&&best==3);
 cout<<"patterns "<<total<<" minimum two-bad lines "<<best<<'\n';
 for(auto [k,v]:hist)cout<<k.first<<' '<<k.second<<": "<<v<<'\n';
}
