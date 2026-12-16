// Exhaustive normalized ternary leading sextic census using scalar templates.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using A3=array<int,3>; using A19=array<int,19>; using A12=array<int,12>;
const int P=5; int pw[20]; vector<A3> mons; vector<uint64_t> mask;
int binom[7][7];int pows[5][7];
int enc(const A12& a){int r=0;for(int x:a)r=r*5+x;return r;}
void setmask(const A12&a){int k=enc(a);mask[k>>6]|=1ull<<(k&63);}
bool allowed(const A12&a){int k=enc(a);return (mask[k>>6]>>(k&63))&1;}
vector<int> transform(const vector<int>& a,int u,int v,int w,int z){ // x=uX+vY, y=wX+zY
 int d=a.size()-1; vector<int>b(d+1);
 for(int j=0;j<=d;j++)for(int k=0;k<=d-j;k++)for(int l=0;l<=j;l++)
 b[k+l]=(b[k+l]+a[j]*binom[d-j][k]*binom[j][l]*pows[u][d-j-k]*pows[v][k]*pows[w][j-l]*pows[z][l])%5;
 return b;
}
void load_templates(){
 mask.resize((pw[12]+63)/64);int count=0;
 for(auto label:{"split","aniso","rank1","linear","constant"}){
  vector<int> c=string(label)=="split"?vector<int>{0,1,0}:string(label)=="aniso"?vector<int>{1,0,2}:string(label)=="rank1"?vector<int>{1,0,0}:vector<int>{0,0,0};
  ifstream f(string("f5_top_")+label+".txt");assert(f); vector<pair<vector<int>,vector<int>>> rows;
  vector<int>d(4),e(5);while(f>>d[0]>>d[1]>>d[2]>>d[3]>>e[0]>>e[1]>>e[2]>>e[3]>>e[4])rows.push_back({d,e});
  cerr<<label<<" templates "<<rows.size()<<endl;
  for(int u=0;u<5;u++)for(int v=0;v<5;v++)for(int w=0;w<5;w++)for(int z=0;z<5;z++)if((u*z-v*w)%5!=0){
   auto cc=transform(c,u,v,w,z);
   for(auto &[d,e]:rows){auto dd=transform(d,u,v,w,z),ee=transform(e,u,v,w,z);
    A12 a;for(int s=1;s<5;s++){for(int j=0;j<3;j++)a[j]=s*cc[j]%5;for(int j=0;j<4;j++)a[3+j]=s*dd[j]%5;for(int j=0;j<5;j++)a[7+j]=s*ee[j]%5;setmask(a);}
   }
  }
 }
 // C identically zero entails D identically zero; leave E4 unrestricted (safe superset).
 for(int k=0;k<pw[5];k++){A12 a{};int x=k;for(int j=11;j>=7;j--){a[j]=x%5;x/=5;}setmask(a);}
 for(uint64_t a:mask)count+=__builtin_popcountll(a);assert(count==94325);cerr<<"allowed leading triples "<<count<<endl;
}
struct Dir{A3 d;array<int,2> complement;array<array<int,19>,12> M;array<int,12> direct;};vector<Dir> dirs;
void init_dir(A3 d){Dir dr{};dr.d=d;int pivot=0;while(!d[pivot])pivot++;int c=0;for(int j=0;j<3;j++)if(j!=pivot)dr.complement[c++]=j;
 for(int col=0;col<19;col++){
  auto m=mons[col];int h=m[pivot],i=m[dr.complement[0]],j=m[dr.complement[1]];
  for(int k=2;k<=4;k++)for(int l=0;l<=k;l++)if(k-l<=i&&l<=j){int row=(k==2?0:k==3?3:7)+l;dr.M[row][col]=(6-k)*binom[i][k-l]*binom[j][l]*pows[d[dr.complement[0]]][i-(k-l)]*pows[d[dr.complement[1]]][j-l]%5;}
 }
 for(int r=0;r<12;r++){dr.direct[r]=-1;int n=0;for(int col=0;col<19;col++)if(dr.M[r][col]){dr.direct[r]=col;n++;}if(n!=1)dr.direct[r]=-1;}
 dirs.push_back(dr);
}
bool test(const A19& a,const Dir& d){A12 out;for(int r=0;r<12;r++){if(d.direct[r]>=0){int j=d.direct[r];out[r]=a[j]*d.M[r][j]%5;}else{int v=0;for(int j=0;j<19;j++)v+=a[j]*d.M[r][j];out[r]=v%5;}}return allowed(out);}
int main(){pw[0]=1;for(int j=1;j<=12;j++)pw[j]=5*pw[j-1];for(int i=0;i<5;i++){pows[i][0]=1;for(int j=1;j<=6;j++)pows[i][j]=pows[i][j-1]*i%5;}for(int i=0;i<=6;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=(binom[i-1][j-1]+binom[i-1][j])%5;}
 for(int i=0;i<=4;i++)for(int j=0;j<=4;j++){int k=6-i-j;if(k>=0&&k<=4)mons.push_back({i,j,k});}assert(mons.size()==19);
 cerr<<"monomials";for(auto m:mons)cerr<<" "<<m[0]<<m[1]<<m[2];cerr<<endl;
 load_templates();init_dir({1,0,0});init_dir({0,1,0});init_dir({0,0,1});for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i||j)init_dir({1,i,j});for(int i=1;i<5;i++)init_dir({0,1,i});assert(dirs.size()==31);
 vector<int> free;for(int j=0;j<19;j++)if(mons[j][0]<=1)free.push_back(j);assert(free.size()==7);
 for(auto label:{"split","aniso","rank1"}){
  vector<int> c=string(label)=="split"?vector<int>{0,1,0}:string(label)=="aniso"?vector<int>{1,0,2}:vector<int>{1,0,0};
  ifstream f(string("f5_top_")+label+".txt");ofstream g(string("f5_global_")+label+".txt");assert(f&&g);A12 top;copy(c.begin(),c.end(),top.begin());long long tested=0;array<long long,31> pass{};
  while(f>>top[3]>>top[4]>>top[5]>>top[6]>>top[7]>>top[8]>>top[9]>>top[10]>>top[11]){
   A19 a{};for(int r=0;r<12;r++){int j=dirs[0].direct[r],v=dirs[0].M[r][j];assert(j>=0&&v);a[j]=top[r]*pows[v][3]%5;}
   assert(test(a,dirs[0]));
   for(int k=0;k<pw[7];k++){
    int x=k;for(int j:free){a[j]=x%5;x/=5;}tested++;pass[0]++;int i=1;for(;i<31;i++){if(!test(a,dirs[i]))break;pass[i]++;}if(i==31){for(int v:a)g<<v<<' ';g<<'\n';}
   }
  }
  assert(tested==(string(label)=="split"?54687500:string(label)=="aniso"?70312500:41015625));assert(pass.back()==(string(label)=="rank1"?125:0));
  cerr<<label<<" tested "<<tested<<" passes";for(long long n:pass)cerr<<" "<<n;cerr<<endl;
 }
}
