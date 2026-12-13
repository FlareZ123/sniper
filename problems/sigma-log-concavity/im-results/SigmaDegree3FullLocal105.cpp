// Full local list-coloring bound with capped exhaustive types, safe cover fallback.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;using i128=__int128_t;using u64=uint64_t;
int p,D,tab[216][216];
int pc(unsigned a){return __builtin_popcount(a);}
int ctz(unsigned a){return __builtin_ctz(a);}
int cap[6],nx[6],b[6],S,X,jC,baseN,extN;
int choose[4][4]={{1,0,0,0},{1,1,0,0},{1,2,1,0},{1,3,3,1}};
vector<int> covers; i128 sums[25][25]; uint64_t multiplicity[25][25];
int code(int U,int offset){int c=0;for(int i=offset;i<offset+3;i++)c=6*c+((S>>i&1)?((U>>i&1)?b[i]+nx[i]:4):5);return c;}
struct Type {int l=0,r=0,Y=0;array<int,6>B{};};
// Compact type key; first l+r entries used, cross mask stride 3.
u64 enc(Type t){u64 z=t.Y+512*t.l+2048*t.r;for(int i=0;i<6;i++)z|=u64(t.B[i])<<(13+2*i);return z;}
Type decode(u64 z){Type t;t.Y=z&511;t.l=(z>>9)&3;t.r=(z>>11)&3;for(int i=0;i<6;i++)t.B[i]=(z>>(13+2*i))&3;return t;}
u64 canonType(Type t){u64 best=enc(t);array<int,3>a={0,1,2},c={0,1,2};do{do{for(int flip=0;flip<2;flip++){Type v;v.l=flip?t.r:t.l;v.r=flip?t.l:t.r;v.Y=0;for(int i=0;i<t.l;i++){v.B[flip?v.l+a[i]:a[i]]=t.B[i];for(int j=0;j<t.r;j++)if(t.Y>>(3*i+j)&1)v.Y|=1<<(flip?3*c[j]+a[i]:3*a[i]+c[j]);}for(int j=0;j<t.r;j++)v.B[flip?c[j]:v.l+c[j]]=t.B[t.l+j];best=min(best,enc(v));}}while(next_permutation(c.begin(),c.begin()+t.r));}while(next_permutation(a.begin(),a.begin()+t.l));return best;}
// Count using inclusion-exclusion for distinct right-leaf colors, summing only left assignments.
struct Eval {Type t;int full;unsigned lists[6],left[3];u64 num=0,den=0;int order[6],configs=0;bool abort=false;u64 bestN=1,bestD=1;static const int LIMIT=50000;
 void right(unsigned U){unsigned L[3];int sz[3];u64 A=1;for(int j=0;j<t.r;j++){L[j]=lists[t.l+j];for(int i=0;i<t.l;i++)if(t.Y>>(3*i+j)&1)L[j]&=~(1u<<left[i]);sz[j]=pc(L[j]);A*=sz[j];}if(!A)return;
  int64_t dsum=0,usum=0;for(int I=1;I<(1<<t.r);I++){unsigned common=full;u64 w=1;for(int j=0;j<t.r;j++)if(I>>j&1)common&=L[j];else w*=sz[j];int sign=pc(I)%2?1:-1;dsum+=sign*int64_t(w*pc(common));usum+=sign*int64_t(w*pc(common&U));}
  den+=u64(pc(U))*(u64(p)*A-dsum);num+=u64(pc(U))*A-usum;
 }
 void lr(int i,unsigned U){if(i==t.l){right(U);return;}for(unsigned x=lists[i];x;x&=x-1){int c=ctz(x);left[i]=c;lr(i+1,U&~(1u<<c));}}
 void config(){if(++configs>LIMIT){abort=true;return;}num=den=0;lr(0,full);if(den&&i128(num)*bestD<i128(bestN)*den){bestN=num;bestD=den;}}
 void assign(int k,vector<unsigned> const& groups);
 void split(int k,int gi,int remaining,unsigned forbidden,vector<unsigned> const& groups,vector<unsigned>&next){if(abort)return;if(gi==int(groups.size())){if(!remaining){lists[order[k]]=unsigned(full)&~forbidden;assign(k+1,next);}return;}
  unsigned g=groups[gi],s=0;int n=pc(g);for(int a=0;a<=min(n,remaining);a++){unsigned h=g&~s;int q=next.size();if(s)next.push_back(s);if(h)next.push_back(h);split(k,gi+1,remaining-a,forbidden|s,groups,next);next.resize(q);if(h)s|=h&-h;}}
 int run(){full=(1<<p)-1;for(int i=0;i<t.l+t.r;i++)order[i]=i;sort(order,order+t.l+t.r,[&](int a,int b){return t.B[a]>t.B[b];});assign(0,vector<unsigned>{unsigned(full)});if(abort)return -1;assert(configs>0&&bestD>0);return int(i128(bestN)*D/bestD);}
};
void Eval::assign(int k,vector<unsigned> const&groups){if(abort)return;if(k==t.l+t.r){config();return;}vector<unsigned>next;split(k,0,t.B[order[k]],0,groups,next);}
unordered_map<u64,int> rawCache,canonCache;u64 exactStates=0,coverStates=0,aborted=0;
int fullBound(){Type t;int left[3],right[3];for(int i=0;i<3;i++){if(S>>i&1)left[t.l++]=i;if(S>>(i+3)&1)right[t.r++]=i;}
 for(int i=0;i<t.l;i++){int a=left[i];int ext=nx[a];for(int j=0;j<t.r;j++)if(X>>(3*a+right[j])&1){t.Y|=1<<(3*i+j);ext--;}t.B[i]=b[a]+ext;}
 for(int j=0;j<t.r;j++){int c=right[j];int ext=nx[c+3];for(int i=0;i<t.l;i++)if(X>>(3*left[i]+c)&1)ext--;t.B[t.l+j]=b[c+3]+ext;}
 if(!t.Y)return -1;u64 key=enc(t);auto it=rawCache.find(key);if(it!=rawCache.end())return it->second;u64 z=canonType(t);auto jt=canonCache.find(z);int ans;if(jt!=canonCache.end())ans=jt->second;else{Eval e;e.t=decode(z);ans=e.run();canonCache[z]=ans;if(ans<0)aborted++;}return rawCache[key]=ans;
}
void rec(int i,int a,int mult){
 if(i==6){int L=0;for(int U:covers)L=max(L,tab[code(U,0)][code(U,3)]);int f=fullBound();if(f>=0){exactStates++;L=max(L,f);}else coverStates++;assert(L<=D/p);i128 x=D-p*L,y=(p-1)*D; i128 z=6*x*y*y-3*x*x*y+2*x*x*x;
 int n=baseN+extN,k=pc(S)+pc(X)+a;sums[n][k]+=z*mult;multiplicity[n][k]+=mult;return;}
 if(!(S>>i&1)){rec(i+1,a,mult);return;}
 for(b[i]=0;b[i]<=cap[i];b[i]++)rec(i+1,a+b[i],mult*choose[cap[i]][b[i]]);
}
int canon(int C){int best=C;array<int,3>a={0,1,2},b={0,1,2};do{do{for(int t=0;t<2;t++){int c=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(C>>(3*i+j)&1)c|=1<<(t?3*b[j]+a[i]:3*a[i]+b[j]);best=min(best,c);}}while(next_permutation(b.begin(),b.end()));}while(next_permutation(a.begin(),a.end()));return best;}
void print128(i128 z){if(z>=10)print128(z/10);putchar('0'+int(z%10));}
int main(){cin>>p>>D;for(auto &a:tab)for(int &x:a)cin>>x;assert(cin&&p>=4&&p<=15);
 for(int C0: {0,1,3,6,7,15}){int C=(C0&3)|((C0&12)<<1);
  for(auto &a:sums)fill(a,a+25,0);for(auto &a:multiplicity)fill(a,a+25,0);jC=pc(C);baseN=4+jC;
  for(int i=0;i<3;i++){cap[i]=i<2?2-pc(C>>(3*i)&7):0;cap[i+3]=i<2?2-pc(C&(73<<i)):0;}
  for(X=C;;X=(X-1)&C){
   int adj[6]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(X>>(3*i+j)&1){adj[i]|=1<<(j+3);adj[j+3]|=1<<i;}
   for(int i=0;i<6;i++)nx[i]=pc(adj[i]);
   for(S=0;S<64;S++){if(S&36)continue;
    covers.clear();extN=0;for(int i=0;i<6;i++)if(S>>i&1)extN+=cap[i];
    for(int U=S;;U=(U-1)&S){bool ok=true;int forbidden=0;for(int i=0;i<6;i++)if(U>>i&1){if(adj[i]&U){ok=false;break;}forbidden|=adj[i];}
     if(ok&&((U|forbidden)&S)==S)covers.push_back(U);if(!U)break;}
    assert(!covers.empty());rec(0,0,1);
   }
   if(!X)break;
  }
  printf("C %d %d\n",C0,jC);for(int n=0;n<25;n++)for(int k=0;k<=n;k++)if(multiplicity[n][k]){printf("%d %d %llu ",n,k,(unsigned long long)multiplicity[n][k]);print128(sums[n][k]);putchar('\n');}fflush(stdout);fprintf(stderr,"C %d types %zu exact %llu cover %llu abort %llu\n",C,canonCache.size(),(unsigned long long)exactStates,(unsigned long long)coverStates,(unsigned long long)aborted);
 }
}
