#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;using I=int64_t;using R=std::array<I,4>;
const U p=1000000009,X=984460694;const U MASK=(1u<<14)-1;
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R sub(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R mul(R a,R b){I r[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)r[i+j]+=a[i]*b[j];for(int i=6;i>=4;i--){r[i-2]-=3*r[i];r[i-4]-=r[i];}return {r[0],r[1],r[2],r[3]};}
U power(U a,U n){U b=1;for(;n;n>>=1,a=a*a%p)if(n&1)b=b*a%p;return b;}
U ev(R a){I r=0;for(int i=3;i>=0;i--)r=(r*I(X)+a[i])%I(p);return (r+p)%p;}
struct Node{int n;R a;U g,v,iv;};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):10,budget=argc>2?atoi(argv[2]):26;assert(maxn==10 && budget==26);for(U d=2;d*d<=p;d++)assert(p%d);assert((power(X,4)+3*power(X,2)+1)%p==0);std::ifstream in("golden_full_lib.txt");assert(in);std::vector<Node>a;Node v;while(in>>v.n>>v.a[0]>>v.a[1]>>v.a[2]>>v.a[3]>>v.g){if(v.n>maxn)continue;v.v=ev(v.a);assert(v.v);v.iv=power(v.v,p-2);a.push_back(v);}assert(in.eof() && a.size()==8732);int counts[11]={};for(const auto &z:a){assert(z.n>=1&&z.n<=10);counts[z.n]++;}const int expected[]={0,1,2,4,9,21,54,152,471,1638,6380};for(int n=1;n<=10;n++)assert(counts[n]==expected[n]);assert(a.size()<(1<<14));const R one{1,0,0,0},zero{};std::vector<U> arr;arr.reserve(a.size()*a.size());std::vector<U> small;for(unsigned i=0;i<a.size();i++)for(unsigned j=0;j<a.size();j++){int cost=a[i].n+a[j].n;if(cost+2>budget)continue;U r=(a[i].v+p-1)%p*a[j].iv%p;U key=(r<<28)|(U(i)<<14)|j;arr.push_back(key);if(cost*2<=budget)small.push_back(key);}std::sort(arr.begin(),arr.end());std::cout<<"pairs "<<arr.size()<<" small "<<small.size()<<std::endl;
 U checks=0,modhits=0;bool found=false;
 auto report=[&](int i,int j,int k,int l,int d){std::cout<<"WITNESS order "<<a[i].n+a[j].n+a[k].n+a[l].n+(d<0?0:a[d].n)<<" module ids "<<i<<' '<<j<<' '<<k<<' '<<l<<' '<<d<<'\n';for(int z:{i,j,k,l,d})if(z>=0){std::cout<<a[z].n<<' '<<a[z].g<<" residue ";for(I x:a[z].a)std::cout<<x<<' ';std::cout<<'\n';}std::cout<<std::flush;};
 auto run=[&](int d){int c=d<0?0:a[d].n;U target=d<0?p-1:(p-a[d].v)%p;R D=d<0?one:a[d].a;for(U key:small){unsigned i=(key>>14)&MASK,j=key&MASK;int cost=a[i].n+a[j].n;if(2*cost+c>budget)continue;U t=(target+p-(key>>28))%p;auto q=std::lower_bound(arr.begin(),arr.end(),t<<28);++checks;for(;q!=arr.end()&&(*q>>28)==t;q++){unsigned k=(*q>>14)&MASK,l=*q&MASK;int cost2=a[k].n+a[l].n;if(cost+cost2+c>budget||cost2<cost)continue;++modhits;R res=add(add(mul(sub(a[i].a,one),a[l].a),mul(sub(a[k].a,one),a[j].a)),mul(D,mul(a[j].a,a[l].a)));if(res==zero){report(i,j,k,l,d);found=true;budget=cost+cost2+c-1;}}}};
 run(-1);std::cout<<"P4 checks "<<checks<<" modhits "<<modhits<<" found "<<found<<std::endl;
 checks=modhits=0;for(unsigned d=0;d<a.size();d++){run(d);}std::cout<<"bull checks "<<checks<<" modhits "<<modhits<<" found "<<found<<" budget "<<budget<<std::endl;
}
