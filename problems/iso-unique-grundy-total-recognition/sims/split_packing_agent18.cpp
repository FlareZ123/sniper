#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using Mask=unsigned;
int pc(Mask x){return __builtin_popcount(x);}
bool single(Mask x){return x&&!(x&(x-1));}
// Literal deletion DP. For ordinary forcing the witness must be blue.
vector<char> dp(const vector<Mask>& adj,int n,bool force){vector<char> a(1u<<n);a[0]=1;for(Mask s=1;s<a.size();s++)for(unsigned j=0;j<adj.size();j++)if(!force||!(s>>j&1)){Mask t=adj[j]&s;if(single(t)&&a[s^t]){a[s]=1;break;}}return a;}
// Independent incidence greedy test, with a prescribed witness mask and
// optionally a last target which must remain until all prefix steps finish.
bool prefix(Mask b,const vector<Mask>& rows,Mask allowed,Mask last=0){while(b){Mask take=0;for(unsigned i=0;i<rows.size();i++)if(allowed>>i&1){Mask t=rows[i]&(b|last);if(single(t)&&(t&b)){take=t;break;}}if(!take)return false;b^=take;}return true;}
long long det(vector<vector<long long>> a){int n=a.size();long long s=1,d=1;for(int k=0;k<n-1;k++){int i=k;while(i<n&&!a[i][k])i++;if(i==n)return 0;if(i!=k){swap(a[i],a[k]);s=-s;}long long p=a[k][k];for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){long long x=a[i][j]*p-a[i][k]*a[k][j];assert(x%d==0);a[i][j]=x/d;}for(int i=k+1;i<n;i++)a[i][k]=0;d=p;}return s*a[n-1][n-1];}
int main(){uint64_t mats=0,subsets=0,nz_mats=0,exceptions=0,strict_extra=0;for(int r=0;r<=4;r++)for(int c=0;c<=4;c++){Mask rm=(1u<<r)-1,cm=(1u<<c)-1;for(Mask enc=0;enc<(1u<<(r*c));enc++){vector<Mask> m(r),mt(c),g(r+c);for(int i=0;i<r;i++){m[i]=(enc>>(i*c))&cm;g[c+i]=m[i];for(int j=0;j<c;j++)if(m[i]>>j&1)mt[j]|=1u<<i;}for(int j=0;j<c;j++)g[j]=(cm^(1u<<j))|(mt[j]<<c);
 auto fw=dp(g,r+c,true),tt=dp(g,r+c,false),pr=dp(mt,r,false),pcol=dp(m,c,false);int u=0,v=0,mw=0,pack=0,extra=-1,mtot=0;for(Mask a=0;a<=rm;a++)if(pr[a]){u=max(u,pc(a));for(Mask s=0;s<=rm;s++)if(pr[s]&&!(a&s)){pack=max(pack,pc(a)+pc(s));for(int b=0;b<c;b++)for(int d=0;d<c;d++)if(b!=d&&!(mt[b]&s)&&!(mt[d]&a))extra=max(extra,1+pc(a)+pc(s));}}
 for(Mask b=0;b<=cm;b++)if(pcol[b])v=max(v,pc(b));assert(u==v);
 bool bad=false;for(Mask a=0;a<=rm;a++)for(Mask b=0;b<=cm;b++){Mask w=(a<<c)|b;bool ok=pr[a]&&prefix(b,m,rm^a);if(pr[a]&&!ok)for(int j=0;j<c;j++)if(b>>j&1)for(int d=0;d<c;d++)if(d!=j&&!(mt[d]&a)&&prefix(b^(1u<<j),m,rm^a,1u<<j))ok=true;assert(ok==bool(fw[w]));subsets++;if(fw[w])mw=max(mw,pc(w));if(tt[w]){mtot=max(mtot,pc(w));if(pc(w)==2*u&&pc(b)==u+1)bad=true;}}
 assert(mw==max(pack,extra));if(extra>pack)strict_extra++;bool nz=all_of(mt.begin(),mt.end(),[](Mask x){return x!=0;});if(nz){nz_mats++;assert(mtot==2*u);bool predicted=false;for(int b=0;b<c;b++)for(int d=b+1;d<c;d++)if(mt[b]==mt[d])for(Mask a=0;a<=rm;a++)if(pr[a]&&pc(a)+1==u&&!(a&mt[b]))predicted=true;assert(bad==predicted);if(bad)exceptions++;}mats++;}}
 // Exact counterexample to compatibility + constant edge count implying ordinary rank=u.
 vector<Mask>w={35,25,45,19,24,46},wt(6);vector<vector<long long>>mat(6,vector<long long>(6));for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(w[i]>>j&1)wt[j]|=1u<<i,mat[i][j]=1;auto pr=dp(wt,6,false),pcd=dp(w,6,false);vector<Mask>ra,ca;for(Mask a=0;a<64;a++){assert(!(a==63&&(pr[a]||pcd[a])));if(pc(a)==5){if(pr[a])ra.push_back(a);if(pcd[a])ca.push_back(a);}}assert((ra==vector<Mask>{31,59}));assert((ca==vector<Mask>{47,55}));int E=-1;for(Mask a:ra)for(Mask b:ca){assert(prefix(b,w,a));int e=0;for(int i=0;i<6;i++)if(a>>i&1)e+=pc(w[i]&b);if(E<0)E=e;assert(E==e);}assert(det(mat)==-1);assert(pc(wt[3])!=pc(wt[4]));
 cout<<"PASS "<<mats<<" matrices, "<<subsets<<" literal white supports, "<<nz_mats<<" nonzero-column total matrices, "<<exceptions<<" exception instances, "<<strict_extra<<" strict extra-force instances; rank-gap counterexample u=5 det=-1 E="<<E<<"\n";
}
