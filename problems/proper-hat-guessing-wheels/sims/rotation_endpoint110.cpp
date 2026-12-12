// Exact enumeration of a single endpoint for cyclically equivariant isolated P5.
// A positive Lehman partner exists precisely when each repeated column has a covering triple.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using A=array<int,10>;
struct Search{
 int n;A p,pi,f;vector<int>D;long long total=0,sat=0,cover=0;ostream* out;
 Search(int n,A p,ostream* out):n(n),p(p),out(out){for(int i=0;i<10;i++)pi[p[i]]=i;for(int i=2;i<10;i++)D.push_back(i);f.fill(-1);}
 bool legal(int b,int a){return a!=0&&a!=1&&a!=n-1&&a!=b;}
 bool equiv(){for(int b=1;b<10;b++){int b1=b,a1=f[b];for(int j=0;j<n;j++){b1=p[b1];a1=p[a1];}if(f[b1]!=a1)return false;}return true;}
 void check(){++total;if(!equiv())return;array<int,10> cnt{};array<int,8> U{};for(int b=2;b<10;b++){int a=f[b],z=p[f[pi[b]]];if(a<2||z<2||a==z||a==b||z==b)return;cnt[a]++;cnt[z]++;U[b-2]=(1<<(b-2))|(1<<(a-2))|(1<<(z-2));}for(int a=2;a<10;a++)if(cnt[a]!=2)return;++sat;
 int rep=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)for(int k=j+1;k<8;k++)if((U[i]|U[j]|U[k])==255){int r=(U[i]&U[j])|(U[i]&U[k])|(U[j]&U[k]);if(__builtin_popcount((unsigned)r)!=1)abort();rep|=r;}
 if(rep!=255)return;++cover;if(out){for(int b=1;b<10;b++)*out<<f[b];*out<<'\n';}}
 void rec(int b){if(b==10){check();return;}for(int a=0;a<10;a++)if(legal(b,a)){f[b]=a;rec(b+1);}}
};
int main(int argc,char**argv){if(argc<3)return 1;int n=atoi(argv[1]);A p{};for(int i=0;i<n;i++)p[i]=(i+1)%n;string inact=argv[2];if(int(inact.size())!=10-n)return 1;for(int i=n;i<10;i++)p[i]=inact[i-n]-'0';A q=p;sort(q.begin(),q.end());for(int i=0;i<10;i++)if(q[i]!=i)return 1;ofstream out;if(argc>3)out.open(argv[3]);Search s(n,p,argc>3?&out:nullptr);s.rec(1);cout<<n<<" "<<inact<<" total "<<s.total<<" saturated "<<s.sat<<" Lehman "<<s.cover<<"\n";}
