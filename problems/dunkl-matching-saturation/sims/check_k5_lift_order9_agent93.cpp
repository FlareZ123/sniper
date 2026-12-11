#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <cstdlib>
#include <limits>
using namespace std; using U=uint32_t; using V=uint64_t; using W=__uint128_t;
const U ALL=(1u<<28)-1, HALF=(1u<<14)-1;
const V HIGH=0x8080808080808080ull;
int ix[9][9],col[8][8][8]; array<pair<int,int>,28> ed;
V lookup[2][1<<14]; W triples[1024];
struct Row {V mask; array<int8_t,56> a;}; vector<Row> rows,complete;
int A,B,D;
int ncol; long long maxcoef=0, rowcount=0;
void init(){int t=0;for(int a=0;a<8;a++)for(int b=a+1;b<8;b++){ix[a][b]=ix[b][a]=t;ed[t++]={a,b};}
 for(int a=0;a<8;a++)ix[a][8]=ix[8][a]=28+a;
 for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)for(int c=b+1;c<8;c++){col[a][b][c]=ncol++;}
 assert(ncol==56);
 for(int j=0;j<2;j++)for(U s=1;s<=HALF;s++){int bit=__builtin_ctz(s);auto [a,b]=ed[14*j+bit];lookup[j][s]=lookup[j][s&(s-1)]| (1ull<<(8*a+b)) |(1ull<<(8*b+a));}
 int i3=0;for(int m=0;m<1024;m++)if(__builtin_popcount((U)m)==3){for(int s=0;s<1024;s++)if((s&m)==m)triples[s]|=W(1)<<i3;i3++;}
 assert(i3==120);
 // Generate every 3-matching on 9 vertices, omitting any that covers A or B.
 for(int a=0;a<9;a++)for(int b=a+1;b<9;b++)for(int c=0;c<9;c++)for(int d=c+1;d<9;d++)for(int e=0;e<9;e++)for(int f=e+1;f<9;f++){
  if(!(a<c&&c<e))continue;int v=(1<<a)|(1<<b)|(1<<c)|(1<<d)|(1<<e)|(1<<f);if(__builtin_popcount((U)v)!=6)continue;
  Row r{};r.mask=(1ull<<ix[a][b])|(1ull<<ix[c][d])|(1ull<<ix[e][f]);int z[3][2]={{a,b},{c,d},{e,f}};
  for(int s=0;s<8;s++){int ar[3]={z[0][s&1],z[1][(s>>1)&1],z[2][(s>>2)&1]};sort(ar,ar+3);if(ar[2]==8)continue;r.a[col[ar[0]][ar[1]][ar[2]]]=(__builtin_popcount((U)s)&1)?-1:1;}
  complete.push_back(r);
  if((A&~v)&&(B&~v)&&__builtin_popcount((U)((A|B)&~v))>=2)rows.push_back(r);
 }
 cerr<<"admissible rows "<<rows.size()<<"\n";
}
V degbytes(V x){x=x-((x>>1)&0x5555555555555555ull);x=(x&0x3333333333333333ull)+((x>>2)&0x3333333333333333ull);return (x+(x>>4))&0x0f0f0f0f0f0f0f0full;}
// J on 10 vertices (w=9) has minimum degree >=5 by the caps.
// A 4-deletion disconnects iff the complement contains K_{2,4} or K_{3,3}.
inline bool connected(V adj,int qmiss){W once=0,twice=0;int qseen[10],nq=0;
 for(int i=0;i<10;i++){
  int n=i==9?D:i==8?qmiss+(((D>>8)&1)<<9):int((adj>>(8*i))&255)+(((qmiss>>i)&1)<<8)+(((D>>i)&1)<<9);
  W t=triples[n];if(twice&t)return false;twice|=once&t;once|=t;
  if(__builtin_popcount((U)n)==4){for(int j=0;j<nq;j++)if(qseen[j]==n)return false;qseen[nq++]=n;}
 }return true;
}
// All columns are literal squarefree monomials after x_q=0. Integer
// Euclidean row elimination, stopping as soon as the rank-48 primitive lattice appears.
bool full(V allowed,bool checkComplete=false){array<array<long long,56>,56> basis{};array<bool,56> have{};int rank=0,units=0;
 for(auto&r:(checkComplete?complete:rows)){if((r.mask&allowed)!=r.mask)continue;rowcount++;array<long long,56>x{};for(int i=0;i<56;i++)x[i]=r.a[i];
  for(int i=0;i<56;i++){if(x[i]==0)continue;if(!have[i]){if(x[i]<0)for(int j=i;j<56;j++)x[j]=-x[j];basis[i]=x;have[i]=true;rank++;units+=x[i]==1;break;}
    auto& p=basis[i];while(x[i]){long long q=x[i]/p[i];for(int j=i;j<56;j++){__int128 z=(__int128)x[j]-(__int128)q*p[j];if(z<=-((__int128)1<<60)||z>=((__int128)1<<60)){cerr<<"overflow\n";exit(4);}x[j]=(long long)z;maxcoef=max(maxcoef,(long long)llabs(x[j]));}if(x[i]){units-=p[i]==1;if(x[i]<0)for(int j=i;j<56;j++)x[j]=-x[j];swap(x,p);units+=p[i]==1;}}
  }if(!checkComplete&&rank==48&&units==48)return true;
 }
 if(rank==48&&units==48)return true;
 cerr<<"nonfull rank "<<rank<<" units "<<units<<"\n";return false;
}
// orbit LUT: all permutations preserving A|B (with optional swap) and q-neighbor set.
struct Perm{vector<U> lo,hi;}; vector<Perm> perms;
vector<array<int,8>> group;
int permMask(int m,const array<int,8>&p){int out=m&256;for(int i=0;i<8;i++)if(m>>i&1)out|=1<<p[i];return out;}
void mkgroup(){array<int,8> p{0,1,2,3,4,5,6,7};do{
 int aa=permMask(A,p),bb=permMask(B,p);if((aa==A&&bb==B)||(aa==B&&bb==A))group.push_back(p);
 }while(next_permutation(p.begin(),p.end()));}
void mkperms(int qmiss){for(auto&p:group){if(permMask(qmiss,p)!=qmiss)continue;
 Perm z;z.lo.resize(1<<14);z.hi.resize(1<<14);U bit[28];for(int i=0;i<28;i++)bit[i]=1u<<ix[p[ed[i].first]][p[ed[i].second]];
 for(U s=1;s<=HALF;s++){int j=__builtin_ctz(s);z.lo[s]=z.lo[s&(s-1)]|bit[j];z.hi[s]=z.hi[s&(s-1)]|bit[j+14];}perms.push_back(move(z));
 }}
int main(int argc,char**argv){if(argc<4)return 1;A=strtoul(argv[1],nullptr,0);B=strtoul(argv[2],nullptr,0);D=511^(A|B);int qmiss=strtoul(argv[3],nullptr,0);init();mkgroup();
 assert(__builtin_popcount((U)D)<=4&&__builtin_popcount((U)qmiss)<=4-((D>>8)&1));
 int minq=qmiss;for(auto&p:group)minq=min(minq,permMask(qmiss,p));if(minq!=qmiss){cerr<<"not canonical\n";return 3;}mkperms(qmiss);cerr<<"type "<<A<<","<<B<<" qmiss "<<qmiss<<" group "<<perms.size()<<"\n";
 if(!full((1ull<<36)-1,true)){cerr<<"complete rank check failed\n";return 5;}rowcount=0;maxcoef=0;
 V cap=0;for(int i=0;i<8;i++)cap|=V(4-((qmiss>>i)&1)-((D>>i)&1))<<(8*i);
 vector<V> seen(1u<<22);long long reps=0,minimal=0,eligible=0;U start=argc>4?strtoul(argv[4],nullptr,0):0,end=argc>5?strtoul(argv[5],nullptr,0):ALL+1u; // slices use minimum orbit representative: canonical below
 for(U m=start;m<end;m++){if(seen[m>>6]>>(m&63)&1)continue;V adj=lookup[0][m&HALF]|lookup[1][m>>14];V db=degbytes(adj);V rem=HIGH+cap-db;if((rem&HIGH)!=HIGH)continue;
  U mn=m;for(auto&p:perms){U x=p.lo[m&HALF]|p.hi[m>>14];seen[x>>6]|=1ull<<(x&63);mn=min(mn,x);}if(mn!=m)continue;reps++;
  int slack=0;for(int i=0;i<8;i++)if(((rem>>(8*i))&127)!=0)slack|=1<<i;
  // If a center edge can be deleted while preserving 4-connectivity, not minimal.
  bool can=false;for(int s=slack;s&&!can;s&=s-1){int i=__builtin_ctz((U)s);int ns=(s&(s-1))&~int((adj>>(8*i))&255);for(;ns;ns&=ns-1){int j=__builtin_ctz((U)ns);V adj2=adj|(1ull<<(8*i+j))|(1ull<<(8*j+i));if(connected(adj2,qmiss)){can=true;break;}}}
  if(can)continue;if(!connected(adj,qmiss))continue;minimal++;
  V allowed=(ALL^m)|(V(255^qmiss)<<28);if(!full(allowed)){cout<<"FAIL "<<A<<","<<B<<" qmiss "<<qmiss<<" mask "<<m<<" min "<<minimal<<" reps "<<reps<<"\n";return 2;}
 }
 cout<<"PASS "<<A<<","<<B<<" qmiss "<<qmiss<<" slice "<<start<<" "<<end<<" reps "<<reps<<" minimal "<<minimal<<" rows "<<rowcount<<" maxcoef "<<maxcoef<<"\n";
}
