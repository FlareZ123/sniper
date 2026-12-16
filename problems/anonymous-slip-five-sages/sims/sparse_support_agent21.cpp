// Exact size-ten sparse-color support census, with monochromatic-packing and parity cuts.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std; using U=__uint128_t;using View=array<int,3>;using Seat=array<int,5>;
const U all=(U(1)<<100)-1;U N[100],rowMask[120],rowNeighbors[120],viewRows[100],ep;int H[120];vector<array<int,5>>R;vector<View>V;vector<pair<int,int>>conf;vector<array<int,100>> perms;vector<int> chosen;
uint64_t nodes=0,leaves=0,capacity=0,paritypass=0,coverpass=0,orbits=0;uint64_t cap=0;bool aborted=false;int anchor,mode;ofstream fout;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(U x){assert(x);return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}U bit(int i){return U(1)<<i;}int pop(U&x){int j=first(x);x&=x-1;return j;}
struct Hash{size_t operator()(U x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ull);}};unordered_set<U,Hash> seen;
struct DSU{int p[100],r[100],val[100];DSU(){iota(p,p+100,0);fill(r,r+100,0);fill(val,val+100,0);}int root(int x){if(p[x]==x)return x;int a=p[x];p[x]=root(a);val[x]^=val[a];return p[x];}bool link(int x,int y,int z){int a=root(x),b=root(y);z^=val[x]^val[y];if(a==b)return z==0;if(r[a]<r[b])swap(a,b);p[b]=a;val[b]=z;if(r[a]==r[b])r[a]++;return true;}};
bool packing(U need,U avail){if(!need)return true;U opts=0;int best=121;for(U u=need;u;){int v=pop(u);U a=avail&viewRows[v];int m=pc(a);if(!m)return false;if(m<best){best=m;opts=a;if(m==1)break;}}for(U a=opts;a;){int j=pop(a);if(packing(need&~rowMask[j],avail&~rowNeighbors[j]))return true;}return false;}
// All two extremal one-C rows for each tight C view must be mutually disjoint outside C.
bool packing1(U need,U used,U avail,U C){if(!need)return true;int v=-1,best=121;U opt=0;for(U u=need;u;){int i=pop(u);U a=avail&viewRows[i];int m=pc(a);if(m<2)return false;if(m<best){best=m;v=i;opt=a;}}for(U a=opt;a;){int i=pop(a);U x=rowMask[i]&~C;if(x&used)continue;for(U b=a;b;){int j=pop(b);U y=rowMask[j]&~C;if(y&(used|x))continue;U nu=used|x|y;U av=avail;for(U z=av;z;){int k=pop(z);if(rowMask[k]&nu)av&=~bit(k);}if(packing1(need&~bit(v),nu,av,C))return true;}}return false;}
void emit(U C){++leaves;U tight0=0,tight1=0,zeroRows=0,oneRows=0;for(int j=0;j<120;j++){if(H[j]==0)zeroRows|=bit(j);if(H[j]==1)oneRows|=bit(j);}for(int i=0;i<100;i++){int count[5]={},c=bool(C&bit(i));for(U z=viewRows[i];z;){int j=pop(z);count[H[j]-c]++;}for(int q=0;q<5;q++)if(count[q]>5-q)return;if(count[0]==5)(c?tight1:tight0)|=bit(i);}++capacity;
 // Only one representative under full label permutation and row reversal. The set
 // contains all previously processed normalized images, even if a later cut fails.
 if(seen.count(C))return;U canon=C;for(auto&p:perms){U t=0;for(int j:chosen)t|=bit(p[j]);if((t&bit(anchor))&&(!mode||!(t&ep))){seen.insert(t);canon=min(canon,t);}}assert(seen.count(C));++orbits;
 DSU d;for(auto[i,j]:conf)if(H[i]==H[j]){U a=(rowMask[i]&~rowMask[j])&~C,b=(rowMask[j]&~rowMask[i])&~C;assert(pc(a)==pc(b));if(!a)return;if(pc(a)==1&&!d.link(first(a),first(b),1))return;}
 // Any canceled weighted equation that becomes identically zero under parity is impossible.
 for(auto[i,j]:conf)if(H[i]==H[j]){U a=(rowMask[i]&~rowMask[j])&~C,b=(rowMask[j]&~rowMask[i])&~C;int coef[100]={},z=0;for(U x=a;x;){int v=pop(x),r=d.root(v);coef[r]+=d.val[v]?-1:1;z+=d.val[v];}for(U x=b;x;){int v=pop(x),r=d.root(v);coef[r]-=d.val[v]?-1:1;z-=d.val[v];}if(!z&&all_of(coef,coef+100,[](int a){return a==0;}))return;}
 ++paritypass;if(!packing(tight0,zeroRows)||!packing1(tight1,0,oneRows,C))return;++coverpass;
 for(U x=canon;x;)fout<<pop(x)<<' ';fout<<'\n';if(coverpass%1000==0)fout.flush();
}
void extend(U avail,int k,U C){if(!k){emit(C);return;}while(avail){int i=pop(avail);if(pc(avail)<k-1)break;chosen.push_back(i);for(U x=viewRows[i];x;)H[pop(x)]++;extend(avail,k-1,C|bit(i));for(U x=viewRows[i];x;)H[pop(x)]--;chosen.pop_back();}}
void dfs(U unc,U avail,int k,U C){++nodes;if(cap&&nodes>cap){aborted=true;return;}if(nodes%10000000==0)cerr<<"nodes "<<nodes<<" leaves "<<leaves<<" capacity "<<capacity<<" orbits "<<orbits<<" parity "<<paritypass<<" packing "<<coverpass<<endl;if(!unc){extend(avail,k,C);return;}if(!k)return;int n=pc(unc),hist[22]={},gain[100],maxgain=0;for(U x=avail;x;){int i=pop(x),g=pc(N[i]&unc);gain[i]=g;hist[g]++;maxgain=max(maxgain,g);}if(maxgain*k<n)return;int t=k,s=0;for(int g=maxgain;g>0&&t;g--){int a=min(t,hist[g]);s+=a*g;t-=a;}if(s<n)return;
 int deg=101;U options=0;for(U x=unc;x;){int i=pop(x);U o=N[i]&avail;int m=pc(o);if(!m)return;if(m<deg){deg=m;options=o;}}
 // Greedy packing of uncovered demands whose available-neighbor sets are disjoint.
 U used=options;int pack=1;for(U x=unc;x;){int i=pop(x);U o=N[i]&avail;if(!(o&used)){used|=o;if(++pack>k)return;}}
 vector<pair<int,int>>g;for(U x=options;x;){int i=pop(x);g.push_back({gain[i],i});}sort(g.rbegin(),g.rend());for(auto[a,i]:g){avail&=~bit(i);chosen.push_back(i);for(U x=viewRows[i];x;)H[pop(x)]++;dfs(unc&~N[i],avail,k-1,C|bit(i));for(U x=viewRows[i];x;)H[pop(x)]--;chosen.pop_back();if(aborted)return;}
}
void setup(){Seat p{0,1,2,3,4};vector<array<View,5>> raw;vector<Seat> P;map<View,int> id;do{P.push_back(p);array<View,5>a;for(int j=0;j<5;j++){a[j]={j?p[j-1]:5,p[j],j<4?p[j+1]:5};id.emplace(a[j],0);}raw.push_back(a);}while(next_permutation(p.begin(),p.end()));int n=0;for(auto&[v,i]:id){i=n++;V.push_back(v);}assert(n==100);for(auto a:raw){array<int,5>s;int r=R.size();for(int j=0;j<5;j++){s[j]=id[a[j]];rowMask[r]|=bit(s[j]);viewRows[s[j]]|=bit(r);}R.push_back(s);for(int x:s)for(int y:s)if(x!=y)N[x]|=bit(y);}for(int i=0;i<120;i++)for(int j=0;j<120;j++)if(rowMask[i]&rowMask[j]){rowNeighbors[i]|=bit(j);if(j<i)conf.push_back({i,j});}assert(conf.size()==1260);for(int i=0;i<100;i++){bool end=V[i][0]==5||V[i][2]==5;if(end)ep|=bit(i);assert(pc(N[i])==(end?21:18)&&pc(viewRows[i])==6);}for(auto p:P)for(int rev=0;rev<2;rev++){array<int,100> q;for(int i=0;i<100;i++){View v=V[i];for(int&x:v)if(x<5)x=p[x];if(rev)reverse(v.begin(),v.end());q[i]=id.at(v);}perms.push_back(q);}anchor=mode?id.at({0,1,2}):id.at({5,0,1});}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):10;mode=argc>2?atoi(argv[2]):0;if(argc>3)cap=strtoull(argv[3],nullptr,10);assert(k>=1&&k<=100);setup();fout.open("sparse"+to_string(k)+"-"+to_string(mode)+".txt");assert(fout);chosen={anchor};for(U x=viewRows[anchor];x;)H[pop(x)]++;dfs(all&~N[anchor],(mode?all&~ep:all)&~bit(anchor),k-1,bit(anchor));cout<<"k "<<k<<" mode "<<mode<<" "<<(aborted?"UNKNOWN":"COMPLETE")<<" nodes "<<nodes<<" leaves "<<leaves<<" capacity "<<capacity<<" orbits "<<orbits<<" parity "<<paritypass<<" packing "<<coverpass<<" seen "<<seen.size()<<endl;}
