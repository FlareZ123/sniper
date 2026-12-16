// Exact punctured rank-one Segre fibers, over F5.
// Input: stdout of rank3_plane_census20.cpp; output per-type and aggregate counts.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using V3=array<int,3>; using V4=array<int,4>; using M=array<int,12>; using C=array<int,9>;
const M X={0,1,0,0,0,0,1,0,0,0,0,1},Y={4,0,0,0,0,4,0,0,0,0,4,0};
int mod(int a){a%=5;return a<0?a+5:a;}
int inv(int a){assert(a>0&&a<5);static const int v[]={0,1,3,2,4};return v[a];}
template<size_t N> vector<array<int,N>> projective(){vector<array<int,N>> p;int lim=1;for(size_t i=0;i<N;i++)lim*=5;for(int z=1;z<lim;z++){array<int,N> a{};int t=z;for(int& x:a){x=t%5;t/=5;}auto it=find_if(a.begin(),a.end(),[](int x){return x!=0;});if(*it==1)p.push_back(a);}return p;}
int det(C a){return mod(a[0]*(a[4]*a[8]-a[5]*a[7])-a[1]*(a[3]*a[8]-a[5]*a[6])+a[2]*(a[3]*a[7]-a[4]*a[6]));}
int detv(V3 a,V3 b,V3 c){return det({a[0],a[1],a[2],b[0],b[1],b[2],c[0],c[1],c[2]});}
C project(M a,V4 b,int pivot){C c{};int k=0;for(int i=0;i<3;i++)for(int j=0;j<4;j++)if(j!=pivot)c[k++]=mod(a[i*4+j]-a[i*4+pivot]*b[j]);return c;}
array<int,3> reduce(array<C,3>& d){array<int,3> piv{};int r=0;for(int c=0;c<9;c++){int i=r;while(i<3&&!d[i][c])i++;if(i==3)continue;swap(d[r],d[i]);int a=inv(d[r][c]);for(int& x:d[r])x=mod(x*a);for(int j=0;j<3;j++)if(j!=r){int b=d[j][c];for(int k=0;k<9;k++)d[j][k]=mod(d[j][k]-b*d[r][k]);}piv[r++]=c;if(r==3)break;}assert(r==3);return piv;}
int key(C c,const array<C,3>& d,const array<int,3>& p){for(int i=0;i<3;i++){int a=c[p[i]];for(int j=0;j<9;j++)c[j]=mod(c[j]-a*d[i][j]);}int a=0,z=0;for(int x:c)if(x){a=inv(x);break;}assert(a);for(int j=0;j<9;j++)if(find(p.begin(),p.end(),j)==p.end())z=5*z+mod(a*c[j]);return z;}
int main(){auto P2=projective<3>();auto P3=projective<4>();assert(P2.size()==31&&P3.size()==156);string line;bool start=false;int types=0;long long total[5]={};map<int,long long> rankhist,forbidhist;map<array<int,2>,int> typerange;map<int,long long> fourbyprofile;long long allr=0;int minF=961,maxF=0,maxM=0;set<int> types4; map<int,long long> tminhist,tmaxhist,thist; int globalmin=99999,globalmax=0; auto P5=projective<6>(); assert(P5.size()==3906);
while(getline(cin,line)){if(!start){if(line.find("representatives (base-five")!=string::npos)start=true;continue;}int code,n,pure,quad,common;istringstream ss(line);if(!(ss>>code>>n>>pure>>quad>>common))continue;types++;M Z{};int v=code;for(int j=2;j<12;j++){Z[j]=v%5;v/=5;}assert(!v);array<long long,5> per{};int lo=961,hi=0;long long sumr=0; int tminsum=0,tmaxsum=0;
for(auto b:P3){int pivot=0;while(!b[pivot])pivot++;array<C,3> d={project(X,b,pivot),project(Y,b,pivot),project(Z,b,pivot)};auto p=reduce(d);int rb=0;for(auto u:P2){C c{};for(int j=0;j<9;j++)for(int i=0;i<3;i++)c[j]+=u[i]*d[i][j];for(int& x:c)x=mod(x);if(det(c)==0)rb++;}assert(rb<=16);rankhist[rb]++;sumr+=rb;
vector<vector<pair<int,int>>> fibers(15625);for(int i=0;i<31;i++)for(int j=0;j<31;j++){C c{};for(int a=0;a<3;a++)for(int k=0;k<3;k++)c[3*a+k]=mod(P2[i][a]*P2[j][k]);fibers[key(c,d,p)].push_back({i,j});}
array<int,5> h{};for(auto &f:fibers)if(!f.empty()){int k=f.size();assert(k<=4);h[k]++;maxM=max(maxM,k);for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){assert(f[i].first!=f[j].first&&f[i].second!=f[j].second);for(int l=j+1;l<k;l++){assert(detv(P2[f[i].first],P2[f[j].first],P2[f[l].first]));if(!common)assert(detv(P2[f[i].second],P2[f[j].second],P2[f[l].second]));}}}
int count=0,pairs=0,F=0;for(int k=1;k<=4;k++){count+=k*h[k];pairs+=k*(k-1)/2*h[k];F+=h[k];per[k]+=h[k];total[k]+=h[k];}assert(count==961&&pairs==15*rb&&F==961-15*rb+h[3]+3*h[4]);
// Rank-one dual normals of D, represented on free quotient coordinates.
vector<array<int,6>> norms;
for(auto l:P2)for(auto e:P2){bool ok=true;for(auto a:d){int z=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)z+=l[i]*a[3*i+j]*e[j];if(mod(z)){ok=false;break;}}if(ok){array<int,6> n{};int k=0;for(int i=0;i<9;i++)if(find(p.begin(),p.end(),i)==p.end())n[k++]=mod(l[i/3]*e[i%3]);norms.push_back(n);}}
assert((int)norms.size()==rb);int tmin=31,tmax=-1;for(auto a:P5){int k=0;for(int x:a)k=5*k+x;if(!fibers[k].empty())continue;int t=0;for(auto n:norms){int z=0;for(int i=0;i<6;i++)z+=n[i]*a[i];if(!mod(z))t++;}assert(t<=6);thist[t]++;tmin=min(tmin,t);tmax=max(tmax,t);}assert(tmax>=0);tminsum+=tmin;tmaxsum+=tmax;tminhist[tmin]++;tmaxhist[tmax]++;
lo=min(lo,F);hi=max(hi,F);minF=min(minF,F);maxF=max(maxF,F);forbidhist[F]++;}
assert(sumr==961);globalmin=min(globalmin,tminsum);globalmax=max(globalmax,tmaxsum); allr+=sumr;typerange[{lo,hi}]++;fourbyprofile[common]+=per[4];if(per[4])types4.insert(code);cout<<"type "<<code<<" "<<pure<<"/"<<quad<<"/"<<common<<" min/max "<<lo<<" "<<hi<<" fibers "<<per[1]<<" "<<per[2]<<" "<<per[3]<<" "<<per[4]<<" t-range-sums "<<tminsum<<" "<<tmaxsum<<"\n";}
assert(types==216&&allr==216LL*961);cout<<"types="<<types<<" maxmult="<<maxM<<" forbidden range="<<minF<<".."<<maxF<<" types_with_four="<<types4.size()<<"\n";cout<<"total fibers";for(int i=1;i<=4;i++)cout<<" "<<total[i];cout<<"\nrank2 center counts";for(auto [k,v]:rankhist)cout<<" "<<k<<":"<<v;cout<<"\nforbidden counts";for(auto [k,v]:forbidhist)cout<<" "<<k<<":"<<v;cout<<"\nfour-fiber counts by common-kernel profile";for(auto [k,v]:fourbyprofile)cout<<" "<<k<<":"<<v;cout<<"\n";cout<<"hole t-min/max sums extreme "<<globalmin<<" "<<globalmax<<"\nmin hist";for(auto [k,v]:tminhist)cout<<" "<<k<<":"<<v;cout<<"\nmax hist";for(auto [k,v]:tmaxhist)cout<<" "<<k<<":"<<v;cout<<"\nhole t hist";for(auto [k,v]:thist)cout<<" "<<k<<":"<<v;cout<<"\n";
}
