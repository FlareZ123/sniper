// Standalone finite relation proof for weighted pure generalized theta reservoirs.
// g++ -O3 -std=c++20 weighted_theta_agent27.cpp -o theta && ./theta
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;
using R=array<uint16_t,16>;
void req(bool b){if(!b)throw runtime_error("certificate obligation failed");}
bool sub(U a,U b){return (a&b)==a;}
bool sub(const R&a,const R&b){for(int i=0;i<16;i++)if(!sub(a[i],b[i]))return false;return true;}
template<class A> struct Cover{vector<A> v;bool covers(const A&a)const{for(auto&b:v)if(sub(b,a))return true;return false;}bool put(const A&a){if(covers(a))return false;v.erase(remove_if(v.begin(),v.end(),[&](const A&b){return sub(a,b);}),v.end());v.push_back(a);return true;}bool has(const A&a)const{return find(v.begin(),v.end(),a)!=v.end();}};
int weight(int g,int d,int a){int z=(a+d/2+(g||d%2))%4;return ((z+4-((z-g+4)%2))%4)/2;}
int wt_ref(int g,int d,int a){int found=-1;for(int D=g;D<4;D+=2)for(int e=0;e<2;e++)if((D+8-d/2-(g==1||d%2==1)+e)%4==a){req(found<0);found=D/2;}req(found>=0);return found;}
bool flex(int g,int d,int a){return g==d%2&&(a+d/2+(g||d%2)+4-g)%2==1;}
bool flex_ref(int g,int d,int a){if(g!=d%2)return false;int D=g+2*wt_ref(g,d,a);return (D+9-d/2-(g==1||d%2==1))%4==a;}
U type(int g,int a){U M=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int y=0;y<2;y++)for(int b=0;b<=int(flex(g,2,a));b++){int u=(a+2*b+x+y)%4;if(u!=r)M|=U(1)<<(8*(4*x+r)+4*y+u);}return M;}
U type_ref(int g,int a){U M=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++){int r=i%4,u=j%4,x=i/4,y=j/4;if(r!=u&&((a+x+y)%4==u||(flex_ref(g,2,a)&&(a+x+y+2)%4==u)))M|=U(1)<<(8*i+j);}return M;}
U mul(U a,U b){U c=0;for(int i=0;i<8;i++){int row=(a>>(8*i))&255,rr=0;while(row){int j=__builtin_ctz(unsigned(row));row&=row-1;rr|=(b>>(8*j))&255;}c|=U(rr)<<(8*i);}return c;}
U mul_ref(U a,U b){U c=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(a>>(8*i+j)&1)for(int k=0;k<8;k++)if(b>>(8*j+k)&1)c|=U(1)<<(8*i+k);return c;}
R terminal(U m){R P{};for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)if((m>>(8*(4*x+r)+4*y))&(15^(1<<s)))P[4*r+s]|=1<<(2*x+y);return P;}
R terminal_ref(U m){R P{};for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=s&&(m>>(8*(4*x+r)+4*y+u)&1))P[4*r+s]|=1<<(2*x+y);return P;}
struct Paths{array<Cover<U>,4> W;array<Cover<R>,4> P;};
// Metadata k=2*p+w: internal vertex count parity p, actual weight parity w.
Paths paths(int g){Paths c;vector<pair<int,U>> q;for(int a=0;a<4;a++){int k=2+weight(g,2,a);U m=type(g,a);if(c.W[k].put(m))q.emplace_back(k,m);}for(size_t i=0;i<q.size();i++){auto[k,m]=q[i];if(!c.W[k].has(m))continue;for(int a=0;a<4;a++){int h=k^(2+weight(g,2,a));U n=mul(m,type(g,a));if(c.W[h].put(n))q.emplace_back(h,n);}}for(int k=0;k<4;k++)for(U m:c.W[k].v)c.P[k].put(terminal(m));return c;}
void replay_paths(int g,const Paths&c){unsigned words=0,terms=0;for(int d=0;d<8;d++)for(int a=0;a<4;a++){req(weight(g,d,a)==wt_ref(g,d,a));req(flex(g,d,a)==flex_ref(g,d,a));}for(int a=0;a<4;a++){req(type(g,a)==type_ref(g,a));req(c.W[2+wt_ref(g,2,a)].covers(type_ref(g,a)));}for(int k=0;k<4;k++)for(U m:c.W[k].v){req(c.P[k].covers(terminal_ref(m)));terms++;for(int a=0;a<4;a++){int h=k^(2+wt_ref(g,2,a));req(c.W[h].covers(mul_ref(m,type_ref(g,a))));words++;}}cout<<"PATH PASS g="<<g<<" words="<<terms<<" append="<<words<<" path covers=";for(auto&p:c.P)cout<<p.v.size()<<",";cout<<endl;}
// For fixed terminal residues (r,s), a mask stores sums in Z4 x Z4 (16 bits).
// A single path relation stores a pair (x,y) of bits in 4 bits instead.
uint16_t shift(uint16_t m,int x,int y){for(int i=0;i<y;i++)m=((m<<1)&0xeeee)|((m>>3)&0x1111);for(int i=0;i<x;i++)m=(m<<4)|(m>>12);return m;}
R join(const R&a,const R&b){R c{};for(int r=0;r<16;r++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)if(b[r]>>(2*x+y)&1)c[r]|=shift(a[r],x,y);return c;}
R join_ref(const R&a,const R&b){R c{};for(int i=0;i<16;i++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(a[i]>>(4*x+y)&1)for(int z=0;z<2;z++)for(int t=0;t<2;t++)if(b[i]>>(2*z+t)&1)c[i]|=1<<(4*((x+z)%4)+(y+t)%4);return c;}
R empty(){R a;a.fill(1);return a;}
R direct(){R a;for(int r=0;r<4;r++)for(int s=0;s<4;s++)a[4*r+s]=r==s?0:9;return a;}
// Literal root safety: all allowed starting offset pairs of odd total weight.
// The two terminal choices are independent when flex_ref holds.
bool safe(int g,int d,int w,const R&a){for(int l=0;l<4;l++)for(int r=0;r<4;r++)if((wt_ref(g,d,l)^wt_ref(g,d,r)^w)==1){bool ok=false;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(a[4*s+t]>>(4*x+y)&1){bool left=(l+x)%4==s||(flex_ref(g,d,l)&&(l+x+2)%4==s);bool right=(r+y)%4==t||(flex_ref(g,d,r)&&(r+y+2)%4==t);if(left&&right)ok=true;}if(!ok)return false;}return true;}
using Level=array<Cover<R>,2>;
// g=0: a finite eventual lower-cover recurrence in the path count modulo 8.
void even_case(int p,const Paths&c){vector<Level> levels(1);levels[0][0].put(empty());int K=0;for(int k=1;k<=64;k++){Level next;for(int w=0;w<2;w++)for(const R&a:levels.back()[w].v)for(int q=0;q<2;q++)for(const R&b:c.P[2*p+q].v)next[w^q].put(join(a,b));if(k==1&&p==0)next[0].put(join(empty(),direct()));levels.push_back(next);if(k>=11){bool covered=true;for(int w=0;w<2;w++)for(const R&a:next[w].v)if(!levels[k-8][w].covers(a))covered=false;if(covered){K=k;break;}}}req(K>0);uint64_t transitions=0,safety=0,fold=0;for(int k=0;k<K;k++)for(int w=0;w<2;w++)for(const R&a:levels[k][w].v){if(k>=3&&k*p%2==0){req(safe(0,k%8,w,a));safety++;}for(int q=0;q<2;q++)for(const R&b:c.P[2*p+q].v){req(levels[k+1][w^q].covers(join_ref(a,b)));transitions++;}}req(levels[0][0].covers(empty()));if(p==0)req(levels[1][0].covers(join_ref(empty(),direct())));for(int w=0;w<2;w++)for(const R&a:levels[K][w].v){req(levels[K-8][w].covers(a));fold++;}cout<<"EVEN PASS p="<<p<<" fold="<<K<<"->"<<K-8<<" transitions="<<transitions<<" safety="<<safety<<" fold checks="<<fold<<" levels=";for(int k=0;k<=K;k++)cout<<levels[k][0].v.size()+levels[k][1].v.size()<<",";cout<<endl;}
// g=1: k=3 and even total order forces even count of interior vertices per path.
void odd_case(const Paths&c){vector<pair<int,R>> P;for(int w=0;w<2;w++)for(const R&a:c.P[w].v)P.emplace_back(w,a);uint64_t checks=0;for(size_t i=0;i<P.size();i++)for(size_t j=i;j<P.size();j++){auto[w,a]=P[i];auto[q,b]=P[j];R ab=join_ref(join_ref(empty(),a),b);req(safe(1,3,w^q,join_ref(ab,direct())));checks++;for(size_t k=j;k<P.size();k++){auto[t,z]=P[k];req(safe(1,3,w^q^t,join_ref(ab,z)));checks++;}}cout<<"ODD THREE PASS triples including direct="<<checks<<endl;}
// Two explicit failures of the stronger frozen-offset weighted statement.
void frozen_counterexample(int g,int k,int a,int b,const vector<array<int,2>>&words){vector<int> off{a,b};vector<pair<int,int>> edges;for(auto q:words){int i=off.size();off.push_back(q[0]);off.push_back(q[1]);edges.emplace_back(0,i);edges.emplace_back(i,i+1);edges.emplace_back(i+1,1);}vector<int>d(off.size());for(auto[i,j]:edges){d[i]++;d[j]++;}int w=0;for(size_t i=0;i<d.size();i++)w^=wt_ref(g,d[i],off[i]);req(w==1);uint64_t n=U(1)<<edges.size();for(U mask=0;mask<n;mask++){auto r=off;for(size_t e=0;e<edges.size();e++)if(mask>>e&1){auto[i,j]=edges[e];r[i]=(r[i]+1)%4;r[j]=(r[j]+1)%4;}bool ok=true;for(auto[i,j]:edges)if(r[i]==r[j])ok=false;req(!ok);}cout<<"FROZEN OBSTRUCTION g="<<g<<" k="<<k<<" assignments="<<n<<endl;}
int main(){for(int g=0;g<2;g++){auto c=paths(g);replay_paths(g,c);if(g==0){even_case(0,c);even_case(1,c);}else odd_case(c);}frozen_counterexample(0,3,1,2,{{2,2},{2,2},{0,0}});frozen_counterexample(1,4,1,3,{{3,3},{3,3},{3,3},{1,1}});cout<<"WEIGHTED THETA CERTIFICATE PASS"<<endl;}
