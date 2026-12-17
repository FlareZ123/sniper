// Centered rank-five nonpeelable short-basis census, Agent 37.
// Exact arithmetic: every relevant augmented minor has magnitude <4093.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Col=uint16_t;
using Mat=vector<Col>;
using U=__uint128_t;
constexpr int P=4093, N=12, T=5;
constexpr U repeat(unsigned n){U x=0;for(int i=0;i<8;i++)x=(x<<16)|n;return x;}
constexpr U LP=repeat(P), GUARD=repeat(32768);
U reduce(U x){U ge=((x|GUARD)-LP)&GUARD;return x-(ge>>15)*P;}
U plusP(U x,U y){return reduce(x+y);}
U minusP(U x,U y){return reduce(x+LP-y);}
U negP(U x){return reduce(LP-x);}
U signP(U x){return min(x,negP(x));}
int mod(int x){x%=P;return x<0?x+P:x;}
int coeff(Col c,int r,int a){return int((c>>(3*(r-1-a)))&7)-3;}
Col repeated(int digit,int r){Col z=0;for(int i=0;i<r;i++)z=Col((z<<3)|digit);return z;}
Col canoncol(Col c,int r){for(int i=0;i<r;i++){int a=coeff(c,r,i);if(a)return a>0?c:Col(repeated(6,r)-c);}return c;}
struct HashMat{size_t operator()(const Mat& x)const{uint64_t h=0xcbf29ce484222325ULL;for(auto a:x)h=(h^a)*0x100000001b3ULL;return size_t(h);}};
struct Transform{vector<int> perm;vector<vector<Col>> map;};
vector<Transform> transforms[5];
void initOrbit(int r){vector<int> p(r);iota(p.begin(),p.end(),0);do{Transform t;t.perm=p;for(int signs=0;signs<(1<<(r-1));signs++){vector<Col> m(1<<(3*r));for(int c=0;c<int(m.size());c++){Col v=0;bool ok=true;for(int j=0;j<r;j++){int a=coeff(Col(c),r,p[j]);if(a>3){ok=false;break;}if(j&&(signs>>(j-1)&1))a=-a;v=Col((v<<3)|(a+3));}if(ok)m[c]=canoncol(v,r);}t.map.push_back(move(m));}transforms[r].push_back(move(t));}while(next_permutation(p.begin(),p.end()));}
Mat orbit(const Mat& x,int r){array<int,5> types{};for(Col c:x)for(int j=0;j<r;j++){int a=coeff(c,r,j);types[j]+=10*abs(a)+(a!=0);}Mat best;Mat y(x.size());for(const auto&t:transforms[r]){bool ok=true;for(int j=1;j<r;j++)if(types[t.perm[j-1]]>types[t.perm[j]]){ok=false;break;}if(!ok)continue;for(const auto&m:t.map){for(size_t i=0;i<x.size();i++)y[i]=m[x[i]];sort(y.begin(),y.end());if(best.empty()||y<best)best=y;}}assert(!best.empty());return best;}
struct Base{int n=0,d=0;array<array<int,N>,N> z{};};
Base makeBase(const Mat& x,int r){Base b;b.n=b.d=int(x.size());for(int i=0;i<b.n;i++)b.z[i][i]=1;for(int a=0;a<r;a++){array<int,N> v{};for(int i=0;i<b.n;i++)for(int j=0;j<b.d;j++)v[j]+=coeff(x[i],r,a)*b.z[i][j];for(int j=0;j<b.d;j++)v[j]=mod(v[j]);int k=0;while(k<b.d&&!v[k])++k;if(k==b.d)throw runtime_error("dependent retained prefix");for(int i=0;i<b.n;i++){int q=0,old=b.z[i][k];for(int j=0;j<b.d;j++)if(j!=k)b.z[i][q++]=mod(v[k]*b.z[i][j]-old*v[j]);}--b.d;}return b;}
// Calculate the exact GF(P) quotient of a prefix and one new row.
// Return false only for dependent rows or coincident/zero signed radii.
bool extend(const Base& b,const vector<int>& su,const vector<int>& pat,int fresh,array<U,N>& points){int p=b.n+fresh,d=b.d+fresh;if(p<=0||d<=1||d-1>8||p>N)return false;array<int,N> v{};for(size_t s=0;s<su.size();s++){int i=su[s],a=pat[s];if(i<b.n){for(int j=0;j<b.d;j++)v[j]+=a*b.z[i][j];}else v[b.d+i-b.n]+=a;}for(int j=0;j<d;j++)v[j]=mod(v[j]);int k=0;while(k<d&&!v[k])++k;if(k==d)return false;for(int i=0;i<p;i++){auto at=[&](int j){return i<b.n?(j<b.d?b.z[i][j]:0):int(j==b.d+i-b.n);};int old=at(k),q=0;U w=0;for(int j=0;j<d;j++)if(j!=k)w|=U(mod(v[k]*at(j)-old*v[j]))<<(16*q++);if(!w)return false;points[i]=signP(w);for(int l=0;l<i;l++)if(points[l]==points[i])return false;}return true;}
struct Roots{array<U,512> keys{};array<uint32_t,512> stamps{};uint32_t epoch=0;int size=0;void reset(){if(++epoch==0){stamps.fill(0);epoch=1;}size=0;}void insert(U w){w=signP(w);assert(w);uint64_t hi=uint64_t(w>>64),lo=uint64_t(w);uint64_t h=(lo^(hi<<23|hi>>41))*0x9e3779b97f4a7c15ULL;unsigned j=unsigned((h^(h>>33))&511);while(stamps[j]==epoch){if(keys[j]==w)return;j=(j+1)&511;}stamps[j]=epoch;keys[j]=w;++size;}};
int deficit(const array<U,N>& z,int p,Roots& root){root.reset();for(int i=0;i<p;i++){root.insert(z[i]);root.insert(plusP(z[i],z[i]));for(int j=0;j<i;j++){root.insert(plusP(z[i],z[j]));root.insert(minusP(z[i],z[j]));}}return p*(p+1)-root.size;}
vector<vector<int>> patterns[5];
void initPatterns(){for(vector<int> w:vector<vector<int>>{{3,1},{2,1,1},{1,1,1,1},{2,1},{1,1,1}}){sort(w.begin(),w.end());do{int k=w.size();for(int s=0;s<(1<<(k-1));s++){auto v=w;for(int i=1;i<k;i++)if(s>>(i-1)&1)v[i]=-v[i];patterns[k].push_back(move(v));}}while(next_permutation(w.begin(),w.end()));}for(int k=2;k<=4;k++){sort(patterns[k].begin(),patterns[k].end());patterns[k].erase(unique(patterns[k].begin(),patterns[k].end()),patterns[k].end());}}
void supports(const Mat& pad,int k,int from,vector<int>& so,vector<vector<int>>& out){if(!k){out.push_back(so);return;}for(int i=from;i+k<=int(pad.size());i++){if(i&&pad[i]==pad[i-1]&&(so.empty()||so.back()!=i-1))continue;so.push_back(i);supports(pad,k-1,i+1,so,out);so.pop_back();}}
array<int,5> privateCounts(const Mat& x,int r){array<int,5> c{};for(Col v:x){int a=-1,n=0;for(int j=0;j<r;j++)if(coeff(v,r,j)){a=j;++n;}assert(n>0);if(n==1)++c[a];}return c;}
int excess(const array<int,5>& c,int r){int s=0;for(int i=0;i<r;i++)s+=max(0,c[i]-1);return s;}
Mat append(const Mat& old,int r,const vector<int>& su,const vector<int>& pat,int fresh){Mat x=old;x.resize(old.size()+fresh,repeated(3,r-1));for(auto&c:x)c=Col((c<<3)|3);for(size_t j=0;j<su.size();j++)x[su[j]]=Col((x[su[j]]&~7)|(pat[j]+3));for(auto&c:x)c=canoncol(c,r);sort(x.begin(),x.end());return x;}
struct Stats{uint64_t prefixes=0,supports=0,tried=0,valid=0,kept=0;array<uint64_t,N+1> bySupport{};array<int,N+1> best{};};
vector<Mat> advance(const vector<Mat>& prev,int r,Stats& st){unordered_set<Mat,HashMat> next;for(const Mat& old:prev){++st.prefixes;Base base=makeBase(old,r-1);Mat pad=old;pad.resize(min(N,int(old.size())+4),repeated(3,r-1));unordered_set<Mat,HashMat> seen;for(int k=2;k<=4;k++){vector<int> so;vector<vector<int>> all;supports(pad,k,0,so,all);for(const auto&su:all){if(r>1&&su[0]>=int(old.size()))continue;int fresh=max(0,su.back()+1-int(old.size()));if(int(old.size())+fresh<=r)continue;++st.supports;for(const auto&pat:patterns[k]){Mat x=append(old,r,su,pat,fresh);if(excess(privateCounts(x,r),r)>4*(T-r))continue;if(!seen.insert(x).second)continue;++st.tried;array<U,N> z{};if(!extend(base,su,pat,fresh,z))continue;++st.valid;next.insert(orbit(x,r));}}}}st.kept=next.size();vector<Mat> result(next.begin(),next.end());sort(result.begin(),result.end());return result;}
void printStats(int r,const Stats& s){cout<<"RANK "<<r<<" prefixes="<<s.prefixes<<" supports="<<s.supports<<" tried="<<s.tried<<" valid="<<s.valid<<" kept="<<s.kept<<endl;}
void prepare(const string& path,int upto){vector<Mat> prev(1);for(int r=1;r<=upto;r++){initOrbit(r);Stats s;prev=advance(prev,r,s);printStats(r,s);}ofstream out(path);if(!out)throw runtime_error("cannot write prefixes");out<<upto<<" "<<prev.size()<<"\n";for(const auto&x:prev){out<<x.size();for(auto c:x)out<<" "<<c;out<<"\n";}cout<<"PREPARED "<<prev.size()<<endl;}
vector<Mat> read(const string& path,int& r){ifstream in(path);size_t n;in>>r>>n;if(!in||r<1||r>4||n==0)throw runtime_error("bad prefix header");vector<Mat> v;for(size_t j=0;j<n;j++){int p;in>>p;if(p<=r||p>N)throw runtime_error("bad prefix size");Mat x(p);for(auto&c:x){unsigned a;in>>a;if(a>=(1U<<(3*r)))throw runtime_error("bad prefix column");c=Col(a);}if(!in||!is_sorted(x.begin(),x.end()))throw runtime_error("bad prefix row");for(Col c:x){if(c==repeated(3,r)||canoncol(c,r)!=c)throw runtime_error("bad column normalization");for(int a=0;a<r;a++)if(abs(coeff(c,r,a))>3)throw runtime_error("bad digit");}v.push_back(move(x));}string junk;if(in>>junk)throw runtime_error("trailing prefix data");if(!is_sorted(v.begin(),v.end())||adjacent_find(v.begin(),v.end())!=v.end())throw runtime_error("bad prefix ordering");return v;}
void check(const string& path,int shard,int shards){int r;auto prev=read(path,r);if(r!=4||shard<0||shard>=shards||shards<1)throw runtime_error("bad final shard");size_t lo=prev.size()*shard/shards,hi=prev.size()*(shard+1)/shards;Stats st;Roots root;for(size_t ix=lo;ix<hi;ix++){const Mat&old=prev[ix];++st.prefixes;auto oldPriv=privateCounts(old,4);Base base=makeBase(old,4);Mat pad=old;if(pad.size()<N)pad.push_back(repeated(3,4));for(int k=2;k<=4;k++){vector<int> so;vector<vector<int>> all;supports(pad,k,0,so,all);for(const auto&su:all){if(su[0]>=int(old.size()))continue;int fresh=max(0,su.back()+1-int(old.size())),p=old.size()+fresh;if(p<=5)continue;auto rem=oldPriv;for(int i:su)if(i<int(old.size())){int last=-1,nz=0;for(int j=0;j<4;j++)if(coeff(old[i],4,j)){last=j;++nz;}if(nz==1)--rem[last];}if(excess(rem,4))continue;++st.supports;for(const auto&pat:patterns[k]){++st.tried;array<U,N> z{};if(!extend(base,su,pat,fresh,z))continue;++st.valid;++st.bySupport[p];int val=deficit(z,p,root);st.best[p]=max(st.best[p],val);int bound=p==6?30:p==7?34:35;if(val>bound){cerr<<"COUNTEREXAMPLE support="<<p<<" defect="<<val<<" rows=";Mat x=append(old,5,su,pat,fresh);for(int j=0;j<5;j++){cerr<<" [";for(Col c:x)cerr<<coeff(c,5,j)<<",";cerr<<"]";}cerr<<endl;throw runtime_error("quadratic bound failed");}}}}}printStats(5,st);cout<<"SHARD "<<shard<<" "<<shards<<" "<<prev.size()<<" "<<lo<<" "<<hi<<"\n";for(int p=6;p<=N;p++)cout<<"SUPPORT "<<p<<" "<<st.bySupport[p]<<" "<<st.best[p]<<"\n";cout<<"RESIDUAL_PASS"<<endl;}
void selftest(){for(int d=2;d*d<=P;d++)assert(P%d);for(int a=0;a<P;a+=31)for(int b=0;b<P;b+=37){U x=repeat(a),y=repeat(b);assert(plusP(x,y)==repeat((a+b)%P));assert(minusP(x,y)==repeat(mod(a-b)));assert(negP(x)==repeat(mod(-a)));}for(int a=0;a<P;a+=127)for(int b=0;b<P;b+=131){U x=0,y=0,ap=0,am=0,an=0;for(int j=0;j<8;j++){int u=(a+997*j)%P,v=(b+1531*j)%P;x|=U(u)<<(16*j);y|=U(v)<<(16*j);ap|=U(mod(u+v))<<(16*j);am|=U(mod(u-v))<<(16*j);an|=U(mod(-u))<<(16*j);}assert(plusP(x,y)==ap);assert(minusP(x,y)==am);assert(negP(x)==an);}Roots r;array<U,N> z{};z[0]=1;z[1]=U(1)<<16;assert(deficit(z,2,r)==0);z[1]=2;assert(deficit(z,2,r)==2);z[1]=3;assert(deficit(z,2,r)==1);cout<<"SELFTEST_PASS"<<endl;}
int main(int argc,char**argv){try{initPatterns();selftest();if(argc==2&&string(argv[1])=="selftest")return 0;if(argc>=3&&string(argv[1])=="prepare"){int r=argc>3?stoi(argv[3]):4;if(r<1||r>4)throw runtime_error("bad rank");prepare(argv[2],r);return 0;}if(argc==5&&string(argv[1])=="check"){check(argv[2],stoi(argv[3]),stoi(argv[4]));return 0;}throw runtime_error("usage: selftest | prepare PATH [rank] | check PATH SHARD SHARDS");}catch(const exception&e){cerr<<e.what()<<endl;return 1;}}
