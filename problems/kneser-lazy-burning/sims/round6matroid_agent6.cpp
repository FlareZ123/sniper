#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std; using U=__uint128_t;
struct Hash {size_t operator()(U x)const{return (uint64_t)x^((uint64_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
struct Cell {int c,bits;};using Cells=vector<Cell>;
struct Stats {uint64_t x=0,y=0,analytic=0,atom=0,abstr=0,exact=0,hard=0,targets=0,max5=0,miss=0;};
int k,n,d;
int binom3(int a,int b){if(b<0||b>a)return 0;if(b==0||b==a)return 1;return a==2?2:3;}
template<size_t N> struct ArrayHash{size_t operator()(const array<int,N>&a)const{size_t h=0;for(int z:a)h=h*1000003u+z;return h;}};
// Every source orbit under the previous stabilizer, with an optional forbidden mask.
template<class F> void splits(const Cells& cells,int bit,int avoid,F&& f){Cells out;out.reserve(16);int suffix[17]={};for(int i=(int)cells.size()-1;i>=0;i--)suffix[i]=suffix[i+1]+((cells[i].bits&avoid)?0:cells[i].c);
 auto rec=[&](auto&&self,int i,int left)->void{if(i==(int)cells.size()){if(!left)f(out);return;}auto [c,b]=cells[i];for(int x=max(0,left-suffix[i+1]);x<=((b&avoid)?0:min(c,left));x++){size_t z=out.size();if(c-x)out.push_back({c-x,b});if(x)out.push_back({x,b|bit});self(self,i+1,left-x);out.resize(z);}};rec(rec,0,k);}
bool disj(const Cells&c,int i,int j){for(auto [sz,b]:c)if((b>>i&1)&&(b>>j&1))return false;return true;}
bool equal(const Cells&c,int i,int j){for(auto [sz,b]:c)if(bool(b>>i&1)!=bool(b>>j&1))return false;return true;}
struct Clause {unsigned j; int c; bool operator==(const Clause&o)const{return j==o.j&&c==o.c;}};
using Template=vector<Clause>;
struct MatroidModel {
 int m,all;array<int,12>size{};array<unsigned,4>src{};vector<int>cap;vector<Template>f3,f4,f5;vector<pair<int,int>> pairs;
 MatroidModel(const Cells& cells):m(cells.size()),all((1<<m)-1),cap(all+1){assert(m<=12);for(int i=0;i<m;i++){size[i]=cells[i].c;for(int j=0;j<4;j++)if(cells[i].bits>>j&1)src[j]|=1u<<i;}for(unsigned x=1;x<cap.size();x++){unsigned bit=x&-x;cap[x]=cap[x^bit]+size[__builtin_ctz(bit)];}}
 // This condition is sufficient and pointwise exact for dominance of individual rank clauses.
 bool dom(const Clause&a,const Clause&b)const{return a.c+cap[b.j&~a.j]<=b.c;}
 Template norm(Template v)const{v.push_back({0,0});v.push_back({(unsigned)all,k});sort(v.begin(),v.end(),[](auto a,auto b){return a.j<b.j||(a.j==b.j&&a.c<b.c);});Template a;for(auto q:v)if(a.empty()||a.back().j!=q.j)a.push_back(q);Template out;for(size_t i=0;i<a.size();i++){bool del=false;for(size_t j=0;j<a.size();j++)if(i!=j&&dom(a[j],a[i])&&(!dom(a[i],a[j])||j<i)){del=true;break;}if(!del)out.push_back(a[i]);}return out;}
 Template manual(unsigned s)const{return norm({{(unsigned)all^s,0}});}
 // If all rank clauses of b are pointwise dominated by some clause of a, every base of a is a base of b.
 bool sub(const Template&a,const Template&b)const{for(auto q:b){bool ok=false;for(auto z:a)if(dom(z,q)){ok=true;break;}if(!ok)return false;}return true;}
 void add(vector<Template>&v,Template a){if(a.empty())return;for(auto &b:v)if(sub(a,b))return;for(size_t i=0;i<v.size();)if(sub(v[i],a)){v[i]=move(v.back());v.pop_back();}else i++;v.push_back(move(a));}
 Template force(const Template&a,const Template&b)const{Template out;out.reserve(a.size()*b.size());for(auto x:a)for(auto y:b){unsigned j=all^(x.j&y.j);int c=x.c+y.c+cap[j]-2*k;if(c<0)return {};if(c<k&&c<cap[j])out.push_back({j,c});}return norm(move(out));}
 void prop(const vector<Template>&v,vector<Template>&w){for(size_t i=0;i<v.size();i++)for(size_t j=0;j<=i;j++)add(w,force(v[i],v[j]));}
 void build(){add(f3,manual(src[0]));add(f3,manual(src[1]));add(f3,manual(src[2]));add(f3,force(manual(src[0]),manual(src[1])));f4=f3;add(f4,manual(src[3]));prop(f3,f4);f5=f4;prop(f4,f5);}
 bool burned(const array<int,12>&t)const{int val[4096];fill(val,val+all+1,-1);val[0]=0;auto occ=[&](auto&&self,unsigned mask)->int{int &x=val[mask];if(x>=0)return x;unsigned b=mask&-mask;return x=self(self,mask^b)+t[__builtin_ctz(b)];};
 vector<int>w;w.reserve(f5.size());for(size_t i=0;i<f5.size();i++){bool own=true,fit=true;for(auto q:f5[i]){int z=occ(occ,q.j);if(z>q.c)own=false;if(q.c+cap[all^q.j]-(k-z)<k)fit=false;if(!own&&!fit)break;}if(own)return true;if(fit)w.push_back(i);}
 for(size_t i=0;i<w.size();i++)for(size_t j=0;j<=i;j++){bool ok=true;for(auto x:f5[w[i]]){for(auto y:f5[w[j]]){unsigned q=x.j&y.j;if(cap[q]-occ(occ,q)>d+x.c+y.c){ok=false;break;}}if(!ok)break;}if(ok)return true;}return false;}
 bool reject(Stats &st){build();st.max5=max(st.max5,(uint64_t)f5.size());array<int,12>deg{};int safe=n;unordered_set<array<int,12>,ArrayHash<12>>seen;auto test=[&](const array<int,12>&t){if(!seen.insert(t).second)return false;++st.targets;if(!burned(t)){++st.miss;for(int j=0;j<m;j++)if(deg[j]<3&&t[j]){int add=binom3(size[j]-1,t[j]-1);for(int i=0;i<m&&add<3;i++)if(i!=j)add=min(3,add*binom3(size[i],t[i]));deg[j]=min(3,deg[j]+add);if(deg[j]>=3)safe-=size[j];}}return safe<k;};
 for(int off=0;off<m;off++){array<int,12>a{};for(int h=0;h<k;h++){int best=-1;for(int q=0;q<m;q++){int j=(q+off)%m;if(a[j]==size[j])continue;if(best<0||(size[j]-a[j])*(a[best]+1)>(size[best]-a[best])*(a[j]+1))best=j;}assert(best>=0);a[best]++;}if(test(a))return true;}
 array<int,12>a{};auto rec=[&](auto&&self,int i,int left)->bool{if(i==m)return left==0&&test(a);int rem=0;for(int j=i+1;j<m;j++)rem+=size[j];int lo=max(0,left-rem),up=min(left,size[i]);vector<int>xs;for(int z=lo;z<=up;z++)xs.push_back(z);sort(xs.begin(),xs.end(),[&](int a,int b){return abs(n*a-k*size[i])<abs(n*b-k*size[i]);});for(int z:xs){a[i]=z;if(self(self,i+1,left-z))return true;}return false;};
 if(rec(rec,0,k))return true;cerr<<"MATROID SURVIVOR safe="<<safe<<" templates="<<f5.size()<<"\n";return false;}
};

int main(int argc,char**argv){k=argc>1?atoi(argv[1]):14;d=argc>2?atoi(argv[2]):3;n=3*k+d;assert(k>4*d+1&&d<k&&k<=6*d+4&&d>=3);int t0=argc>3?atoi(argv[3]):0,t1=argc>4?atoi(argv[4]):k-1;int x0=argc>5?atoi(argv[5]):1,x1=argc>6?atoi(argv[6]):1000000000;
 auto start=chrono::steady_clock::now();for(int t=t0;t<=t1;t++){Stats st;Cells initial;if(t)initial.push_back({t,3});initial.push_back({k-t,1});initial.push_back({k-t,2});initial.push_back({k+d+t,0});bool abort=false;int avoid=(t&&k>3*d+4)?3:0; // overlap: <=1 early pair impossible, so X must avoid both A,B
 if(t&&k>5*d+4){cout<<"k="<<k<<" t="<<t<<" analytic-all\n";continue;}
 splits(initial,4,avoid,[&](const Cells&cx){if(abort||equal(cx,0,2)||equal(cx,1,2))return;++st.x;if(st.x<(uint64_t)x0||st.x>(uint64_t)x1)return;bool ab=disj(cx,0,2),bb=disj(cx,1,2);if(!t&&k>5*d+4&&ab==bb){++st.analytic;return;}
 splits(cx,8,0,[&](const Cells&cy){if(abort||equal(cy,0,3)||equal(cy,1,3)||equal(cy,2,3))return;++st.y;bool any=false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)any|=disj(cy,i,j);if(!any){++st.analytic;return;}MatroidModel m(cy);if(!m.reject(st)){++st.hard;abort=true;for(auto [z,b]:cy)cerr<<z<<":"<<b<<",";cerr<<"\n";return;}++st.exact;});});
 cout<<"k="<<k<<" t="<<t<<" X="<<st.x<<" Y="<<st.y<<" analytic="<<st.analytic<<" atom="<<st.atom<<" abstract="<<st.abstr<<" exact="<<st.exact<<" hard="<<st.hard<<" targets="<<st.targets<<" missing="<<st.miss<<" max5="<<st.max5<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;if(abort)return 2;}
}
