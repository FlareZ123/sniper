#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;
using Graph=array<U,12>;
int pc(U x){return __builtin_popcount(x);} int low(U x){return __builtin_ctz(x);}
bool con(const Graph&a,U s){if(!s)return false;U w=s&-s,t=w;while(t){int i=low(t);t&=t-1;U u=a[i]&s&~w;w|=u;t|=u;}return w==s;}
Graph decode(L g,int n){Graph a{};int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(g>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
L encode(const Graph&a,const vector<int>&p){L v=0;int k=0;for(int j=1;j<(int)p.size();j++)for(int i=0;i<j;i++,k++)if(a[p[j]]>>p[i]&1)v|=1ull<<k;return v;}
L canon(const Graph&a,int n){vector<int> c(n),d(n);for(int i=0;i<n;i++)c[i]=pc(a[i]);while(true){vector<pair<L,int>> v;for(int i=0;i<n;i++){L s=L(c[i])<<40; for(U b=a[i];b;b&=b-1)s+=1ull<<(4*c[low(b)]);v.push_back({s,i});}sort(v.begin(),v.end());int k=0;for(int j=0;j<n;j++){if(j&&v[j].first!=v[j-1].first)k++;d[v[j].second]=k;}if(d==c)break;c=d;}
 vector<vector<int>> cells(n);for(int i=0;i<n;i++)cells[c[i]].push_back(i);vector<int> p;L ans=~0ull;auto rec=[&](auto&&self,int i)->void{if(i==n){ans=min(ans,encode(a,p));return;}if(cells[i].empty()){self(self,i+1);return;}auto z=cells[i];do{p.insert(p.end(),z.begin(),z.end());self(self,i+1);p.resize(p.size()-z.size());}while(next_permutation(z.begin(),z.end()));};rec(rec,0);return ans;}
bool triangle(const Graph&a,U s){for(U b=s;b;b&=b-1){int u=low(b);U c=a[u]&b;for(U d=c;d;d&=d-1)if(a[low(d)]&d)return true;}return false;}
vector<L> generate(int n){vector<L> cur{0};for(int m=2;m<=n;m++){unordered_set<L> out;for(L g:cur){Graph a=decode(g,m-1);U av=0;for(int i=0;i<m-1;i++)if(pc(a[i])<5)av|=1u<<i;for(U s=av;s;s=(s-1)&av)if(pc(s)<=5&&!triangle(a,s)){Graph b=a;b[m-1]=s;for(U t=s;t;t&=t-1)b[low(t)]|=1u<<(m-1);out.insert(canon(b,m));}}cur.assign(out.begin(),out.end());sort(cur.begin(),cur.end());cerr<<"generation "<<m<<" "<<cur.size()<<endl;}return cur;}
bool noK4pair(const Graph&a,U s){for(U t=s;t;t&=t-1)if(a[low(t)]&t)return false;return true;}
bool sep(const Graph&a,int n){U all=(1u<<n)-1;for(int i=0;i<n;i++){if(!con(a,all^(1u<<i)))return true;for(int j=i+1;j<n;j++)if(a[i]>>j&1){U s=(1u<<i)|(1u<<j);if(!con(a,all^s))return true;for(int k=j+1;k<n;k++)if((a[i]&a[j])>>k&1)if(!con(a,all^(s|(1u<<k))))return true;}}return false;}
bool cm2(const vector<U>&f,int n){if(f.empty())return false;Graph a{};U V=0;for(U s:f){V|=s;for(U t=s;t;t&=t-1)a[low(t)]|=s^(t&-t);}if(!con(a,V))return false;for(U t=V;t;t&=t-1){int i=low(t);Graph link{};for(U s:f)if(s>>i&1){U b=s^(1u<<i);int j=low(b),k=low(b^(1u<<j));link[j]|=1u<<k;link[k]|=1u<<j;}if(!con(link,a[i]))return false;}
 int ix[12][12]{},E=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]>>j&1)ix[i][j]=ix[j][i]=E++;array<L,66> basis{};int rk=0;assert(E<=64);for(U s:f){L x=0;for(U t=s;t;t&=t-1)for(U b=t&(t-1);b;b&=b-1)x^=1ull<<ix[low(t)][low(b)];while(x){int k=63-__builtin_clzll(x);if(basis[k])x^=basis[k];else{basis[k]=x;rk++;break;}}}return rk==E-pc(V)+1;}
bool legal(U s,U v,const Graph&e){U cov=0;for(U t=s;t;t&=t-1){int i=low(t);U b=e[i]&s;if(b)cov|=b|(1u<<i);}return cov&&!(s&v&~cov);}
void add(U s,U&v,Graph&e){v|=s;for(U t=s;t;t&=t-1)e[low(t)]|=s^(t&-t);}
bool replay(const vector<U>&f,const vector<int>&ord){if(ord.size()!=f.size())return false;vector<bool> used(f.size());for(int i=0;i<(int)ord.size();i++){if(used[ord[i]])return false;used[ord[i]]=true;if(!i)continue;U x=f[ord[i]],old=0;vector<U> ridges;for(int j=0;j<i;j++){U w=x&f[ord[j]];old|=w;if(pc(w)==2)ridges.push_back(w);}if(ridges.empty())return false;U cover=0;for(U s:ridges)cover|=s;if(old&~cover)return false;}return true;}
bool greedy(const vector<U>&f,int start,int rev,vector<int>&ord){U v=0;Graph a{};vector<bool> used(f.size());ord.clear();ord.push_back(start);used[start]=true;add(f[start],v,a);while(ord.size()<f.size()){int chosen=-1;for(int j=0;j<(int)f.size();j++){int i=rev?f.size()-1-j:j;if(!used[i]&&legal(f[i],v,a)){chosen=i;break;}}if(chosen<0)return false;used[chosen]=true;ord.push_back(chosen);add(f[chosen],v,a);}return true;}
struct Stats{L pairs=0,roots=0,packing=0,separators=0,voids=0,nonCM=0,shells=0,facets=0,residual=0;void print(int n,size_t i,size_t total){cerr<<"n="<<n<<" graphs="<<i<<"/"<<total<<" pairs="<<pairs<<" roots="<<roots<<" packing="<<packing<<" separators="<<separators<<" void="<<voids<<" nonCM="<<nonCM<<" shells="<<shells<<" facets="<<facets<<" residual="<<residual<<endl;}};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):8;assert(n>=3&&n<=9);auto graphs=generate(n);U all=(1u<<n)-1;Stats st;for(size_t gi=0;gi<graphs.size();gi++){L g=graphs[gi];Graph a=decode(g,n);vector<U> small,base,mids,Rs;U av=0;for(int i=0;i<n;i++)if(pc(a[i])<=4)av|=1u<<i;for(U s=1;s<=all;s++){if((s&av)==s&&pc(s)<=3&&!triangle(a,s))Rs.push_back(s);if(con(a,s)){if(pc(s)<=3)small.push_back(s);if(pc(s)==n-3)base.push_back(s);if(pc(s)>=4&&pc(s)<=n-4)mids.push_back(s);}}
 vector<array<U,12>> forb(Rs.size());for(size_t i=0;i<Rs.size();i++)for(U s:small)if(s&Rs[i])for(U t=s;t;t&=t-1)forb[i][low(t)]|=s;
 for(size_t i=0;i<Rs.size();i++){U R=Rs[i];for(size_t j=i;j<Rs.size();j++){U S=Rs[j];if(!noK4pair(a,R&S))continue;bool ok=true;U av2=av;for(U t=R&S;t;t&=t-1){int v=low(t);if(pc(a[v])>3){ok=false;break;}if(pc(a[v])==3)av2&=~(1u<<v);}if(!ok)continue;for(U t=av2;t;t&=t-1){int v=low(t);if((forb[i][v]&S)||((R|S)>>v&1&&pc(a[v])==4))av2&=~(1u<<v);}if(!av2)continue;st.pairs++;
 for(U T=av2;T;T=(T-1)&av2){if(T<S||pc(T)>3||triangle(a,T)||!noK4pair(a,R&T)||!noK4pair(a,S&T))continue;st.roots++;
 bool pack=false;for(U w:mids)if((w&R)&&(w&S)&&(w&T)){U z=all^w;if((z&R)&&(z&S)&&(z&T)&&con(a,z)){pack=true;break;}}if(pack){st.packing++;continue;}
 Graph G=a;U rr[3]{R,S,T};for(int k=0;k<3;k++){G[n+k]=rr[k]|((((1u<<3)-1)<<(n))^(1u<<(n+k)));for(U t=rr[k];t;t&=t-1)G[low(t)]|=1u<<(n+k);}assert(all_of(G.begin(),G.begin()+n+3,[](U x){return pc(x)<=5;}));if(sep(G,n+3)){st.separators++;continue;}
 vector<U> f;for(U b:base)if((b&R)&&(b&S)&&(b&T))f.push_back(all^b);sort(f.begin(),f.end());if(f.empty()){st.voids++;continue;}vector<int> ord;bool shell=greedy(f,0,0,ord);if(!shell){if(!cm2(f,n)){st.nonCM++;continue;}for(int k=0;k<(int)f.size()&&!shell;k++)for(int rev=0;rev<2&&!shell;rev++)shell=greedy(f,k,rev,ord);}if(shell){assert(replay(f,ord));st.shells++;st.facets+=f.size();}else{st.residual++;cout<<"residual "<<g<<" "<<R<<" "<<S<<" "<<T<<" facets";for(U b:f)cout<<" "<<b;cout<<endl;}
 }}}
 if(gi%10000==9999)st.print(n,gi+1,graphs.size());}st.print(n,graphs.size(),graphs.size());}
