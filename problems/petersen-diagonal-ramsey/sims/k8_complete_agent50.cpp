// C++17: exact completion census around a red K8, with complementary four-block high masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t; using W=uint64_t; using G=vector<U>; using A=array<int,10>;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);}
array<U,10> P{};
void init(){vector<int> s;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)s.push_back((1<<i)|(1<<j));for(int i=0;i<10;i++)for(int j=0;j<10;j++)if(!(s[i]&s[j]))P[i]|=1u<<j;}
void add(G&g,int i,int j){g[i]|=1u<<j;g[j]|=1u<<i;}
G co(G g){int n=g.size();for(int i=0;i<n;i++)g[i]^=((1u<<n)-1)^(1u<<i);return g;}
G append(G g,U r){int n=g.size();g.push_back(0);for(int i=0;i<n;i++)if(r>>i&1)add(g,i,n);return g;}
bool embed(const G&g,array<U,10> c,U used){if(used==1023)return true;int k=-1,best=100;for(int i=0;i<10;i++)if(!(used>>i&1)){int v=pc(c[i]);if(!v)return false;if(v<best){best=v;k=i;}}for(U u=c[k];u;u&=u-1){int x=ct(u);auto d=c;for(int i=0;i<10;i++)if(!(used>>i&1)&&i!=k){d[i]&=~(1u<<x);if(P[k]>>i&1)d[i]&=g[x];}if(embed(g,d,used|(1u<<k)))return true;}return false;}
bool hasP(const G&g){U c=0;for(int i=0;i<(int)g.size();i++)if(pc(g[i])>=3)c|=1u<<i;if(pc(c)<10)return false;array<U,10>d;d.fill(c);return embed(g,d,0);}
bool newP(const G&g){int x=g.size()-1;if(pc(g[x])<3)return false;U c=0;for(int i=0;i<x;i++)if(pc(g[i])>=3)c|=1u<<i;if(pc(c)<9)return false;array<U,10>d;d.fill(c);for(int i=1;i<10;i++)if(P[0]>>i&1)d[i]&=g[x];return embed(g,d,1);}
bool safeAppend(G&r,U m){auto g=append(r,m);if(newP(g)||newP(co(g)))return false;r=move(g);return true;}
bool mat(const G&g,U a,int k){if(!k)return true;if(pc(a)<2*k)return false;int x=ct(a);a^=1u<<x;for(U m=g[x]&a;m;m&=m-1)if(mat(g,a^(1u<<ct(m)),k-1))return true;return mat(g,a,k);}
bool c6(const G&g){int n=g.size();if(n<6)return false;for(int a=0;a<n;a++){auto f=[&](auto&&self,int x,int d,U seen)->bool{if(d==6)return g[x]>>a&1;for(U m=g[x]&~seen&~((1u<<a)-1);m;m&=m-1){int y=ct(m);if(self(self,y,d+1,seen|(1u<<y)))return true;}return false;};if(f(f,a,1,1u<<a))return true;}return false;}
bool k6(const G&g){int n=g.size();for(U s=0;s<(1u<<n);s++)if(pc(s)==6){bool ok=true;for(int i=0;i<n;i++)if((s>>i&1)&&((g[i]|(1u<<i))&s)!=s){ok=false;break;}if(ok)return true;}return false;}
W code(const G&g,const vector<int>&v){W a=0;int b=0,n=g.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if(g[v[i]]>>v[j]&1)a|=W(1)<<b;return a;}
W canoncode(const G&g){vector<int>v(g.size());for(int i=0;i<(int)v.size();i++)v[i]=i;W m=~W(0);do{m=min(m,code(g,v));}while(next_permutation(v.begin(),v.end()));return m;}
G decode(int n,W a){G g(n);int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if(a>>b&1)add(g,i,j);return g;}
vector<W> groups[8];
void genGroups(){groups[0]={0};groups[1]={0};const int expect[]={1,1,2,4,11,34,29,9};for(int n=2;n<=8;n++){set<W>s;for(W c:groups[n-1])for(U m=0;m<(1u<<(n-1));m++){auto g=append(decode(n-1,c),m);if(c6(g)||k6(g)||mat(co(g),(1u<<n)-1,3))continue;s.insert(canoncode(g));}if(n==8){assert(s.empty());break;}groups[n]={s.begin(),s.end()};assert((int)s.size()==expect[n]);}}
const int masks[10]={15,14,13,11,7,240,224,208,176,112};
G forcedBlue(const A&a){vector<int>m;for(int i=0;i<10;i++)for(int j=0;j<a[i];j++)m.push_back(masks[i]);G g(8+m.size());for(int i=0;i<(int)m.size();i++){for(int j=0;j<8;j++)if(!(m[i]>>j&1))add(g,8+i,j);for(int j=0;j<i;j++)if(pc(m[i]|m[j])>=4)add(g,8+i,8+j);}return g;}
bool canonical(const A&a){for(int i:{2,3,4,7,8,9})if(a[i]>a[i-1])return false;for(int i=0;i<5;i++){if(a[i]>a[i+5])break;if(a[i]<a[i+5])return false;}return true;}
struct Base{A a;G r;}; vector<Base> bases;W profiles[15]{},tested[15]{},counts[15]{};
void complete(const A&a,G b,int i,int off){if(i==10){int h=b.size()-8;tested[h]++;auto r=co(b);if(!hasP(b)&&!hasP(r)){counts[h]++;bases.push_back({a,move(r)});}return;}if(i%5==0||!a[i]){complete(a,b,i+1,off+a[i]);return;}for(auto c:groups[a[i]]){auto g=b,gr=co(decode(a[i],c));for(int j=0;j<a[i];j++)g[off+j]|=gr[j]<<off;complete(a,g,i+1,off+a[i]);}}
void gen(A&a,int i,int rest,int n){if(i==10){if(rest||!canonical(a)||!a[0])return;auto b=forcedBlue(a);if(hasP(b))return;profiles[n]++;for(int j=0;j<10;j++)if(j%5&&a[j]>7)return;complete(a,b,0,8);return;}for(int k=0;k<=rest;k++){a[i]=k;gen(a,i+1,rest-k,n);}}
vector<U> lowtypes(const Base&b){vector<int> hm;for(int i=0;i<10;i++)for(int j=0;j<b.a[i];j++)hm.push_back(masks[i]);vector<U> v;for(U m=0;m<256;m++)if(pc(m)<=2){U allowed=0;for(int i=0;i<(int)hm.size();i++)if(pc(m)<2||pc(m|hm[i])<4)allowed|=1u<<(i+8);for(U s=allowed;;s=(s-1)&allowed){auto r=b.r;if(safeAppend(r,m|s))v.push_back(m|s);if(!s)break;}}sort(v.begin(),v.end());return v;}
struct Search{
 G base;vector<U> v;vector<vector<unsigned char>> pairOK;vector<unsigned char> tri;int n,K,l,best=0;vector<int> chosen;W nodes[15]{},trials[15]{};G witness;
 Search(const Base&b):base(b.r),v(lowtypes(b)){n=base.size();K=v.size();l=22-n;pairOK.resize(K,vector<unsigned char>(K));for(int i=0;i<K;i++){auto r=append(base,v[i]);for(int j=i;j<K;j++){int c=0;auto q=r;if(safeAppend(q,v[j]))c|=1;q=r;if(safeAppend(q,v[j]|(1u<<n)))c|=2;pairOK[i][j]=pairOK[j][i]=c;}}if(n==12)tri.resize(size_t(K)*K*K*8);}
 bool triple(int i,int j,int k,int a,int b,int c){size_t key=(((size_t)i*K+j)*K+k)*8+(a|(b<<1)|(c<<2));auto&z=tri[key];if(z)return z==1;auto r=append(base,v[i]);r=append(r,v[j]|(U(a)<<n));bool ok=safeAppend(r,v[k]|(U(b)<<n)|(U(c)<<(n+1)));z=ok?1:2;return ok;}
 bool rec(const G&r,const vector<int>&cand){int d=chosen.size();nodes[d]++;best=max(best,d);if(d>=l){witness=r;return true;}for(int idx:cand){array<unsigned char,14> dom{};unsigned char rel[14][14]{};bool ok=true;for(int j=0;j<d;j++)dom[j]=pairOK[chosen[j]][idx];
 if(n==12){for(int j=0;j<d&&ok;j++)for(int k=j+1;k<d;k++){int a=(r[n+j]>>(n+k))&1,yes=0;for(int b=0;b<2;b++)if(dom[j]>>b&1)for(int c=0;c<2;c++)if(dom[k]>>c&1)if(triple(chosen[j],chosen[k],idx,a,b,c))yes|=1<<(2*b+c);if(!yes){ok=false;break;}rel[j][k]=yes;}}if(!ok)continue;
 vector<int> nc;for(int j:cand)if(j>=idx&&pairOK[idx][j])nc.push_back(j);
 auto assign=[&](auto&&self,int j,U m)->bool{if(j==d){trials[d]++;auto g=append(r,v[idx]|(m<<n));auto b=co(g);U avail=((1u<<(d+1))-1)<<n;if(mat(b,avail,3))return false;if((n!=12||d>=3)&&(newP(g)||newP(b)))return false;chosen.push_back(idx);if(rec(g,nc))return true;chosen.pop_back();return false;}
 for(int x=0;x<2;x++)if(dom[j]>>x&1){bool yes=true;if(n==12){for(int k=0;k<j;k++)if(!(rel[k][j]>>(2*((m>>k)&1)+x)&1)){yes=false;break;}if(!yes)continue;for(int k=j+1;k<d;k++)if(!(rel[j][k]>>(2*x)&dom[k])){yes=false;break;}}if(yes&&self(self,j+1,m|(U(x)<<j)))return true;}return false;};if(assign(assign,0,0))return true;
 }return false;}
 bool run(){vector<int>c(K);for(int i=0;i<K;i++)c[i]=i;return rec(base,c);}
};
int main(int argc,char**argv){init();genGroups();for(int h=4;h<=14;h++){A a{};gen(a,0,h,h);}const int ep[]={25,53,64,22,16,15,15,15,15,15,15};const int et[]={38,119,263,378,437,271,83,9,0,0,0};const int ec[]={38,119,205,56,11,1,0,0,0,0,0};for(int h=4;h<=14;h++){assert(profiles[h]==ep[h-4]);assert(tested[h]==et[h-4]);assert(counts[h]==ec[h-4]);cerr<<h<<" profiles "<<profiles[h]<<" tested "<<tested[h]<<" bases "<<counts[h]<<"\n";}assert(bases.size()==430);int lo=argc>1?stoi(argv[1]):1,hi=argc>2?stoi(argv[2]):430;assert(1<=lo&&lo<=hi&&hi<=430);for(int id=lo;id<=hi;id++){Search s(bases[id-1]);bool pass=s.run();cout<<id<<" "<<s.n-8<<" types="<<s.K<<" max="<<s.best<<" pass="<<pass<<" nodes=";for(int i=0;i<=s.best;i++)cout<<s.nodes[i]<<",";cout<<" trials=";for(int i=0;i<=s.best;i++)cout<<s.trials[i]<<",";cout<<endl;if(pass){for(U m:s.witness)cout<<m<<",";cout<<endl;return 1;}}return 0;}
