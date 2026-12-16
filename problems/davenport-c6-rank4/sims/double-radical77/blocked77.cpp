#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Bits=array<uint32_t,25>;using Vec=vector<int>;
const uint32_t MASK=(1u<<25)-1;
int ad[625][625],neg[625],mul[5][625],line[625],res[625],lineRep[156],nlines=0;
int add25(int a,int b){return ((a%5+b%5)%5)+5*((a/5+b/5)%5);}
int add(int a,int b){return add25(a%25,b%25)+25*add25(a/25,b/25);}
uint32_t lm[5],hm[5];int perm[25][25];int cap[16][16];
int rot5(int b,int r){return ((b<<r)|(b>>(5-r)))&31;}
int linecap(int A,int B,int b,int lower,int dep){int ans=dep;for(int a=lower;a<=4;++a)if((A>>(a-1))&1){int c=rot5(b,a);if(c&((B<<1)|1))continue;ans=max(ans,linecap(A,B,b|c,a,dep+1));}return ans;}
void prep(){for(int a=0;a<625;++a){for(int b=0;b<625;++b)ad[a][b]=add(a,b);for(int k=1;k<5;++k)mul[k][a]=add(mul[k-1][a],a);neg[a]=mul[4][a];}for(int a=1;a<625;++a)if(!res[a]){assert(nlines<156);lineRep[nlines]=a;for(int k=1;k<5;++k){int v=mul[k][a];line[v]=nlines;res[v]=k;}++nlines;}assert(nlines==156);for(int dx=0;dx<5;++dx){for(int row=0;row<5;++row)for(int col=0;col<5;++col){if(col<5-dx)lm[dx]|=1u<<(5*row+col);else hm[dx]|=1u<<(5*row+col);}}for(int h=0;h<25;++h)for(int i=0;i<25;++i)perm[h][i]=add25(h,i);for(int A=0;A<16;++A)for(int B=0;B<16;++B)cap[A][B]=linecap(A,B,1,1,0);}
void setbit(Bits& b,int x){b[x/25]|=1u<<(x%25);}bool has(const Bits& b,int x){return (b[x/25]>>(x%25))&1;}
uint32_t rotlow(uint32_t x,int dx,int dy){if(dx)x=((x&lm[dx])<<dx)|((x&hm[dx])>>(5-dx));if(dy)x=((x<<(5*dy))|(x>>(25-5*dy)))&MASK;return x;}
Bits extend(const Bits& U,int a){Bits W=U;int b=neg[a],lo=b%25,hi=b/25,dx=lo%5,dy=lo/5;for(int i=0;i<25;++i)W[perm[hi][i]]|=rotlow(U[i],dx,dy);return W;}
struct Case{int id,S;Bits forbidden{};Vec D,DL,DR,ls;vector<array<uint8_t,156>> suffix;array<uint64_t,14> visits{};uint64_t prunes=0,term=0;int maxDepth=0;bool stopFirst=false;Vec path;
 void dfs(int dep,int lower,const Bits& U){if(stopFirst&&term)return;++visits[dep];maxDepth=max(maxDepth,dep);if(dep==12){++term;if(term==1){cerr<<"witness "<<id<<":";for(int a:path)cerr<<" "<<a;cerr<<"\n";}return;}int need=12-dep;int capacity=0;uint8_t B[156]{};auto A=suffix[lower];for(int l:ls)if(A[l]){int r=lineRep[l];int b=0;for(int k=1;k<5;++k)if(has(U,mul[k][r]))b|=1<<(k-1);B[l]=b;capacity+=cap[A[l]][b];}if(capacity<need){++prunes;return;}for(int i=lower;i<(int)D.size();++i){if(capacity<need)break;int a=D[i],l=DL[i],r=DR[i];if(!has(U,a)){path.push_back(a);dfs(dep+1,i,extend(U,a));path.pop_back();if(stopFirst&&term)return;}int old=cap[A[l]][B[l]];A[l]&=~(1<<(r-1));capacity+=cap[A[l]][B[l]]-old;}}
 void run(){assert(S&&!has(forbidden,0)&&!has(forbidden,S));setbit(forbidden,0);setbit(forbidden,S);set<int> L;for(int a:D){DL.push_back(line[a]);DR.push_back(res[a]);L.insert(line[a]);}ls.assign(L.begin(),L.end());suffix.resize(D.size()+1);for(int i=(int)D.size()-1;i>=0;--i){suffix[i]=suffix[i+1];suffix[i][DL[i]]|=1<<(DR[i]-1);}dfs(0,0,forbidden);}
};
int main(int argc,char**argv){assert(argc>=2);prep();for(int a=1;a<625;++a){Bits B{};for(int x=0;x<625;++x)if((17*x+7*a)%31<7)setbit(B,x);auto C=extend(B,a);for(int x=0;x<625;++x)assert(has(C,x)==(has(B,x)||has(B,ad[x][a])));}ifstream in(argv[1]);assert(in);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):9999;bool stop=argc>4;int cases=0,with=0;uint64_t prunes=0,term=0;array<uint64_t,14> vis{};while(true){Case c{};int n;in>>c.id>>c.S>>n;if(!in)break;for(int j=0;j<n;++j){int x;in>>x;setbit(c.forbidden,x);}in>>n;for(int j=0;j<n;++j){int x,t;in>>x>>t;c.D.push_back(x);}assert(in);if(c.id<lo||c.id>=hi)continue;assert(is_sorted(c.D.begin(),c.D.end()));c.stopFirst=stop;c.run();++cases;with+=c.term>0;term+=c.term;prunes+=c.prunes;for(int j=0;j<14;++j)vis[j]+=c.visits[j];cout<<"case "<<c.id<<" depth12 "<<c.term<<" maxDepth "<<c.maxDepth<<" prunes "<<c.prunes<<"\n";cout.flush();}cerr<<"cases "<<cases<<" terminalCases "<<with<<" terminals "<<term<<" prunes "<<prunes<<" visits";for(auto x:vis)cerr<<" "<<x;cerr<<"\n";return term?1:0;}
