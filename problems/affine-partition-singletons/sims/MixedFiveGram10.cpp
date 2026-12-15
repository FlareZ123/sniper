// Mixed five-time list recovery: four size-4 lists and one size-5 list, target 25.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;
int mod(int x){x%=17;return x<0?x+17:x;}
int pc(U x){return __builtin_popcountll(x);}
using Set=array<int,4>;
int mask(const Set &a){int r=0;for(int x:a)r|=1<<x;return r;}
vector<Set> reps(bool affine){vector<Set>r;for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){
 Set S={a,b,c,d};int m=mask(S),mm=m;for(int u=1;u<=(affine?16:1);u++)for(int v=0;v<17;v++){Set T;for(int i=0;i<4;i++)T[i]=mod(u*S[i]+v);mm=min(mm,mask(T));}if(mm==m)r.push_back(S);
 }return r;}
int top4(const array<U,17>&f,U m=~0ull){int a=0,b=0,c=0,d=0;for(U x:f){int z=pc(x&m);if(z>a){d=c;c=b;b=a;a=z;}else if(z>b){d=c;c=b;b=z;}else if(z>c){d=c;c=z;}else if(z>d)d=z;}return a+b+c+d;}
int top5(const array<U,17>&f,U m=~0ull){int a[5]={};for(U x:f){int z=pc(x&m);for(int i=0;i<5;i++)if(z>a[i])swap(z,a[i]);}return a[0]+a[1]+a[2]+a[3]+a[4];}
struct R{int max=0;long long tests=0;};
R solve(array<U,17>f,array<U,17>g,int target){if(top4(f)<target||top5(g)<target)return{};sort(f.begin(),f.end(),[](U a,U b){return pc(a)>pc(b);});int c[17];for(int i=0;i<17;i++)c[i]=pc(f[i]);R r;
 for(int i=0;i<14;i++){if(c[i]+c[i+1]+c[i+2]+c[i+3]<target)break;for(int j=i+1;j<15;j++){if(c[i]+c[j]+c[j+1]+c[j+2]<target)break;for(int k=j+1;k<16;k++){if(c[i]+c[j]+c[k]+c[k+1]<target)break;for(int l=k+1;l<17;l++){if(c[i]+c[j]+c[k]+c[l]<target)break;U m=f[i]|f[j]|f[k]|f[l];r.tests++;r.max=max(r.max,top5(g,m));}}}}
 return r;}
int main(int argc,char**argv){int target=25;auto A=reps(true),B=reps(false);assert(A.size()==11&&B.size()==140);int times[][2]={{4,3},{3,4},{2,6},{6,4},{3,8},{4,6},{2,3},{3,2},{4,2},{5,2},{2,5}};
 long long allgood=0; vector<array<int,6>> records;
 for(auto &ts:times){long long num=0,tests=0,good=0;int best=0;
 #pragma omp parallel for reduction(+:num,tests,good) reduction(max:best) schedule(dynamic,32)
 for(int z=0;z<(int)A.size()*140*140;z++){int i=z/(140*140),j=z/140%140,k=z%140;array<U,17>f{},g{};for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++){U bit=1ull<<(16*a+4*b+c);auto ev=[&](int t){return mod((1-t)*A[i][a]+t*B[j][b]+t*(t-1)*B[k][c]);};f[ev(ts[0])]|=bit;g[ev(ts[1])]|=bit;}auto r=solve(f,g,target);num++;tests+=r.tests;good+=r.max>=target;best=max(best,r.max); if(r.max>=target){
 #pragma omp critical
 {records.push_back({ts[0],ts[1],i,j,k,r.max});}
 }}
 cout<<ts[0]<<","<<ts[1]<<" grids="<<num<<" tests="<<tests<<" good="<<good<<" max_among_tested="<<best<<"\n";allgood+=good;}
 sort(records.begin(),records.end());
 const vector<array<int,6>> expected={{2,3,4,0,35,25},{3,2,0,122,83,25},{4,2,0,24,115,25},{4,2,0,65,115,26},{4,2,0,130,115,25}};
 assert(allgood==5&&records==expected);
 for(auto r:records){cout<<"GRID "<<r[0]<<" "<<r[1]<<" ";for(auto S:{A[r[2]],B[r[3]],B[r[4]]}){for(int x:S)cout<<x<<" ";}cout<<"max="<<r[5]<<"\n";}
 cout<<"PASS: exactly five mixed-list grids\n";
}
