// Exact seven-round exclusions, d=1, initial disjoint-pair normalization.
// g++ -O3 -std=c++20 round7_exact_agent6.cpp -o round7
// ./round7 9 0 29; ./round7 10 0 35; ./round7 validate 500
// See accompanying manuscript for mathematical correctness and scope.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Clause{Mask m;int c;auto operator<=>(const Clause&)const=default;};using T=vector<Clause>;
struct Cell{int bits,c;};
struct Model{
 int k,d,n,m;Mask all;vector<Cell> cells;vector<int> cap;array<Mask,5> src{};vector<T> f[8];
 Model(int k,int d,vector<Cell> c):k(k),d(d),n(3*k+d),cells(move(c)){m=cells.size();assert(m<=24);all=(1u<<m)-1;cap.resize(all+1);for(int i=0;i<m;i++)for(int s=0;s<5;s++)if(cells[i].bits>>s&1)src[s]|=1u<<i;for(Mask s=1;s<=all;s++){Mask b=s&-s;cap[s]=cap[s^b]+cells[__builtin_ctz(b)].c;}assert(cap[all]==n);for(int s=0;s<4;s++)assert(cap[src[s]]==k);}
 bool dom(Clause a,Clause b)const{return a.c+cap[b.m&~a.m]<=b.c;}
 T norm(T v)const{v.push_back({0,0});v.push_back({all,k});sort(v.begin(),v.end());T a;for(auto q:v)if(a.empty()||a.back().m!=q.m)a.push_back(q);T out;for(int i=0;i<(int)a.size();i++){bool del=false;for(int j=0;j<(int)a.size();j++)if(i!=j&&dom(a[j],a[i])&&(!dom(a[i],a[j])||j<i)){del=true;break;}if(!del)out.push_back(a[i]);}return out;}
 T manual(Mask s)const{return norm({{all^s,0}});}
 bool sub(const T&a,const T&b)const{for(auto q:b){bool ok=false;for(auto z:a)if(dom(z,q)){ok=true;break;}if(!ok)return false;}return true;}
 void add(vector<T>&v,T a){if(a.empty())return;for(auto&b:v)if(sub(a,b))return;for(size_t i=0;i<v.size();)if(sub(v[i],a)){v[i]=move(v.back());v.pop_back();}else i++;v.push_back(move(a));}
 T force(const T&a,const T&b)const{T out;out.reserve(a.size()*b.size());for(auto x:a)for(auto y:b){Mask j=all^(x.m&y.m);int c=x.c+y.c+cap[j]-2*k;if(c<0)return {};if(c<k&&c<cap[j])out.push_back({j,c});}return norm(move(out));}
 void build(bool z=false,int end=7){for(int r=1;r<=end;r++){f[r]=f[r-1];if(r<=4||(r==5&&z)){assert(cap[src[r-1]]==k);add(f[r],manual(src[r-1]));}for(size_t i=0;i<f[r-1].size();i++)for(size_t j=0;j<=i;j++)add(f[r],force(f[r-1][i],f[r-1][j]));}}
 bool burned(const vector<int>&t,int r=7)const{for(auto&v:f[r]){bool ok=true;for(auto q:v){int sum=0;for(Mask u=q.m;u;u&=u-1)sum+=t[__builtin_ctz(u)];if(sum>q.c){ok=false;break;}}if(ok)return true;}return false;}
 // enumerate target profiles, center-first; limit missing count
 int miss(vector<vector<int>>&missing,int limit=1,int r=7)const{vector<int>t(m),suf(m+1);for(int j=m-1;j>=0;j--)suf[j]=suf[j+1]+cells[j].c;int tested=0;auto rec=[&](auto&&self,int i,int left)->bool{if(i==m){assert(!left);++tested;if(!burned(t,r)){missing.push_back(t);if((int)missing.size()>=limit)return true;}return false;}int lo=max(0,left-suf[i+1]),hi=min(left,cells[i].c);vector<int>v;for(int x=lo;x<=hi;x++)v.push_back(x);sort(v.begin(),v.end(),[&](int a,int b){return abs(n*a-k*cells[i].c)<abs(n*b-k*cells[i].c);});for(int x:v){t[i]=x;if(self(self,i+1,left-x))return true;}return false;};rec(rec,0,k);return tested;}
};
vector<Cell> make(const array<int,32>&a){vector<Cell>c;for(int i=0;i<32;i++)if(a[i])c.push_back({i,a[i]});return c;}
array<int,32> base12(int d){array<int,32>a{};a[0]=7*d+2;a[1]=2;a[2]=3*d-1;a[5]=3*d+1;a[9]=3*d-1;a[10]=2;a[14]=3*d+1;return a;}
void print(const vector<Cell>&c){for(auto x:c)cout<<x.bits<<":"<<x.c<<",";}
#include <tuple>
#include <map>
#include <iomanip>
using U64=uint64_t;
const U64 SUM=0x1111111111111111ull;
int sum4(U64 x){return (x*SUM)>>60;}
struct Ineq {U64 z,h;int rhs;auto operator<=>(const Ineq&)const=default;};
using System=vector<Ineq>;
struct Candidate{vector<int> t;U64 tp;vector<System> sys;int covered;int mult;};
struct Scan{
 Model &M; vector<U64> nib;vector<Candidate> cs;int choose[32][32]{};uint64_t ztest=0,mixchecks=0,skip=0,hard=0,targetchecks=0,full=0;int maxTry=0;array<uint64_t,21> steps{};
 Scan(Model&m):M(m),nib(m.all+1){for(unsigned x=1;x<=m.all;x++){unsigned b=x&-x;nib[x]=nib[x^b]|(15ull<<(4*__builtin_ctz(b)));}for(int i=0;i<32;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=min(1000000,choose[i-1][j-1]+choose[i-1][j]);}}
 U64 pack(const vector<int>&t)const{U64 p=0;for(int i=0;i<M.m;i++)p|=(U64)t[i]<<(4*i);return p;}
 bool fit(const T&v,U64 p)const{for(auto q:v)if(M.cap[M.all^q.m]-sum4(p&nib[M.all^q.m])+q.c<M.k)return false;return true;}
 Candidate prep(vector<int> t){U64 tp=pack(t);Candidate C{t,tp,{},0,1};for(int i=0;i<M.m;i++){if(t[i])C.covered+=M.cells[i].c;C.mult=min(1000,C.mult*choose[M.cells[i].c][t[i]]);}for(auto&V:M.f[5])for(auto&U:M.f[6]){if(!fit(U,tp))continue;System s;bool ok=true;auto add=[&](Mask a,Mask b,int rhs){if(rhs<=0)return;if(rhs>M.k||rhs>M.cap[a]+sum4(tp&nib[b])){ok=false;return;}s.push_back({nib[a],nib[b],rhs});};for(auto x:V){Mask H=x.m;add(H,0,M.cap[H]-M.k-M.d-x.c);for(auto y:U){Mask J=y.m;int R=2*M.k-M.d-x.c-y.c-M.cap[(M.all^H)&~J]-sum4(tp&nib[(M.all^H)&J]);add(H&~J,H&J,R);if(!ok)break;}if(!ok)break;}if(!ok)continue;sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end()); // remove constraints implied by stronger (subset of lhs terms)
 System red;for(size_t i=0;i<s.size();i++){bool del=false;for(size_t j=0;j<s.size();j++)if(i!=j&&(s[j].z&~s[i].z)==0&&(s[j].h&~s[i].h)==0&&s[j].rhs>=s[i].rhs){del=true;break;}if(!del)red.push_back(s[i]);}sort(red.begin(),red.end(),[&](Ineq a,Ineq b){return a.rhs*2-sum4(tp&a.h)-__builtin_popcountll(a.z)/2>b.rhs*2-sum4(tp&b.h)-__builtin_popcountll(b.z)/2;});bool redundant=false;for(auto&r:C.sys){if(r==red){redundant=true;break;}}if(!redundant)C.sys.push_back(move(red));}return C;}
 bool mixed(const Candidate&C,U64 zp,U64 hp){for(auto&s:C.sys){bool ok=true;for(auto q:s){if(sum4(zp&q.z)+sum4(hp&q.h)<q.rhs){ok=false;break;}}if(ok)return true;}return false;}
 // Only returns true if the constructed target is certainly missing from base after adding source 5.
 bool missing(const Candidate&C,U64 zp,U64 hp){int o=sum4(hp);if(o==0||M.k-o<=M.d)return false;return !mixed(C,zp,hp);}
 void prepare(int limit=60){vector<vector<int>> ts;M.miss(ts,100000000); // all base missing profiles (no finite premise beyond exact orbit enumeration)
 struct Lead{vector<int>t;int score;};vector<Lead> ls;for(auto&t:ts){int cov=0,ct=1;for(int i=0;i<M.m;i++){if(t[i])cov+=M.cells[i].c;ct=min(1000,ct*choose[M.cells[i].c][t[i]]);}int score=cov*100+min(99,ct);ls.push_back({t,score});}sort(ls.begin(),ls.end(),[](auto&a,auto&b){return a.score>b.score;}); // Select diverse high-coverage candidates; all fallback exact
 vector<int> selected;for(int i=0;i<(int)ls.size()&&i<limit/2;i++)selected.push_back(i);if((int)ls.size()>limit/2)for(int j=0;j<limit/2;j++){int pos=limit/2+(int)((long long)j*(ls.size()-limit/2)/(limit/2));if(pos<(int)ls.size())selected.push_back(pos);}for(int i:selected)cs.push_back(prep(ls[i].t));sort(cs.begin(),cs.end(),[](auto&a,auto&b){return a.covered*10-(int)a.sys.size()>b.covered*10-(int)b.sys.size();});}
 // Test exact missing-degree obstruction. Different profiles always refer to disjoint literal target orbits.
 bool reject(const vector<int>&z){++ztest;U64 zp=pack(z);array<int,24>deg{};int unsafe=0,tries=0;for(auto&C:cs){++tries;++targetchecks;U64 hp=0;int o=0;for(int i=0;i<M.m;i++){int v=max(0,z[i]+C.t[i]-M.cells[i].c);hp|=(U64)v<<(4*i);o+=v;}if(o==0){ // use a target meeting Z in exactly one point, in any feasible cell
 bool found=false;for(int i=0;i<M.m;i++)if(z[i]&&C.t[i]&&!mixed(C,zp,1ull<<(4*i))){hp=1ull<<(4*i);found=true;break;}if(!found)continue;}else if(M.k-o<=M.d||mixed(C,zp,hp))continue;
 int total=1;for(int i=0;i<M.m;i++){int h=(hp>>(4*i))&15;total=min(3*M.n,total*choose[z[i]][h]);total=min(3*M.n,total*choose[M.cells[i].c-z[i]][C.t[i]-h]);}for(int i=0;i<M.m;i++){int h=(hp>>(4*i))&15;for(int p=0;p<2;p++){int j=2*i+p,c=p?z[i]:M.cells[i].c-z[i],t=p?h:C.t[i]-h;if(!t||deg[j]>=3)continue;int mult=total>=3*M.n?3:total*t/c;deg[j]=min(3,deg[j]+mult);if(deg[j]>=3)unsafe+=c;}}if(unsafe>M.n-M.k){maxTry=max(maxTry,tries);steps[min(tries,20)]++;return true;}}
 return false;}
 bool exact(const vector<int>&z){++full;vector<Cell>c;for(int i=0;i<M.m;i++){auto b=M.cells[i];if(b.c-z[i])c.push_back({b.bits,b.c-z[i]});if(z[i])c.push_back({b.bits+16,z[i]});}sort(c.begin(),c.end(),[](Cell a,Cell b){return a.bits<b.bits;});Model N(M.k,M.d,c);N.build(true);vector<int>t(N.m),suf(N.m+1),deg(N.m);for(int j=N.m-1;j>=0;j--)suf[j]=suf[j+1]+c[j].c;int unsafe=0;auto rec=[&](auto&&self,int i,int left)->bool{if(i==N.m){assert(!left);if(N.burned(t))return false;int tot=1;for(int j=0;j<N.m;j++)tot=min(3*N.n,tot*choose[c[j].c][t[j]]);for(int j=0;j<N.m;j++)if(t[j]&&deg[j]<3){int q=tot>=3*N.n?3:tot*t[j]/c[j].c;deg[j]=min(3,deg[j]+q);if(deg[j]>=3)unsafe+=c[j].c;}return unsafe>N.n-N.k;}int lo=max(0,left-suf[i+1]),hi=min(left,c[i].c);vector<int>v;for(int x=lo;x<=hi;x++)v.push_back(x);sort(v.begin(),v.end(),[&](int a,int b){return abs(N.n*a-N.k*c[i].c)<abs(N.n*b-N.k*c[i].c);});for(int x:v){t[i]=x;if(self(self,i+1,left-x))return true;}return false;};bool ok=rec(rec,0,N.k);if(!ok){cout<<"SURVIVOR safe="<<N.n-unsafe<<" ";print(c);cout<<"\n"<<flush;++hard;}return ok;}
};
// independent validate the mixed clause expression against full literal-profile recurrence
void validate(int samples){mt19937 rng(17011);int checked=0;for(int it=0;it<samples;it++){int d=1+rng()%2,k=6*d+3,n=3*k+d;vector<int>pts(n);iota(pts.begin(),pts.end(),0);vector<int>b(n);for(int i=0;i<k;i++){b[i]=1;b[k+i]=2;}for(int s=2;s<5;s++){shuffle(pts.begin(),pts.end(),rng);for(int i=0;i<k;i++)b[pts[i]]|=1<<s;}array<int,32>arr{},base{};for(int q:b){arr[q]++;base[q&15]++;}Model M(k,d,make(base));M.build();Model N(k,d,make(arr));N.build(true);Scan S(M);vector<int>z(M.m);for(int i=0;i<M.m;i++)z[i]=arr[M.cells[i].bits+16];U64 zp=S.pack(z);for(int h=0;h<50;h++){shuffle(pts.begin(),pts.end(),rng);array<int,32>occ{};for(int i=0;i<k;i++)occ[b[pts[i]]]++;vector<int>t(M.m),in(M.m),tt(N.m);for(int i=0;i<M.m;i++){in[i]=occ[M.cells[i].bits+16];t[i]=in[i]+occ[M.cells[i].bits];}int ov=accumulate(in.begin(),in.end(),0);if(ov==0||k-ov<=d||M.burned(t))continue;for(int i=0;i<N.m;i++)tt[i]=occ[N.cells[i].bits];auto C=S.prep(t);bool pred=S.mixed(C,zp,S.pack(in)),actual=N.burned(tt);if(pred!=actual){cerr<<"MISMATCH "<<pred<<" "<<actual<<"\n";abort();}checked++;}}cout<<"mixed exact validation "<<checked<<" profiles PASS\n";}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="validate"){validate(atoi(argv[2]));return 0;}int d=1,k=argc>1?atoi(argv[1]):9,from=argc>2?atoi(argv[2]):0,to=argc>3?atoi(argv[3]):999,limit=argc>4?atoi(argv[4]):60;assert(k>=3&&k<=15&&limit>=2&&from>=0&&to>=from);bool success=true;int ord=0;for(int a=0;a<=k;a++)for(int b=0;b<=a;b++){int c=k-a-b;if(c<0)continue;int idx=ord++;if(idx<from||idx>to)continue;auto start=chrono::steady_clock::now();array<int,32>base{};base[1]=k-a;base[5]=a;base[2]=k-b;base[6]=b;base[0]=k+d-c;base[4]=c;auto cells=make(base);int m=cells.size();vector<int>suf(m+1);for(int i=m-1;i>=0;i--)suf[i]=suf[i+1]+cells[i].c;array<int,32>q{};uint64_t Y=0,Z=0,F=0,H=0,TC=0;int maxTry=0;auto recY=[&](auto&&self,int i,int left)->void{if(i==m){assert(left==0);auto cc=make(q);Model M(k,d,cc);M.build();Scan S(M);S.prepare(limit);++Y;vector<int>zs(M.m),sufz(M.m+1);for(int j=M.m-1;j>=0;j--)sufz[j]=sufz[j+1]+cc[j].c;auto recZ=[&](auto&&rz,int j,int l)->void{if(j==M.m){assert(!l);if(!S.reject(zs)&&!S.exact(zs))success=false;return;}for(int t=max(0,l-sufz[j+1]);t<=min(l,cc[j].c);t++){zs[j]=t;rz(rz,j+1,l-t);}};recZ(recZ,0,k);Z+=S.ztest;F+=S.full;H+=S.hard;TC+=S.targetchecks;maxTry=max(maxTry,S.maxTry);return;}auto cell=cells[i];for(int t=max(0,left-suf[i+1]);t<=min(left,cell.c);t++){q[cell.bits]=cell.c-t;q[cell.bits+8]=t;self(self,i+1,left-t);}};recY(recY,0,k);cout<<"X "<<idx<<" "<<a<<","<<b<<","<<c<<" Y="<<Y<<" Z="<<Z<<" fallback="<<F<<" survivor="<<H<<" targetchecks="<<TC<<" maxtry="<<maxTry<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;}return success?0:1;}
