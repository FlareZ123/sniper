#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
#include <set>
#include <chrono>
using namespace std;
using R=array<int,4>; using V=array<int,2>; using Q=array<int,4>;using U=array<int,12>;using Eq=array<int,13>;
const V rep[7]={{0,0},{1,0},{1,1},{1,2},{1,3},{1,4},{0,1}};
const Q forms[4]={{0,0,1,0},{0,1,0,1},{0,1,0,2},{1,0,1,1}};
const int ex[4]={1,2,4,3},lg[5]={-1,0,1,3,2},inv[5]={0,1,3,2,4};
vector<vector<array<int,3>>> cls;
int T[7][7][7],cap[7];
int mod(int x){return (x%5+5)%5;}int polar(Q f,V a,V b,V c){return mod(f[0]*a[0]*b[0]*c[0]+2*f[1]*(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0])+2*f[2]*(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0])+f[3]*a[1]*b[1]*c[1]);}
int dot(V a,V b){return mod(a[0]*b[0]+a[1]*b[1]);}V scale(V a,int s){return {mod(a[0]*s),mod(a[1]*s)};}
void setup(){map<int,vector<array<int,3>>> C;int W[16]{};for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),key=m;for(int w:W)key=min(key,m^w);C[key].push_back({i,j,k});}for(auto&c:C)cls.push_back(c.second);assert(cls.size()==116);}
bool rowok(R a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(T[a[i]][a[j]][a[k]])return false;return true;}
bool transmin(R a){for(int t=1;t<4;t++){R b;for(int i=0;i<4;i++)b[i]=a[i^t];if(b<a)return false;}return true;}
bool allclasses(const U&u){for(auto&cl:cls){if(cl.size()==1)continue;int n=0;for(auto tr:cl)n+=T[u[tr[0]]][u[tr[1]]][u[tr[2]]]!=0;if(n==1)return false;}return true;}
bool weight(const U&u){int w[7]{};for(int i=0;i<12;i++)w[u[i]]+=min(3,cap[u[i]]+(i==0));for(int z=0;z<=min(6,w[0]);z++){int s=z;for(int i=1;i<7;i++)s+=min(w[i],9-z);if(s>=13)return true;}return false;}
struct P{int id;U m;int h2,h3,H;array<unsigned char,4096>w;};vector<P> ps;
void input(){ifstream in("current_expanded.txt");int id;string s;while(in>>id>>s){P p{};p.id=id;int sum=0;for(int i=0;i<12;i++){int m=p.m[i]=s[i]-'0';sum+=m;assert(m>=0&&m<=3);if(m-(i==0)>=2)p.h2|=1<<i;if(m-(i==0)>=3)p.h3|=1<<i;if(2*m+1-(i==0)>=5)p.H|=1<<i;}assert(sum==13&&p.m[0]>=1);for(int j=1;j<4096;j++){int i=__builtin_ctz(j);p.w[j]=p.w[j&(j-1)]+p.m[i];}ps.push_back(p);}assert(ps.size()==7248);}
int dir(V a){if(!a[0])return a[1]?6:0;return 1+mod(a[1]*inv[a[0]]);}
int determinant(V a,V b){return mod(a[0]*b[1]-a[1]*b[0]);}
int main(){input();ifstream in("projections.txt");ofstream out("compatible.txt");int f,n=0;long long count[4][3]{},tuplecount[4][3]{},byform[4]{};set<int> ids[4][3];while(in>>f){array<V,12> y;int z;for(auto&a:y){in>>z;a={z/5,z%5};}in>>z;V ell{z/5,z%5};int c1=0,c2=0,active=0,mk[7]{};Q F=forms[f];array<V,12> sq;for(int i=0;i<12;i++){int u=dir(y[i]);mk[u]|=1<<i;if(u)active|=1<<i;if(polar(F,y[i],y[i],y[i]))c1|=1<<i;sq[i]={polar(F,y[i],y[i],rep[1]),polar(F,y[i],y[i],rep[6])};if(sq[i][0]||sq[i][1])c2|=1<<i;}bool has[3]{};set<int> ds;for(int j=0;j<(int)ps.size();j++){P&p=ps[j];if((p.h2&c1)||(p.h3&c2)||p.w[mk[0]]>6||(__builtin_popcount(p.H)==3&&(p.H&active)==0))continue;bool ok=true;for(int l=1;l<7;l++)if(p.w[mk[0]|mk[l]]>9){ok=false;break;}if(!ok)continue;V d{},B{};for(int i=0;i<12;i++)for(int k=0;k<2;k++){d[k]-=(2*p.m[i]+1)*y[i][k];B[k]+=(p.m[i]-(i==0))*sq[i][k];}for(int k=0;k<2;k++)d[k]=mod(d[k]);for(int k=0;k<2;k++)B[k]=mod(B[k]+4*polar(F,d,d,rep[k?6:1]));if(B!=ell)continue;int dl=dir(d);for(int l=1;l<7;l++)if(polar(F,rep[l],rep[l],rep[l])&&p.w[mk[0]|mk[l]]-(u_int(dir(y[0]))==l)+(dl==0||dl==l)>9){ok=false;break;}if(!ok)continue;int typ=dl==0?0:determinant(d,y[0])==0?1:2;has[typ]=true;count[f][typ]++;ids[f][typ].insert(p.id);ds.insert(d[0]*5+d[1]);out<<n<<' '<<f<<' '<<d[0]*5+d[1]<<' '<<p.id<<' ';for(int x:p.m)out<<x;out<<'\n';}for(int i=0;i<3;i++)if(has[i])tuplecount[f][i]++;byform[f]+=!ds.empty();n++;}cerr<<"TUPLES "<<n<<endl;for(int f=0;f<4;f++){cerr<<"FORM "<<f<<" compatible tuples "<<byform[f]<<" counts ";for(int i=0;i<3;i++)cerr<<count[f][i]<<' ';cerr<<" unique ";for(int i=0;i<3;i++)cerr<<tuplecount[f][i]<<' ';cerr<<" profileids ";for(int i=0;i<3;i++)cerr<<ids[f][i].size()<<' ';cerr<<endl;}}
