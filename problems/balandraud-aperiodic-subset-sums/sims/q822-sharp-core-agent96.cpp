#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
// o: odd cyclic; t: 2 mod 4; z: nonzero order-two projected color.
// y: total binary xor; p: xor of high bits of sign-normalized odd coordinates;
// h: xor of cyclic high bits of order-two colors; m: exact odd-color mask.
struct S {int o,t,z,y,p,h,m;};
int pack(S s){return s.o+(s.t<<4)+(s.z<<8)+(s.y<<12)+(s.p<<14)+(s.h<<15)+(s.m<<16);}
S unpack(int v){return {v&15,(v>>4)&15,(v>>8)&15,(v>>12)&3,(v>>14)&1,(v>>15)&1,(v>>16)&255};}
int join(int a,int b){auto x=unpack(a),y=unpack(b);return pack({x.o+y.o,x.t+y.t,x.z+y.z,x.y^y.y,x.p^y.p,x.h^y.h,x.m|y.m});}
int num(int a){auto s=unpack(a);return s.o+s.t+s.z;}
bool forbidden(int a){auto s=unpack(a);if(s.y || (s.o&1))return false;
 bool zeroable=(s.o>=4)||(s.o==2&&(s.t>=1||s.p==s.h))||(s.o==0&&((s.t>0&&!(s.t&1))||(s.t==0&&s.h==0)));
 if(!zeroable)return false;
 if(s.z||s.o+2*s.t>6)return true;
 if((s.o==6||(s.o==4&&(s.t==1||s.p==0))||(s.o==2&&s.t==2))&&popcount((unsigned)s.m)>1)return true;
 return false;
}
int diff(int a,int b){return ((((a>>2)-(b>>2)+8)%8)<<2)|((a^b)&3);}
int pairState(int a,int b){int q=diff(a,b),d=q>>2,v=q&3;assert(q);if(d&1){if(d%4==3)d=8-d;int h=(d==5);return pack({1,0,0,v,h,0,1<<(v+4*h)});}if(d%4==2)return pack({0,1,0,v,0,0,0});return pack({0,0,1,v,0,d/4,0});}
int pm[32][32];
// 8-bit span mask over Q[2] = F2^3, bit0 denotes zero.
int addspan(int s,int z){if(s&(1<<z))return 0;int t=s;for(int v=0;v<8;v++)if(s&(1<<v))t|=1<<(v^z);return t;}
int combine[256][256];
struct C{int d,c,e0,span;vector<int> opts;vector<int> points;};
vector<C> classes;
map<tuple<int,int,int,vector<int>>,C> uniq;
uint64_t rawsets=0,canonical=0,localfail=0;
bool matchgen(vector<int>const&p,int mask,int s,vector<int>&opts){if(forbidden(s))return false;if(!mask){opts.push_back(s);return true;}int i=countr_zero((unsigned)mask);mask^=1<<i;if(!matchgen(p,mask,s,opts))return false;for(int j=i+1;j<(int)p.size();j++)if(mask&(1<<j)){if(!matchgen(p,mask^(1<<j),join(s,pm[p[i]][p[j]]),opts))return false;}return true;}
void handle(vector<int>const&p,uint32_t m){rawsets++;int d=(int)p.size()-1,c=0;bool parity[2]={};int span=1;int root[4]={-1,-1,-1,-1};for(int a:p){parity[(a>>2)&1]=true;int f=(a>>2)&3;if(root[f]<0)root[f]=a;else{int q=diff(a,root[f]);int z=((q>>2)/4)*4+(q&3);span=addspan(span,z);if(!span)return;}}c=parity[0]&&parity[1];int e0=popcount((unsigned)span)==1?0:countr_zero((unsigned)popcount((unsigned)span));
 // Canonical among translations; all candidates contain zero.
 for(int a:p){uint32_t t=0,u=0;for(int b:p){int q=diff(b,a);t|=1u<<q;int nq=diff(0,q);u|=1u<<nq;}if(t<m||u<m)return;}
 canonical++;vector<int>opts;if(!matchgen(p,(1<<p.size())-1,0,opts)){localfail++;return;}sort(opts.begin(),opts.end());opts.erase(unique(opts.begin(),opts.end()),opts.end());C x{d,c,e0,span,opts,p};uniq[{d,c,span,opts}]=x;
}
void gen(vector<int>&p,int start,uint32_t m){if(p.size()>=2)handle(p,m);if(p.size()==7)return;for(int i=start;i<32;i++){p.push_back(i);gen(p,i+1,m|(1u<<i));p.pop_back();}}
void generate(){for(int a=0;a<32;a++)for(int b=0;b<32;b++)if(a!=b)pm[a][b]=pairState(a,b);for(int a=1;a<256;a++)for(int b=1;b<256;b++)if((a&b)==1){int m=0;for(int v=0;v<8;v++)if(a&(1<<v))for(int w=0;w<8;w++)if(b&(1<<w))m|=1<<(v^w);combine[a][b]=m;}vector<int>p{0};gen(p,1,1);for(auto&[key,c]:uniq)classes.push_back(c);sort(classes.begin(),classes.end(),[](C const&a,C const&b){if(a.d!=b.d)return a.d>b.d;if(a.span!=b.span)return a.span>b.span;return a.opts>b.opts;});}
uint64_t nodes=0,leaf=0;array<uint64_t,11> reached{},tried{};vector<int> chosen;vector<int> marks(1<<24);int stamp=0;
void visit(int start,int d,int span,int c,vector<int> const& states){nodes++;reached[d]++;if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" d "<<d<<" leaves "<<leaf<<"\n";if(d==10){leaf++;if(leaf<=40){cout<<"LEAF ";for(int i:chosen){auto&q=classes[i];cout<<"{";for(int a:q.points)cout<<(a>>2)<<":"<<(a&3)<<",";cout<<"} ";}cout<<"\n";}return;}for(int i=start;i<(int)classes.size();i++){auto &cl=classes[i];if(d+cl.d>10)continue;int ns=combine[span][cl.span];if(!ns)continue;int nd=d+cl.d,nc=c+cl.c;tried[nd]++;bool bad=false;vector<int>next;int tick=++stamp;for(int s:states){for(int opt:cl.opts){int z=join(s,opt);if(num(z)>8)continue;if(forbidden(z)){bad=true;break;}if(marks[z]!=tick){marks[z]=tick;next.push_back(z);}}if(bad)break;}if(bad)continue;chosen.push_back(i);visit(i,nd,ns,nc,next);chosen.pop_back();}}
int main(){generate();map<pair<int,int>,int> counts;for(auto&c:classes)counts[{c.d,c.e0}]++;for(auto [k,v]:counts)cout<<"class "<<k.first<<" e0="<<k.second<<": "<<v<<"\n";cout<<"raw="<<rawsets<<" canonical="<<canonical<<" localfail="<<localfail<<" types="<<classes.size()<<"\n";cout.flush();visit(0,0,1,0,vector<int>{0});cout<<"nodes="<<nodes<<" leaves="<<leaf<<"\n";for(int d=0;d<=10;d++)cout<<d<<" "<<reached[d]<<" tried="<<tried[d]<<"\n";}
