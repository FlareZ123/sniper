#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <functional>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=__uint128_t; using V=std::array<uint8_t,7>;
struct Hash { size_t operator()(U x) const {uint64_t a=x,b=x>>64;return a^(b*0x9e3779b97f4a7c15ULL);}};
int pc(U u){return __builtin_popcountll(u)+__builtin_popcountll(u>>64);} int ctz(U u){uint64_t a=u;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(u>>64));}
constexpr int P=37; constexpr U ALL=(U(1)<<127)-1;
U bit(int x){return U(1)<<(x-1);}
U mask(V a,int type=1){int sum[128]={};U m=0;for(int x=1;x<128;x++){int v=sum[x&(x-1)]+a[__builtin_ctz(x)];if(v>=P)v-=P;sum[x]=v;if(v<=type)m|=bit(x);}return m;}
int inv[P];
int rank2(U u){int bs[7]={},r=0;while(u){int x=ctz(u)+1;u&=u-1;while(x){int i=31-__builtin_clz(x);if(bs[i])x^=bs[i];else{bs[i]=x;r++;if(r==7)return r;break;}}}return r;}
struct Span{std::array<V,7> a{};int r=0;
 bool has(int x) const {int v[7];for(int j=0;j<7;j++)v[j]=(x>>j)&1;for(int j=0;j<7;j++)if(v[j]){if(!a[j][j])return false;int k=v[j];for(int l=j;l<7;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}return true;}
 void add(int x){int v[7];for(int j=0;j<7;j++)v[j]=(x>>j)&1;for(int j=0;j<7;j++)if(v[j]){if(!a[j][j]){int k=inv[v[j]];for(int l=j;l<7;l++)a[j][l]=v[l]*k%P;r++;return;}int k=v[j];for(int l=j;l<7;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}}
};
int rank37(U u){if(pc(u)<7)return pc(u);if(rank2(u)==7)return 7;Span s;while(u){s.add(ctz(u)+1);u&=u-1;if(s.r==7)break;}return s.r;}
std::unordered_map<U,std::vector<V>,Hash> masks; uint64_t tested=0,big=0;
void rec(V& a,int j,int lo){if(j==7){if(a[3]==0)return;tested++;U m=mask(a);if(pc(m)<13)return;big++;masks[m].push_back(a);return;}for(int k=lo;k<P;k++){a[j]=k;rec(a,j+1,k);}}
std::vector<U> simple;
void gen(){std::unordered_set<U,Hash> seen;V a{};std::function<void(int)> f=[&](int i){if(i==7){if(std::all_of(a.begin(),a.end(),[](int j){return j==0;}))return;U m=mask(a,0);if(pc(m)>=6)seen.insert(m);return;}for(int j=-1;j<=1;j++){a[i]=(j+P)%P;f(i+1);}};f(0);simple.assign(seen.begin(),seen.end());std::sort(simple.begin(),simple.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});}
uint64_t nodes=0;bool dfs(U u,Span a,Span b){nodes++;while(u){int x=ctz(u)+1;u&=u-1;if(a.has(x)||b.has(x))continue;if(a.r==6&&b.r==6)return false;if(a.r==6){b.add(x);continue;}if(b.r==6){a.add(x);continue;}Span aa=a;aa.add(x);if(dfs(u,aa,b))return true;if(b.r==0&&a.r==0)return false;b.add(x); }return true;}
uint64_t simplepass=0,dfscases=0;bool cover(U s){if(rank37(s)<7)return true;for(U h:simple){U t=s&~h;if(pc(t)>63)continue;if(pc(t)<=6||rank37(t)<7){simplepass++;return true;}}dfscases++;return dfs(s,Span{},Span{});}

struct Form{V a;U m;int orbit;};std::vector<Form> roots,all;
std::unordered_map<U,bool,Hash> memo;std::unordered_set<U,Hash> done;
int best=0;U bestmask=0;uint64_t intersections=0,large=0,noncover=0;
bool hard(U m){if(pc(m)<18)return false;auto it=memo.find(m);if(it!=memo.end())return it->second;return memo.emplace(m,!cover(m)).first->second;}
void printmask(U m){std::cout<<"points ";for(;m;m&=m-1)std::cout<<ctz(m)+1<<",";std::cout<<std::endl;}
std::unordered_set<U,Hash> four;
void search(U m,const std::vector<int>& cs){if(!done.insert(m).second)return;if((int)cs.size()<4)return;
 int contain=0;std::vector<std::pair<U,int>> next;for(int i:cs){U s=m&all[i].m;if(s==m){contain++;continue;}intersections++;if(pc(s)<18)continue;large++;if(!hard(s))continue;noncover++;next.push_back({s,i});}
 if(contain>=4){four.insert(m);}
 if(contain>best){best=contain;bestmask=m;std::cout<<"NEW best extras "<<best<<" points "<<pc(m)<<" done "<<done.size()<<std::endl;printmask(m);}
 if(contain+(int)next.size()<4)return;
 std::vector<int> pool;pool.reserve(contain+next.size());for(int i:cs){if((m&all[i].m)==m)pool.push_back(i);}for(auto [s,i]:next)pool.push_back(i);
 // Larger intersections first: useful to improve best early.
 std::sort(next.begin(),next.end(),[](auto a,auto b){return pc(a.first)>pc(b.first);});
 for(auto [s,i]:next)search(s,pool);
}

int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;gen();std::ifstream f("hard7.txt");while(f){V a{};int j=0,x;for(;j<7&&f>>x;j++)a[j]=x;if(j!=7)break;roots.push_back({a,mask(a),0});}
 std::sort(roots.begin(),roots.end(),[](auto a,auto b){return pc(a.m)!=pc(b.m)?pc(a.m)<pc(b.m):a.a<b.a;});
 for(int k=0;k<(int)roots.size();k++){auto a=roots[k];a.orbit=k;roots[k].orbit=k;do{all.push_back({a.a,mask(a.a),k});}while(std::next_permutation(a.a.begin(),a.a.end()));}
 std::cout<<"root "<<roots.size()<<" full "<<all.size()<<std::endl;uint64_t totaldone=0,totalmemo=0;
 for(auto a:roots){std::vector<int> cs;for(int i=0;i<(int)all.size();i++)if(all[i].orbit>=a.orbit)cs.push_back(i);done.clear();memo.clear();search(a.m,cs);totaldone+=done.size();totalmemo+=memo.size();if((a.orbit+1)%5==0||a.orbit>=210)std::cout<<"progress "<<a.orbit+1<<" size "<<pc(a.m)<<" best "<<best<<" masks "<<totaldone<<" memo "<<totalmemo<<" tests "<<intersections<<" large "<<large<<" hard "<<noncover<<" nodes "<<nodes<<std::endl;}
 std::ofstream out("four7.txt");for(U m:four){out<<(uint64_t)(m>>64)<<" "<<(uint64_t)m<<"\n";}std::cout<<"four masks "<<four.size()<<std::endl;
 std::cout<<"TOTAL best extras "<<best<<" masks "<<totaldone<<" memo "<<totalmemo<<" tests "<<intersections<<" large "<<large<<" hard "<<noncover<<" nodes "<<nodes<<std::endl;printmask(bestmask);
}
