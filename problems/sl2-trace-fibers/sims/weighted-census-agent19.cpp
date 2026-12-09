// Agent 19: exhaustive stabilizer-weighted trace-profile census, odd prime fields.
// g++ -O3 -std=c++17 weighted-census.cpp -o weighted-census
// ./weighted-census 5
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using M=array<int,4>;
int p;
int mod(int x){ x%=p;return x<0?x+p:x; }
M mul(M a,M b){return {mod(a[0]*b[0]+a[1]*b[2]),mod(a[0]*b[1]+a[1]*b[3]),mod(a[2]*b[0]+a[3]*b[2]),mod(a[2]*b[1]+a[3]*b[3])};}
int trace(M a){return mod(a[0]+a[3]);}
int det(M a){return mod(a[0]*a[3]-a[1]*a[2]);}
int pwr(int a,int k){int x=1;while(k--)x*=a;return x;}
int main(int argc,char**argv){
 p=argc>1?stoi(argv[1]):5; assert(p==3||p==5||p==7);
 vector<M> v,g;
 for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)v.push_back({a,b,c,mod(-a)});
 for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){
    M x={a,b,c,d}; if(!det(x))continue;
    int i=0;while(!x[i])i++;if(x[i]==1)g.push_back(x);
 }
 int n=v.size(),h=g.size(),z=(h+63)/64;assert(h==p*(p*p-1));
 using Mask=array<uint64_t,6>;assert(z<=6);
 vector<Mask> fixed(n);
 for(int i=0;i<n;i++)for(int j=0;j<h;j++)if(mul(v[i],g[j])==mul(g[j],v[i]))fixed[i][j/64]|=1ULL<<(j%64);
 vector<int> B(n*n); vector<M> AB(n*n);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){AB[i*n+j]=mul(v[i],v[j]);B[i*n+j]=trace(AB[i*n+j]);}
 vector<uint64_t> weight(pwr(p,7)),raw(pwr(p,7));map<int,uint64_t> orbitRaw;
 uint64_t all=0;
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
    Mask pair{};for(int u=0;u<z;u++)pair[u]=fixed[i][u]&fixed[j][u];
    int prefix=(B[i*n+i]*p+B[j*n+j])*p+B[i*n+j];
    M ab=AB[i*n+j];
    for(int k=0;k<n;k++){
       int s=0;for(int u=0;u<z;u++)s+=__builtin_popcountll(pair[u]&fixed[k][u]);
       assert(s>0&&h%s==0);int orb=h/s;
       // Base-p exact encoding, no hashing. Last digit is the ordered triple trace.
       int key=(((prefix*p+B[k*n+k])*p+B[i*n+k])*p+B[j*n+k])*p+trace(mul(ab,v[k]));
       weight[key]+=s;raw[key]++;orbitRaw[orb]++;all++;
    }
 }
 assert(all==(uint64_t)n*n*n);
 map<uint64_t,uint64_t> hist;uint64_t profiles=0,orbits=0,best=0;int maxkey=-1,maxct=0;
 for(size_t key=0;key<weight.size();key++)if(weight[key]){
   assert(weight[key]%h==0);uint64_t f=weight[key]/h;profiles++;orbits+=f;hist[f]++;
   if(f>best){best=f;maxkey=key;maxct=1;}else if(f==best)maxct++;
 }
 int P3=1+p+p*p;
 assert(best==1+P3&&maxkey==0&&maxct==1);
 assert(profiles==(uint64_t)pwr(p,6));assert(orbits==profiles+(uint64_t)p*p*P3);
 assert(hist[1]==profiles-(pwr(p,3)-1)/2-1);assert(hist[1+2*(p+1)]==(pwr(p,3)-1)/2);assert(hist[1+P3]==1);
 cout<<"q="<<p<<" tuples="<<all<<" group="<<h<<" profiles="<<profiles<<" orbits="<<orbits<<" max="<<best<<" maxkey="<<maxkey<<" maxct="<<maxct<<" zero_raw="<<raw[0]<<"\n";
 cout<<"fiber_hist";for(auto [f,c]:hist)cout<<" ("<<f<<","<<c<<")";cout<<"\norbit_hist";
 uint64_t orbitTotal=0;for(auto [s,c]:orbitRaw){assert(c%s==0);orbitTotal+=c/s;cout<<" ("<<s<<","<<c/s<<")";}cout<<"\n";assert(orbitTotal==orbits);
 // Explicit maximum-fiber representatives: zero and one coefficient vector per projective point.
 using T=array<M,3>; vector<T> reps;M zero={0,0,0,0};reps.push_back({zero,zero,zero});
 for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++){
   array<int,3> u={a,b,c};int j=0;while(j<3&&!u[j])j++;if(j==3||u[j]!=1)continue;
   T t{};for(int i=0;i<3;i++)t[i]={0,u[i],0,0};reps.push_back(t);
 }
 assert(reps.size()==best);uint64_t cover=0;
 for(size_t i=0;i<reps.size();i++){
    int stab=0;for(auto x:g){bool ok=true;for(int a=0;a<3;a++)if(mul(x,reps[i][a])!=mul(reps[i][a],x))ok=false;stab+=ok;}
    assert(stab&&h%stab==0);cover+=h/stab;
    for(int a=0;a<3;a++)for(int b=0;b<3;b++)assert(trace(mul(reps[i][a],reps[i][b]))==0);
    assert(trace(mul(mul(reps[i][0],reps[i][1]),reps[i][2]))==0);
    for(size_t j=0;j<i;j++)for(auto x:g){bool ok=true;for(int a=0;a<3;a++)if(mul(x,reps[i][a])!=mul(reps[j][a],x))ok=false;assert(!ok);}
 }
 assert(cover==raw[0]);cout<<"canonical representatives="<<reps.size()<<" disjoint orbit coverage="<<cover<<"\n";
}
