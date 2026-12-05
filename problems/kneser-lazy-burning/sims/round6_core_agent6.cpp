#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std; using U=__uint128_t;
struct Hash{size_t operator()(U x)const{return (uint64_t)x^((uint64_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
struct Cell {int c, bits;}; using Cells=vector<Cell>;
struct Stats {uint64_t x=0,y=0,nopair=0,prune=0,hard=0,targets=0,max5=0,miss=0,abstract=0;};
int k,n,d;long long C[100][100];
// Enumerate every next source orbit under the stabilizer of the earlier sets.
template<class F> void splits(const Cells& cells,int bit,F&& f){Cells out;out.reserve(16);auto rec=[&](auto&&self,int i,int left)->void{if(i==(int)cells.size()){if(!left)f(out);return;}int remaining=0;for(int j=i+1;j<(int)cells.size();j++)remaining+=cells[j].c;auto [c,b]=cells[i];for(int x=max(0,left-remaining);x<=min(c,left);x++){size_t z=out.size();if(c-x)out.push_back({c-x,b});if(x)out.push_back({x,b|bit});self(self,i+1,left-x);out.resize(z);}};rec(rec,0,k);}
// If first three have no disjoint pair, enumerate only Y disjoint from
// at least one of them, assigning each such Y to its first disjoint source.
template<class F> void splitsY(const Cells& cells,F&& f){
 bool pair=false;for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){bool ok=true;for(auto [sz,v]:cells)if((v>>a&1)&&(v>>b&1))ok=false;pair|=ok;}
 if(pair){splits(cells,8,f);return;}
 for(int avoid=0;avoid<3;avoid++){
 Cells out;out.reserve(16);int suffix[17]={};for(int i=(int)cells.size()-1;i>=0;i--)suffix[i]=suffix[i+1]+((cells[i].bits>>avoid&1)?0:cells[i].c);
 auto rec=[&](auto&&self,int i,int left,int hit)->void{if(i==(int)cells.size()){if(!left&&(hit&((1<<avoid)-1))==((1<<avoid)-1))f(out);return;}auto [c,b]=cells[i];int up=(b>>avoid&1)?0:min(c,left);for(int x=max(0,left-suffix[i+1]);x<=up;x++){size_t z=out.size();if(c-x)out.push_back({c-x,b});if(x)out.push_back({x,b|8});self(self,i+1,left-x,hit|(x?b:0));out.resize(z);}};rec(rec,0,k,0);
 }
}
struct Model {
 int m;U cap=0,hi=0;array<U,12> unit{};array<int,12> size{};array<U,4> src{};vector<U> v3,v4,v5;unordered_set<U,Hash> s3,s4,s5;
 Model(const Cells &c):m(c.size()) {assert(m<=12);for(int i=0;i<m;i++){unit[i]=U(1)<<(6*i);size[i]=c[i].c;assert(size[i]<=k+d&&size[i]<32);cap+=unit[i]*size[i];hi+=unit[i]*32;for(int j=0;j<4;j++)if(c[i].bits&(1<<j))src[j]+=unit[i]*size[i];}}
 bool fit(U a,U b)const{return (((cap|hi)-a-b)&hi)==hi;}
 bool fitsIn(U a,U b)const{return (((b|hi)-a)&hi)==hi;}
 void add(vector<U>&v,unordered_set<U,Hash>&s,U a){if(s.insert(a).second)v.push_back(a);}
 // Include equal profiles: distinct representatives of one orbit may be disjoint.
 void targets(vector<U>&w,unordered_set<U,Hash>&s,U l){if(d==1){for(int h=0;h<m;h++)if((l>>(6*h))&63)add(w,s,l-unit[h]);return;}assert(d==2);for(int h=0;h<m;h++)if((l>>(6*h))&63)for(int j=h;j<m;j++)if(((l-unit[h])>>(6*j))&63)add(w,s,l-unit[h]-unit[j]);}
 void prop(const vector<U>&v,vector<U>&w,unordered_set<U,Hash>&s){for(size_t i=0;i<v.size();i++)for(size_t j=0;j<=i;j++){U a=v[i],b=v[j];if(!fit(a,b))continue;U l=cap-a-b;targets(w,s,l);}}
 void build(){add(v3,s3,src[0]);add(v3,s3,src[1]);add(v3,s3,src[2]);if(fit(src[0],src[1])){U l=cap-src[0]-src[1];targets(v3,s3,l);}v4=v3;s4=s3;add(v4,s4,src[3]);prop(v3,v4,s4);v5=v4;s5=s4;prop(v4,v5,s5);}
 bool burned6(U t)const {if(s5.count(t))return true;U l=cap-t;for(U a:v5){if(!fitsIn(a,l))continue;U b=l-a;for(int j=0;j<m;j++)if((b>>(6*j))&63){if(d==1){if(s5.count(b-unit[j]))return true;}else for(int h=j;h<m;h++)if(((b-unit[j])>>(6*h))&63)if(s5.count(b-unit[j]-unit[h]))return true;}}return false;}
 // A missing orbit contributes product binomial(c_i,a_i)*a_i/c_i per point of cell i.
 void degree(U t,array<int,12>&deg,int &safe)const{long long mult=1;for(int j=0;j<m;j++)mult*=C[size[j]][(t>>(6*j))&63];for(int j=0;j<m;j++){int a=(t>>(6*j))&63;if(deg[j]<3){int before=deg[j];deg[j]=min(3LL,deg[j]+mult*a/size[j]);if(before<3&&deg[j]==3)safe-=size[j];}}}
 bool reject(Stats &st){build();st.max5=max(st.max5,(uint64_t)v5.size());array<int,12> deg{};int safe=n;unordered_set<U,Hash> visited;
 auto test=[&](U t){if(!visited.insert(t).second)return false;++st.targets;if(!burned6(t)){++st.miss;degree(t,deg,safe);}return safe<k;};
 // Greedy balanced profiles first, then exhaustive enumeration if necessary.
 for(int off=0;off<m;off++){array<int,12>a{};U t=0;for(int h=0;h<k;h++){int best=-1;for(int q=0;q<m;q++){int j=(q+off)%m;if(a[j]==size[j])continue;if(best<0||(size[j]-a[j])*(a[best]+1)>(size[best]-a[best])*(a[j]+1))best=j;}assert(best>=0);a[best]++;t+=unit[best];}if(test(t))return true;}
 auto rec=[&](auto&&self,int i,int left,U t)->bool{if(i==m)return left==0&&test(t);int rem=0;for(int j=i+1;j<m;j++)rem+=size[j];int lo=max(0,left-rem),up=min(left,size[i]);vector<int> xs;for(int a=lo;a<=up;a++)xs.push_back(a);sort(xs.begin(),xs.end(),[&](int a,int b){return abs(2*a-size[i])<abs(2*b-size[i]);});for(int a:xs)if(self(self,i+1,left-a,t+unit[i]*a))return true;return false;};
 if(rec(rec,0,k,0))return true;
 // A survivor is NOT a successful schedule. Stop with explicit unresolved case.
 cerr<<"SURVIVOR safe="<<safe<<" cells=";for(int j=0;j<m;j++)cerr<<size[j]<<":"<<((src[0]&unit[j]*63)?1:0)<<((src[1]&unit[j]*63)?1:0)<<((src[2]&unit[j]*63)?1:0)<<((src[3]&unit[j]*63)?1:0)<<",";cerr<<" deg=";for(int j=0;j<m;j++)cerr<<deg[j]<<",";cerr<<"\n";return false;}
};
// No disjoint first-four pair: no propagation in the base closure.
bool pairExists(const Cells& c){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){bool disjoint=true;for(auto [sz,b]:c)if((b&(1<<i))&&(b&(1<<j))){disjoint=false;break;}if(disjoint)return true;}return false;}
// A sufficient all-balanced-core obstruction for any disjoint early source pair.
// Each B4 core ideal is a binary mask, with actual indicator <= ideal,
// and negative error <=d. B5 ideal is 1-u-v with P<=Nu+Nv,N<=d.
struct AC {unsigned pos,neg;int P,N;};
bool abstractCore(const Cells& cy){
 int aa=-1,bb=-1;for(int a=0;a<4&&aa<0;a++)for(int b=a+1;b<4;b++){bool ok=true;for(auto [sz,v]:cy)if((v>>a&1)&&(v>>b&1))ok=false;if(ok){aa=a;bb=b;break;}}assert(aa>=0);unsigned cm=(1u<<aa)|(1u<<bb);bool early=aa==0&&bb==1;
 // The core is the union of the chosen disjoint pair.
 int m=0, F=0;unsigned all=0;array<int,8> c{},fl{},ce{};array<unsigned,4>s{};array<int,4> out{};
 for(auto [sz,b]:cy){if(b&cm){assert((b&cm)!=cm&&m<8);unsigned z=1u<<m;c[m]=sz;fl[m]=sz/2;ce[m]=(sz+1)/2;F+=fl[m];all|=z;for(int j=0;j<4;j++)if(b>>j&1)s[j]|=z;m++;}else for(int j=0;j<4;j++)if(b>>j&1)out[j]+=sz;}
 if(F<=4*d)return false; // late source outside core cannot be ruled out below this
 array<int,256> sum{},flo{},cei{};for(unsigned x=1;x<=all;x++){unsigned a=x&-x;int j=__builtin_ctz(a);sum[x]=sum[x^a]+c[j];flo[x]=flo[x^a]+fl[j];cei[x]=cei[x^a]+ce[j];}
 vector<pair<unsigned,int>> b4;auto add4=[&](unsigned a,int neg){for(auto &z:b4)if(z.first==a){z.second=max(z.second,neg);return;}b4.push_back({a,neg});};
 for(int j=0;j<4;j++)add4(s[j],0);if(early)add4(0,0);
 for(int i=0;i<3;i++){for(int j=i+1;j<3;j++){bool disjoint=true;for(auto [sz,b]:cy)if((b>>i&1)&&(b>>j&1))disjoint=false;if(disjoint)add4(all^(s[i]|s[j]),d);}if(early&&out[i]<=d)add4(all^s[i],d);}
 vector<AC>b5;auto add5=[&](unsigned pos,unsigned neg,int P,int N){if(flo[pos]>N||sum[neg]>P)return;for(auto &z:b5)if(z.pos==pos&&z.neg==neg){z.P=max(z.P,P);z.N=max(z.N,N);return;}b5.push_back({pos,neg,P,N});};
 for(auto [a,N]:b4)add5(a,0,0,N);
 for(size_t i=0;i<b4.size();i++)for(size_t j=0;j<=i;j++){auto [a,N]=b4[i];auto [b,M]=b4[j];if(sum[a&b]>N+M)continue;add5(all^(a|b),a&b,N+M,d);}
 // Every B5 witness avoiding a balanced target belongs to one of these
 // overapproximations. Two witnesses must cover >= k-d core points.
 for(size_t i=0;i<b5.size();i++)for(size_t j=0;j<=i;j++){auto a=b5[i],b=b5[j];if(flo[a.pos|b.pos]+sum[a.pos&b.pos]>a.N+b.N)continue;
 int up=cei[a.pos|b.pos]+a.P+b.P-sum[a.neg]-sum[b.neg];if(up>=k-d)return false;}
 return true;
}

int main(int argc,char**argv){k=argc>1?atoi(argv[1]):7;d=argc>2?atoi(argv[2]):2;n=3*k+d;assert(k>=3&&k<=18&&d<k&&(d==1||d==2));int t0=argc>3?atoi(argv[3]):0,t1=argc>4?atoi(argv[4]):k-1;assert(0<=t0&&t0<=t1&&t1<k);int x0=argc>5?atoi(argv[5]):1,x1=argc>6?atoi(argv[6]):1000000000;for(int i=0;i<=n;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 auto start=chrono::steady_clock::now();for(int t=t0;t<=t1;t++){Stats st;Cells initial;if(t)initial.push_back({t,3});initial.push_back({k-t,1});initial.push_back({k-t,2});initial.push_back({k+d+t,0});bool abort=false;
 splits(initial,4,[&](const Cells&cx){if(abort)return;bool eq0=true,eq1=true;for(auto [sz,b]:cx){if(bool(b&4)!=bool(b&1))eq0=false;if(bool(b&4)!=bool(b&2))eq1=false;}if(eq0||eq1)return;++st.x;if(st.x<(uint64_t)x0||st.x>(uint64_t)x1)return;
 splitsY(cx,[&](const Cells&cy){if(abort)return;bool dup=false;for(int i=0;i<3;i++){bool eq=true;for(auto [sz,b]:cy)if(bool(b&8)!=bool(b&(1<<i)))eq=false;if(eq)dup=true;}if(dup)return;++st.y;if(!pairExists(cy)){++st.nopair;return;}if(abstractCore(cy)){++st.abstract;++st.prune;return;}Model m(cy);if(!m.reject(st)){++st.hard;abort=true;return;}++st.prune;});});
 cout<<"k="<<k<<" t="<<t<<" X="<<st.x<<" Y="<<st.y<<" nopair="<<st.nopair<<" prune="<<st.prune<<" abstract="<<st.abstract<<" hard="<<st.hard<<" targets="<<st.targets<<" missing="<<st.miss<<" max5="<<st.max5<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;if(abort)return 2;}
}
