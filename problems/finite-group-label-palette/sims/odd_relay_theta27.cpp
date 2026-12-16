// A27: all pure-path decorated thetas and all decorated three-path thetas.
// g++ -O3 -std=c++20 odd_relay_theta27_final.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstring>
#include <deque>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
using Path=array<uint8_t,16>;  // 2*x+y, x,y in {0,1}
using Agg=array<uint16_t,16>; // 4*x+y, x,y in Z4
void req(bool b,const char*s){if(!b)throw runtime_error(s);}
int wt(int d,int a){return ((a+d/2)%4)/2;}
bool flex(int d,int a){return d%2&&(a+d/2)%2;}
bool goodcell(int l,int i){return l?(i/4%2==i%4%2):i/4!=i%4;}
U letter(int t){U m=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=r&&(t<4?u==(t+x+y)%4:x==y&&(u-(2*t-7)-2*x+8)%4<=1))m|=U(1)<<(8*(4*x+r)+4*y+u);return m;}
U mul(U a,U b){U c=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(a>>(8*i+j)&1)c|=((b>>(8*j))&255)<<(8*i);return c;}
U literal(U a,U b){U c=0;for(int i=0;i<8;i++)for(int k=0;k<8;k++)for(int j=0;j<8;j++)if((a>>(8*i+j)&1)&&(b>>(8*j+k)&1)){c|=U(1)<<(8*i+k);break;}return c;}
Path extract(U m,bool diag=true){Path p{};for(int r=0;r<4;r++)for(int s=0;s<4;s++)if(diag||r!=s)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=s&&(m>>(8*(4*x+r)+4*y+u)&1))p[4*r+s]|=1<<(2*x+y);return p;}
constexpr U Id=0x8040201008040201ull;
Path wordRelation(string word){U m=Id;for(char t:word)m=literal(m,letter(t-'0'));return extract(m);}
Path direct(){Path p{};for(int i=0;i<16;i++)if(i/4!=i%4)p[i]=9;return p;}
bool sub(const Path&a,const Path&b){for(int i=0;i<16;i++)if((a[i]&b[i])!=a[i])return false;return true;}
struct Cover{vector<Path>v;bool has(const Path&a)const{for(auto&b:v)if(sub(b,a))return true;return false;}void put(const Path&a){if(has(a))return;v.erase(remove_if(v.begin(),v.end(),[&](const Path&b){return sub(a,b);}),v.end());v.push_back(a);}};
struct Word{U m;int p,w,l,h;bool operator==(const Word&)const=default;};
struct WH{size_t operator()(const Word&s)const{return s.m*0xbf58476d1ce4e5b9ull^(s.p+2*s.w+4*s.l+8*s.h);}};
struct Factor{Path a;int p,w,h;};
array<vector<Factor>,2> full,pure;
vector<Word> W,types;
vector<array<int,6>> nx;
vector<vector<int>> pred;
void words(){unordered_map<Word,int,WH>seen;for(int t=0;t<6;t++)types.push_back({letter(t),t<4?1:0,t<4?wt(2,t):0,1,t>=4?1:0});auto put=[&](Word x){auto[it,fresh]=seen.emplace(x,W.size());if(fresh)W.push_back(x);return it->second;};put({Id,0,0,0,0});for(size_t i=0;i<W.size();i++){auto a=W[i];array<int,6> v;for(int t=0;t<6;t++){auto b=types[t];v[t]=put({mul(a.m,b.m),a.p^b.p,a.w^b.w,a.l^b.l,a.h|b.h});req(v[t]!=0,"nonempty identity");}nx.push_back(v);}pred.resize(W.size());Cover c[2][2][2][2],pc[2][2];for(size_t i=1;i<W.size();i++){auto a=W[i];c[a.p][a.w][a.l][a.h].put(extract(a.m));if(!a.h)pc[a.l][a.w].put(extract(a.m,a.l));}for(size_t i=0;i<W.size();i++){auto a=W[i];if(i){req(c[a.p][a.w][a.l][a.h].has(extract(a.m)),"coverage");if(!a.h)req(pc[a.l][a.w].has(extract(a.m,a.l)),"pure coverage");}for(int t=0;t<6;t++){auto b=types[t];int j=nx[i][t];req(W[j]==Word{literal(a.m,b.m),a.p^b.p,a.w^b.w,a.l^b.l,a.h|b.h},"literal closure");pred[j].push_back(i);}}for(int p=0;p<2;p++)for(int w=0;w<2;w++)for(int l=0;l<2;l++)for(int h=0;h<2;h++)for(auto a:c[p][w][l][h].v){for(int i=0;i<16;i++)if(goodcell(l,i))req(a[i]!=0,"nonempty guaranteed cell");full[l].push_back({a,p,w,h});}for(int l=0;l<2;l++)for(int w=0;w<2;w++)for(auto a:pc[l][w].v)pure[l].push_back({a,l,w,0});req(W.size()==188949&&full[0].size()==972&&full[1].size()==962,"word counts");cout<<"word closure "<<W.size()-1<<" factors "<<full[0].size()<<","<<full[1].size()<<endl;
// Exact all-relay submonoid: a direct lower relation for even words;
// one of two one-relay lower relations for odd words.
unordered_set<Word,WH>rs;vector<Word>r;auto rp=[&](Word x){if(rs.insert(x).second)r.push_back(x);};rp(types[4]);rp(types[5]);for(size_t i=0;i<r.size();i++){auto a=r[i];for(int t:{4,5})rp({literal(a.m,types[t].m),0,0,a.l^1,1});}for(auto a:r){auto p=extract(a.m,a.l);req(a.l?(sub(extract(letter(4)),p)||sub(extract(letter(5)),p)):sub(direct(),p),"relay lower factor");}req(r.size()==8,"relay states");
full[0].push_back({direct(),0,0,0});pure[0].push_back({direct(),0,0,1});for(int t:{4,5})pure[1].push_back({extract(letter(t)),0,0,1});for(int l=0;l<2;l++)for(auto f:pure[l])for(int i=0;i<16;i++)if(goodcell(l,i))req(f.a[i]!=0,"pure nonempty cell");}
array<array<uint16_t,16>,65536>sums;
void init(){for(unsigned m=0;m<65536;m++){array<uint16_t,4> single{};for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(m>>(4*x+y)&1)for(int z=0;z<2;z++)for(int t=0;t<2;t++)single[2*z+t]|=1<<(4*((x+z)%4)+(y+t)%4);for(int b=1;b<16;b++){int j=countr_zero(unsigned(b));sums[m][b]=sums[m][b^(1<<j)]|single[j];}}for(int b=0;b<16;b++){int m=0;for(int x=0;x<2;x++)for(int y=0;y<2;y++)if(b>>(2*x+y)&1)m|=1<<(4*x+y);req(sums[1][b]==m,"path to aggregate encoding");}}
Agg empty(){Agg a;a.fill(1);return a;}
Agg add(const Agg&a,const Path&b){Agg c{};for(int i=0;i<16;i++)c[i]=sums[a[i]][b[i]];return c;}
bool join(const Agg&a,const Path&b,Agg&c,int l){for(int i=0;i<16;i++){c[i]=sums[a[i]][b[i]];if(goodcell(l,i)&&c[i]==65535)return false;}return true;}
bool safeone(int d,int a,int b,const Agg&A,bool useflex){for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int f=0;f<=int(useflex&&flex(d,a));f++)for(int g=0;g<=int(useflex&&flex(d,b));g++){int x=(r+8-a-2*f)%4,y=(s+8-b-2*g)%4;if(A[4*r+s]>>(4*x+y)&1)return true;}return false;}
int bad(int d,int w,const Agg&a,bool useflex){int b=0;for(int l=0;l<4;l++)for(int r=0;r<4;r++)if((wt(d,l)^wt(d,r)^w)==1&&!safeone(d,l,r,a,useflex))b|=1<<(4*l+r);return b;}
struct State{Agg a;int p,w,h;bool operator==(const State&)const=default;};
struct SH{size_t operator()(const State&s)const{U h=0x9e3779b97f4a7c15ull+s.p+2*s.w+4*s.h;for(int i=0;i<4;i++){U x;memcpy(&x,&s.a[4*i],8);h=(h^(x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2)))*0xbf58476d1ce4e5b9ull;}return h;}};
void purefold(int l){auto&fs=pure[l];unordered_set<State,SH>cur,next;array<unordered_set<State,SH>,8>hist;cur.insert({empty(),0,0,0});uint64_t tries=0;for(int k=1;k<=50;k++){next.clear();next.reserve(cur.size()*2);for(auto&st:cur)for(auto&f:fs){tries++;Agg a;if(join(st.a,f.a,a,l))next.insert({a,st.p^f.p,st.w^f.w,st.h|f.h});}for(auto&st:next)if(k>=3&&!st.p&&st.h)req(!bad(k%8,st.w,st.a,false),"pure frozen failure");if(k>=9&&next==hist[k%8]){cout<<"pure l="<<l<<" factors="<<fs.size()<<" fold "<<k<<"->"<<k-8<<" transitions="<<tries<<" PASS"<<endl;return;}hist[k%8]=next;cur.swap(next);}throw runtime_error("fold missing");}
array<Path,2>A,C;
void triples(int l){auto&fs=full[l];uint64_t tested=0,sat=0,frozen=0,flexible=0;int n=fs.size();for(int i=0;i<n;i++){Agg a;req(join(empty(),fs[i].a,a,l),"one factor");for(int j=i;j<n;j++){Agg b;if(!join(a,fs[j].a,b,l))continue;for(int k=j;k<n;k++){auto&f=fs[i];auto&g=fs[j];auto&h=fs[k];if((f.p^g.p^h.p)||!(f.h|g.h|h.h)||(!l&&j==n-1))continue;Agg c;if(!join(b,h.a,c,l)){sat++;continue;}tested++;int w=f.w^g.w^h.w;frozen+=bad(3,w,c,false)!=0;int m=bad(3,w,c,true);if(m){flexible++;req(!l&&w==0&&(m==128||m==8192),"unexpected flexible triple profile");int t=(m==128);int na=0,nc=0;for(auto u:{f,g,h}){req(!u.p&&!u.w,"critical parity");if(u.a==A[t])na++;else if(u.a==C[t]&&u.h)nc++;else req(false,"critical factor");}req(na==2&&nc==1,"critical triple");}}}}req(flexible==(l?0:6)&&frozen==(l?192:30),"triple profile counts");cout<<"triples l="<<l<<" tested="<<tested<<" saturated="<<sat<<" frozen="<<frozen<<" flexible="<<flexible<<endl;}
struct Mark{int i;U m;int c;bool operator==(const Mark&)const=default;};
struct MH{size_t operator()(const Mark&s)const{return s.m*0xbf58476d1ce4e5b9ull^(s.i*131+s.c);}};
void repair(int t){int a=t?1:3,b=t?3:1;auto aa=add(add(empty(),A[t]),A[t]),ac=add(add(empty(),A[t]),C[t]);vector<bool>target(W.size()),live(W.size());deque<int>q;int ca=0,cc=0;for(size_t i=1;i<W.size();i++){auto w=W[i];if(w.p||w.w||w.l)continue;auto p=extract(w.m);if(sub(A[t],p)&&!safeone(3,a,b,add(ac,p),true)){req(p==A[t],"A equality");ca++;}if(w.h&&sub(C[t],p)&&!safeone(3,a,b,add(aa,p),true)){req(p==C[t],"C equality");cc++;target[i]=live[i]=true;q.push_back(i);}}req(ca>0&&cc>0,"critical word states");while(!q.empty()){int i=q.front();q.pop_front();for(int j:pred[i])if(!live[j]){live[j]=true;q.push_back(j);}}req(live[0],"live initial");unordered_set<Mark,MH>seen;vector<Mark>v;auto put=[&](Mark x){if(seen.insert(x).second)v.push_back(x);};put({0,Id,0});int n1=0,n2=0;for(size_t i=0;i<v.size();i++){auto s=v[i];if(target[s.i]){req(s.c>0,"critical word has bare row");auto p=extract(s.m);req(p!=A[t]&&p!=C[t],"first bare repair");if(s.c==1)n1++;else n2++;}for(int j=0;j<6;j++){int k=nx[s.i][j];if(!live[k])continue;bool must=s.c==0&&j<4;if(!must)put({k,literal(s.m,letter(j)),s.c});if(j<4&&s.c<2)put({k,literal(s.m,letter(3-j)),s.c+1});}}req(n1>0&&n2>0,"marked targets");cout<<"repair "<<t<<" A/C="<<ca<<","<<cc<<" live="<<count(live.begin(),live.end(),true)<<" marked="<<v.size()<<" one/two="<<n1<<","<<n2<<" PASS"<<endl;}
int main(){words();init();A={wordRelation("0011"),wordRelation("1100")};C={wordRelation("500114"),wordRelation("411005")};purefold(0);purefold(1);triples(0);triples(1);repair(0);repair(1);cout<<"ODD RELAY THETA THEOREMS PASS"<<endl;}
