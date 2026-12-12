#include <array>
#include <boost/multiprecision/cpp_int.hpp>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using boost::multiprecision::cpp_int;
struct Profile {array<int,4> a;int mult;};
vector<Profile> p[2];cpp_int T[70][5];
cpp_int count(int q,const array<int,4>&sz){cpp_int n=0;for(auto&r:p[q-4]){cpp_int v=r.mult;for(int i=0;i<4;i++){v*=T[sz[i]][r.a[i]];if(v==0)break;}n+=v;}return n;}
int main(int argc,char**argv){if(argc!=2)return 2;ifstream in(argv[1]);for(int q=0;q<2;q++){int n;in>>n;while(n--){Profile r;in>>r.a[0]>>r.a[1]>>r.a[2]>>r.a[3]>>r.mult;p[q].push_back(r);}}T[0][0]=1;for(int m=1;m<70;m++)for(int k=1;k<=4;k++)T[m][k]=k*(T[m-1][k-1]+T[m-1][k]);bool fs=false,fp=false;long long cases=0;for(int n=4;n<=62;n++){int ns=0,np=0;array<int,4> bs{},bp{};cpp_int ds=0,dp=0;for(int x=1;x<=n-3;x++)for(int y=1;y<=n-x-2;y++)for(int z=1;z<=n-x-y-1;z++){int w=n-x-y-z;array<int,4> sz{x,y,z,w};cases++;cpp_int n4=count(4,sz),n5=count(5,sz),s4=n4-2,s5=(n5-2*n4+2)/2;cpp_int d=2*s5-s4*s4,e=12*60*n5-24*24*n4*n4;if(d>0){if(!fs){cout<<"SIGMA tuple=";for(int s:sz)cout<<s<<",";cout<<" gap="<<d<<endl;}ns++;if(d>ds){ds=d;bs=sz;}}if(e>0){if(!fp){cout<<"CHROM tuple=";for(int s:sz)cout<<s<<",";cout<<" gap="<<e<<endl;}np++;if(e>dp){dp=e;bp=sz;}}}if(ns&&!fs){fs=true;cout<<"FIRST SIGMA parts="<<n<<" positive="<<ns<<" best=";for(int s:bs)cout<<s<<",";cout<<" N4="<<count(4,bs)<<" N5="<<count(5,bs)<<" gap="<<ds<<endl;}if(np&&!fp){fp=true;cout<<"FIRST CHROM parts="<<n<<" positive="<<np<<" best=";for(int s:bp)cout<<s<<",";cout<<" N4="<<count(4,bp)<<" N5="<<count(5,bp)<<" gap="<<dp<<endl;}if(fs&&fp)break;}cout<<"tested="<<cases<<endl;}
