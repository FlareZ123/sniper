// Exact five-time binary-quadratic list-recovery, F17; target 23.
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
struct R{int max=0;long long tests=0;};
R solve(array<U,17>f,array<U,17>g,int target){if(top4(f)<target||top4(g)<target)return{};if(top4(f)>top4(g))swap(f,g);sort(f.begin(),f.end(),[](U a,U b){return pc(a)>pc(b);});int c[17];for(int i=0;i<17;i++)c[i]=pc(f[i]);R r;
 for(int i=0;i<14;i++){if(c[i]+c[i+1]+c[i+2]+c[i+3]<target)break;for(int j=i+1;j<15;j++){if(c[i]+c[j]+c[j+1]+c[j+2]<target)break;for(int k=j+1;k<16;k++){if(c[i]+c[j]+c[k]+c[k+1]<target)break;for(int l=k+1;l<17;l++){if(c[i]+c[j]+c[k]+c[l]<target)break;U m=f[i]|f[j]|f[k]|f[l];r.tests++;r.max=max(r.max,top4(g,m));}}}}
 return r;}
int main(int argc,char**argv){int target=argc>1?atoi(argv[1]):23;auto A=reps(true),B=reps(false);assert(A.size()==11&&B.size()==140);int times[][2]={{3,4},{4,6},{2,3},{2,5}};
 long long allgood=0;
 for(auto &ts:times){long long num=0,tests=0,good=0;int best=0;
 #pragma omp parallel for reduction(+:num,tests,good) reduction(max:best) schedule(dynamic,32)
 for(int z=0;z<(int)A.size()*140*140;z++){int i=z/(140*140),j=z/140%140,k=z%140;array<U,17>f{},g{};for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++){U bit=1ull<<(16*a+4*b+c);auto ev=[&](int t){return mod((1-t)*A[i][a]+t*B[j][b]+t*(t-1)*B[k][c]);};f[ev(ts[0])]|=bit;g[ev(ts[1])]|=bit;}auto r=solve(f,g,target);num++;tests+=r.tests;good+=r.max>=target;best=max(best,r.max);}
 cout<<ts[0]<<","<<ts[1]<<" grids="<<num<<" tests="<<tests<<" good="<<good<<" max_among_tested="<<best<<"\n";allgood+=good;}
 if(target==23)assert(allgood==0);
}
