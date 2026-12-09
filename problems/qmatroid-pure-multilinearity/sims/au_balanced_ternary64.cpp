#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <chrono>
using namespace std;
constexpr int Q=3,M=6,K=729,K2=K*K;
int pw[13]={1};
uint16_t ad[K][K],mu[K][K],ng[K],iv[K];
using V=array<int,2>;
int add(int a,int b){return ad[a][b];} int mul(int a,int b){return mu[a][b];} int sub(int a,int b){return add(a,ng[b]);}
int enc(V v){return v[0]+K*v[1];} V dec(int i){return {i%K,i/K};}
V vadd(V a,V b){return {add(a[0],b[0]),add(a[1],b[1])};} V sc(int s,V v){return {mul(s,v[0]),mul(s,v[1])};}
int det(V a,V b){return sub(mul(a[0],b[1]),mul(a[1],b[0]));}
int powf(int a,int e){int r=1;for(;e;e>>=1,a=mul(a,a))if(e&1)r=mul(r,a);return r;}
void init(){for(int i=1;i<=12;i++)pw[i]=3*pw[i-1];for(int a=0;a<K;a++)for(int b=0;b<K;b++){int s=0;for(int j=0;j<M;j++)s+=((a/pw[j]+b/pw[j])%3)*pw[j];ad[a][b]=s;}for(int a=0;a<K;a++)ng[a]=add(a,a);
 // Find a monic irreducible using the fact that a finite commutative ring of size K is a field iff all nonzero elements have inverses.
 int mod=0; for(int p=1;p<K;p++){if(p%3==0)continue;for(int a=0;a<K;a++){int x=a;int powers[6];for(int j=0;j<6;j++){powers[j]=x;int hi=x/pw[5];x=(x*3)%K;if(hi)x=sub(x,hi==1?p:add(p,p));}for(int b=0;b<K;b++){int t=0;for(int j=0;j<6;j++){int d=(b/pw[j])%3;if(d)t=add(t,d==1?powers[j]:add(powers[j],powers[j]));}mu[a][b]=t;}}
 bool ok=true;for(int a=1;a<K;a++){iv[a]=0;for(int b=1;b<K;b++)if(mu[a][b]==1){iv[a]=b;break;}if(!iv[a]){ok=false;break;}}if(ok){mod=p;break;}}
 assert(mod);cout<<"modulus lower digits="<<mod<<endl;
}
vector<int> span(const vector<int>& basis){vector<int>s{0};for(int b:basis){auto prev=s;for(int c=1;c<3;c++)for(int x:prev)s.push_back(add(x,mul(c,b)));}sort(s.begin(),s.end());assert(unique(s.begin(),s.end())==s.end());return s;}
vector<int> basis1(const vector<int>& s){vector<int>b{1};auto t=span(b);for(int x:s)if(!binary_search(t.begin(),t.end(),x)){b.push_back(x);t=span(b);if(t==s)break;}assert(b.size()==3&&t==s);return b;}
vector<int> canon(const vector<int>& s){vector<int>best;for(int x:s)if(x){vector<int>v;for(int y:s)v.push_back(mul(iv[x],y));sort(v.begin(),v.end());if(best.empty()||v<best)best=v;}return best;}
vector<vector<int>> orbit3(){set<vector<int>>all;int count=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int l=j+1;l<6;l++){int p[3]={i,j,l};vector<pair<int,int>>pos;for(int r=0;r<3;r++)for(int c=p[r]+1;c<6;c++)if(c!=i&&c!=j&&c!=l)pos.push_back({r,c});for(int z=0;z<pw[pos.size()];z++){vector<int>b={pw[i],pw[j],pw[l]};for(int a=0;a<(int)pos.size();a++)b[pos[a].first]+=(z/pw[a]%3)*pw[pos[a].second];all.insert(canon(span(b)));count++;}}assert(count==33880);cout<<"orbits="<<all.size()<<endl;return {all.begin(),all.end()};}
int tr(int a){int s=0;for(int j=0;j<6;j++){s=add(s,a);a=powf(a,3);}assert(s<3);return s;}
vector<int> dual(const vector<int>& T){auto b=basis1(T);vector<int>p;for(int x=0;x<K;x++)if(tr(mul(b[0],x))==0&&tr(mul(b[1],x))==0&&tr(mul(b[2],x))==0)p.push_back(x);assert(p.size()==27);return canon(p);}
// quotient labels of a 6-dimensional F3 subspace of K^2, produced by literal disjoint cosets.
struct Plane{vector<uint16_t>left,right;vector<uint8_t> good;int count;};
struct BP{array<int,3>x,y;};
vector<BP> bottomPlanes(){vector<BP>r;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){vector<pair<int,int>>pos;for(int c=i+1;c<3;c++)if(c!=j)pos.push_back({0,c});for(int c=j+1;c<3;c++)pos.push_back({1,c});for(int z=0;z<pw[pos.size()];z++){BP b{};b.x[i]=1;b.y[j]=1;for(int a=0;a<(int)pos.size();a++)(pos[a].first?b.y:b.x)[pos[a].second]=z/pw[a]%3;r.push_back(b);}}assert(r.size()==13);return r;}
int eval(array<int,3> c, vector<int> p){int z=0;for(int i=0;i<3;i++)z=add(z,mul(c[i],p[i]));return z;}
vector<V> topS(int a,int b){vector<V>s;for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)s.push_back({add(x,mul(z,a)),add(y,mul(z,b))});return s;}
vector<V> cosetsS(const vector<V>& S){vector<uint8_t>seen(K2);vector<V>r;for(int z=0;z<K2;z++)if(!seen[z]){V a=dec(z);r.push_back(a);for(V s:S){int x=enc(vadd(a,s));assert(!seen[x]);seen[x]=1;}}assert(r.size()==19683);return r;}
Plane makePlane(const BP& bp,const vector<int>& P,const vector<V>& S,const vector<V>& X,const vector<V>& reps){int p=eval(bp.x,P),p2=eval(bp.y,P);assert(p&&p2);int r=mul(p2,iv[p]);int L=sub(bp.y[1],mul(r,bp.x[1])),R=sub(bp.y[2],mul(r,bp.x[2]));assert(L||R);vector<V> W;for(V s:S)for(V t:S)W.push_back(vadd(s,sc(r,t)));vector<int>test;for(V v:W)test.push_back(enc(v));sort(test.begin(),test.end());assert(unique(test.begin(),test.end())==test.end());
 vector<array<uint8_t,K>> forb(X.size());for(int i=0;i<(int)X.size();i++){forb[i].fill(0);for(V w:W)forb[i][det(X[i],w)]=1;}
 // Make quotient labels LINEAR by choosing a complement basis greedily. W spans 6, complement spans 6.
 vector<int16_t> label(K2,-1);vector<V> cos{V{0,0}};for(V w:W)label[enc(w)]=0;
 for(int j=0;j<12;j++) {V v=dec(pw[j]);if(label[enc(v)]>=0)continue;int old=cos.size();for(int d=1;d<3;d++)for(int i=0;i<old;i++){V z=vadd(cos[i],sc(d,v));int id=cos.size();cos.push_back(z);for(V w:W){int t=enc(vadd(z,w));assert(label[t]==-1);label[t]=id;}}}
 assert(cos.size()==K);Plane a;a.left.resize(reps.size());a.right.resize(reps.size());a.good.resize(K);a.count=0;for(int i=0;i<K;i++){bool ok=true;for(int j=0;j<(int)X.size();j++)if(forb[j][det(X[j],cos[i])]){ok=false;break;}a.good[i]=ok;a.count+=ok;}for(int i=0;i<(int)reps.size();i++){a.left[i]=label[enc(sc(L,reps[i]))];a.right[i]=label[enc(sc(R,reps[i]))];}return a;
}
// Direct determinant condition on all 27^3 disjoint ground graphs.
bool graph(V c,V d,int u,int v,const vector<V>&S){for(V x:S)for(V y:S){V a=vadd(vadd(c,y),sc(ng[u],x));for(V z:S){V b=vadd(vadd(d,z),sc(ng[v],x));if(!det(a,b))return false;}}return true;}
int main(int argc,char**argv){init();auto orbits=orbit3();auto bps=bottomPlanes();int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):orbits.size();uint64_t totalPairs=0,totalLocal=0,totalWins=0;for(int id=first;id<last;id++){auto T=orbits[id];auto b=basis1(T),P=basis1(dual(T));int a=b[1],bb=b[2],u=P[1],v=P[2];auto S=topS(a,bb);vector<V>X;for(int i=0;i<27;i++)if(i){int j=i;if(j%3==0)j/=3;if(j%3==0)j/=3;if(j%3==1)X.push_back(S[i]);}assert(X.size()==13); // any F3 projective representative
 auto reps=cosetsS(S);vector<Plane> pl;for(const auto& bp:bps)pl.push_back(makePlane(bp,P,S,X,reps));
 // Identify the two planes <1,u>, <1,v> by their coefficients, and use them as unary filters.
 vector<int>cs,ds;int ci=-1,di=-1;for(int j=0;j<13;j++){const auto& bp=bps[j];if(bp.x==array<int,3>{1,0,0}&&bp.y==array<int,3>{0,1,0})ci=j;if(bp.x==array<int,3>{1,0,0}&&bp.y==array<int,3>{0,0,1})di=j;}assert(ci>=0&&di>=0);
 for(int i=0;i<(int)reps.size();i++){if(pl[ci].good[pl[ci].left[i]])cs.push_back(i);if(pl[di].good[pl[di].right[i]])ds.push_back(i);}vector<int>order;for(int j=0;j<13;j++)if(j!=ci&&j!=di)order.push_back(j);sort(order.begin(),order.end(),[&](int i,int j){return pl[i].count<pl[j].count;});
 uint64_t pairs=uint64_t(cs.size())*ds.size(),local=0,wins=0;for(int i:cs)for(int j:ds){bool ok=true;for(int k:order){if(!pl[k].good[ad[pl[k].left[i]][pl[k].right[j]]]){ok=false;break;}}if(!ok)continue;local++;if(graph(reps[i],reps[j],u,v,S)){wins++;cout<<"WITNESS "<<id<<" "<<a<<" "<<bb<<" "<<u<<" "<<v<<" "<<reps[i][0]<<" "<<reps[i][1]<<" "<<reps[j][0]<<" "<<reps[j][1]<<endl;}}
 totalPairs+=pairs;totalLocal+=local;totalWins+=wins;cout<<"orbit "<<id<<" T="<<a<<","<<bb<<" P="<<u<<","<<v<<" cs="<<cs.size()<<" ds="<<ds.size()<<" pairs="<<pairs<<" local="<<local<<" wins="<<wins<<" good=";for(auto& x:pl)cout<<x.count<<",";cout<<endl;}
 cout<<"TOTAL pairs="<<totalPairs<<" local="<<totalLocal<<" wins="<<totalWins<<endl;
}
