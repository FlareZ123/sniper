#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t;
struct Cell {int c, bits;}; using Cells=vector<Cell>;
struct Stats {uint64_t x=0,y=0,nopair=0,prune=0,hard=0,targets=0,max5=0,miss=0;};
int k,n;long long C[40][40];
// Enumerate every next source orbit under the stabilizer of the earlier sets.
template<class F> void splits(const Cells& cells,int bit,F&& f){Cells out;out.reserve(16);auto rec=[&](auto&&self,int i,int left)->void{if(i==(int)cells.size()){if(!left)f(out);return;}int remaining=0;for(int j=i+1;j<(int)cells.size();j++)remaining+=cells[j].c;auto [c,b]=cells[i];for(int x=max(0,left-remaining);x<=min(c,left);x++){size_t z=out.size();if(c-x)out.push_back({c-x,b});if(x)out.push_back({x,b|bit});self(self,i+1,left-x);out.resize(z);}};rec(rec,0,k);}
struct Model {
 int m;U cap=0,hi=0;array<U,12> unit{};array<int,12> size{};array<U,4> src{};vector<U> v3,v4,v5;unordered_set<U> s3,s4,s5;
 Model(const Cells &c):m(c.size()) {assert(m<=12);for(int i=0;i<m;i++){unit[i]=1ull<<(5*i);size[i]=c[i].c;assert(size[i]<=k+1&&size[i]<16);cap+=unit[i]*size[i];hi+=unit[i]*16;for(int j=0;j<4;j++)if(c[i].bits&(1<<j))src[j]+=unit[i]*size[i];}}
 bool fit(U a,U b)const{return (((cap|hi)-a-b)&hi)==hi;}
 bool fitsIn(U a,U b)const{return (((b|hi)-a)&hi)==hi;}
 void add(vector<U>&v,unordered_set<U>&s,U a){if(s.insert(a).second)v.push_back(a);}
 // Include equal profiles: distinct representatives of one orbit may be disjoint.
 void prop(const vector<U>&v,vector<U>&w,unordered_set<U>&s){for(size_t i=0;i<v.size();i++)for(size_t j=0;j<=i;j++){U a=v[i],b=v[j];if(!fit(a,b))continue;U l=cap-a-b;for(int h=0;h<m;h++)if((l>>(5*h))&31)add(w,s,l-unit[h]);}}
 void build(){add(v3,s3,src[0]);add(v3,s3,src[1]);add(v3,s3,src[2]);if(fit(src[0],src[1])){U l=cap-src[0]-src[1];for(int h=0;h<m;h++)if((l>>(5*h))&31)add(v3,s3,l-unit[h]);}v4=v3;s4=s3;add(v4,s4,src[3]);prop(v3,v4,s4);v5=v4;s5=s4;prop(v4,v5,s5);}
 bool burned6(U t)const {if(s5.count(t))return true;U l=cap-t;for(U a:v5){if(!fitsIn(a,l))continue;U b=l-a;for(int j=0;j<m;j++)if((b>>(5*j))&31)if(s5.count(b-unit[j]))return true;}return false;}
 // A missing orbit contributes product binomial(c_i,a_i)*a_i/c_i per point of cell i.
 void degree(U t,array<int,12>&deg,int &safe)const{long long mult=1;for(int j=0;j<m;j++)mult*=C[size[j]][(t>>(5*j))&31];for(int j=0;j<m;j++){int a=(t>>(5*j))&31;if(deg[j]<3){int before=deg[j];deg[j]=min(3LL,deg[j]+mult*a/size[j]);if(before<3&&deg[j]==3)safe-=size[j];}}}
 bool reject(Stats &st){build();st.max5=max(st.max5,(uint64_t)v5.size());array<int,12> deg{};int safe=n;unordered_set<U> visited;
 auto test=[&](U t){if(!visited.insert(t).second)return false;++st.targets;if(!burned6(t)){++st.miss;degree(t,deg,safe);}return safe<k;};
 // Greedy balanced profiles first, then exhaustive enumeration if necessary.
 for(int off=0;off<m;off++){array<int,12>a{};U t=0;for(int h=0;h<k;h++){int best=-1;for(int q=0;q<m;q++){int j=(q+off)%m;if(a[j]==size[j])continue;if(best<0||(size[j]-a[j])*(a[best]+1)>(size[best]-a[best])*(a[j]+1))best=j;}assert(best>=0);a[best]++;t+=unit[best];}if(test(t))return true;}
 auto rec=[&](auto&&self,int i,int left,U t)->bool{if(i==m)return left==0&&test(t);int rem=0;for(int j=i+1;j<m;j++)rem+=size[j];int lo=max(0,left-rem),up=min(left,size[i]);vector<int> xs;for(int a=lo;a<=up;a++)xs.push_back(a);sort(xs.begin(),xs.end(),[&](int a,int b){return abs(2*a-size[i])<abs(2*b-size[i]);});for(int a:xs)if(self(self,i+1,left-a,t+unit[i]*a))return true;return false;};
 if(rec(rec,0,k,0))return true;
 // A survivor is NOT a successful schedule. Stop with explicit unresolved case.
 cerr<<"SURVIVOR safe="<<safe<<" cells=";for(int j=0;j<m;j++)cerr<<size[j]<<":"<<((src[0]&unit[j]*31)?1:0)<<((src[1]&unit[j]*31)?1:0)<<((src[2]&unit[j]*31)?1:0)<<((src[3]&unit[j]*31)?1:0)<<",";cerr<<" deg=";for(int j=0;j<m;j++)cerr<<deg[j]<<",";cerr<<"\n";return false;}
};
// No disjoint first-four pair: no propagation in the base closure.
bool pairExists(const Cells& c){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){bool disjoint=true;for(auto [sz,b]:c)if((b&(1<<i))&&(b&(1<<j))){disjoint=false;break;}if(disjoint)return true;}return false;}
int main(int argc,char**argv){k=argc>1?atoi(argv[1]):7;n=3*k+1;assert(k>=2&&k<=11);int t0=argc>2?atoi(argv[2]):0,t1=argc>3?atoi(argv[3]):k-1;assert(0<=t0&&t0<=t1&&t1<k);for(int i=0;i<40;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 auto start=chrono::steady_clock::now();for(int t=t0;t<=t1;t++){Stats st;Cells initial;if(t)initial.push_back({t,3});initial.push_back({k-t,1});initial.push_back({k-t,2});initial.push_back({k+1+t,0});bool abort=false;
 splits(initial,4,[&](const Cells&cx){if(abort)return;bool eq0=true,eq1=true;for(auto [sz,b]:cx){if(bool(b&4)!=bool(b&1))eq0=false;if(bool(b&4)!=bool(b&2))eq1=false;}if(eq0||eq1)return;++st.x;
 splits(cx,8,[&](const Cells&cy){if(abort)return;bool dup=false;for(int i=0;i<3;i++){bool eq=true;for(auto [sz,b]:cy)if(bool(b&8)!=bool(b&(1<<i)))eq=false;if(eq)dup=true;}if(dup)return;++st.y;if(!pairExists(cy)){++st.nopair;return;}Model m(cy);if(!m.reject(st)){++st.hard;abort=true;return;}++st.prune;});});
 cout<<"k="<<k<<" t="<<t<<" X="<<st.x<<" Y="<<st.y<<" nopair="<<st.nopair<<" prune="<<st.prune<<" hard="<<st.hard<<" targets="<<st.targets<<" missing="<<st.miss<<" max5="<<st.max5<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;if(abort)return 2;}
}
