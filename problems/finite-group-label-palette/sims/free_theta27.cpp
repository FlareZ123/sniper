#include <array>
#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t; using R=array<uint16_t,16>;
void req(bool b,const char*s){if(!b)throw runtime_error(s);}
int wt(int g,int d,int a){for(int w=0;w<2;w++)if((a+16-(2*w+g-d/2-(g||d%2)))%4<=1)return w;throw runtime_error("weight");}
bool flex(int g,int d,int a){return d%2==g&&(a+16-(2*wt(g,d,a)+g-d/2-(g||d%2)))%4==1;}
U type(int g,int a){U M=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int y=0;y<2;y++)for(int f=0;f<=flex(g,2,a);f++){int u=(a+x+y+2*f)%4;if(u!=r)M|=U(1)<<(8*(4*x+r)+4*y+u);}return M;}
U relay(){U M=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int u=0;u<4;u++)if(u!=r)M|=U(1)<<(8*(4*x+r)+4*x+u);return M;}
U mul(U a,U b){U c=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(a>>(8*i+j)&1)c|=((b>>(8*j))&255)<<(8*i);return c;}
U mul_literal(U a,U b){U c=0;for(int i=0;i<8;i++)for(int k=0;k<8;k++)for(int j=0;j<8;j++)if((a>>(8*i+j)&1)&&(b>>(8*j+k)&1)){c|=U(1)<<(8*i+k);break;}return c;}
R extract(U m){R P{};for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=s&&(m>>(8*(4*x+r)+4*y+u)&1))P[4*r+s]|=1<<(2*x+y);return P;}
bool sub(const R&a,const R&b){for(int i=0;i<16;i++)if((a[i]&b[i])!=a[i])return false;return true;}
struct Cover{vector<R> v;void put(const R&a){for(auto&b:v)if(sub(b,a))return;v.erase(remove_if(v.begin(),v.end(),[&](const R&b){return sub(a,b);}),v.end());v.push_back(a);}bool has(const R&a)const{for(auto&b:v)if(sub(b,a))return true;return false;}};
struct Word{U m;int p,w,l,d;bool operator==(const Word&)const=default;};
struct WH{size_t operator()(const Word&s)const{return s.m*0xbf58476d1ce4e5b9ull^(s.p+2*s.w+4*s.l+8*s.d);}};
struct Factor{int p,w,d;R a;};
array<vector<Factor>,2>P;
void words(int g){unordered_set<Word,WH>seen;vector<Word>q,types;for(int a=0;a<4;a++)types.push_back({type(g,a),1,wt(g,2,a),1,0});types.push_back({relay(),0,0,1,1});auto put=[&](Word x){if(seen.insert(x).second)q.push_back(x);};for(auto t:types)put(t);for(size_t i=0;i<q.size();i++){auto a=q[i];for(auto b:types)put({mul(a.m,b.m),a.p^b.p,a.w^b.w,a.l^b.l,a.d|b.d});}Cover c[2][2][2][2];for(auto a:q)c[a.p][a.w][a.l][a.d].put(extract(a.m));for(auto a:q){req(c[a.p][a.w][a.l][a.d].has(extract(a.m)),"coverage");for(auto b:types)req(seen.count({mul_literal(a.m,b.m),a.p^b.p,a.w^b.w,a.l^b.l,a.d|b.d}),"closure");}for(int p=0;p<2;p++)for(int w=0;w<2;w++)for(int l=0;l<2;l++)for(int d=0;d<2;d++)for(auto a:c[p][w][l][d].v){for(int r=0;r<4;r++)for(int s=0;s<4;s++)if(l||r!=s)req(a[4*r+s]!=0,"nonempty");P[l].push_back({p,w,d,a});}cout<<"words "<<q.size()<<" factors "<<P[0].size()<<","<<P[1].size()<<endl;}
array<array<uint16_t,16>,65536>sums;
void make_sums(){for(unsigned m=0;m<65536;m++){array<uint16_t,4> single{};for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(m>>(4*x+y)&1)for(int z=0;z<2;z++)for(int t=0;t<2;t++)single[2*z+t]|=1<<(4*((x+z)%4)+(y+t)%4);for(int b=1;b<16;b++){int j=countr_zero(unsigned(b));sums[m][b]=sums[m][b^(1<<j)]|single[j];}}}
R empty(){R a;a.fill(1);return a;}
R direct(){R a;for(int r=0;r<4;r++)for(int s=0;s<4;s++)a[4*r+s]=r==s?0:9;return a;}
R join(const R&a,const R&b){R c{};for(int i=0;i<16;i++)c[i]=sums[a[i]][b[i]];return c;}
bool unsaturated_join(const R&a,const R&b,R&c,int l){for(int i:{1,2,3,4,6,7,8,9,11,12,13,14}){c[i]=sums[a[i]][b[i]];if(c[i]==65535)return false;}for(int i:{0,5,10,15}){c[i]=sums[a[i]][b[i]];if(l&&c[i]==65535)return false;}return true;}
bool safeone(int g,int d,int a,int b,const R&A){for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int f=0;f<=int(flex(g,d,a));f++)for(int h=0;h<=int(flex(g,d,b));h++){int x=(r+8-a-2*f)%4,y=(s+8-b-2*h)%4;if(A[4*r+s]>>(4*x+y)&1)return true;}return false;}
int bad(int g,int d,int w,const R&a){int b=0;for(int l=0;l<4;l++)for(int r=0;r<4;r++)if((wt(g,d,l)^wt(g,d,r)^w)==1&&!safeone(g,d,l,r,a))b|=1<<(4*l+r);return b;}
struct State{R a;int p,w,d;bool operator==(const State&)const=default;};
struct SH{size_t operator()(const State&s)const{U h=0x9e3779b97f4a7c15ull+s.p+2*s.w+4*s.d;for(int i=0;i<4;i++){U x;memcpy(&x,&s.a[4*i],8);h=(h^(x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2)))*0xbf58476d1ce4e5b9ull;}return h;}};
void agg(int g,int l){unordered_set<State,SH>cur,next;array<unordered_set<State,SH>,8>hist;cur.insert({empty(),0,0,0});uint64_t attempts=0,bs=0;for(int k=1;k<=50;k++){next.clear();next.reserve(cur.size()*2);for(auto&st:cur)for(auto&b:P[l]){attempts++;R a;if(unsaturated_join(st.a,b.a,a,l))next.insert({a,st.p^b.p,st.w^b.w,st.d|b.d});}if(k==1&&l==0)next.insert({join(empty(),direct()),0,0,0});uint64_t nbad=0;for(auto&st:next)if(k>=3&&!st.p&&st.d&&bad(g,k%8,st.w,st.a)){nbad++;if(nbad==1){cout<<"first bad w="<<st.w<<" mask="<<bad(g,k%8,st.w,st.a)<<" cells ";for(auto x:st.a)cout<<x<<",";cout<<endl;}}bs+=nbad;cout<<"l="<<l<<" k="<<k<<" states="<<next.size()<<" bad="<<nbad<<endl;if(k>=9&&next==hist[k%8]){req(bs==0,"decorated theta root failure");cout<<"fold "<<k<<"->"<<k-8<<" attempts="<<attempts<<" bad="<<bs<<endl;return;}hist[k%8]=next;cur.swap(next);}throw runtime_error("no fold");}
int main(){const int g=0;words(g);make_sums();agg(g,0);agg(g,1);cout<<"EVEN AMBIENT DECORATED THETA PASS"<<endl;}
