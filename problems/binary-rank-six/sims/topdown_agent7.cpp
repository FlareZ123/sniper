// Independent top-down rank-six rectangle-rank enumeration, Agent 7.
// Build: g++ -O3 -march=native -std=c++17 topdown_agent7.cpp -o topdown
// Run: ./topdown 13 > exceptions.txt
// Bit x-1 denotes nonzero cube point x, x=1..63.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <map>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;using Mask=uint64_t;using Vec=array<int,6>;
int inv[17];int rk(Mask m){int B[6][6]{};int r=0;while(m){int x=__builtin_ctzll(m)+1;m&=m-1;int v[6];for(int j=0;j<6;j++)v[j]=x>>j&1;for(int j=0;j<6;j++)if(v[j]){if(!B[j][j]){int z=inv[v[j]];for(int k=j;k<6;k++)B[j][k]=v[k]*z%17;if(++r==6)return 6;break;}int z=v[j];for(int k=j;k<6;k++)v[k]=(v[k]-z*B[j][k]+272)%17;}}return r;}
void sums(Vec a,array<Mask,169>&S){S.fill(0);int p[64]{};for(int x=1;x<64;x++){p[x]=p[x&(x-1)]+a[__builtin_ctz((unsigned)x)];S[p[x]+84]|=Mask(1)<<(x-1);}}
struct Form{Vec a;int q;Mask mask,ones;};
vector<Form> forms;vector<pair<Vec,int>> sorted_forms;unordered_map<Mask,int> weight;vector<Mask> hs,allm;
struct FlatSet {vector<Mask> keys=vector<Mask>(1<<20);size_t n=0;
static Mask mix(Mask x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
bool count(Mask x)const{size_t m=keys.size()-1,i=mix(x)&m;while(keys[i]&&keys[i]!=x)i=(i+1)&m;return keys[i]==x;}
pair<int,bool> put(Mask x){assert(x);size_t m=keys.size()-1,i=mix(x)&m;while(keys[i]&&keys[i]!=x)i=(i+1)&m;if(keys[i]==x)return {0,false};keys[i]=x;++n;return {0,true};}
pair<int,bool> insert(Mask x){if((n+1)*5>keys.size()*4){auto old=move(keys);keys.assign(old.size()*2,0);n=0;for(Mask y:old)if(y)put(y);}return put(x);}size_t size()const{return n;}};
FlatSet seen,orbit_seen;long long nodes=0,large=0,hard=0;int K=13;
// Necessary condition for binary rank >= K: every nonzero linear functional
// has at least K-9 nonzero coordinates, because b_5=9.
bool small_support(Mask m){int p=__builtin_popcountll(m);for(Mask h:hs){if(__builtin_popcountll(h)<p-(K-10))break;if(__builtin_popcountll(m&~h)<=K-10)return true;}return false;}
Mask bits[6],ab[6][6],ba[6][6];
Mask sw(Mask m,int i,int j){if(i==j)return m;if(i>j)swap(i,j);int d=(1<<j)-(1<<i);return (m&~(ab[i][j]|ba[i][j]))|((m&ab[i][j])<<d)|((m&ba[i][j])>>d);}
using Sig=array<int,6>;
Mask canon(Mask m){m<<=1;array<Sig,6>s{};int w[6];for(int i=0;i<6;i++)w[i]=__builtin_popcountll(m&bits[i]);for(int i=0;i<6;i++){s[i][0]=w[i];int z=1;for(int j=0;j<6;j++)if(i!=j)s[i][z++]=64*w[j]+__builtin_popcountll(m&bits[i]&bits[j]);sort(s[i].begin()+1,s[i].end());}
 for(int i=0;i<6;i++){int j=min_element(s.begin()+i,s.end())-s.begin();if(j!=i){swap(s[i],s[j]);m=sw(m,i,j);}}
 Mask best=m;auto rec=[&](auto&&self,Mask x,int i)->void{if(i==6){best=min(best,x);return;}int j=i;while(j<6&&s[j]==s[i])j++;if(j==i+1){self(self,x,i+1);return;}for(int k=i;k<j;k++){Mask y=sw(x,i,k);if(k>i&&y==x)continue;self(self,y,i+1);}};rec(rec,m,0);return best>>1;
}
vector<int> basis(Mask m){vector<int>b;Mask bm=0;for(int j=0;j<63&&b.size()<6;j++)if(m>>j&1&&rk(bm|(Mask(1)<<j))>(int)b.size()){bm|=Mask(1)<<j;b.push_back(j+1);}assert(b.size()==6);return b;}
void dfs(Mask m){if(!seen.insert(m).second)return;m=canon(m);if(!orbit_seen.insert(m).second)return;if(__builtin_popcountll(m)<K||small_support(m))return;
 nodes++;
 if(nodes%10000==0)cerr<<"nodes="<<nodes<<" large="<<large<<" hard="<<hard<<" seen="<<seen.size()<<" orbit="<<orbit_seen.size()<<endl;
 vector<int>ids;for(int i=0;i<(int)forms.size();i++)if((m&~forms[i].mask)==0)ids.push_back(i);
 if(ids.size()>(size_t)__builtin_popcountll(m))return;
 if(ids.size()>=K){large++;auto b=basis(m);Mask cols=0;for(int i:ids){auto f=forms[i];int y=0;for(int j=0;j<6;j++)if(f.ones>>(b[j]-1)&1)y|=1<<j;assert(y);cols|=Mask(1)<<(y-1);}assert(__builtin_popcountll(cols)==(int)ids.size());
 if(!small_support(cols)){hard++;cout<<m<<" "<<cols<<" "<<__builtin_popcountll(m)<<" "<<ids.size()<<"\n";if(hard<=20)cerr<<"HARD "<<__builtin_popcountll(m)<<","<<ids.size()<<endl;}}
 unordered_set<Mask> next;for(Mask h:allm){Mask a=m&h;if(a!=m&&__builtin_popcountll(a)>=K&&!seen.count(a))next.insert(a);}vector<Mask> v(next.begin(),next.end());sort(v.begin(),v.end(),[](Mask a,Mask b){int x=__builtin_popcountll(a),y=__builtin_popcountll(b);return x!=y?x>y:a<b;});for(Mask a:v)dfs(a);
}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):13;assert(K>=13&&K<=17);for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 array<Mask,169>S;unordered_set<Mask> H;for(int a=-6;a<=6;a++)for(int b=a;b<=6;b++)
 for(int c=b;c<=6;c++)for(int d=c;d<=6;d++)for(int e=d;e<=6;e++)for(int f=e;f<=6;f++){
  Vec v{a,b,c,d,e,f};int g=0;for(int z:v)g=gcd(g,z);if(g!=1)continue;sums(v,S);if(rk(S[84])!=5)continue;do{sums(v,S);H.insert(S[84]);}while(next_permutation(v.begin(),v.end()));}
 hs.assign(H.begin(),H.end());sort(hs.begin(),hs.end(),[](Mask a,Mask b){return __builtin_popcountll(a)>__builtin_popcountll(b);});assert(hs.size()==28875);
 unordered_map<Mask,int> ranks;long long candidates=0;
 for(int a=-14;a<=14;a++)for(int b=a;b<=14;b++)for(int c=b;c<=14;c++)for(int d=c;d<=14;d++)for(int e=d;e<=14;e++)for(int f=e;f<=14;f++){
 Vec v{a,b,c,d,e,f};int g=0;for(int z:v)g=gcd(g,z);if(!g)continue;sums(v,S);for(int q=1;q<=14;q++)if(gcd(g,q)==1){Mask m=S[84]|S[q+84];if(__builtin_popcountll(m)<K)continue;candidates++;auto it=ranks.find(m);if(it==ranks.end())it=ranks.emplace(m,rk(m)).first;if(it->second!=6)continue;sorted_forms.push_back({v,q});}}
 cerr<<"k="<<K<<" candidate="<<candidates<<" sorted forms="<<sorted_forms.size()<<" masks="<<ranks.size()<<endl;
 for(auto[v,q]:sorted_forms){do{sums(v,S);Mask m=S[84]|S[q+84];forms.push_back({v,q,m,S[q+84]});weight[m]++;}while(next_permutation(v.begin(),v.end()));}
 for(auto [m,w]:weight)if(!small_support(m))allm.push_back(m);
 cerr<<"expanded forms="<<forms.size()<<" unique masks="<<weight.size()<<" surviving="<<allm.size()<<endl;
 for(int i=0;i<6;i++)for(int x=0;x<64;x++)if(x>>i&1)bits[i]|=Mask(1)<<x;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){ab[i][j]=bits[i]&~bits[j];ba[i][j]=bits[j]&~bits[i];}
 vector<Mask> seeds;for(auto[v,q]:sorted_forms){sums(v,S);Mask m=S[84]|S[q+84];if(__builtin_popcountll(m)>=K&&!small_support(m))seeds.push_back(m);}sort(seeds.begin(),seeds.end(),[](Mask a,Mask b){return __builtin_popcountll(a)>__builtin_popcountll(b);});cerr<<"seeds="<<seeds.size()<<endl;
 dfs((Mask(1)<<63)-1);
 cerr<<"DONE nodes="<<nodes<<" large="<<large<<" hard="<<hard<<" seen="<<seen.size()<<" orbit="<<orbit_seen.size()<<endl;
}
