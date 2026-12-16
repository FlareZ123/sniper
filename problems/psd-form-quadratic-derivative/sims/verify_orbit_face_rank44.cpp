#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr uint32_t P=1009;
uint32_t ipow(uint32_t a,uint32_t b){uint32_t r=1;while(b){if(b&1)r=r*a%P;a=a*a%P;b>>=1;}return r;}
vector<vector<int>> pts7={{-144,-187,-54,-54,72,72,72,79},{-1016,-571,-571,-571,390,425,425,473},{-66328,-1099702,-176626,-176626,-145847,-61931,830366,830366},{-73456,-89524,-12370,-12370,-12370,37939,43742,44953},{-1588952,-683574,-565330,-565330,-565330,762983,762983,853598},{-344,-1316,-293,-244,-244,637,637,823},{-69992,-889354,-297770,-290847,-290847,589606,589606,589606},{0,-1,-1,0,0,0,1,1}};
vector<vector<int>> pts8={{-139142,-210293,-36899,-36899,-36899,78697,78697,80277,83319},{-244646,-286490,-75035,-75035,-75035,126426,127022,127022,131125},{-207496,-1310113,-228367,-228367,-225843,-225843,739511,739511,739511},{-23416,-69667,-6759,-6759,-6427,-5497,31703,31703,31703},{-2,-1,-1,-1,-1,1,1,1,1},{0,-1,-1,0,0,0,0,1,1},{-60550,-43447,-43447,-43447,25343,25807,25807,25807,27577},{-158,-3861,-3861,-709,-631,-631,3231,3231,3231}};
vector<array<uint8_t,8>> mons;
void gen(int i,int n,int d,array<uint8_t,8> a){if(i==n-1){a[i]=d;mons.push_back(a);return;}for(int k=0;k<=d;k++){a[i]=k;gen(i+1,n,d-k,a);}}
int main(){for(int n:{7,8}){mons.clear();gen(0,n,6,{});int D=mons.size(),target=n==7?840:1596,rank=0,total=0;vector<vector<uint32_t>> rows(D);auto points=n==7?pts7:pts8;
 uint32_t state=44;auto next=[&](){state=1664525u*state+1013904223u;return state;};
 for(;total<10000&&rank<target;total++){
  auto a=points[(next()>>16)%points.size()];for(int i=n;i>=2;i--){int j=1+(next()>>16)%i;swap(a[i],a[j]);}
  uint32_t powers[8][7];for(int i=0;i<n;i++){uint32_t x=(a[i]%int(P)+P)%P;powers[i][0]=1;for(int k=1;k<=6;k++)powers[i][k]=powers[i][k-1]*x%P;}
  vector<uint32_t> v(D);for(int j=0;j<D;j++){uint32_t x=1;for(int i=0;i<n;i++)if(mons[j][i])x=x*powers[i][mons[j][i]]%P;v[j]=x;}
  for(int j=0;j<D;j++)if(v[j]){if(rows[j].empty()){uint32_t iv=ipow(v[j],P-2);for(int l=j;l<D;l++)v[l]=v[l]*iv%P;rows[j]=move(v);rank++;break;}uint32_t f=P-v[j];const uint32_t* u=rows[j].data();for(int l=j;l<D;l++)v[l]=(v[l]+f*u[l])%P;}
 }
 assert(rank==target);cout<<"n="<<n<<" rank="<<rank<<" rows="<<total<<" PASS\n";
}}
