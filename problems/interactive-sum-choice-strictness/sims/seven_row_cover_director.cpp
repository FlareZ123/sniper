#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;
int p=7,k,D,u[7];
long long profiles=0,rich=0,ranked=0,families=0,allpass=0,detpass=0,pairpass=0,triplepass=0,quadpass=0,fail=0;
int sums[128]; vector<int> rows;
int bitcount(int x){return __builtin_popcount((unsigned)x);}
// All square 0/1 determinants of order at most 7 have modulus <=32 by bordered Hadamard, so full rank mod 101 is exact.
bool fullrank(const vector<int>& r){int b[7][7]={};int inv[7]={};int rank=0;for(int m:r){int v[7];for(int j=0;j<k;j++)v[j]=(m>>j)&1;for(int j=0;j<k;j++){if(!v[j])continue;if(b[j][j]){int c=v[j]*inv[j]%101;for(int h=j;h<k;h++)v[h]=(v[h]-c*b[j][h]+10100)%101;}else{for(int h=j;h<k;h++)b[j][h]=v[h];for(int z=1;z<101;z++)if(z*v[j]%101==1){inv[j]=z;break;}if(++rank==k)return true;break;}}}return false;}
// Exact rational cover distribution; try equally weighted multisets of at most 8 covers.
bool cert(const vector<int>& rr,int &kind){int all=(1<<k)-1;int cv[128],sz[128],n=0,minsz=k;for(int mask=1;mask<=all;mask++){bool hit=true;for(int a:rr)if(!(mask&a)){hit=false;break;}if(!hit)continue;int s=bitcount(mask);minsz=min(minsz,s);bool det=true;for(int j=0;j<k;j++)if((mask>>j&1)&&s*D>8*u[j])det=false;if(det){kind=1;return true;}bool minimal=true;for(int v=mask;v;v&=v-1){int bit=v&-v;bool witness=false;for(int a:rr)if((a&mask)==bit){witness=true;break;}if(!witness){minimal=false;break;}}if(minimal){cv[n]=mask;sz[n++]=s;}}
int total=0;for(int j=0;j<k;j++)total+=u[j];if(minsz*minsz*D>8*total)return false;
for(int q=2;q<=8;q++){int lim[7],acc[7]={};for(int j=0;j<k;j++)lim[j]=8*q*u[j]/D;auto rec=[&](auto&& self,int start,int depth)->bool{if(depth==q)return true;int rem=0;for(int j=0;j<k;j++)rem+=lim[j]-acc[j];if(rem<(q-depth)*minsz*minsz)return false;for(int i=start;i<n;i++){int mask=cv[i],s=sz[i];bool ok=true;for(int v=mask;v;v&=v-1){int j=__builtin_ctz((unsigned)v);if(acc[j]+s>lim[j]){ok=false;break;}}if(!ok)continue;for(int v=mask;v;v&=v-1)acc[__builtin_ctz((unsigned)v)]+=s;if(self(self,i,depth+1))return true;for(int v=mask;v;v&=v-1)acc[__builtin_ctz((unsigned)v)]-=s;}return false;};if(rec(rec,0,0)){kind=q;return true;}}
return false;}
void family(const vector<int>& r){++families;int kind=0;if(cert(r,kind)){if(kind==1)detpass++;else if(kind==2)pairpass++;else if(kind==3)triplepass++;else quadpass++;return;}++fail;printf("FAIL k=%d D=%d u=",k,D);for(int i=0;i<k;i++)printf("%d,",u[i]);printf(" rows=");for(int a:r)printf("%d,",a);puts("");fflush(stdout);exit(2);}
void process(){++profiles;int g=D;for(int i=0;i<k;i++)g=gcd(g,u[i]);if(g!=1)return;rows.clear();int lim=1<<k;sums[0]=0;for(int m=1;m<lim;m++){int bit=__builtin_ctz((unsigned)m);sums[m]=sums[m&(m-1)]+u[bit];if(sums[m]==D)rows.push_back(m);}if((int)rows.size()<k)return;rich++;if(!fullrank(rows))return;ranked++;int kind=0;if(cert(rows,kind)){allpass++;return;}
if((int)rows.size()<=p){family(rows);return;}vector<int> r;auto rec=[&](auto&& self,int start)->void{if((int)r.size()==p){if(fullrank(r))family(r);return;}for(int i=start;i+(p-(int)r.size())<=(int)rows.size();i++){r.push_back(rows[i]);self(self,i+1);r.pop_back();}};rec(rec,0);}
void enumerate(int i,int low){if(i==k){process();return;}for(int a=low;a<=D;a++){u[i]=a;enumerate(i+1,a);}}
int main(int argc,char**argv){int maxk=argc>1?atoi(argv[1]):7;int maxd=argc>2?atoi(argv[2]):32;int bounds[]={0,1,1,2,3,6,14,32};for(k=1;k<=maxk;k++){for(D=1;D<=min(maxd,bounds[k]);D++){enumerate(0,1);printf("k=%d D=%d profiles=%lld rich=%lld rank=%lld allpass=%lld fam=%lld det=%lld pair=%lld triple=%lld multi=%lld fail=%lld\n",k,D,profiles,rich,ranked,allpass,families,detpass,pairpass,triplepass,quadpass,fail);fflush(stdout);}}puts("PASS");}
