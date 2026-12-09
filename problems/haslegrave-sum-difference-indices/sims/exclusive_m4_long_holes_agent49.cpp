// Exact seven-index window automaton for fixed long-hole words in {0,1,4}.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using L=int64_t;using U=uint64_t;using P=array<L,5>;
constexpr int W=78125,SHIFT=3125;
array<array<uint8_t,7>,W> words; vector<int> candidates;
array<int,W> seen{},built{};array<uint32_t,W> ofs{};array<uint8_t,W> n0{},n1{};int generation=0,stamp=0;
struct Solver{
 P p;bool scalar;int gen;array<bool,2049> lut{};vector<int> edges;U tested=0,steps=0;int maxstates=0;
 Solver(P p,bool scalar):p(p),scalar(scalar),gen(++generation){if(scalar)for(L c:p){assert(abs(c)<=1024);lut[c+1024]=true;}}
 bool has(L x)const{if(scalar)return x>=-1024&&x<=1024&&lut[x+1024];for(L c:p)if(c==x)return true;return false;}
 void coords(int w,L*u,L*v)const{auto&a=words[w];u[0]=0;for(int i=0;i<4;i++){v[i]=u[i]-p[a[2*i]];if(i<3)u[i+1]=v[i]+p[a[2*i+1]];}}
 bool valid(int w)const{L u[4],v[4];coords(w,u,v);for(int i=0;i<4;i++){for(int j=0;j<i;j++)if(u[i]==u[j]||v[i]==v[j])return false;for(int j=0;j<4;j++)if(has(u[j]-v[i])!=(j==i||j==i+1))return false;}return true;}
 void build(int w){if(built[w]==gen)return;built[w]=gen;++tested;L u[4],v[4];coords(w,u,v);int a[2][25],n[2]{};for(int s=0;s<5;s++){L un=v[3]+p[s];if(has(un-v[1])||has(un-v[2]))continue;bool ok=true;for(int i=0;i<4;i++)if(un==u[i]){ok=false;break;}if(!ok)continue;int bit=has(un-v[0]);for(int r=0;r<5;r++){L vn=un-p[r];bool yes=true;for(int i=0;i<4;i++)if(vn==v[i]||has(u[i]-vn)){yes=false;break;}if(yes)a[bit][n[bit]++]=(w%SHIFT)*25+s*5+r;}}ofs[w]=edges.size();n0[w]=n[0];n1[w]=n[1];for(int b=0;b<2;b++)for(int j=0;j<n[b];j++)edges.push_back(a[b][j]);}
 vector<int> step(const vector<int>&cur,bool bit,bool* same=nullptr){++stamp;vector<int> next;for(int w:cur){build(w);int off=ofs[w]+(bit?n0[w]:0),n=bit?n1[w]:n0[w];for(int j=off;j<off+n;j++){int z=edges[j];if(seen[z]!=stamp){seen[z]=stamp;next.push_back(z);}}}steps+=cur.size();maxstates=max(maxstates,(int)next.size());if(same){*same=next.size()==cur.size();if(*same)for(int w:cur)if(seen[w]!=stamp){*same=false;break;}}return next;}
 void guard(vector<int>&cur,int g){for(int i=0;i<g&&!cur.empty();i++){bool same=false;auto next=step(cur,true,&same);cur=move(next);if(same)break;}}
 int run(int g,const vector<string>&patterns){vector<int> cur;for(int w:candidates)if(valid(w))cur.push_back(w);guard(cur,g);if(cur.empty())return 0;for(int k=0;k<(int)patterns.size();k++){for(char b:patterns[k]){cur=step(cur,b=='1');if(cur.empty())return k+1;}guard(cur,g);if(cur.empty())return k+1;}return -1;}
};
bool shortrel(P p){array<L,35>a{};int n=0;for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++)a[n++]=p[i]+p[j]+p[k];assert(n==35);sort(a.begin(),a.end());return adjacent_find(a.begin(),a.end())!=a.end();}
int main(int argc,char**argv){for(int w=0;w<W;w++){int q=w;for(int i=6;i>=0;i--){words[w][i]=q%5;q/=5;}bool ok=true;for(int i=1;i<7;i++)if(words[w][i]==words[w][i-1])ok=false;if(ok)candidates.push_back(w);}assert(candidates.size()==20480);ifstream in(argv[1]);assert(in);bool planar=atoi(argv[2]);int g=atoi(argv[3]),start=argc>4?atoi(argv[4]):0,end=argc>5?atoi(argv[5]):999999;vector<bool> skip(300000);if(argc>6&&string(argv[6])!="-"){ifstream f(argv[6]);assert(f);int id,d;U z;while(f>>id>>d>>z)skip.at(id)=true;}vector<string> patterns={"0","00","010","0110","01110","000","0010","0100","01010","00100","0000","011110","0111110","01111110","011111110","001100","010010","0010100","0001000"};if(argc>7){patterns.clear();ifstream f(argv[7]);assert(f);string t;while(f>>t)patterns.push_back(t);}int total=0,killed=0,base=0,idx=-1,maxstates=0;U nodes=0,steps=0;vector<int> by(patterns.size()+1);P p;L x,y;while(in>>x){if(planar){in>>y;p[0]=x+100000*y;}else p[0]=x;for(int i=1;i<5;i++){in>>x;if(planar){in>>y;p[i]=x+100000*y;}else p[i]=x;}idx++;if(idx<start||idx>=end||skip.at(idx)||!shortrel(p))continue;total++;Solver s(p,!planar);int d=s.run(g,patterns);if(d>=0){killed++;by[d]++;if(!d)base++;cout<<idx<<" "<<d<<" "<<s.tested<<"\n";}nodes+=s.tested;steps+=s.steps;maxstates=max(maxstates,s.maxstates);if(total%1000==0)cerr<<total<<" killed="<<killed<<" base="<<base<<" states="<<nodes<<" steps="<<steps<<" maxset="<<maxstates<<"\n";}cerr<<"FINAL "<<total<<" killed="<<killed<<" base="<<base<<" states="<<nodes<<" steps="<<steps<<" maxset="<<maxstates<<"\n";for(int z:by)cerr<<z<<" ";cerr<<"\n";}
