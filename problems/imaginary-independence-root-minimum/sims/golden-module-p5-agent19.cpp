#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;using I=int64_t;using R=std::array<I,4>;
const U p=1000000009,X=984460694;const R one{1,0,0,0},zero{};
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R sub(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R mul(R a,R b){I r[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)r[i+j]+=a[i]*b[j];for(int i=6;i>=4;i--){r[i-2]-=3*r[i];r[i-4]-=r[i];}return {r[0],r[1],r[2],r[3]};}
U power(U a,U n){U b=1;for(;n;n>>=1,a=a*a%p)if(n&1)b=b*a%p;return b;}
U ev(R a){I r=0;for(int i=3;i>=0;i--)r=(r*I(X)+a[i])%I(p);return (r+p)%p;}
struct Node{int n;R a;U g,v,iv;};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):10,budget=argc>2?atoi(argv[2]):26;assert(maxn==10 && budget==26);for(U d=2;d*d<=p;d++)assert(p%d);assert((power(X,4)+3*power(X,2)+1)%p==0);std::ifstream in("golden_full_lib.txt");assert(in);std::vector<Node>a;Node v;while(in>>v.n>>v.a[0]>>v.a[1]>>v.a[2]>>v.a[3]>>v.g){if(v.n>maxn)continue;v.v=ev(v.a);assert(v.v);v.iv=power(v.v,p-2);a.push_back(v);}assert(in.eof() && a.size()==8732);int counts[11]={};for(const auto &z:a){assert(z.n>=1&&z.n<=10);counts[z.n]++;}const int expected[]={0,1,2,4,9,21,54,152,471,1638,6380};for(int n=1;n<=10;n++)assert(counts[n]==expected[n]);assert(a.size()<(1<<14));
 std::vector<std::vector<int>> buckets(1<<20);for(int i=0;i<(int)a.size();i++)buckets[a[i].v&((1<<20)-1)].push_back(i);
 int prefix[40]={};for(int i=0;i<40;i++)prefix[i]=std::upper_bound(a.begin(),a.end(),i,[](int n,const Node&a){return n<a.n;})-a.begin();
 struct Pair{int i,j,c;};std::vector<Pair> small;for(int i=0;i<(int)a.size();i++)for(int j=0;j<prefix[(budget-1)/2-a[i].n];j++){int cost=a[i].n+a[j].n;small.push_back({i,j,cost});}
 std::sort(small.begin(),small.end(),[](auto x,auto y){return x.c<y.c;});
 U checks=0,modhits=0,degenerate=0;bool found=false;auto report=[&](int i,int j,int k,int l,int d){std::cout<<"WITNESS order "<<a[i].n+a[j].n+a[k].n+a[l].n+a[d].n<<" P5 module ids "<<i<<' '<<j<<' '<<d<<' '<<l<<' '<<k<<'\n';for(int z:{i,j,d,l,k}){std::cout<<a[z].n<<' '<<a[z].g<<" residue ";for(I x:a[z].a)std::cout<<x<<' ';std::cout<<'\n';}std::cout<<std::flush;};
 for(int d=0;d<(int)a.size();d++){int c=a[d].n;U M=a[d].v,Mc=(M+p-1)%p;int maxsmall=(budget-c)/2-1;int maxr=prefix[maxsmall];std::vector<U> den(maxr),iv(maxr),prod(maxr+1,1);for(int k=0;k<maxr;k++){den[k]=(a[k].v+Mc)%p;prod[k+1]=prod[k]*(den[k]?den[k]:1)%p;}U inv=power(prod[maxr],p-2);for(int k=maxr-1;k>=0;k--){if(den[k]){iv[k]=inv*prod[k]%p;inv=inv*den[k]%p;}}
 for(auto s:small){if(2*s.c+c>budget)break;int i=s.i,j=s.j,remain=budget-c-s.c;U T=(M+p-a[j].v*((a[i].v+Mc)%p)%p)%p;
 auto test=[&](int k,int l){int c2=a[k].n+a[l].n;if(c2<s.c||c2>remain)return;++modhits;R res=sub(add(mul(a[j].a,sub(add(a[i].a,a[d].a),one)),mul(a[l].a,sub(add(a[k].a,a[d].a),one))),a[d].a);if(res==zero){report(i,j,k,l,d);found=true;budget=s.c+c2+c-1;}};
 int end=prefix[remain/2];for(int k=0;k<end;k++){// k is the smaller module of the remaining pair, try both roles.
  U z=(T*a[k].iv%p+p-Mc)%p;++checks;for(int l:buckets[z&((1<<20)-1)])if(a[l].v==z&&a[l].n>=a[k].n)test(l,k);
  U w=(a[k].v+Mc)%p;++checks;if(w){assert(k<maxr);z=T*iv[k]%p;for(int l:buckets[z&((1<<20)-1)])if(a[l].v==z&&a[l].n>=a[k].n)test(k,l);}else if(!T){++degenerate;for(int l=0;l<prefix[remain-a[k].n];l++)if(a[l].n>=a[k].n)test(k,l);}
 }
 }
 if(d%500==0)std::cerr<<"d "<<d<<" checks "<<checks<<" modhits "<<modhits<<'\n';
 }
 std::cout<<"P5 checks "<<checks<<" modhits "<<modhits<<" degenerate "<<degenerate<<" found "<<found<<" budget "<<budget<<std::endl;
}
