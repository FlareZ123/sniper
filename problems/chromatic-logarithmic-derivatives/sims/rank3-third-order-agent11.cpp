// Exact finite certificate for rank-three third lower-comparison threshold.
// g++ -O3 -std=c++17 rank3-third-order-agent11.cpp -lgmpxx -lgmp -o r3
// ./r3 4 54 -1
// ./r3 4 54 -1 triangles
// Kernel IDs and edge order:
// 2: 01,01,01,01; 4: 01,02,02,12,12;
// 6: 02,03,03,12,12,13; 7: 01,02,03,12,13,23.
// terms: (subset mask, exponent shift, integer coefficient)
// perms: all induced edge automorphisms; par: pairs of parallel edges
// circuits: masks of connected 2-regular subgraphs

#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <cstdint>
using namespace std;
struct K {int id,e;vector<array<int,3>> terms;vector<vector<int>> perms;vector<array<int,2>> par;vector<int> circuits;};
const vector<K> ks={
{2,4,{{0,0,1},{3,-1,-1},{5,-1,-1},{6,-1,-1},{7,-2,1},{7,-1,1},{9,-1,-1},{10,-1,-1},{11,-2,1},{11,-1,1},{12,-1,-1},{13,-2,1},{13,-1,1},{14,-2,1},{14,-1,1},{15,-3,-1},{15,-2,-1},{15,-1,-1}},{{0,1,2,3},{0,1,3,2},{0,2,1,3},{0,2,3,1},{0,3,1,2},{0,3,2,1},{1,0,2,3},{1,0,3,2},{1,2,0,3},{1,2,3,0},{1,3,0,2},{1,3,2,0},{2,0,1,3},{2,0,3,1},{2,1,0,3},{2,1,3,0},{2,3,0,1},{2,3,1,0},{3,0,1,2},{3,0,2,1},{3,1,0,2},{3,1,2,0},{3,2,0,1},{3,2,1,0}},{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}},{3,5,6,9,10,12}},
{4,5,{{0,0,1},{6,-1,-1},{11,-1,-1},{13,-1,-1},{15,-2,1},{15,-1,1},{19,-1,-1},{21,-1,-1},{23,-2,1},{23,-1,1},{24,-1,-1},{27,-2,1},{27,-1,1},{29,-2,1},{29,-1,1},{30,-2,1},{31,-3,-1},{31,-2,-2},{31,-1,-1}},{{0,1,2,3,4},{0,1,2,4,3},{0,2,1,3,4},{0,2,1,4,3},{0,3,4,1,2},{0,3,4,2,1},{0,4,3,1,2},{0,4,3,2,1}},{{1,2},{3,4}},{6,11,13,19,21,24}},
{6,6,{{0,0,1},{6,-1,-1},{24,-1,-1},{30,-2,1},{43,-1,-1},{45,-1,-1},{47,-2,1},{47,-1,1},{51,-1,-1},{53,-1,-1},{55,-2,1},{55,-1,1},{59,-2,1},{59,-1,1},{61,-2,1},{61,-1,1},{63,-3,-1},{63,-2,-2},{63,-1,-1}},{{0,1,2,3,4,5},{0,1,2,4,3,5},{0,2,1,3,4,5},{0,2,1,4,3,5},{0,3,4,1,2,5},{0,3,4,2,1,5},{0,4,3,1,2,5},{0,4,3,2,1,5},{5,1,2,3,4,0},{5,1,2,4,3,0},{5,2,1,3,4,0},{5,2,1,4,3,0},{5,3,4,1,2,0},{5,3,4,2,1,0},{5,4,3,1,2,0},{5,4,3,2,1,0}},{{1,2},{3,4}},{6,24,43,45,51,53}},
{7,6,{{0,0,1},{11,-1,-1},{21,-1,-1},{30,-1,-1},{31,-2,1},{31,-1,1},{38,-1,-1},{45,-1,-1},{47,-2,1},{47,-1,1},{51,-1,-1},{55,-2,1},{55,-1,1},{56,-1,-1},{59,-2,1},{59,-1,1},{61,-2,1},{61,-1,1},{62,-2,1},{62,-1,1},{63,-3,-1},{63,-2,-3},{63,-1,-2}},{{0,1,2,3,4,5},{0,2,1,4,3,5},{0,3,4,1,2,5},{0,4,3,2,1,5},{1,0,2,3,5,4},{1,2,0,5,3,4},{1,3,5,0,2,4},{1,5,3,2,0,4},{2,0,1,4,5,3},{2,1,0,5,4,3},{2,4,5,0,1,3},{2,5,4,1,0,3},{3,0,4,1,5,2},{3,1,5,0,4,2},{3,4,0,5,1,2},{3,5,1,4,0,2},{4,0,3,2,5,1},{4,2,5,0,3,1},{4,3,0,5,2,1},{4,5,2,3,0,1},{5,1,3,2,4,0},{5,2,4,1,3,0},{5,3,1,4,2,0},{5,4,2,3,1,0}},{},{11,21,30,38,45,51,56}}
};

#include <gmpxx.h>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <string>
#include <numeric>
using I=__int128;
using Z=mpz_class;
const uint64_t SCALE=uint64_t(1)<<62;
int ls[6],hi=54,lo=4,only=-1,degree;
bool triangles=false;
long long trinum=0,trifail=0;
long long num=0,neg=0,cert=0,exact=0,splits=0,uncert=0;
long long partial=0;
vector<vector<uint64_t>> weights;
vector<vector<Z>> basis;
vector<Z> fac;
void init(int d){
 degree=d;fac.resize(d+1);fac[0]=1;
 for(int i=1;i<=d;i++)fac[i]=fac[i-1]*i;
 basis.assign(d+1,vector<Z>(d+1));weights.assign(d+1,vector<uint64_t>(d+1));
 for(int i=0;i<=d;i++){
  basis[i][0]=fac[d];weights[i][0]=SCALE;
  for(int j=1;j<=i;j++){
   basis[i][j]=basis[i][j-1]*(i-j+1)/(d-j+1);
   Z tmp=(basis[i][j]<<62)/fac[d];
   weights[i][j]=tmp.get_ui();
  }
 }
}
bool exact_cert(vector<Z> v,int dep=0){
 bool good=true,pos=false;
 for(auto const& x:v){if(x<0)good=false;if(x>0)pos=true;}
 if(good&&pos)return true;
 if(dep>=16||v.front()<0||v.back()<0)return false;
 int d=v.size()-1;
 vector<Z> l(d+1),r(d+1);
 l[0]=v[0]<<d;r[d]=v[d]<<d;
 for(int j=1;j<=d;j++){
   for(int i=0;i<=d-j;i++)v[i]+=v[i+1];
   l[j]=v[0]<<(d-j);r[d-j]=v[d-j]<<(d-j);
 }
 if(l[d]<=0)return false;
 splits++;
 return exact_cert(move(l),dep+1)&&exact_cert(move(r),dep+1);
}
bool cert_poly(vector<long>const&P){
 // Exact integer lower estimate of each scaled Bernstein coefficient.
 bool all=true,pos=false;
 for(int i=0;i<=degree;i++){
  I low=0;
  auto const*w=weights[i].data();
  for(int j=1;j<=i;j++)low+=(I)P[j]*(I)w[j] + (P[j]<0?P[j]:0);
  low+=(I)P[0]*SCALE+(P[0]<0?P[0]:0);
  if(low<0){all=false;break;}if(low>0)pos=true;
 }
 if(all&&pos)return true;
 exact++;
 vector<Z> v(degree+1);
 for(int i=0;i<=degree;i++){
  for(int j=0;j<=i;j++){
    long c=P[j];
    if(c>0)mpz_addmul_ui(v[i].get_mpz_t(),basis[i][j].get_mpz_t(),c);
    else if(c<0)mpz_submul_ui(v[i].get_mpz_t(),basis[i][j].get_mpz_t(),-c);
  }
 }
 return exact_cert(move(v));
}
void check(K const& k,int M){
 for(auto p:k.par)if(ls[p[0]]==1&&ls[p[1]]==1)return;
 for(auto const& p:k.perms){
  for(int j=0;j<k.e;j++){
   if(ls[j]<ls[p[j]])break;
   if(ls[j]>ls[p[j]])return;
  }
 }
 num++;
 int sum[64]={};
 for(int s=1;s<(1<<k.e);s++)sum[s]=sum[s&(s-1)]+ls[__builtin_ctz(s)];
 long h[60]={};
 int n=M-4;
 for(auto t:k.terms){
   int i=sum[t[0]]+t[1],c=t[2];
   assert(i>=0&&i<=M-1);
   h[i]+=c;
 }
 for(int j=0;j<3;j++){
   for(int i=1;i<=M-1-j;i++)h[i]+=h[i-1];
   assert(h[M-1-j]==0);
 }
 long S=0;
 for(int i=0;i<=n;i++)S+=labs(h[i]);
 // l1 bounds for every convolution and signed sum, including factors.
 I bound=(I)S*S*S*((I)n*(n+1)*(n+2)+3*(I)n*n*(n+1)+2*(I)n*n*n);
 assert(bound<((I)1<<63));
 long E1[60]={},E2[60]={},E3[60]={};
 for(int i=0;i<=n;i++){E1[i]=i*h[i];E2[i]=(i+1)*E1[i];E3[i]=(i+2)*E2[i];}
 long H2[120]={},D2[120]={};
 for(int i=0;i<=n;i++){
  H2[2*i]+=h[i]*h[i];D2[2*i]+=E1[i]*E1[i];
  for(int j=i+1;j<=n;j++){H2[i+j]+=2*h[i]*h[j];D2[i+j]+=2*E1[i]*E1[j];}
 }
 vector<long>P(degree+1);
 for(int i=0;i<=2*n;i++){
  long a=H2[i],b=3*(i*a/2),c=2*D2[i];
  // D(H^2)=2H DH, hence i*a even.
  assert(i*a%2==0);
  for(int j=0;j<=n;j++)P[i+j]+=a*E3[j]-b*E2[j]+c*E1[j];
 }
 
 int r=0;
 for(int mask:k.circuits)if(sum[mask]==3)r++;
 r=min(r,2);
 if(triangles&&!r)return;
 if(!triangles)r=0;
 if(r){
   trinum++;
   assert(8*bound+28*(I)S*S*S<((I)1<<63));
   vector<long>Q(degree+1);
   for(int i=0;i<=3*n;i++){
     Q[i]+=P[i];Q[i+1]+=3*P[i];Q[i+2]+=3*P[i];Q[i+3]+=P[i];
   }
   for(int i=0;i<=2*n;i++)for(int j=0;j<=n;j++){
     long c=r*H2[i]*h[j];
     Q[i+j+1]-=6*c;Q[i+j+2]-=6*c;Q[i+j+3]-=2*c;
   }
   P.swap(Q);
 }
 long endpoint=accumulate(P.begin(),P.end(),0L);

 if(endpoint<=0){
  Z t=0,den=1;
  for(int i=degree;i>=0;i--){
    t=t*100000+P[i]*den;
    den*=100001;
  }
  if(t<0){
   neg++;
   cout<<"WITNESS "<<M<<" "<<k.id;
   for(int j=0;j<k.e;j++)cout<<" "<<ls[j];
   cout<<" at z=100000/100001\n";
   return;
  }
 }
 if(!cert_poly(P)){
   uncert++;
   cout<<"UNCERTIFIED "<<M<<" "<<k.id;
   for(int j=0;j<k.e;j++)cout<<" "<<ls[j];
   cout<<"\n";
 } else cert++;
}
void gen(K const&k,int M,int r,int j){
 if(j==k.e-1){ls[j]=r;check(k,M);return;}
 for(int x=1;x<=r-(k.e-j-1);x++){ls[j]=x;gen(k,M,r-x,j+1);}
}
int main(int argc,char**argv){
 if(argc>1)lo=atoi(argv[1]);if(argc>2)hi=atoi(argv[2]);if(argc>3)only=atoi(argv[3]);
 if(argc>4)triangles=string(argv[4])=="triangles";
 assert(lo>=4&&hi<=54);
 for(int M=lo;M<=hi;M++){
   init(3*(M-4)+(triangles?3:0));
   for(auto const& k:ks)if(M>=k.e&&(only<0||only==k.id))gen(k,M,M,0);
   cout<<"M "<<M<<" cumulative "<<num<<" certified "<<cert<<" witness "<<neg<<" fallback "<<exact<<" splits "<<splits<<" uncertified "<<uncert<<" triangles "<<trinum<<endl;
 }
 return uncert?1:0;
}
