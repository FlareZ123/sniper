// Exact finite verification for four odd-cut colors on three residual 4-cycles.
// C++17, no solver. All rooted unordered full binary tree shapes with 11 leaves
// are joined to an additional leaf. 12 leaves are partitioned into three
// unordered fours; each four has all three unoriented Hamiltonian cycles.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using u64=uint64_t;
using Arr=array<int,4>;
struct Mask84 {u64 lo,hi;};
Mask84 operator&(Mask84 a,Mask84 b){return {a.lo&b.lo,a.hi&b.hi};}
Mask84 operator~(Mask84 a){return {~a.lo,~a.hi};}
bool nonzero(Mask84 a){return a.lo||a.hi;}
void setbit(Mask84 &a,int i){if(i<64)a.lo|=1ull<<i;else a.hi|=1ull<<(i-64);}
vector<Arr> perm, proper, canon;
int pval[24][16], qval[84][16], cval[4][16];
uint32_t pbad[16][16]; Mask84 qbad[16][16];
int parity(const Arr &p,int s){int ans=0;for(int i=0;i<4;i++)if(s>>i&1)ans^=1<<p[i];return ans;}
void initColor(){Arr a={0,1,2,3};do{perm.push_back(a);}while(next_permutation(a.begin(),a.end()));
 for(int x=0;x<256;x++){Arr p={x&3,(x>>2)&3,(x>>4)&3,(x>>6)&3};if(p[0]==p[1]||p[1]==p[2]||p[2]==p[3]||p[3]==p[0])continue;proper.push_back(p);Arr map={-1,-1,-1,-1};int n=0;bool canonical=true;for(int c:p){if(map[c]<0)map[c]=n++;if(map[c]!=c)canonical=false;}if(canonical)canon.push_back(p);}
 assert(perm.size()==24&&proper.size()==84&&canon.size()==4);
 for(int i=0;i<24;i++)for(int s=0;s<16;s++){pval[i][s]=parity(perm[i],s);pbad[s][pval[i][s]]|=1u<<i;}
 for(int i=0;i<84;i++)for(int s=0;s<16;s++){qval[i][s]=parity(proper[i],s);setbit(qbad[s][qval[i][s]],i);}
 for(int i=0;i<4;i++)for(int s=0;s<16;s++)cval[i][s]=parity(canon[i],s);
}
vector<string> shapes[12];
void initShapes(){shapes[1]={"x"};for(int n=2;n<=11;n++){set<string> s;for(int a=1;a<=n/2;a++)for(auto x:shapes[a])for(auto y:shapes[n-a]){s.insert("("+min(x,y)+max(x,y)+")");}shapes[n]=vector<string>(s.begin(),s.end());}
 // Wedderburn-Etherington sequence; checked independently in the report.
 const int expected[12]={0,1,1,1,2,3,6,11,23,46,98,207};
 for(int n=1;n<=11;n++){if((int)shapes[n].size()!=expected[n]){cerr<<"shape count n="<<n<<" got="<<shapes[n].size()<<"\n";abort();}}
}
int parse(const string &s,int &pos,int &leaf,vector<int> &cuts,bool root){if(s[pos++]=='x')return 1<<(leaf++);int a=parse(s,pos,leaf,cuts,false), b=parse(s,pos,leaf,cuts,false);assert(s[pos++]==')');int m=a|b;if(!root)cuts.push_back(m);return m;}
// Global labels 0..11. Cycle edge j joins p[j] and p[(j+1)%4].
vector<Arr> cyc;
array<vector<int>,4096> byset;
struct Partition{int a,b,c;}; vector<Partition> partitions;
void initCycles(){for(int m=0;m<4096;m++)if(__builtin_popcount((unsigned)m)==4){Arr p;int k=0;for(int i=0;i<12;i++)if(m>>i&1)p[k++]=i;do{if(p[1]>p[3])continue;byset[m].push_back((int)cyc.size());cyc.push_back(p);}while(next_permutation(p.begin()+1,p.end()));assert(byset[m].size()==3);}
 assert(cyc.size()==1485);
 const int full=4095;for(int a=1;a<=full;a++)if((a&1)&&__builtin_popcount((unsigned)a)==4){int rest=full^a;for(int b=rest;b;b=(b-1)&rest)if((b&(rest&-rest))&&__builtin_popcount((unsigned)b)==4){int c=rest^b;assert(__builtin_popcount((unsigned)c)==4);partitions.push_back({a,b,c});}}
 assert(partitions.size()==5775);
}
array<array<uint8_t,9>,1485> crossMask;
void initCross(const vector<int> &cuts){for(size_t i=0;i<cyc.size();i++)for(int e=0;e<9;e++){int s=0;for(int j=0;j<4;j++)if(((cuts[e]>>cyc[i][j])^(cuts[e]>>cyc[i][(j+1)%4]))&1)s|=1<<j;crossMask[i][e]=s;assert(__builtin_popcount((unsigned)s)%2==0);}}
struct Row{uint8_t a,b,c;};
int rowsFor(int a,int b,int c,Row *rows){int n=0;for(int i=0;i<9;i++){Row r={crossMask[a][i],crossMask[b][i],crossMask[c][i]};if(r.a||r.b||r.c)rows[n++]=r;}return n;}
bool injective(const Row *r,int n){for(int i=0;i<24;i++){uint32_t good=0xffffff;for(int k=0;k<n&&good;k++)good&=~pbad[r[k].c][r[k].a^pval[i][r[k].b]];if(good)return true;}return false;}
bool general(const Row *r,int n){for(int j=0;j<4;j++)for(int i=0;i<84;i++){Mask84 good={~0ull,(1ull<<20)-1};for(int k=0;k<n&&nonzero(good);k++)good=good&~qbad[r[k].c][cval[j][r[k].a]^qval[i][r[k].b]];if(nonzero(good))return true;}return false;}
int main(){initColor();initShapes();initCycles();u64 total=0, noninj=0, noninjmax=0, high=0;auto start=chrono::steady_clock::now();int shapeidx=0;
 for(auto &s:shapes[11]){int pos=0,leaf=1;vector<int>cuts;assert(parse(s,pos,leaf,cuts,true)==4094);assert(pos==(int)s.size()&&leaf==12&&cuts.size()==9);initCross(cuts);u64 local=0, localbad=0;Row r[9];for(auto part:partitions)for(int a:byset[part.a])for(int b:byset[part.b])for(int c:byset[part.c]){int n=rowsFor(a,b,c,r);total++;local++;bool large=false;for(int i=0;i<n;i++)if(__builtin_popcount((unsigned)r[i].a)+__builtin_popcount((unsigned)r[i].b)+__builtin_popcount((unsigned)r[i].c)>=8)large=true;high+=large;if(injective(r,n))continue;noninj++;localbad++;if(!general(r,n)){cout<<"COUNTEREXAMPLE tree="<<s<<" cycles=";for(int x:{a,b,c}){for(int p:cyc[x])cout<<p<<",";cout<<";";}cout<<"\n";return 1;}}
 assert(local==155925);noninjmax=max(noninjmax,localbad);shapeidx++;if(shapeidx%20==0||shapeidx==207)cerr<<"shapes="<<shapeidx<<" instances="<<total<<" noninjective_needed="<<noninj<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"s\n";}
 assert(total==32276475);cout<<"PASS shapes="<<shapeidx<<" assignments="<<total<<" high_load_cases="<<high<<" noninjective_needed="<<noninj<<" max_per_shape="<<noninjmax<<"\n";
}
