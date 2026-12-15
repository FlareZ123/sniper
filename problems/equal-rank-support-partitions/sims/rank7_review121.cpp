#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t; using V=std::array<int,6>;
constexpr int P=17;
int pc(U x){return __builtin_popcountll(x);} int inv[P];
U bit(int x){assert(x>0&&x<64);return 1ULL<<(x-1);}
std::pair<U,U> masks(const V& a){int sum[64]={};U zero=0,one=0;for(int x=1;x<64;x++){int j=__builtin_ctz(x),v=sum[x&(x-1)]+a[j];if(v>=P)v-=P;sum[x]=v;if(v==0)zero|=bit(x);if(v==1)one|=bit(x);}return {zero,one};}
int rank17(U x){int basis[6][6]={},n=0;while(x){int y=__builtin_ctzll(x)+1;x&=x-1;int v[6];for(int j=0;j<6;j++)v[j]=(y>>j)&1;for(int j=0;j<6;j++)if(v[j]){if(!basis[j][j]){int k=inv[v[j]];for(int l=j;l<6;l++)basis[j][l]=v[l]*k%P;n++;break;}int k=v[j];for(int l=j;l<6;l++)v[l]=(v[l]+P*P-k*basis[j][l])%P;}if(n==6)return n;}return n;}
std::vector<U> planes;
// Every F_17 homogeneous hyperplane, normal normalized by its first nonzero coordinate.
void genplanes(){std::unordered_set<U> seen;for(int lead=0;lead<6;lead++){V a{};a[lead]=1;std::function<void(int)> f=[&](int i){if(i==6){U z=masks(a).first;if(pc(z)>=5&&rank17(z)==5)seen.insert(z);return;}for(int k=0;k<P;k++){a[i]=k;f(i+1);}};f(lead+1);}planes.assign(seen.begin(),seen.end());std::sort(planes.begin(),planes.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});std::cout<<"projective rank-five planes "<<planes.size()<<std::endl;assert(planes.size()==28875);}
std::unordered_map<U,bool> memo;
bool cover(U s){if(pc(s)<=10)return true;auto it=memo.find(s);if(it!=memo.end())return it->second;for(U h:planes){U t=s&~h;if(pc(t)>31)continue;if(pc(t)<=5||rank17(t)<6)return memo[s]=true;}return memo[s]=false;}
struct Form {V a;U m;}; std::vector<Form> sorted,full;
void forms(){V a{};uint64_t tested=0,large=0;std::function<void(int,int)> f=[&](int i,int lo){if(i==6){if(std::count(a.begin(),a.end(),0)>2)return;tested++;auto [z,o]=masks(a);U s=z|o;if(pc(s)<11)return;large++;if(!cover(s))sorted.push_back({a,s});return;}for(int k=lo;k<P;k++){a[i]=k;f(i+1,k);}};f(0,0);for(auto t:sorted){do{auto [z,o]=masks(t.a);full.push_back({t.a,z|o});}while(std::next_permutation(t.a.begin(),t.a.end()));}std::cout<<"modular sorted tested "<<tested<<" large "<<large<<" noncoverable "<<sorted.size()<<" actual "<<full.size()<<std::endl;assert(tested==73644&&large==9835&&sorted.size()==39&&full.size()==1876);}
std::vector<std::array<int,64>> pm;
void genperms(){V p{0,1,2,3,4,5};do{std::array<int,64> m{};for(int x=1;x<64;x++)for(int i=0;i<6;i++)if(x>>i&1)m[x]|=1<<p[i];pm.push_back(m);}while(std::next_permutation(p.begin(),p.end()));}
U canon(U s){U best=s;for(const auto& p:pm){U t=0;for(U a=s;a;a&=a-1)t|=bit(p[__builtin_ctzll(a)+1]);best=std::min(best,t);}return best;}
std::vector<U> maximal(U t){std::vector<U> h;for(U p:planes){U q=p&t;if(pc(q)>=8)h.push_back(q);}std::sort(h.begin(),h.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});h.erase(std::unique(h.begin(),h.end()),h.end());std::vector<U> ans;for(U q:h){bool sub=false;for(U p:ans)if((q&p)==q){sub=true;break;}if(!sub)ans.push_back(q);}return ans;}
// Alternate capacity enumeration: build 14-point sets by monotone branching,
// rejecting every partial set once any hyperplane has 9 selected points.
struct Count{uint64_t nodes=0,legal=0,bad=0;};
Count capacity(U t){auto h=maximal(t);std::vector<int> xs;for(U a=t;a;a&=a-1)xs.push_back(__builtin_ctzll(a));int k=xs.size();std::vector<std::vector<int>> incidence(k);for(int i=0;i<k;i++)for(int j=0;j<(int)h.size();j++)if((h[j]>>xs[i])&1)incidence[i].push_back(j);std::vector<unsigned char> cnt(h.size());Count c;
 std::function<void(int,int,U)> dfs=[&](int i,int need,U chosen){c.nodes++;if(need==0){c.legal++;U sat=0;for(int j=0;j<(int)h.size();j++)if(cnt[j]==8)sat|=h[j];if((sat&chosen)!=chosen){c.bad++;std::cout<<"UNSATURATED "<<std::hex<<t<<" "<<chosen<<std::dec<<std::endl;}return;}if(k-i<need)return;for(int j=i;j<=k-need;j++){bool ok=true;for(int a:incidence[j])if(cnt[a]==8){ok=false;break;}if(!ok)continue;for(int a:incidence[j])cnt[a]++;dfs(j+1,need-1,chosen|(1ULL<<xs[j]));for(int a:incidence[j])cnt[a]--;}};
 dfs(0,14,0);return c;}
int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;genplanes();forms();std::unordered_set<U> pairm;uint64_t np=0,nt=0,ntlarge=0,ntbad=0;for(const auto& a:sorted)for(const auto& b:full){if(a.a==b.a)continue;U s=a.m&b.m;if(pc(s)<11||cover(s))continue;np++;pairm.insert(s);for(const auto& c:full){if(a.a==c.a||b.a==c.a)continue;nt++;U q=s&c.m;if(pc(q)<11)continue;ntlarge++;if(!cover(q)){ntbad++;if(ntbad<=5){std::cout<<"MODULAR TRIPLE "<<std::hex<<q<<std::dec<<" coeffs ";for(auto f:{a,b,c}){for(int j:f.a)std::cout<<j<<",";std::cout<<" / ";}std::cout<<std::endl;}}}}
 std::cout<<"pair count "<<np<<" masks "<<pairm.size()<<" triple checks "<<nt<<" large "<<ntlarge<<" failures "<<ntbad<<std::endl;if(ntbad)return 2;assert(np==835&&pairm.size()==829&&nt==1564790&&ntlarge==667791);genperms();std::set<U> classes;for(U s:pairm)classes.insert(canon(s));std::map<int,int> sizes;for(U s:classes)sizes[pc(s)]++;std::cout<<"classes "<<classes.size();for(auto [k,n]:sizes)std::cout<<" "<<k<<":"<<n;std::cout<<std::endl;assert(classes.size()==103&&sizes.size()==2&&sizes[23]==89&&sizes[27]==14);Count total;int n=0;for(U s:classes){auto c=capacity(s);total.nodes+=c.nodes;total.legal+=c.legal;total.bad+=c.bad;if(++n%10==0)std::cout<<"progress "<<n<<" nodes "<<total.nodes<<" legal "<<total.legal<<" bad "<<total.bad<<std::endl;}std::cout<<"TOTAL nodes "<<total.nodes<<" legal "<<total.legal<<" bad "<<total.bad<<std::endl;assert(total.legal==288&&total.bad==0);return total.bad?3:0;}
